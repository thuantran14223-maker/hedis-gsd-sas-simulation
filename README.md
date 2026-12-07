# HEDIS GSD Measure Calculation in SAS

## Project Overview

This portfolio exercise demonstrates a simplified calculation of the
HEDIS Glycemic Status Assessment for Patients With Diabetes (GSD)
measure using synthetic member and HbA1c laboratory data in SAS Studio.
The exercise focuses on denominator eligibility, selection of the latest
test result, and numerator calculation.

## Measure Logic

1. Identify members aged 18–75 with a diabetes flag.
2. Select each eligible member's most recent HbA1c result in the 2026
   measurement year.
3. Left join the results to the eligible members to retain everyone in
   the denominator, including members without a result.
4. Create flags for HbA1c below 8.0%, HbA1c above 9.0% or missing,
   and missing HbA1c.
5. Sum each flag and divide by the number of eligible members.

## Example Results

| Indicator | Numerator | Denominator | Rate |
| --- | ---: | ---: | ---: |
| HbA1c below 8.0% | 2 | 3 | 66.67% |
| HbA1c above 9.0% or missing | 0 | 3 | 0.00% |
| Missing HbA1c | 0 | 3 | 0.00% |

## Reproduce the Analysis in SAS Studio

Open and run the eight programs in the order below in the same SAS
Studio session. The programs create the synthetic input data and store
intermediate datasets in the temporary `WORK` library. If you start a
new session, rerun the programs from `01`.

| Program | Purpose |
| --- | --- |
| `01_create_members.sas` | Create the synthetic member dataset. |
| `02_create_denominator.sas` | Identify members who meet the simplified eligibility criteria. |
| `03_create_labs.sas` | Create the synthetic HbA1c laboratory dataset. |
| `04_check_labs.sas` | Inspect the laboratory records before selecting results. |
| `05_select_latest_a1c.sas` | Select each eligible member's latest HbA1c result in 2026. |
| `06_join_denominator_latest_a1c.sas` | Left join the latest results to the eligible members. |
| `07_create_gsd_flags.sas` | Flag HbA1c below 8.0%, HbA1c above 9.0% or missing, and missing HbA1c. |
| `08_calculate_gsd_rates.sas` | Calculate the rates and display the summary results. |

After running program `08`, compare the output with the **Example
Results** table above. The denominator should be 3, and the three rates
should be 66.67%, 0.00%, and 0.00%, respectively.