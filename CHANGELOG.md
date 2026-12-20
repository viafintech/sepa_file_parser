# Unreleased

# v0.13.0

- Register the camt.052.001.04 namespace
- Fall back to the interim booked balance (`ITBD`) for `Camt052::Report#closing_balance` when there is no `CLBD` balance, as in Swiss intraday reports

# v0.12.1

- Fix memoization of CounterValueAmount

# v0.12.0

- Add support for CounterValueAmount
- Enforce maximum of 2 decimal digits for to_amount_in_cents.
- Correctly handle `booked?` for `.08` CAMT schema

# v0.11.1

- Handle creditor reference being missing correctly - addresses bug introduced in v0.11.0

# v0.11.0

- Add support for accessing Creditor Remittance Information
- Add support to access bank transaction code
- Add support to access additional return information, next to already accessible reason code
- Add support to access `ElctrncSeqNb` for CAMT.052 to match CAMT.053
- Add support for owner information in accounts

# v0.10.0

- Add support for Batch Detail `total_amount` and `currency`
- Add support for `Refs/UETR` as `uetr`/`unique_e2e_reference` on transaction information

# v0.9.0

- Add support for `TxDtls/RltdPties/UltmtDbtr`

# v0.8.1

- Handle missing amount information in Entry Transaction

# v0.8.0

- Add basic support for camt.054.001.08
  - This just adds the registration of the format so it does not have to be done before using it

# v0.7.0

- Add support for accessing transaction `message_id`

# v0.6.1

- Fix pain002 group_information_and_status
- Extend pain 002 parsing by additional fields

# v0.6.0

- Implement pain002 group information parsing

# v0.5.1

- prevent crash when creditor_identifier is missing

# v0.5.0

- Add general support for camt.052.001.08
- Better handling for creditor identifier for camt.053.001.08 and camt.052.001.08

# v0.4.0

- Add the following methods to general transaction:
  - `original_currency_amount` (`AmtDtls/InstdAmt/Amt/text()`)
  - `original_currency` (`AmtDtls/InstdAmt/Amt/@Ccy`)
  - `exchange_rate` (`AmtDtls/TxAmt/CcyXchg/XchgRate/text()`)

# v0.3.0

- Add `NtryRef` support for general entry

# v0.2.2

- Add pain.008.001.08 support

# v0.2.1

- Add support for pain.002.001.10

# v0.2.0

- Add general pain.002 support, specifically for pain.002.001.03

# v0.1.0

- Fork from [camt_parser](https://github.com/viafintech/camt_parser)
- Added general pain.001 and pain.008 support
