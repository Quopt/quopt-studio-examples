{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "oecd-second-shift",
 "title": "OECD: who does the second shift?",
 "version": 1,
 "field": "institutes",
 "description": "Two OECD tables: how women and men spend their day, and the gap between their wages. Everywhere women do more unpaid work at home than men: less than an hour a day more in Finland and Sweden, four hours in Türkiye and five in India. Does a larger second shift go with a larger pay gap? This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "rest.data"
 },
 "data": {
  "time": {
   "title": "Paid work, unpaid work and leisure by sex, OECD (time use)",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "The day of a woman and a man, in minutes.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "her_paid",
      225
     ],
     [
      "her_home",
      260
     ],
     [
      "his_paid",
      320
     ],
     [
      "his_home",
      133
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
  "id": "oecd-second-shift",
  "title": "OECD: who does the second shift?",
  "steps": [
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
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "her_day",
     "expr": "(her_paid + her_home) / 60"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "his_day",
     "expr": "(his_paid + his_home) / 60"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "her_free",
     "expr": "(1440 - 685 - her_paid - her_home) / 60"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "his_free",
     "expr": "(1440 - 685 - his_paid - his_home) / 60"
    }
   },
   {
    "id": "own_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "extra",
     "expr": "(her_home - his_home) / 60"
    }
   },
   {
    "id": "own_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "own_5.data"
    },
    "params": {
     "name": "days",
     "expr": "extra * 365 / 8"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your couple",
    "inputs": {
     "data": "own_6.data"
    },
    "params": {
     "name": "share",
     "expr": "her_home / max(her_home + his_home, 1)"
    }
   },
   {
    "id": "own_u",
    "module": "data.unpivot",
    "version": "1.0.0",
    "title": "A row per part of the day",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "keep": [],
     "columns": [
      "her_paid",
      "her_home",
      "his_paid",
      "his_home"
     ],
     "key_name": "part",
     "value_name": "minutes"
    }
   },
   {
    "id": "own_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "In plain words",
    "inputs": {
     "data": "own_u.data"
    },
    "params": {
     "column": "part",
     "mapping": [
      {
       "from": "her_paid",
       "to": "She, paid"
      },
      {
       "from": "her_home",
       "to": "She, home"
      },
      {
       "from": "his_paid",
       "to": "He, paid"
      },
      {
       "from": "his_home",
       "to": "He, home"
      }
     ],
     "into": "what"
    }
   },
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
    "id": "most_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In hours",
    "inputs": {
     "data": "most.data"
    },
    "params": {
     "name": "hours",
     "expr": "extra_unpaid / 60"
    }
   },
   {
    "id": "big",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The largest gap",
    "inputs": {
     "data": "most_h.data"
    },
    "params": {
     "order_by": "extra_unpaid",
     "n": 1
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
    "id": "c_day",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Minutes a day",
    "inputs": {
     "data": "own_n.data"
    },
    "params": {
     "x": "what",
     "primary": [
      "minutes"
     ],
     "type": "column",
     "names": [
      {
       "column": "minutes",
       "name": "Minutes a day"
      }
     ],
     "colours": [
      {
       "name": "minutes",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Your couple: minutes a day"
    }
   },
   {
    "id": "c_large",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Minutes a day",
    "inputs": {
     "data": "most.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "extra_unpaid"
     ],
     "type": "bar",
     "names": [
      {
       "column": "extra_unpaid",
       "name": "Minutes a day"
      }
     ],
     "colours": [
      {
       "name": "extra_unpaid",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Unpaid work: how many minutes a day more women do"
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
    "id": "c_small",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Minutes a day",
    "inputs": {
     "data": "least.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "extra_unpaid"
     ],
     "type": "bar",
     "names": [
      {
       "column": "extra_unpaid",
       "name": "Minutes a day"
      }
     ],
     "colours": [
      {
       "name": "extra_unpaid",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "The countries with the smallest difference, minutes a day"
    }
   },
   {
    "id": "small",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The smallest gap",
    "inputs": {
     "data": "least.data"
    },
    "params": {
     "order_by": "extra_unpaid",
     "n": 1,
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
    "id": "c_rest",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Minutes a day",
    "inputs": {
     "data": "rest_top.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "extra_leisure_men"
     ],
     "type": "bar",
     "names": [
      {
       "column": "extra_leisure_men",
       "name": "Minutes a day"
      }
     ],
     "colours": [
      {
       "name": "extra_leisure_men",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Free time: how many minutes a day more men have"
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
    "id": "c_wage",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wage gap",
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
     "names": [
      {
       "column": "South Korea",
       "name": "South Korea"
      },
      {
       "column": "Japan",
       "name": "Japan"
      },
      {
       "column": "United States",
       "name": "United States"
      },
      {
       "column": "United Kingdom",
       "name": "United Kingdom"
      },
      {
       "column": "Germany",
       "name": "Germany"
      },
      {
       "column": "Sweden",
       "name": "Sweden"
      }
     ],
     "colours": [
      {
       "name": "South Korea",
       "colour": "blue"
      },
      {
       "name": "Japan",
       "colour": "orange"
      },
      {
       "name": "United States",
       "colour": "green"
      },
      {
       "name": "United Kingdom",
       "colour": "purple"
      },
      {
       "name": "Germany",
       "colour": "pink"
      },
      {
       "name": "Sweden",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Wage gap between men and women who work full time, %"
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
    "id": "c_dots",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wage gap, %",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "extra_unpaid",
     "primary": [
      "wage_gap"
     ],
     "type": "scatter",
     "names": [
      {
       "column": "wage_gap",
       "name": "Wage gap, %"
      }
     ],
     "colours": [
      {
       "name": "wage_gap",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Each dot is a country: extra unpaid work of women in minutes, and the wage gap in %"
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
    "id": "r2",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "How much is explained",
    "inputs": {
     "data": "relation.fit"
    },
    "params": {
     "where": [
      {
       "column": "statistic",
       "op": "==",
       "value": "R²"
      }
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "her_paid",
    "label": "She: paid work, per day",
    "cell": {
     "data": "choices",
     "row": {
      "name": "her_paid"
     },
     "column": "value"
    },
    "min": 0,
    "max": 600,
    "step": 5,
    "unit": "minutes",
    "note": "Start value 225: average of the countries, weekends included."
   },
   {
    "id": "her_home",
    "label": "She: unpaid work",
    "cell": {
     "data": "choices",
     "row": {
      "name": "her_home"
     },
     "column": "value"
    },
    "min": 0,
    "max": 600,
    "step": 5,
    "unit": "minutes",
    "note": "Start value 260."
   },
   {
    "id": "his_paid",
    "label": "He: paid work",
    "cell": {
     "data": "choices",
     "row": {
      "name": "his_paid"
     },
     "column": "value"
    },
    "min": 0,
    "max": 600,
    "step": 5,
    "unit": "minutes",
    "note": "Start value 320."
   },
   {
    "id": "his_home",
    "label": "He: unpaid work",
    "cell": {
     "data": "choices",
     "row": {
      "name": "his_home"
     },
     "column": "value"
    },
    "min": 0,
    "max": 600,
    "step": 5,
    "unit": "minutes",
    "note": "Start value 133."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Who does the second shift?\n\n*This example was made with AI. It is for educational purposes only.*\n\nThe working day is over. Now the cooking, the washing and the children. In every country in this table women do more of that than men. In {{big.country | decimals 0 | thousands}} it is {{big.hours | decimals 0 | thousands}} hours a day more, in {{small.country | decimals 0 | thousands}} less than one hour. Who does it in your home?\n\n**What you learn here:** how to measure a day, what 'unpaid work' is, and why two gaps need not have the same cause."
   },
   {
    "type": "chart",
    "step": "c_large"
   },
   {
    "type": "chart",
    "step": "c_small"
   },
   {
    "type": "text",
    "text": "Even in the north of Europe women do about 50 minutes a day more."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nHow do you know what people do all day? You let them keep a **diary**: every ten minutes, what are you doing? Thousands of people did that. This gives the average minutes per day, weekends included.\n\n- **Paid work:** the job, and also going to school and travelling to work.\n- **Unpaid work:** cooking, cleaning, shopping, caring for children and others.\n- **Free time:** sport, friends, television.\n\nThe sociologist Arlie Hochschild called unpaid work after the job the **second shift**."
   },
   {
    "type": "text",
    "text": "## Divide a day\n\nPredict first, then move the sliders.\n\n1. Look at the start: who has the longer working day if you add up paid and unpaid work?\n2. Divide the unpaid work equally. How much free time does each have then?\n3. Fill in the grown-ups at your home. Let them guess first, and then keep count for a week."
   },
   {
    "type": "sliders",
    "text": "**Her working day:** {{own.her_day | decimals 1 | thousands}} hours, with your choices **{{own.her_day | choices | decimals 1 | thousands}} hours**\n\n**His working day:** {{own.his_day | decimals 1 | thousands}} hours, with your choices **{{own.his_day | choices | decimals 1 | thousands}} hours**\n\n**Her free time:** {{own.her_free | decimals 1 | thousands}} hours, with your choices **{{own.her_free | choices | decimals 1 | thousands}} hours**\n\n**His free time:** {{own.his_free | decimals 1 | thousands}} hours, with your choices **{{own.his_free | choices | decimals 1 | thousands}} hours**\n\n**Of the unpaid work she does:** {{own.share | percent | decimals 0 | thousands}}, with your choices **{{own.share | choices | percent | decimals 0 | thousands}}**\n\n**Extra unpaid work per year:** {{own.days | decimals 0 | thousands}} working days of 8 hours, with your choices **{{own.days | choices | decimals 0 | thousands}} working days of 8 hours**"
   },
   {
    "type": "chart",
    "step": "c_day"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nTwo hours a day seems little. In a year it comes to about 97 working days. All together women work a little longer than men, but they are paid for a smaller part of it. And that also counts later, in salary and pension."
   },
   {
    "type": "chart",
    "step": "c_rest"
   },
   {
    "type": "chart",
    "step": "c_dots"
   },
   {
    "type": "text",
    "text": "**Does more unpaid work go with a larger wage gap?** Hardly: the line explains only {{r2.value | percent | decimals 0 | thousands}} of the differences. That is partly because the wage gap only looks at people who work full time. Whoever works less because of the second shift is not in it."
   },
   {
    "type": "chart",
    "step": "c_wage"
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
    "text": "## Work it out yourself\n\n1. **By hand:** 45 minutes a day more. How many hours is that in a year? *(About 274.)*\n2. **By hand:** she earns 18 euros an hour and he earns 20. What is the wage gap? *(10%.)*\n3. **Do it:** keep a diary for one day, a line every ten minutes. Add up: school, home, free time, sleep."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe diaries are from different years, for some countries more than ten years old. Paid and unpaid work at the same time (cooking with a child on your arm) counts only once. In the slider we take 11.4 hours a day for sleeping, eating and washing."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- OECD, Time use database and Gender wage gap, CC BY 4.0.\n\n**The theory**\n\n- Hochschild, A. R., & Machung, A. (1989). *The Second Shift*. Viking.\n- OECD Development Centre, [Unpaid care work](https://www.oecd.org/en/publications/unpaid-care-work-the-missing-link-in-the-analysis-of-gender-gaps-in-labour-outcomes_1f3fd03f-en.html). The missing link in the gaps between women and men.\n\n**Going further**\n\n- Our World in Data, [Time women and men spend on unpaid work](https://ourworldindata.org/grapher/time-spent-in-domestic-work-female-vs-male). For many more countries."
   }
  ],
  "questions": [
   {
    "question": "Is raising children work?",
    "answer": "In these figures it is, if you are busy with a child: feeding, reading, taking it to school. Being at home while they play does not count, and that is a point of discussion."
   },
   {
    "question": "What is the wage gap exactly?",
    "answer": "Take the woman in the middle and the man in the middle, both working full time. The difference is given as a percentage of his wage. It does not compare people with the same job."
   },
   {
    "question": "Is it changing?",
    "answer": "Slowly. In many countries men do more at home than their fathers did, and women less than their mothers. Machines and takeaway food help both."
   }
  ],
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
