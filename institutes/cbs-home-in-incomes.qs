{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cbs-home-in-incomes",
 "title": "CBS: how many years of income does a home cost?",
 "version": 1,
 "field": "institutes",
 "description": "One question, answered with CBS figures: the average selling price of an existing home against the median disposable income of a household. Per municipality on the map, per province over time, and the dearest and cheapest places to buy measured in years of income.",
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
