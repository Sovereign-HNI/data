# Sovereign HNI — open tax and residency data

Tax rules for **165 countries** and residency / citizenship routes for **165 countries**, as published on [sovereignhni.com](https://sovereignhni.com). Every figure cites its source: a statute, a tax authority, or one Big-4 country summary (PwC, Deloitte, KPMG, EY), which the data marks as a secondary source.

Licence: **[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)**. You may reuse it, also commercially. Credit: *Sovereign HNI (sovereignhni.com)*.

> General information, not tax, legal or investment advice. Rules change; check the cited source before you act.

## Files

| File | What it holds | Web pages |
|---|---|---|
| `data/tax.json` | Per country: income, gains, dividend, crypto and wealth-tax rates; regional additions; special regimes; exit tax; dated rule changes; the sources of each figure; the tax on 18 fixed examples (salary, freelancer, investor, crypto, company sale) | [/tax](https://sovereignhni.com/tax), [/tax/rankings](https://sovereignhni.com/tax/rankings) |
| `data/residency.json` | Per country: residence routes (investment, work, retirement, digital nomad…), years to citizenship, dual citizenship, with sources | [/residency](https://sovereignhni.com/residency) |
| `data/meta.json` | Export date, source revision, counts, FX rates used for the examples | — |

## How the examples are computed

Each example runs through the country's tax profile under the standard rules for a single resident individual. Amounts are in US dollars at the exchange rates stated in `meta.json`. Where a country has regional or local taxes, the example names the region it uses (for example Zurich for Switzerland, Rome for Italy). Countries whose result the engine marks incomplete are listed but not ranked. Full method: [sovereignhni.com/methodology](https://sovereignhni.com/methodology).

## Updates

This repository is a copy of the data behind the site. It is refreshed from the site's data regularly; the site is always the newest version. See what changed and when: [sovereignhni.com/changes](https://sovereignhni.com/changes).

## Corrections

Found a wrong figure? Open an issue with the country, the field and a source. Corrections are welcome and are credited.

## Cite

> Sovereign HNI (2026). *Open tax and residency data, 165 countries.* https://sovereignhni.com — CC BY 4.0.
