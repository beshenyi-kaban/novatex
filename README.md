# NOVATEX

OTC interest-rate swap central-counterparty (CCP) clearing & margining batch.
Modeled after LCH SwapClear / CME IRS and similar service offerings.

Implements:

* Trade novation (bilateral -> CCP / CCP') with eligibility & affirmation.
* Multilateral netting of cash flows by clearing member, currency, value date.
* Initial Margin (IM) — historical-VaR (HVaR) based, 5-day MPOR, 99.7%
  one-tailed, 5-yr lookback + stress period overlay.
* Variation Margin (VM) — daily MTM via OIS-discounted PV, settled in cash.
* Price Alignment Interest (PAI) on cash VM collateral.
* Default-fund (DF) sizing — Cover-2 stressed loss net of IM, with member
  contribution allocation.
* Margin call generation, MT202 instruction, watermark monitoring.
* GL posting (double-entry, IFRS 9), trial-balance feeder.

## Layout

    copybooks/   shared record layouts (TRADE, POSITION, MARGIN, GL, ...)
    programs/    COBOL programs — one per business function
    jcl/         z/OS job control for the EOD pipeline
    docs/        functional/technical notes
    tests/       sample input fixtures & expected output

## Run order (EOD)

    1. NOVATE   — trade intake & novation
    2. MTMVAL   — daily mark-to-market revaluation
    3. NETCALC  — multilateral netting
    4. IMCALC   — initial margin (HVaR)
    5. VMCALC   — variation margin & PAI accrual
    6. DFCALC   — default-fund recomputation (weekly; daily Δ check)
    7. MARGCAL  — margin call generation
    8. GLPOST   — sub-ledger -> GL hand-off
    9. EODRPT   — clearing-member & risk reports

Each step is restartable from its checkpoint (CKPT-* DD).

## Build

    cobc -x -free -O2 programs/NOVATE.cbl   -o build/NOVATE
    ...

GnuCOBOL 3.2+ or IBM Enterprise COBOL 6.3+. Free format throughout.

## License

Proprietary — internal CCP risk engineering.
