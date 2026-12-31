{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ecb-price-of-money",
 "title": "ECB: what does the interest rate do to a home buyer?",
 "version": 1,
 "field": "institutes",
 "description": "Three tables of the European Central Bank: the deposit rate it sets itself, the mortgage rate households pay, and inflation. From the money of banks to the monthly payment of a family, since 2003. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "Your own loan.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "loan",
      300
     ],
     [
      "rate",
      3.7
     ],
     [
      "years",
      30
     ],
     [
      "inflation",
      2
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "rates": {
   "title": "Interest rates",
   "description": "The values of rate_x along the curve. One row per value.",
   "embedded": {
    "columns": [
     "rate_x"
    ],
    "rows": [
     [
      0.5
     ],
     [
      0.75
     ],
     [
      1.0
     ],
     [
      1.25
     ],
     [
      1.5
     ],
     [
      1.75
     ],
     [
      2.0
     ],
     [
      2.25
     ],
     [
      2.5
     ],
     [
      2.75
     ],
     [
      3.0
     ],
     [
      3.25
     ],
     [
      3.5
     ],
     [
      3.75
     ],
     [
      4.0
     ],
     [
      4.25
     ],
     [
      4.5
     ],
     [
      4.75
     ],
     [
      5.0
     ],
     [
      5.25
     ],
     [
      5.5
     ],
     [
      5.75
     ],
     [
      6.0
     ],
     [
      6.25
     ],
     [
      6.5
     ],
     [
      6.75
     ],
     [
      7.0
     ],
     [
      7.25
     ],
     [
      7.5
     ],
     [
      7.75
     ],
     [
      8.0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "rates",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Interest rates",
    "params": {
     "data": "rates"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "rates_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Interest rates, with the constants",
    "inputs": {
     "left": "rates.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By interest rate",
    "inputs": {
     "data": "rates_k.data"
    },
    "params": {
     "name": "pay",
     "expr": "1000 * loan * (rate_x / 1200) / (1 - (1 + rate_x / 1200) ** (0 - 12 * years))"
    }
   },
   {
    "id": "c_curve",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Euros per month",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "rate_x",
     "primary": [
      "pay"
     ],
     "type": "line",
     "names": [
      {
       "column": "pay",
       "name": "Euros per month"
      }
     ],
     "colours": [
      {
       "name": "pay",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Your loan: euros per month, by the interest rate in %"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your loan",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "monthly",
     "expr": "1000 * loan * (rate / 1200) / (1 - (1 + rate / 1200) ** (0 - 12 * years))"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your loan",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "interest",
     "expr": "monthly * 12 * years - 1000 * loan"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your loan",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "first",
     "expr": "1000 * loan * rate / 1200"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your loan",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "worth",
     "expr": "monthly / (1 + inflation / 100) ** years"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your loan",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "share",
     "expr": "first / monthly"
    }
   },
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
    "id": "c_places",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Three places",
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
     "names": [
      {
       "column": "Germany",
       "name": "Germany"
      },
      {
       "column": "Netherlands",
       "name": "Netherlands"
      },
      {
       "column": "euro_area",
       "name": "Euro area"
      }
     ],
     "colours": [
      {
       "name": "Germany",
       "colour": "orange"
      },
      {
       "name": "Netherlands",
       "colour": "teal"
      },
      {
       "name": "euro_area",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Interest on a new mortgage, %"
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
    "id": "c_after",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Points",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "real_rate"
     ],
     "type": "line",
     "names": [
      {
       "column": "real_rate",
       "name": "Points"
      }
     ],
     "colours": [
      {
       "name": "real_rate",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Mortgage rate minus inflation, points"
    }
   },
   {
    "id": "c_month",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Euros per month",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "monthly_payment"
     ],
     "type": "line",
     "names": [
      {
       "column": "monthly_payment",
       "name": "Euros per month"
      }
     ],
     "colours": [
      {
       "name": "monthly_payment",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Loan of 300,000 euros over 30 years: euros per month"
    }
   },
   {
    "id": "c_three",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Three percentages",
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
     "names": [
      {
       "column": "ecb_rate",
       "name": "Rate of the ECB"
      },
      {
       "column": "mortgage_rate",
       "name": "Mortgage rate"
      },
      {
       "column": "inflation",
       "name": "Inflation"
      }
     ],
     "colours": [
      {
       "name": "ecb_rate",
       "colour": "purple"
      },
      {
       "name": "mortgage_rate",
       "colour": "blue"
      },
      {
       "name": "inflation",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Rate of the ECB, mortgage rate and inflation, %"
    }
   },
   {
    "id": "now_r",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last month",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "dear",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "November 2023",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "where": [
      {
       "column": "period",
       "op": "==",
       "value": "2023-11"
      }
     ]
    }
   },
   {
    "id": "cheap",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The cheapest month",
    "inputs": {
     "data": "timed.data"
    },
    "params": {
     "order_by": "mortgage_rate",
     "n": 1,
     "largest": false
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "loan",
    "label": "You borrow",
    "cell": {
     "data": "choices",
     "row": {
      "name": "loan"
     },
     "column": "value"
    },
    "min": 50,
    "max": 800,
    "step": 10,
    "unit": "thousand euros",
    "note": "Start value 300."
   },
   {
    "id": "rate",
    "label": "Interest rate",
    "cell": {
     "data": "choices",
     "row": {
      "name": "rate"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 8,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 3.7."
   },
   {
    "id": "years",
    "label": "Years to pay it back",
    "cell": {
     "data": "choices",
     "row": {
      "name": "years"
     },
     "column": "value"
    },
    "min": 5,
    "max": 40,
    "step": 1,
    "unit": "years",
    "note": "Start value 30."
   },
   {
    "id": "inflation",
    "label": "Inflation",
    "cell": {
     "data": "choices",
     "row": {
      "name": "inflation"
     },
     "column": "value"
    },
    "min": 0,
    "max": 8,
    "step": 0.5,
    "unit": "%",
    "note": "Start value 2: what the ECB aims at."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# What does the central bank have to do with your house?\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn Frankfurt a few people decide on one percentage. Some months later a family somewhere in Europe pays hundreds of euros more a month for the same house. For a loan of 300,000 euros it was {{cheap.monthly_payment | decimals 0 | thousands}} euros a month at the lowest point. In November 2023 it was {{dear.monthly_payment | decimals 0 | thousands}}.\n\n**What you learn here:** how the interest rate of the central bank reaches your home, what a loan really costs, and why inflation helps people with debts."
   },
   {
    "type": "chart",
    "step": "c_three"
   },
   {
    "type": "text",
    "text": "The purple line is what the bank in Frankfurt decides. The blue one is what families pay. In 2022 the orange line shot up, and the purple one followed."
   },
   {
    "type": "chart",
    "step": "c_month"
   },
   {
    "type": "text",
    "text": "The same loan, a different month."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n**From Frankfurt to your front door.** Banks can park money at the European Central Bank and receive the *deposit rate*. If that goes up, money becomes more expensive for everyone, also for mortgages. The aim is to slow down spending, so that inflation falls to 2%.\n\n**Your payment.** You pay the same amount every month. At first that is mostly interest, at the end mostly paying off:\n\n**payment = loan × r ÷ (1 − (1 + r)⁻ⁿ)**\n\nHere r is the interest per month and n the number of months.\n\n**Inflation.** Your payment stays the same, while wages and prices rise. In thirty years the same euros are worth much less."
   },
   {
    "type": "text",
    "text": "## Take out a loan\n\nPredict first, then move the sliders.\n\n1. The interest rate doubles from 2% to 4%. Does the payment double too?\n2. Pay the loan back in 15 years instead of 30. What does that do to the payment per month, and what to the total interest?\n3. Inflation is 5% for thirty years. What is your last payment worth in the money of today? Who wins and who loses?"
   },
   {
    "type": "sliders",
    "text": "**You pay per month:** {{own.monthly | decimals 0 | thousands}} euros, with your choices **{{own.monthly | choices | decimals 0 | thousands}} euros**\n\n**In total you pay interest:** {{own.interest | decimals 0 | thousands}} euros, with your choices **{{own.interest | choices | decimals 0 | thousands}} euros**\n\n**Share of interest in the first month:** {{own.share | percent | decimals 0 | thousands}}, with your choices **{{own.share | choices | percent | decimals 0 | thousands}}**\n\n**The last payment, in the money of today:** {{own.worth | decimals 0 | thousands}} euros, with your choices **{{own.worth | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nAt 3.7% over 30 years you pay almost 200,000 euros of interest on a loan of 300,000. A shorter loan costs more per month and much less in total. And with inflation the burden melts away by itself, at the expense of those who saved."
   },
   {
    "type": "chart",
    "step": "c_after"
   },
   {
    "type": "text",
    "text": "Below zero the interest was lower than inflation. In the summer of 2022 borrowing was, seen that way, more than free."
   },
   {
    "type": "chart",
    "step": "c_places"
   },
   {
    "type": "text",
    "text": "One central bank, yet different rates. In one country people fix the rate for a long time, in another for a short time."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** you borrow 120,000 euros at 3% a year. How much interest do you pay in the first month? *(300 euros.)*\n2. **By hand:** a payment of 1,000 euros for 30 years. How much is that together? *(360,000 euros.)*\n3. **Ask:** what interest rate did your parents or grandparents pay on their first house? In the 1980s it was sometimes more than 10%."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nFees, taxes and the period for which the rate is fixed are left out. The mortgage rate shown is an average over all new loans."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- European Central Bank, deposit rate (FM), mortgage rates (MIR) and inflation (consumer prices), monthly. ECB reuse with attribution.\n\n**The theory**\n\n- European Central Bank, [What do changes in interest rates mean?](https://www.ecb.europa.eu/ecb-and-you/explainers/html/interest-rates-changes.en.html)\n- European Central Bank, [What does a higher rate mean for you?](https://www.ecb.europa.eu/ecb-and-you/explainers/tell-me-more/html/interest_rates.en.html)\n\n**Going further**\n\n- European Central Bank, [What are interest rates?](https://data.ecb.europa.eu/methodology/what-are-interest-rates) About the figures themselves.\n- The example 'How many years do you work for a house?': prices next to incomes."
   }
  ],
  "questions": [
   {
    "question": "Why does the ECB raise the rate when prices rise?",
    "answer": "Expensive money slows things down. People and firms borrow and spend less, and then it is harder for shops to raise prices. It takes about a year or two before you notice."
   },
   {
    "question": "Do people with an old mortgage notice anything?",
    "answer": "Only when their fixed period ends. Somebody who fixed the rate for twenty years in 2021 can sit back. In countries where the rate moves along, everybody feels it at once."
   },
   {
    "question": "Can interest be negative?",
    "answer": "Yes. From 2014 to 2022 banks had to pay to park their money at the ECB. The average mortgage in the euro area stayed above zero."
   }
  ],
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
