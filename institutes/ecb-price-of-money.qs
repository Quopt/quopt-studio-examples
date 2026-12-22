{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ecb-price-of-money",
 "title": "ECB: what does the interest rate do to a home buyer?",
 "version": 1,
 "field": "institutes",
 "description": "Three tables of the European Central Bank: the deposit rate it sets itself, the mortgage rate households pay, and inflation. From the money of banks to the monthly payment of a family, since 2003.",
 "assistant": {
  "main_result": "payment.data"
 },
 "data": {
  "policy": {
   "title": "ECB deposit facility rate",
   "sdmx": {
    "provider": "ECB",
    "flow": "FM",
    "key": "D.U2.EUR.4F.KR.DFR.LEV",
    "start": "2003-01-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/FM/D.U2.EUR.4F.KR.DFR.LEV?format=csvdata&startPeriod=2003-01-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "The interest banks receive on overnight deposits at the central bank, daily.",
   "definition": {
    "measure": "Deposit facility rate",
    "unit": "% per year",
    "method": "Decision of the Governing Council",
    "frequency": "daily",
    "coverage": "euro area"
   }
  },
  "mortgage": {
   "title": "Mortgage rate on new loans, euro area, ECB",
   "sdmx": {
    "provider": "ECB",
    "flow": "MIR",
    "key": "M.U2.B.A2C.A.R.A.2250.EUR.N",
    "start": "2003-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/MIR/M.U2.B.A2C.A.R.A.2250.EUR.N?format=csvdata&startPeriod=2003-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "Average agreed interest rate on new loans to households for house purchase, euro area, monthly.",
   "definition": {
    "measure": "Interest rate on new loans for house purchase",
    "unit": "% per year",
    "population": "households",
    "method": "MFI interest rate statistics (survey of banks)",
    "frequency": "monthly",
    "coverage": "euro area"
   }
  },
  "mortgage_de": {
   "title": "Mortgage rate on new loans, Germany, ECB",
   "sdmx": {
    "provider": "ECB",
    "flow": "MIR",
    "key": "M.DE.B.A2C.A.R.A.2250.EUR.N",
    "start": "2003-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/MIR/M.DE.B.A2C.A.R.A.2250.EUR.N?format=csvdata&startPeriod=2003-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "Average agreed interest rate on new loans to households for house purchase, Germany, monthly.",
   "definition": {
    "measure": "Interest rate on new loans for house purchase",
    "unit": "% per year",
    "population": "households",
    "method": "MFI interest rate statistics (survey of banks)",
    "frequency": "monthly",
    "coverage": "Germany"
   }
  },
  "mortgage_nl": {
   "title": "Mortgage rate on new loans, Netherlands, ECB",
   "sdmx": {
    "provider": "ECB",
    "flow": "MIR",
    "key": "M.NL.B.A2C.A.R.A.2250.EUR.N",
    "start": "2003-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/MIR/M.NL.B.A2C.A.R.A.2250.EUR.N?format=csvdata&startPeriod=2003-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "Average agreed interest rate on new loans to households for house purchase, Netherlands, monthly.",
   "definition": {
    "measure": "Interest rate on new loans for house purchase",
    "unit": "% per year",
    "population": "households",
    "method": "MFI interest rate statistics (survey of banks)",
    "frequency": "monthly",
    "coverage": "Netherlands"
   }
  },
  "prices": {
   "title": "Inflation in the euro area, ECB",
   "sdmx": {
    "provider": "ECB",
    "flow": "HICP",
    "key": "M.U2.N.000000.4D0.ANR",
    "start": "2003-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/HICP/M.U2.N.000000.4D0.ANR?format=csvdata&startPeriod=2003-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "Harmonised index of consumer prices, change on a year earlier, monthly.",
   "definition": {
    "measure": "HICP inflation",
    "unit": "% change on a year earlier",
    "method": "Harmonised consumer price index",
    "frequency": "monthly",
    "coverage": "euro area"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "ecb-price-of-money",
  "title": "ECB: what does the interest rate do to a home buyer?",
  "steps": [
   {
    "id": "mortgage",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Mortgage rate, euro area",
    "params": {
     "data": "mortgage",
     "value": "rate"
    }
   },
   {
    "id": "area",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Euro area",
    "inputs": {
     "data": "mortgage.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "period",
       "rename": ""
      },
      {
       "column": "rate",
       "rename": "mortgage_rate"
      }
     ]
    }
   },
   {
    "id": "mortgage_de",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Mortgage rate, Germany",
    "params": {
     "data": "mortgage_de",
     "value": "rate"
    }
   },
   {
    "id": "de",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Germany",
    "inputs": {
     "data": "mortgage_de.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "period",
       "rename": ""
      },
      {
       "column": "rate",
       "rename": "Germany"
      }
     ]
    }
   },
   {
    "id": "mortgage_nl",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Mortgage rate, Netherlands",
    "params": {
     "data": "mortgage_nl",
     "value": "rate"
    }
   },
   {
    "id": "nl",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Netherlands",
    "inputs": {
     "data": "mortgage_nl.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "period",
       "rename": ""
      },
      {
       "column": "rate",
       "rename": "Netherlands"
      }
     ]
    }
   },
   {
    "id": "with_de",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Euro area and Germany",
    "inputs": {
     "left": "area.data",
     "right": "de.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "period"
     ]
    }
   },
   {
    "id": "with_nl",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the Netherlands",
    "inputs": {
     "left": "with_de.data",
     "right": "nl.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "period"
     ]
    }
   },
   {
    "id": "lands",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "with_nl.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "period",
       "rename": ""
      },
      {
       "column": "mortgage_rate",
       "rename": "euro_area"
      },
      {
       "column": "Germany",
       "rename": ""
      },
      {
       "column": "Netherlands",
       "rename": ""
      }
     ]
    }
   },
   {
    "id": "lands_time",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Month as a number (a year's label stands in the middle of that year)",
    "inputs": {
     "data": "lands.data"
    },
    "params": {
     "name": "time",
     "expr": "round(number(substr(period, 1, 4)) + (number(substr(period, 6, 2)) - 7) / 12, 3)"
    }
   },
   {
    "id": "c_lands",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Per country",
    "inputs": {
     "data": "lands_time.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "Germany",
      "Netherlands",
      "euro_area"
     ],
     "type": "lines",
     "title": "Interest rate on a new mortgage in Germany, the Netherlands and the euro area, %"
    }
   },
   {
    "id": "policy",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "ECB deposit rate",
    "params": {
     "data": "policy",
     "value": "rate"
    }
   },
   {
    "id": "day",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Day of the month",
    "inputs": {
     "data": "policy.data"
    },
    "params": {
     "name": "day",
     "expr": "substr(period, 9, 2)"
    }
   },
   {
    "id": "first",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The first day of each month",
    "inputs": {
     "data": "day.data"
    },
    "params": {
     "where": [
      {
       "column": "day",
       "op": "==",
       "value": "01"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "month",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Month",
    "inputs": {
     "data": "first.data"
    },
    "params": {
     "name": "month",
     "expr": "substr(period, 1, 7)"
    }
   },
   {
    "id": "policy_m",
    "module": "data.select",
    "version": "1.0.0",
    "title": "ECB rate per month",
    "inputs": {
     "data": "month.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "month",
       "rename": "period"
      },
      {
       "column": "rate",
       "rename": "ecb_rate"
      }
     ]
    }
   },
   {
    "id": "prices",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Inflation",
    "params": {
     "data": "prices",
     "value": "inflation"
    }
   },
   {
    "id": "prices_m",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Inflation per month",
    "inputs": {
     "data": "prices.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "period",
       "rename": ""
      },
      {
       "column": "inflation",
       "rename": ""
      }
     ]
    }
   },
   {
    "id": "two",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the ECB rate",
    "inputs": {
     "left": "area.data",
     "right": "policy_m.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "period"
     ]
    }
   },
   {
    "id": "three",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With inflation",
    "inputs": {
     "left": "two.data",
     "right": "prices_m.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "period"
     ]
    }
   },
   {
    "id": "real",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Real mortgage rate",
    "inputs": {
     "data": "three.data"
    },
    "params": {
     "name": "real_rate",
     "expr": "round(mortgage_rate - inflation, 2)"
    }
   },
   {
    "id": "payment",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Monthly payment, loan of € 300,000",
    "inputs": {
     "data": "real.data"
    },
    "params": {
     "name": "monthly_payment",
     "expr": "round(300000 * (mortgage_rate / 1200) / (1 - (1 + mortgage_rate / 1200) ** (0 - 360)), 0)"
    }
   },
   {
    "id": "timed",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Month as a number (a year's label stands in the middle of that year)",
    "inputs": {
     "data": "payment.data"
    },
    "params": {
     "name": "time",
     "expr": "round(number(substr(period, 1, 4)) + (number(substr(period, 6, 2)) - 7) / 12, 3)"
    }
   },
   {
    "id": "c_rates",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Three rates",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "ecb_rate",
      "mortgage_rate",
      "inflation"
     ],
     "type": "lines",
     "title": "ECB deposit rate, mortgage rate and inflation in the euro area, %"
    }
   },
   {
    "id": "c_payment",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Monthly payment",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "monthly_payment"
     ],
     "type": "line",
     "title": "Monthly payment for a new loan of € 300,000 over thirty years, euro"
    }
   },
   {
    "id": "c_real",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Real rate",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "real_rate"
     ],
     "type": "area",
     "title": "Mortgage rate minus inflation in the euro area, points"
    }
   },
   {
    "id": "page",
    "module": "viz.dashboard",
    "version": "1.0.0",
    "title": "All on one page",
    "params": {
     "items": [
      {
       "step": "c_rates",
       "width": 2,
       "caption": "ECB deposit rate, mortgage rate and inflation in the euro area, %"
      },
      {
       "step": "c_payment",
       "width": 1,
       "caption": "Monthly payment for a new loan of € 300,000 over thirty years, euro"
      },
      {
       "step": "c_real",
       "width": 1,
       "caption": "Mortgage rate minus inflation in the euro area, points"
      },
      {
       "step": "c_lands",
       "width": 2,
       "caption": "Interest rate on a new mortgage in Germany, the Netherlands and the euro area, %"
      }
     ],
     "columns": 2,
     "title": "What does the interest rate do to a home buyer?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The ECB sets the interest that banks receive on money they park overnight. Everything else follows at a distance: the rate on a new mortgage depends on what markets expect of the ECB for years ahead, on the risk of the borrower and on the habits of a country.\n\nWhat a rate means for a family shows in the monthly payment. The model uses the annuity formula: a loan of € 300,000 repaid in thirty years by equal monthly payments. A small change in the rate becomes a large change in money: about € 1,000 a month at the lowest rate, 1.3% in 2021, and about € 1,700 at the highest, 5.5% in 2008.\n\nThe real rate is the mortgage rate minus inflation. In October 2022 prices rose so fast that borrowing was cheaper than free: inflation was 10.6%, and the real rate eight points below zero. That is hindsight; what counts for the decision is the inflation people expect. The payment is a comparison, not advice: taxes, costs and fixed periods differ per country.\n\nReferences: European Central Bank, FM: key interest rates, deposit facility; European Central Bank, MIR: MFI interest rate statistics, loans to households for house purchase, new business; European Central Bank, HICP: inflation rate, annual rate of change\n\nData: Read live from the ECB when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Source: ECB; the monthly payment and the real rate are calculated here from ECB figures. The ECB's service can be slow: the first run can take a minute or more, and sometimes needs a second try.",
  "theory": "The ECB sets the interest that banks receive on money they park overnight. Everything else follows at a distance: the rate on a new mortgage depends on what markets expect of the ECB for years ahead, on the risk of the borrower and on the habits of a country.\n\nWhat a rate means for a family shows in the monthly payment. The model uses the annuity formula: a loan of € 300,000 repaid in thirty years by equal monthly payments. A small change in the rate becomes a large change in money: about € 1,000 a month at the lowest rate, 1.3% in 2021, and about € 1,700 at the highest, 5.5% in 2008.\n\nThe real rate is the mortgage rate minus inflation. In October 2022 prices rose so fast that borrowing was cheaper than free: inflation was 10.6%, and the real rate eight points below zero. That is hindsight; what counts for the decision is the inflation people expect. The payment is a comparison, not advice: taxes, costs and fixed periods differ per country.",
  "references": [
   "European Central Bank, FM: key interest rates, deposit facility",
   "European Central Bank, MIR: MFI interest rate statistics, loans to households for house purchase, new business",
   "European Central Bank, HICP: inflation rate, annual rate of change"
  ],
  "exercises": [
   "What is the difference in monthly payment between the lowest rate and the rate of today?",
   "How many months after a step of the ECB does the mortgage rate move, or does it move before?",
   "Mortgages in Germany and the Netherlands usually have a rate that is fixed for ten years or more. Can you see that in how the lines follow the ECB?"
  ],
  "data": "Read live from the ECB when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Source: ECB; the monthly payment and the real rate are calculated here from ECB figures. The ECB's service can be slow: the first run can take a minute or more, and sometimes needs a second try."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "ECB: what does the interest rate do to a home buyer?: a short tour",
   "steps": [
    {
     "title": "ECB: what does the interest rate do to a home buyer?",
     "text": "Three tables of the European Central Bank: the deposit rate it sets itself, the mortgage rate households pay, and inflation. From the money of banks to the monthly payment of a family, since 2003.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The ECB sets the interest that banks receive on money they park overnight. Everything else follows at a distance: the rate on a new mortgage depends on what markets expect of the ECB for years ahead, on the risk of the borrower and on the habits of a country.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "All on one page",
     "text": "Open the last step of the pipeline, All on one page: the charts of this example together, with the map if it has one.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "payment"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What is the difference in monthly payment between the lowest rate and the rate of today?\n2. How many months after a step of the ECB does the mortgage rate move, or does it move before?\n3. Mortgages in Germany and the Netherlands usually have a rate that is fixed for ten years or more. Can you see that in how the lines follow the ECB?"
    }
   ]
  }
 }
}
