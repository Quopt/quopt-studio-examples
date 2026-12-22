{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "oecd-second-shift",
 "title": "OECD: who does the second shift?",
 "version": 1,
 "field": "institutes",
 "description": "Two OECD tables: how women and men spend their day, and the gap between their wages. Everywhere women do more unpaid work at home than men: less than an hour a day more in Finland and Sweden, four hours in Türkiye and five in India. Does a larger second shift go with a larger pay gap?",
 "assistant": {
  "main_result": "rest.data"
 },
 "data": {
  "time": {
   "title": "Paid work, unpaid work and leisure by sex, OECD (time use)",
   "sdmx": {
    "provider": "OECD",
    "flow": "OECD.WISE.INE,DSD_TIME_USE@DF_TIME_USE,1.0",
    "key": ".PAW+UPW+LEI.F+M"
   },
   "source": "https://sdmx.oecd.org/public/rest/data/OECD.WISE.INE,DSD_TIME_USE@DF_TIME_USE,1.0/.PAW+UPW+LEI.F+M#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: OECD",
   "description": "Average minutes per day spent on paid work or study, unpaid work and leisure, women and men aged 15 to 64, latest survey of each country.",
   "definition": {
    "measure": "Time spent on paid work or study, unpaid work, leisure",
    "unit": "minutes per day",
    "age": "15-64",
    "sex": "women, men",
    "method": "National time-use surveys (diaries)",
    "frequency": "latest survey, the year differs per country",
    "coverage": "OECD countries and some partners"
   }
  },
  "pay": {
   "title": "Gender wage gap at the median, OECD",
   "sdmx": {
    "provider": "OECD",
    "flow": "OECD.ELS.SAE,DSD_EARNINGS@GENDER_WAGE_GAP,1.1",
    "key": ".GWP.PT_WG_SAL_M_D._Z._Z.MEDIAN._T",
    "start": "2000"
   },
   "source": "https://sdmx.oecd.org/public/rest/data/OECD.ELS.SAE,DSD_EARNINGS@GENDER_WAGE_GAP,1.1/.GWP.PT_WG_SAL_M_D._Z._Z.MEDIAN._T?startPeriod=2000#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: OECD",
   "description": "Difference between the median wages of men and women who work full time, as a percentage of the median wage of men.",
   "definition": {
    "measure": "Gender wage gap at the median",
    "unit": "% of the median wage of men",
    "population": "full-time employees",
    "method": "National earnings statistics and surveys",
    "frequency": "annual",
    "coverage": "OECD countries and some partners"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "oecd-second-shift",
  "title": "OECD: who does the second shift?",
  "steps": [
   {
    "id": "time",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Minutes per day",
    "params": {
     "data": "time",
     "columns": [
      "REF_AREA",
      "MEASURE",
      "SEX",
      "OBS_VALUE"
     ]
    }
   },
   {
    "id": "what",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Who does what",
    "inputs": {
     "data": "time.data"
    },
    "params": {
     "name": "what",
     "expr": "concat(if_else(SEX == \"F\", \"women\", \"men\"), if_else(MEASURE == \"PAW\", \"_paid\", if_else(MEASURE == \"UPW\", \"_unpaid\", \"_leisure\")))"
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A row per country",
    "inputs": {
     "data": "what.data"
    },
    "params": {
     "rows": [
      "REF_AREA"
     ],
     "key": "what",
     "values": "OBS_VALUE",
     "fn": "first"
    }
   },
   {
    "id": "area",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "REF_AREA",
       "rename": "ref_area"
      },
      {
       "column": "women_paid",
       "rename": ""
      },
      {
       "column": "women_unpaid",
       "rename": ""
      },
      {
       "column": "men_paid",
       "rename": ""
      },
      {
       "column": "men_unpaid",
       "rename": ""
      },
      {
       "column": "women_leisure",
       "rename": ""
      },
      {
       "column": "men_leisure",
       "rename": ""
      }
     ]
    }
   },
   {
    "id": "named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Country names",
    "inputs": {
     "data": "area.data"
    },
    "params": {
     "column": "ref_area",
     "into": "country",
     "mapping": [
      {
       "from": "AUS",
       "to": "Australia"
      },
      {
       "from": "AUT",
       "to": "Austria"
      },
      {
       "from": "BEL",
       "to": "Belgium"
      },
      {
       "from": "BGR",
       "to": "Bulgaria"
      },
      {
       "from": "CAN",
       "to": "Canada"
      },
      {
       "from": "CHE",
       "to": "Switzerland"
      },
      {
       "from": "CHL",
       "to": "Chile"
      },
      {
       "from": "CHN",
       "to": "China"
      },
      {
       "from": "COL",
       "to": "Colombia"
      },
      {
       "from": "CRI",
       "to": "Costa Rica"
      },
      {
       "from": "CZE",
       "to": "Czechia"
      },
      {
       "from": "DEU",
       "to": "Germany"
      },
      {
       "from": "DNK",
       "to": "Denmark"
      },
      {
       "from": "ESP",
       "to": "Spain"
      },
      {
       "from": "EST",
       "to": "Estonia"
      },
      {
       "from": "FIN",
       "to": "Finland"
      },
      {
       "from": "FRA",
       "to": "France"
      },
      {
       "from": "GBR",
       "to": "United Kingdom"
      },
      {
       "from": "GRC",
       "to": "Greece"
      },
      {
       "from": "HRV",
       "to": "Croatia"
      },
      {
       "from": "HUN",
       "to": "Hungary"
      },
      {
       "from": "IND",
       "to": "India"
      },
      {
       "from": "IRL",
       "to": "Ireland"
      },
      {
       "from": "ISL",
       "to": "Iceland"
      },
      {
       "from": "ISR",
       "to": "Israel"
      },
      {
       "from": "ITA",
       "to": "Italy"
      },
      {
       "from": "JPN",
       "to": "Japan"
      },
      {
       "from": "KOR",
       "to": "South Korea"
      },
      {
       "from": "LTU",
       "to": "Lithuania"
      },
      {
       "from": "LUX",
       "to": "Luxembourg"
      },
      {
       "from": "LVA",
       "to": "Latvia"
      },
      {
       "from": "MEX",
       "to": "Mexico"
      },
      {
       "from": "NLD",
       "to": "Netherlands"
      },
      {
       "from": "NOR",
       "to": "Norway"
      },
      {
       "from": "NZL",
       "to": "New Zealand"
      },
      {
       "from": "POL",
       "to": "Poland"
      },
      {
       "from": "PRT",
       "to": "Portugal"
      },
      {
       "from": "ROU",
       "to": "Romania"
      },
      {
       "from": "SVK",
       "to": "Slovakia"
      },
      {
       "from": "SVN",
       "to": "Slovenia"
      },
      {
       "from": "SWE",
       "to": "Sweden"
      },
      {
       "from": "TUR",
       "to": "Türkiye"
      },
      {
       "from": "USA",
       "to": "United States"
      },
      {
       "from": "ZAF",
       "to": "South Africa"
      }
     ]
    }
   },
   {
    "id": "gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women's extra unpaid work",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "name": "extra_unpaid",
     "expr": "round(women_unpaid - men_unpaid, 0)"
    }
   },
   {
    "id": "rest",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Men's extra leisure",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "name": "extra_leisure_men",
     "expr": "round(men_leisure - women_leisure, 0)"
    }
   },
   {
    "id": "most",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Largest gaps in unpaid work",
    "inputs": {
     "data": "rest.data"
    },
    "params": {
     "order_by": "extra_unpaid",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_most",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The largest second shift",
    "inputs": {
     "data": "most.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "extra_unpaid"
     ],
     "type": "bar",
     "title": "Minutes of unpaid work per day that women do more than men: the twelve largest gaps"
    }
   },
   {
    "id": "least",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Smallest gaps in unpaid work",
    "inputs": {
     "data": "rest.data"
    },
    "params": {
     "order_by": "extra_unpaid",
     "n": 12,
     "largest": false
    }
   },
   {
    "id": "c_least",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The smallest second shift",
    "inputs": {
     "data": "least.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "extra_unpaid"
     ],
     "type": "bar",
     "title": "Minutes of unpaid work per day that women do more than men: the twelve smallest gaps"
    }
   },
   {
    "id": "rest_top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Men's leisure lead",
    "inputs": {
     "data": "rest.data"
    },
    "params": {
     "order_by": "extra_leisure_men",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_leisure",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Free time",
    "inputs": {
     "data": "rest_top.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "extra_leisure_men"
     ],
     "type": "bar",
     "title": "Minutes of leisure per day that men have more than women: the twelve largest gaps"
    }
   },
   {
    "id": "pay",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Gender wage gap",
    "params": {
     "data": "pay",
     "value": "wage_gap"
    }
   },
   {
    "id": "pay_named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Country names",
    "inputs": {
     "data": "pay.data"
    },
    "params": {
     "column": "ref_area",
     "into": "country",
     "mapping": [
      {
       "from": "AUS",
       "to": "Australia"
      },
      {
       "from": "AUT",
       "to": "Austria"
      },
      {
       "from": "BEL",
       "to": "Belgium"
      },
      {
       "from": "BGR",
       "to": "Bulgaria"
      },
      {
       "from": "CAN",
       "to": "Canada"
      },
      {
       "from": "CHE",
       "to": "Switzerland"
      },
      {
       "from": "CHL",
       "to": "Chile"
      },
      {
       "from": "CHN",
       "to": "China"
      },
      {
       "from": "COL",
       "to": "Colombia"
      },
      {
       "from": "CRI",
       "to": "Costa Rica"
      },
      {
       "from": "CZE",
       "to": "Czechia"
      },
      {
       "from": "DEU",
       "to": "Germany"
      },
      {
       "from": "DNK",
       "to": "Denmark"
      },
      {
       "from": "ESP",
       "to": "Spain"
      },
      {
       "from": "EST",
       "to": "Estonia"
      },
      {
       "from": "FIN",
       "to": "Finland"
      },
      {
       "from": "FRA",
       "to": "France"
      },
      {
       "from": "GBR",
       "to": "United Kingdom"
      },
      {
       "from": "GRC",
       "to": "Greece"
      },
      {
       "from": "HRV",
       "to": "Croatia"
      },
      {
       "from": "HUN",
       "to": "Hungary"
      },
      {
       "from": "IND",
       "to": "India"
      },
      {
       "from": "IRL",
       "to": "Ireland"
      },
      {
       "from": "ISL",
       "to": "Iceland"
      },
      {
       "from": "ISR",
       "to": "Israel"
      },
      {
       "from": "ITA",
       "to": "Italy"
      },
      {
       "from": "JPN",
       "to": "Japan"
      },
      {
       "from": "KOR",
       "to": "South Korea"
      },
      {
       "from": "LTU",
       "to": "Lithuania"
      },
      {
       "from": "LUX",
       "to": "Luxembourg"
      },
      {
       "from": "LVA",
       "to": "Latvia"
      },
      {
       "from": "MEX",
       "to": "Mexico"
      },
      {
       "from": "NLD",
       "to": "Netherlands"
      },
      {
       "from": "NOR",
       "to": "Norway"
      },
      {
       "from": "NZL",
       "to": "New Zealand"
      },
      {
       "from": "POL",
       "to": "Poland"
      },
      {
       "from": "PRT",
       "to": "Portugal"
      },
      {
       "from": "ROU",
       "to": "Romania"
      },
      {
       "from": "SVK",
       "to": "Slovakia"
      },
      {
       "from": "SVN",
       "to": "Slovenia"
      },
      {
       "from": "SWE",
       "to": "Sweden"
      },
      {
       "from": "TUR",
       "to": "Türkiye"
      },
      {
       "from": "USA",
       "to": "United States"
      },
      {
       "from": "ZAF",
       "to": "South Africa"
      }
     ]
    }
   },
   {
    "id": "pay_some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Six countries",
    "inputs": {
     "data": "pay_named.data"
    },
    "params": {
     "where": [
      {
       "column": "country",
       "op": "in",
       "value": [
        "South Korea",
        "Japan",
        "United States",
        "United Kingdom",
        "Germany",
        "Sweden"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "pay_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "pay_some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "wage_gap",
     "fn": "first"
    }
   },
   {
    "id": "c_pay",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wage gap since 2000",
    "inputs": {
     "data": "pay_wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "South Korea",
      "Japan",
      "United States",
      "United Kingdom",
      "Germany",
      "Sweden"
     ],
     "type": "lines",
     "title": "Gender wage gap at the median, % of the wage of men, full-time workers"
    }
   },
   {
    "id": "pay_known",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Years with a figure",
    "inputs": {
     "data": "pay.data"
    },
    "params": {
     "where": [
      {
       "column": "wage_gap",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "pay_last",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Latest year per country",
    "inputs": {
     "data": "pay_known.data"
    },
    "params": {
     "order_by": "year",
     "n": 1,
     "group_by": [
      "ref_area"
     ],
     "largest": true
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Unpaid work and wages",
    "inputs": {
     "left": "rest.data",
     "right": "pay_last.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area"
     ],
     "suffix": "_pay"
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Unpaid work and wages",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "extra_unpaid",
     "primary": [
      "wage_gap"
     ],
     "type": "scatter",
     "title": "Women's extra unpaid work (minutes per day, across) and the gender wage gap (%, up)"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How strong is the relation?",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "dependent": "wage_gap",
     "predictors": [
      "extra_unpaid"
     ]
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
       "step": "c_most",
       "width": 1,
       "caption": "Minutes of unpaid work per day that women do more than men: the twelve largest gaps"
      },
      {
       "step": "c_least",
       "width": 1,
       "caption": "Minutes of unpaid work per day that women do more than men: the twelve smallest gaps"
      },
      {
       "step": "c_leisure",
       "width": 1,
       "caption": "Minutes of leisure per day that men have more than women: the twelve largest gaps"
      },
      {
       "step": "c_scatter",
       "width": 1,
       "caption": "Women's extra unpaid work (minutes per day, across) and the gender wage gap (%, up)"
      },
      {
       "step": "c_pay",
       "width": 2,
       "caption": "Gender wage gap at the median, % of the wage of men, full-time workers"
      }
     ],
     "columns": 2,
     "title": "Who does the second shift?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Arlie Hochschild called it the second shift: after the paid working day there is cooking, cleaning and care, and most of it is done by women. Time-use surveys measure it: people keep a diary of a whole day, in blocks of ten minutes or so.\n\nThe gap in unpaid work is women's minutes minus men's. The gender wage gap is the difference between the median wages of men and women who work full time, as a percentage of the median wage of men. The regression sets one against the other across countries. The relation is weak: the gap in unpaid work explains only about a tenth of the differences in the wage gap.\n\nRead it with care. The wage gap covers full-time workers only, so it misses the most visible effect of unpaid work: working part time, or not at all. The diaries come from different years, for some countries long ago, so the comparison is a rough one. And a relation between countries does not tell what happens in a household.\n\nReferences: OECD, Time use database, dataflow DSD_TIME_USE@DF_TIME_USE; OECD, Gender wage gap, dataflow DSD_EARNINGS@GENDER_WAGE_GAP; Hochschild, A. R., & Machung, A. (1989). The second shift: Working parents and the revolution at home. Viking\n\nData: Read live from the OECD when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source OECD. The OECD allows 60 downloads an hour; this example uses two.",
  "theory": "Arlie Hochschild called it the second shift: after the paid working day there is cooking, cleaning and care, and most of it is done by women. Time-use surveys measure it: people keep a diary of a whole day, in blocks of ten minutes or so.\n\nThe gap in unpaid work is women's minutes minus men's. The gender wage gap is the difference between the median wages of men and women who work full time, as a percentage of the median wage of men. The regression sets one against the other across countries. The relation is weak: the gap in unpaid work explains only about a tenth of the differences in the wage gap.\n\nRead it with care. The wage gap covers full-time workers only, so it misses the most visible effect of unpaid work: working part time, or not at all. The diaries come from different years, for some countries long ago, so the comparison is a rough one. And a relation between countries does not tell what happens in a household.",
  "references": [
   "OECD, Time use database, dataflow DSD_TIME_USE@DF_TIME_USE",
   "OECD, Gender wage gap, dataflow DSD_EARNINGS@GENDER_WAGE_GAP",
   "Hochschild, A. R., & Machung, A. (1989). The second shift: Working parents and the revolution at home. Viking"
  ],
  "exercises": [
   "Add women's paid and unpaid minutes, and men's: who has the longer working day in your country?",
   "Which countries have a small gap in unpaid work and still a large wage gap?",
   "Why does a wage gap of full-time workers say little about a country where most women work part time?"
  ],
  "data": "Read live from the OECD when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source OECD. The OECD allows 60 downloads an hour; this example uses two."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "OECD: who does the second shift?: a short tour",
   "steps": [
    {
     "title": "OECD: who does the second shift?",
     "text": "Two OECD tables: how women and men spend their day, and the gap between their wages. Everywhere women do more unpaid work at home than men: less than an hour a day more in Finland and Sweden, four hours in Türkiye and five in India. Does a larger second shift go with a larger pay gap?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Arlie Hochschild called it the second shift: after the paid working day there is cooking, cleaning and care, and most of it is done by women. Time-use surveys measure it: people keep a diary of a whole day, in blocks of ten minutes or so.",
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
      "id": "relation"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Add women's paid and unpaid minutes, and men's: who has the longer working day in your country?\n2. Which countries have a small gap in unpaid work and still a large wage gap?\n3. Why does a wage gap of full-time workers say little about a country where most women work part time?"
    }
   ]
  }
 }
}
