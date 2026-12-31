{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cbs-home-in-incomes",
 "title": "CBS: how many years of income does a home cost?",
 "version": 1,
 "field": "institutes",
 "description": "One question, answered with CBS figures: the average selling price of an existing home against the median disposable income of a household. Per municipality on the map, per province over time, and the dearest and cheapest places to buy measured in years of income. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "ratio.data"
 },
 "data": {
  "income": {
   "title": "Median disposable household income by region, CBS (86161NED)",
   "cbs": {
    "table": "86161NED",
    "filter": {
     "KenmerkenVanHuishoudens": [
      "1050010"
     ],
     "Populatie": [
      "3000870"
     ]
    },
    "measures": [
     "M000933"
    ]
   },
   "source": "https://datasets.cbs.nl/odata/v1/CBS/86161NED/Observations?$filter=KenmerkenVanHuishoudens%20eq%20'1050010'%20and%20Populatie%20eq%20'3000870'%20and%20Measure%20eq%20'M000933'#cbs-odata",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CBS",
   "description": "Median disposable income of private households without students per year, in thousands of euro, for the country, provinces, COROP areas and municipalities (boundaries of 2025).",
   "definition": {
    "measure": "Median disposable household income",
    "unit": "1,000 euro per year",
    "method": "Register data (Integraal inkomens- en vermogensonderzoek)",
    "frequency": "annual",
    "coverage": "the Netherlands, private households without students"
   }
  },
  "price": {
   "title": "Average selling price of existing homes by region, CBS (83625NED)",
   "cbs": {
    "table": "83625NED",
    "filter": {
     "Perioden": [
      "2011JJ00",
      "2012JJ00",
      "2013JJ00",
      "2014JJ00",
      "2015JJ00",
      "2016JJ00",
      "2017JJ00",
      "2018JJ00",
      "2019JJ00",
      "2020JJ00",
      "2021JJ00",
      "2022JJ00",
      "2023JJ00",
      "2024JJ00"
     ]
    }
   },
   "source": "https://datasets.cbs.nl/odata/v1/CBS/83625NED/Observations?$filter=(Perioden%20eq%20'2011JJ00'%20or%20Perioden%20eq%20'2012JJ00'%20or%20Perioden%20eq%20'2013JJ00'%20or%20Perioden%20eq%20'2014JJ00'%20or%20Perioden%20eq%20'2015JJ00'%20or%20Perioden%20eq%20'2016JJ00'%20or%20Perioden%20eq%20'2017JJ00'%20or%20Perioden%20eq%20'2018JJ00'%20or%20Perioden%20eq%20'2019JJ00'%20or%20Perioden%20eq%20'2020JJ00'%20or%20Perioden%20eq%20'2021JJ00'%20or%20Perioden%20eq%20'2022JJ00'%20or%20Perioden%20eq%20'2023JJ00'%20or%20Perioden%20eq%20'2024JJ00')#cbs-odata",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CBS",
   "description": "Average selling price in euro of existing homes bought by private persons, for the country, provinces and municipalities.",
   "definition": {
    "measure": "Average selling price of existing owner-occupied homes",
    "unit": "euro",
    "method": "Land Registry (Kadaster), all sales",
    "frequency": "annual",
    "coverage": "the Netherlands"
   }
  },
  "price_index": {
   "title": "Price index of existing homes, CBS (85773NED)",
   "cbs": {
    "table": "85773NED",
    "filter": {
     "Perioden": [
      "2011JJ00",
      "2012JJ00",
      "2013JJ00",
      "2014JJ00",
      "2015JJ00",
      "2016JJ00",
      "2017JJ00",
      "2018JJ00",
      "2019JJ00",
      "2020JJ00",
      "2021JJ00",
      "2022JJ00",
      "2023JJ00",
      "2024JJ00"
     ]
    },
    "measures": [
     "M001505_2"
    ]
   },
   "source": "https://datasets.cbs.nl/odata/v1/CBS/85773NED/Observations?$filter=(Perioden%20eq%20'2011JJ00'%20or%20Perioden%20eq%20'2012JJ00'%20or%20Perioden%20eq%20'2013JJ00'%20or%20Perioden%20eq%20'2014JJ00'%20or%20Perioden%20eq%20'2015JJ00'%20or%20Perioden%20eq%20'2016JJ00'%20or%20Perioden%20eq%20'2017JJ00'%20or%20Perioden%20eq%20'2018JJ00'%20or%20Perioden%20eq%20'2019JJ00'%20or%20Perioden%20eq%20'2020JJ00'%20or%20Perioden%20eq%20'2021JJ00'%20or%20Perioden%20eq%20'2022JJ00'%20or%20Perioden%20eq%20'2023JJ00'%20or%20Perioden%20eq%20'2024JJ00')%20and%20Measure%20eq%20'M001505_2'#cbs-odata",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CBS",
   "description": "Price index of existing homes bought by private persons, for the country, 2020 = 100. It follows the price of the stock of homes and does not move because other kinds of homes are sold.",
   "definition": {
    "measure": "Price index of existing owner-occupied homes",
    "unit": "2020 = 100",
    "method": "Land Registry (Kadaster) sales and assessed values (WOZ) of all homes",
    "frequency": "annual",
    "coverage": "the Netherlands"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Your income and your house.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "income",
      48.7
     ],
     [
      "price",
      451
     ],
     [
      "own",
      50
     ],
     [
      "rate",
      3.7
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
  "id": "cbs-home-in-incomes",
  "title": "CBS: how many years of income does a home cost?",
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
    "id": "curve_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Monthly payment by interest rate",
    "inputs": {
     "data": "rates_k.data"
    },
    "params": {
     "name": "loan",
     "expr": "max(price - own, 0) * 1000"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Monthly payment by interest rate",
    "inputs": {
     "data": "curve_1.data"
    },
    "params": {
     "name": "pay",
     "expr": "loan * (rate_x / 1200) / (1 - (1 + rate_x / 1200) ** (0 - 360))"
    }
   },
   {
    "id": "c_pay",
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
     "title": "What your loan costs per month, by the interest rate in %"
    }
   },
   {
    "id": "own_h_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your house",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "loan",
     "expr": "max(price - own, 0) * 1000"
    }
   },
   {
    "id": "own_h_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your house",
    "inputs": {
     "data": "own_h_1.data"
    },
    "params": {
     "name": "monthly",
     "expr": "loan * (rate / 1200) / (1 - (1 + rate / 1200) ** (0 - 360))"
    }
   },
   {
    "id": "own_h_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your house",
    "inputs": {
     "data": "own_h_2.data"
    },
    "params": {
     "name": "years",
     "expr": "price / income"
    }
   },
   {
    "id": "own_h_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your house",
    "inputs": {
     "data": "own_h_3.data"
    },
    "params": {
     "name": "part",
     "expr": "monthly * 12 / (income * 1000)"
    }
   },
   {
    "id": "own_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your house",
    "inputs": {
     "data": "own_h_4.data"
    },
    "params": {
     "name": "left",
     "expr": "income * 1000 / 12 - monthly"
    }
   },
   {
    "id": "income",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Median household income",
    "params": {
     "data": "income",
     "columns": [
      "RegioS",
      "RegioS_title",
      "Perioden_title",
      "Value"
     ]
    }
   },
   {
    "id": "price",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "House prices",
    "params": {
     "data": "price",
     "columns": [
      "RegioS",
      "Perioden_title",
      "Value"
     ]
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Income and price side by side",
    "inputs": {
     "left": "income.data",
     "right": "price.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "RegioS",
      "Perioden_title"
     ],
     "suffix": "_price"
    }
   },
   {
    "id": "named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "RegioS",
       "rename": "code"
      },
      {
       "column": "RegioS_title",
       "rename": "region"
      },
      {
       "column": "Perioden_title",
       "rename": "year"
      },
      {
       "column": "Value",
       "rename": "income_k"
      },
      {
       "column": "Value_price",
       "rename": "price"
      }
     ]
    }
   },
   {
    "id": "ratio",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Price in years of income",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "name": "years_of_income",
     "expr": "round(price / (income_k * 1000), 2)"
    }
   },
   {
    "id": "level",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Kind of region",
    "inputs": {
     "data": "ratio.data"
    },
    "params": {
     "name": "level",
     "expr": "substr(code, 1, 2)"
    }
   },
   {
    "id": "gm",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Municipalities, 2024",
    "inputs": {
     "data": "level.data"
    },
    "params": {
     "where": [
      {
       "column": "level",
       "op": "==",
       "value": "GM"
      },
      {
       "column": "year",
       "op": "==",
       "value": 2024
      },
      {
       "column": "years_of_income",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "map_m",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Years of income for a house",
    "inputs": {
     "data": "gm.data"
    },
    "params": {
     "region": "code",
     "value": "years_of_income",
     "level": "municipality",
     "year": "2025",
     "classes": "quantiles",
     "n_classes": 7,
     "chart_size": "medium",
     "title": "Years of income for an average house, 2024"
    }
   },
   {
    "id": "urk",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Urk",
    "inputs": {
     "data": "gm.data"
    },
    "params": {
     "where": [
      {
       "column": "code",
       "op": "==",
       "value": "GM0184"
      }
     ]
    }
   },
   {
    "id": "lar",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Laren",
    "inputs": {
     "data": "gm.data"
    },
    "params": {
     "where": [
      {
       "column": "code",
       "op": "==",
       "value": "GM0417"
      }
     ]
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map by municipality",
    "inputs": {
     "data": "gm.data"
    },
    "params": {
     "region": "code",
     "value": "years_of_income",
     "level": "municipality",
     "year": "2025",
     "classes": "quantiles",
     "n_classes": 7,
     "title": "Average home price in years of median household income, 2024"
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Ten dearest",
    "inputs": {
     "data": "gm.data"
    },
    "params": {
     "order_by": "years_of_income",
     "n": 10,
     "largest": true
    }
   },
   {
    "id": "c_high",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Years of income",
    "inputs": {
     "data": "top.data"
    },
    "params": {
     "x": "region",
     "primary": [
      "years_of_income"
     ],
     "type": "bar",
     "names": [
      {
       "column": "years_of_income",
       "name": "Years of income"
      }
     ],
     "colours": [
      {
       "name": "years_of_income",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "The ten most expensive municipalities, in years of income"
    }
   },
   {
    "id": "c_top",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Dearest municipalities",
    "inputs": {
     "data": "top.data"
    },
    "params": {
     "x": "region",
     "primary": [
      "years_of_income"
     ],
     "type": "bar",
     "title": "Dearest: years of income for an average home, 2024"
    }
   },
   {
    "id": "low",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Ten cheapest",
    "inputs": {
     "data": "gm.data"
    },
    "params": {
     "order_by": "years_of_income",
     "n": 10,
     "largest": false
    }
   },
   {
    "id": "c_cheap",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Years of income",
    "inputs": {
     "data": "low.data"
    },
    "params": {
     "x": "region",
     "primary": [
      "years_of_income"
     ],
     "type": "bar",
     "names": [
      {
       "column": "years_of_income",
       "name": "Years of income"
      }
     ],
     "colours": [
      {
       "name": "years_of_income",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "The ten cheapest municipalities, in years of income"
    }
   },
   {
    "id": "c_low",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Cheapest municipalities",
    "inputs": {
     "data": "low.data"
    },
    "params": {
     "x": "region",
     "primary": [
      "years_of_income"
     ],
     "type": "bar",
     "title": "Cheapest: years of income for an average home, 2024"
    }
   },
   {
    "id": "some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The country and five provinces",
    "inputs": {
     "data": "level.data"
    },
    "params": {
     "where": [
      {
       "column": "region",
       "op": "in",
       "value": [
        "Nederland",
        "Groningen (PV)",
        "Utrecht (PV)",
        "Noord-Holland (PV)",
        "Zeeland (PV)",
        "Limburg (PV)"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per region",
    "inputs": {
     "data": "some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "region",
     "values": "years_of_income",
     "fn": "first"
    }
   },
   {
    "id": "c_years",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Years of income",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Noord-Holland (PV)",
      "Utrecht (PV)",
      "Nederland",
      "Groningen (PV)",
      "Zeeland (PV)"
     ],
     "type": "lines",
     "names": [
      {
       "column": "Noord-Holland (PV)",
       "name": "Noord-Holland"
      },
      {
       "column": "Utrecht (PV)",
       "name": "Utrecht"
      },
      {
       "column": "Nederland",
       "name": "Netherlands"
      },
      {
       "column": "Groningen (PV)",
       "name": "Groningen"
      },
      {
       "column": "Zeeland (PV)",
       "name": "Zeeland"
      }
     ],
     "colours": [
      {
       "name": "Noord-Holland (PV)",
       "colour": "orange"
      },
      {
       "name": "Utrecht (PV)",
       "colour": "purple"
      },
      {
       "name": "Nederland",
       "colour": "blue"
      },
      {
       "name": "Groningen (PV)",
       "colour": "green"
      },
      {
       "name": "Zeeland (PV)",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Years of income for an average house"
    }
   },
   {
    "id": "c_time",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 2011",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Nederland",
      "Groningen (PV)",
      "Utrecht (PV)",
      "Noord-Holland (PV)",
      "Zeeland (PV)",
      "Limburg (PV)"
     ],
     "type": "lines",
     "title": "Years of income for an average home, 2011–2024"
    }
   },
   {
    "id": "nl",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The Netherlands",
    "inputs": {
     "data": "level.data"
    },
    "params": {
     "where": [
      {
       "column": "code",
       "op": "==",
       "value": "NL01"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "nl13",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "In 2013",
    "inputs": {
     "data": "nl.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 2013
      }
     ]
    }
   },
   {
    "id": "nl_last",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "nl.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "price_index",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Price index of homes",
    "params": {
     "data": "price_index",
     "columns": [
      "Perioden_title",
      "Value"
     ]
    }
   },
   {
    "id": "index_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names for the index",
    "inputs": {
     "data": "price_index.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "Perioden_title",
       "rename": "year"
      },
      {
       "column": "Value",
       "rename": "index_2020"
      }
     ]
    }
   },
   {
    "id": "nl_index",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Income and price index side by side",
    "inputs": {
     "left": "nl.data",
     "right": "index_named.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "year"
     ]
    }
   },
   {
    "id": "nl_price",
    "module": "harm.reference_period",
    "version": "1.0.0",
    "title": "Price index, 2013 = 100",
    "inputs": {
     "data": "nl_index.data"
    },
    "params": {
     "time": "year",
     "value": "index_2020",
     "mode": "rebase",
     "base_from": 2013,
     "new_column": "house_price_index"
    }
   },
   {
    "id": "nl_both",
    "module": "harm.reference_period",
    "version": "1.0.0",
    "title": "Income, 2013 = 100",
    "inputs": {
     "data": "nl_price.data"
    },
    "params": {
     "time": "year",
     "value": "income_k",
     "mode": "rebase",
     "base_from": 2013,
     "new_column": "household_income"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Prices and income",
    "inputs": {
     "data": "nl_both.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "house_price_index",
      "household_income"
     ],
     "type": "lines",
     "names": [
      {
       "column": "house_price_index",
       "name": "House prices"
      },
      {
       "column": "household_income",
       "name": "Income"
      }
     ],
     "colours": [
      {
       "name": "house_price_index",
       "colour": "orange"
      },
      {
       "name": "household_income",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "House prices and income, 2013 = 100"
    }
   },
   {
    "id": "nl_i",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "nl_both.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "c_index",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Price index against income",
    "inputs": {
     "data": "nl_both.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "house_price_index",
      "household_income"
     ],
     "type": "lines",
     "title": "House price index and household income in the Netherlands, 2013 = 100"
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
       "step": "map",
       "width": 1,
       "caption": "Average home price in years of median household income, 2024"
      },
      {
       "step": "c_time",
       "width": 1,
       "caption": "Years of income for an average home, 2011–2024"
      },
      {
       "step": "c_top",
       "width": 1,
       "caption": "Dearest: years of income for an average home, 2024"
      },
      {
       "step": "c_low",
       "width": 1,
       "caption": "Cheapest: years of income for an average home, 2024"
      },
      {
       "step": "c_index",
       "width": 2,
       "caption": "House price index and household income in the Netherlands, 2013 = 100"
      }
     ],
     "columns": 2,
     "title": "How many years of income does a home cost?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The price of a home says little until you set it against what people earn. The price-to-income ratio does that: the average selling price divided by the median disposable household income of a year. A ratio of 9 means that a home costs nine years of everything the household in the middle has to spend.\n\nThe median matters here. A few very high incomes pull up the mean, and in a wealthy village they do so a lot: with the mean income of 2024, Laren in Noord-Holland comes out as the cheapest municipality of the country; with the median it is the dearest. Student households are left out, because their low incomes would make every university town look dear.\n\nThe ratio is a measure of affordability for buyers, not of what people pay each month: it leaves out the interest rate, which made high prices bearable in the years of low rates. It also mixes two groups, because the households that live in a municipality are not the ones that buy there. In a small, wealthy or touristic municipality a few expensive sales move the average.\n\nThe average selling price does not show how prices develop, because each year other homes are sold; the CBS says so with the table. The last chart therefore uses the price index of the CBS, which follows the price of the same stock of homes.\n\nReferences: CBS, table 83625NED, Bestaande koopwoningen; gemiddelde verkoopprijzen, regio; CBS, table 86161NED, Inkomen van huishoudens; huishoudenskenmerken, regio (indeling 2025); CBS, table 85773NED, Bestaande koopwoningen; verkoopprijzen prijsindex 2020=100\n\nData: Read live from CBS when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-27. All tables: CC BY 4.0, source CBS. Map: CBS boundaries of 2025.",
  "theory": "The price of a home says little until you set it against what people earn. The price-to-income ratio does that: the average selling price divided by the median disposable household income of a year. A ratio of 9 means that a home costs nine years of everything the household in the middle has to spend.\n\nThe median matters here. A few very high incomes pull up the mean, and in a wealthy village they do so a lot: with the mean income of 2024, Laren in Noord-Holland comes out as the cheapest municipality of the country; with the median it is the dearest. Student households are left out, because their low incomes would make every university town look dear.\n\nThe ratio is a measure of affordability for buyers, not of what people pay each month: it leaves out the interest rate, which made high prices bearable in the years of low rates. It also mixes two groups, because the households that live in a municipality are not the ones that buy there. In a small, wealthy or touristic municipality a few expensive sales move the average.\n\nThe average selling price does not show how prices develop, because each year other homes are sold; the CBS says so with the table. The last chart therefore uses the price index of the CBS, which follows the price of the same stock of homes.",
  "references": [
   "CBS, table 83625NED, Bestaande koopwoningen; gemiddelde verkoopprijzen, regio",
   "CBS, table 86161NED, Inkomen van huishoudens; huishoudenskenmerken, regio (indeling 2025)",
   "CBS, table 85773NED, Bestaande koopwoningen; verkoopprijzen prijsindex 2020=100"
  ],
  "exercises": [
   "Read the mean instead of the median income (measure M000220 of the same table) and look at Laren again: what happens, and why?",
   "Change the map's classes to natural breaks: which places stand apart?",
   "In which year was a home cheapest in years of income, and what happened to incomes and prices after it?"
  ],
  "data": "Read live from CBS when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-27. All tables: CC BY 4.0, source CBS. Map: CBS boundaries of 2025."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "income",
    "label": "Your household has to spend per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "income"
     },
     "column": "value"
    },
    "min": 20,
    "max": 150,
    "step": 0.1,
    "unit": "thousand euros",
    "note": "Start value 48.7: the middle in 2024."
   },
   {
    "id": "price",
    "label": "Price of the house",
    "cell": {
     "data": "choices",
     "row": {
      "name": "price"
     },
     "column": "value"
    },
    "min": 150,
    "max": 1200,
    "step": 1,
    "unit": "thousand euros",
    "note": "Start value 451: the average in 2024."
   },
   {
    "id": "own",
    "label": "Your own money",
    "cell": {
     "data": "choices",
     "row": {
      "name": "own"
     },
     "column": "value"
    },
    "min": 0,
    "max": 500,
    "step": 5,
    "unit": "thousand euros",
    "note": "Start value 50."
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
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How many years do you work for a house?\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn Laren a house costs {{lar.years_of_income | decimals 0 | thousands}} years of income, on Urk {{urk.years_of_income | decimals 0 | thousands}}. For the Netherlands as a whole it is {{nl_last.years_of_income | decimals 1 | thousands}} years: all the money that a household in the middle has to spend. Can you still buy a house?\n\n**What you learn here:** why a price alone says little, and what income, savings and interest do to what you can afford."
   },
   {
    "type": "chart",
    "step": "map_m"
   },
   {
    "type": "text",
    "text": "Dark is expensive for the people who live there. The edges of the country are the cheapest."
   },
   {
    "type": "chart",
    "step": "c_years"
   },
   {
    "type": "text",
    "text": "In 2013, after the crisis, a house cost {{nl13.years_of_income | decimals 1 | thousands}} years. After that it went up fast."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "Since 2013 incomes have risen by about half. House prices have doubled: from 100 to {{nl_i.house_price_index | decimals 0 | thousands}}."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n**Years of income = average price ÷ disposable income in the middle**\n\n- **Disposable** is what remains after tax.\n- **In the middle** is the *median*: half of the households have more, half have less. An average would not work here. In Laren a few very rich people pull it up so far that houses there would seem cheap.\n- Student households are left out.\n\nThe chart with prices and incomes uses the **price index**. It follows the same houses. The average price would mix that with *which* houses happen to be sold.\n\nYour own calculation below is a loan over 30 years with a fixed amount per month:\n\n**payment = loan × r ÷ (1 − (1 + r)⁻³⁶⁰)**, where r is the interest per month."
   },
   {
    "type": "text",
    "text": "## Buy a house\n\nPredict first, then move the sliders.\n\n1. A rule of thumb says: do not spend more than a third of your income on the loan. Can the household in the middle buy the average house?\n2. The interest rate falls to 1.5%, almost as low as in 2021. How much more expensive may the house be for the same monthly payment?\n3. You have 30 thousand a year to spend and no savings. Which house can you afford? Where in the country do you find it?"
   },
   {
    "type": "sliders",
    "text": "**The house costs:** {{own_h.years | decimals 1 | thousands}} years of income, with your choices **{{own_h.years | choices | decimals 1 | thousands}} years of income**\n\n**Your loan costs:** {{own_h.monthly | decimals 0 | thousands}} euros a month, with your choices **{{own_h.monthly | choices | decimals 0 | thousands}} euros a month**\n\n**Share of your income:** {{own_h.part | percent | decimals 0 | thousands}}, with your choices **{{own_h.part | choices | percent | decimals 0 | thousands}}**\n\n**Left over for everything else:** {{own_h.left | decimals 0 | thousands}} euros a month, with your choices **{{own_h.left | choices | decimals 0 | thousands}} euros a month**"
   },
   {
    "type": "chart",
    "step": "c_pay"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWhen interest is low you can borrow more, and so can everybody else who bids. That drove prices up. The number of years of income does not show this. That is why you need both: the years, and the monthly payment."
   },
   {
    "type": "chart",
    "step": "c_high"
   },
   {
    "type": "chart",
    "step": "c_cheap"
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
    "text": "## Work it out yourself\n\n1. **By hand:** a house of 360 thousand and an income of 40 thousand. How many years? *(9.)*\n2. **By hand:** prices rose by 107% and incomes by 51%. How much more expensive has a house become, in years of income? *(2.07 ÷ 1.51 = 1.37: 37%.)*\n3. **Look it up:** what does a house in your street cost? How many years of the average income is that?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nCosts of buying, maintenance and tax are left out, and so is the tax advantage on mortgage interest. In a small village a few expensive sales can change the average a lot."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Statistics Netherlands (CBS), tables 83625NED (prices), 86161NED (income) and 85773NED (price index), CC BY 4.0.\n\n**The theory**\n\n- OECD, [Housing prices](https://www.oecd.org/en/data/indicators/housing-prices.html). The same ratio for other countries.\n- De Nederlandsche Bank, [Analysis of borrowing capacity and house prices](https://www.dnb.nl/media/vcooj1t5/analyse-financieringsruimte-en-huizenprijzen.pdf). In Dutch.\n\n**Going further**\n\n- The example 'What does the central bank have to do with your house?': where the interest rate comes from."
   }
  ],
  "questions": [
   {
    "question": "Do the people who live in Laren buy those houses?",
    "answer": "Not always. The figure compares the price with the income of the people who live there now. Buyers may come from elsewhere."
   },
   {
    "question": "Why did prices fall in 2023?",
    "answer": "The interest rate rose from under 2% to about 4% in a year and a half. People could borrow less. A year later prices rose again, because incomes grew and there were too few houses."
   },
   {
    "question": "Is renting cheaper?",
    "answer": "You cannot see that here. With buying, part of the payment goes back into your own pocket: you pay off the loan. With renting you have no risk if prices fall."
   }
  ],
  "tour": {
   "title": "CBS: how many years of income does a home cost?: a short tour",
   "steps": [
    {
     "title": "CBS: how many years of income does a home cost?",
     "text": "One question, answered with CBS figures: the average selling price of an existing home against the median disposable income of a household. Per municipality on the map, per province over time, and the dearest and cheapest places to buy measured in years of income.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The price of a home says little until you set it against what people earn. The price-to-income ratio does that: the average selling price divided by the median disposable household income of a year. A ratio of 9 means that a home costs nine years of everything the household in the middle has to spend.",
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
      "id": "ratio"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Read the mean instead of the median income (measure M000220 of the same table) and look at Laren again: what happens, and why?\n2. Change the map's classes to natural breaks: which places stand apart?\n3. In which year was a home cheapest in years of income, and what happened to incomes and prices after it?"
    }
   ]
  }
 }
}
