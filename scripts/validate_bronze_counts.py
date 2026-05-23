"""
Validate Bronze layer output counts after Step 2 ingestion.
"""

from __future__ import annotations

import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv


EXPECTED_MIN_COUNTS = {
    "team_a_regions": 10,
    "team_a_booking_channels": 4,
    "team_a_service_types": 10,
    "team_a_service_centers": 20,
    "team_a_customers": 100,
    "team_a_vehicles": 132,
    "team_a_bookings": 500,
    "team_a_booking_status_events": 1000,
}


def latest_csv_file(folder: Path) -> Path | None:
    files = sorted(folder.glob("ingestion_date=*/*.csv"), reverse=True)
    return files[0] if files else None


def main() -> None:
    load_dotenv()
    bronze_path = Path(os.getenv("BRONZE_PATH", "data/bronze"))

    print("Validating Bronze layer counts...\n")

    failed = False

    for dataset, expected_min in EXPECTED_MIN_COUNTS.items():
        dataset_path = bronze_path / dataset
        latest_file = latest_csv_file(dataset_path)

        if latest_file is None:
            print(f"FAILED: {dataset:<35} no bronze file found")
            failed = True
            continue

        df = pd.read_csv(latest_file)
        actual_count = len(df)
        status = "PASSED" if actual_count >= expected_min else "FAILED"

        print(
            f"{status}: {dataset:<35} "
            f"rows={actual_count:<6} expected_min={expected_min:<6} "
            f"file={latest_file}"
        )

        if actual_count < expected_min:
            failed = True

    if failed:
        raise SystemExit("\nBronze validation failed. Check missing files or row counts.")

    print("\nBronze validation completed successfully.")


if __name__ == "__main__":
    main()
