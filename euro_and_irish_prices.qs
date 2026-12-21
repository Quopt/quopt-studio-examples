{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "euro-and-irish-prices",
 "title": "The euro's dollar rate and Irish inflation",
 "version": 1,
 "assistant": {
  "notes": [
   "The exchange rate is the ECB's monthly average reference rate (US dollars per euro). Irish inflation is the CSO's change of the CPI over 12 months, all items."
  ]
 },
 "data": {
  "usd_per_euro": {
   "title": "US dollars per euro, monthly average, ECB (EXR)",
   "sdmx": {
    "provider": "ECB",
    "flow": "EXR",
    "key": "M.USD.EUR.SP00.A",
    "start": "2010-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/EXR/M.USD.EUR.SP00.A?format=csvdata&startPeriod=2010-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "ECB reference exchange rate, US dollar per euro, average of the month.",
   "definition": {
    "measure": "Exchange rate",
    "unit": "US dollars per euro",
    "method": "ECB reference rate, 14:15 CET",
    "adjustment": "average of the month",
    "frequency": "monthly",
    "coverage": "euro area"
   }
  },
  "cpi_ireland": {
   "title": "Consumer price index, Ireland, CSO (CPM01)",
   "jsonstat": {
    "office": "CSO",
    "table": "CPM01"
   },
   "source": "https://ws.cso.ie/public/api.restful/PxStat.Data.Cube_API.ReadDataset/CPM01/JSON-stat/2.0/en#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CSO Ireland",
   "description": "Consumer price index by commodity group, with changes over 1 and 12 months.",
   "definition": {
    "measure": "Consumer price index",
    "unit": "index and % change",
    "method": "CSO consumer price survey",
    "frequency": "monthly",
    "coverage": "Ireland"
   }
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "euro-and-irish-prices",
  "title": "The euro and Irish inflation",
  "steps": [
   {
    "id": "ecb",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "params": {
     "data": "usd_per_euro",
     "value": "usd_per_euro"
    }
   },
   {
    "id": "ecb_t",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "ecb.data"
    },
    "params": {
     "name": "t",
     "expr": "year + (number(substr(period, 6, 2)) - 1) / 12"
    }
   },
   {
    "id": "rate_chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "ecb_t.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "usd_per_euro"
     ],
     "title": "US dollars per euro (ECB)"
    }
   },
   {
    "id": "cso",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "cpi_ireland"
    }
   },
   {
    "id": "inflation",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "cso.data"
    },
    "params": {
     "where": [
      {
       "column": "STATISTIC",
       "op": "==",
       "value": "CPM01C07"
      },
      {
       "column": "C01779V03424",
       "op": "==",
       "value": "-"
      },
      {
       "column": "TLIST(M1)",
       "op": ">=",
       "value": 201001
      }
     ],
     "columns": [
      "TLIST(M1)",
      "value"
     ]
    }
   },
   {
    "id": "inflation_t",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "inflation.data"
    },
    "params": {
     "name": "t",
     "expr": "`TLIST(M1)` // 100 + (`TLIST(M1)` % 100 - 1) / 12"
    }
   },
   {
    "id": "inflation_chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "inflation_t.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "value"
     ],
     "title": "Ireland: consumer prices, % change over 12 months (CSO)"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Example of A10: the ECB over SDMX (reuse with attribution) and CSO Ireland as JSON-stat (CC BY 4.0). Codes checked against the live sources on 2026-12-18."
 }
}
