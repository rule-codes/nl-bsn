# nl-bsn

Use this package when you take a Dutch citizen service number (burgerservicenummer, BSN) as text and need to know it is well-formed before you store or send it. Start from `NL.BSN`. A value that passes is well-formed. It is not necessarily issued.

## Laws

- Only ASCII digits count as digits. Spaces, dots, letters and digits from other scripts, such as Arabic-Indic ones, are refused.
- Characters are checked before length. Text with a separator fails as an invalid character even when its length is also wrong.
- `NL.BSN` takes nine digits, or eight digits, which RvIG reads as the nine-digit number with a leading zero. `value` always holds nine digits, so `10000021` and `010000021` are the same number.
- The digits must pass the eleven test, as RvIG's Logisch Ontwerp BSN defines it: weighted 9, 8, 7, 6, 5, 4, 3, 2 and -1, they must sum to a multiple of 11. A weighted sum of zero is a multiple of 11 and passes.
- All zeros meet that arithmetic but are the placeholder printed on forms, so they are refused as a checksum failure.
