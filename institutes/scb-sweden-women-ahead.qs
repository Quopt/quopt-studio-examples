{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "scb-sweden-women-ahead",
 "title": "Sweden: when women overtook men at university",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of Statistics Sweden: the education of 35-year-olds since 1985, and the age at which parents have their first child. Women passed men for good in 1998 and are far ahead today. Do they also have children later where more of them studied? This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "result.data"
 },
 "data": {
  "study": {
   "title": "Education of 35-year-olds since 1985, Statistics Sweden",
   "jsonstat": {
    "office": "SCB",
    "table": "TAB3981",
    "filter": {
     "Region": [
      "00"
     ],
     "Alder": [
      "35"
     ],
     "UtbildningsNiva": [
      "*"
     ],
     "Kon": [
      "*"
     ],
     "ContentsCode": [
      "UF0506A1"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://statistikdatabasen.scb.se/api/v2/tables/TAB3981/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=00&valueCodes[Alder]=35&valueCodes[UtbildningsNiva]=*&valueCodes[Kon]=*&valueCodes[ContentsCode]=UF0506A1&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC0",
   "attribution": "Source: Statistics Sweden",
   "description": "Population aged 35 by highest level of education and sex, Sweden, every year since 1985.",
   "definition": {
    "measure": "Population by highest level of education",
    "unit": "persons",
    "age": "35",
    "sex": "men, women",
    "method": "Register of education",
    "frequency": "annual",
    "coverage": "Sweden"
   }
  },
  "places": {
   "title": "Education of women aged 35 to 39 by municipality, Statistics Sweden",
   "jsonstat": {
    "office": "SCB",
    "table": "TAB3981",
    "filter": {
     "Region": [
      "*"
     ],
     "Alder": [
      "35",
      "36",
      "37",
      "38",
      "39"
     ],
     "UtbildningsNiva": [
      "*"
     ],
     "Kon": [
      "2"
     ],
     "ContentsCode": [
      "UF0506A1"
     ],
     "Tid": [
      "2025"
     ]
    }
   },
   "source": "https://statistikdatabasen.scb.se/api/v2/tables/TAB3981/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=*&valueCodes[Alder]=35,36,37,38,39&valueCodes[UtbildningsNiva]=*&valueCodes[Kon]=2&valueCodes[ContentsCode]=UF0506A1&valueCodes[Tid]=2025#json-stat",
   "read_only": true,
   "licence": "CC0",
   "attribution": "Source: Statistics Sweden",
   "description": "Women aged 35 to 39 by highest level of education, all counties and municipalities, 2025.",
   "definition": {
    "measure": "Population by highest level of education",
    "unit": "persons",
    "age": "35-39",
    "sex": "women",
    "method": "Register of education",
    "frequency": "annual",
    "coverage": "Sweden, municipalities"
   }
  },
  "first": {
   "title": "Age at the first child, Statistics Sweden",
   "jsonstat": {
    "office": "SCB",
    "table": "TAB4804",
    "filter": {
     "Region": [
      "*"
     ],
     "BarnOrdning": [
      "1"
     ],
     "Foralder": [
      "*"
     ],
     "ContentsCode": [
      "000001J3"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://statistikdatabasen.scb.se/api/v2/tables/TAB4804/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=*&valueCodes[BarnOrdning]=1&valueCodes[Foralder]=*&valueCodes[ContentsCode]=000001J3&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC0",
   "attribution": "Source: Statistics Sweden",
   "description": "Mean age of mothers and fathers at their first child, Sweden, counties and municipalities, since 2000.",
   "definition": {
    "measure": "Mean age at birth of first child",
    "unit": "years",
    "sex": "mothers, fathers",
    "method": "Population register",
    "frequency": "annual",
    "coverage": "Sweden, municipalities"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "A municipality of your own.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "degree",
      45
     ],
     [
      "babies",
      60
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
  "id": "scb-sweden-women-ahead",
  "title": "Sweden: when women overtook men at university",
  "steps": [
   {
    "id": "study",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Education of 35-year-olds",
    "params": {
     "data": "study",
     "columns": [
      "UtbildningsNiva",
      "Kon_title",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "study_known",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Known level of education",
    "inputs": {
     "data": "study.data"
    },
    "params": {
     "where": [
      {
       "column": "UtbildningsNiva",
       "op": "!=",
       "value": "US"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "high",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Three years or more at university",
    "inputs": {
     "data": "study_known.data"
    },
    "params": {
     "name": "high",
     "expr": "if_else(UtbildningsNiva == \"6\" or UtbildningsNiva == \"7\", value, 0)"
    }
   },
   {
    "id": "sums",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Per year and sex",
    "inputs": {
     "data": "high.data"
    },
    "params": {
     "group_by": [
      "Tid",
      "Kon_title"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "high",
       "name": "high"
      },
      {
       "fn": "sum",
       "column": "value",
       "name": "all"
      }
     ]
    }
   },
   {
    "id": "share",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share, %",
    "inputs": {
     "data": "sums.data"
    },
    "params": {
     "name": "share",
     "expr": "round(100 * high / all, 1)"
    }
   },
   {
    "id": "study_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Women next to men",
    "inputs": {
     "data": "share.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "Kon_title",
     "values": "share",
     "fn": "first"
    }
   },
   {
    "id": "study_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "study_wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "Tid",
       "rename": "year"
      },
      {
       "column": "women",
       "rename": ""
      },
      {
       "column": "men",
       "rename": ""
      }
     ]
    }
   },
   {
    "id": "gap_y",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The difference",
    "inputs": {
     "data": "study_named.data"
    },
    "params": {
     "name": "ahead",
     "expr": "women - men"
    }
   },
   {
    "id": "study_l",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "study_named.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "c_study",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Women overtook men",
    "inputs": {
     "data": "study_named.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "women",
      "men"
     ],
     "type": "lines",
     "title": "35-year-olds with three years or more of university, %"
    }
   },
   {
    "id": "c_uni",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Study",
    "inputs": {
     "data": "study_named.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "women",
      "men"
     ],
     "type": "lines",
     "names": [
      {
       "column": "women",
       "name": "Women"
      },
      {
       "column": "men",
       "name": "Men"
      }
     ],
     "colours": [
      {
       "name": "women",
       "colour": "purple"
      },
      {
       "name": "men",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "35-year-olds with three years or more of university, %"
    }
   },
   {
    "id": "c_ahead",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Points",
    "inputs": {
     "data": "gap_y.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "ahead"
     ],
     "type": "line",
     "names": [
      {
       "column": "ahead",
       "name": "Points"
      }
     ],
     "colours": [
      {
       "name": "ahead",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "How far women are ahead of men, points"
    }
   },
   {
    "id": "first",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Age at the first child",
    "params": {
     "data": "first",
     "columns": [
      "Region_title",
      "Foralder_title",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "sweden",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The whole country",
    "inputs": {
     "data": "first.data"
    },
    "params": {
     "where": [
      {
       "column": "Region_title",
       "op": "==",
       "value": "Sweden"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "first_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Mothers next to fathers",
    "inputs": {
     "data": "sweden.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "Foralder_title",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "first_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "first_wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "Tid",
       "rename": "year"
      },
      {
       "column": "mothers",
       "rename": ""
      },
      {
       "column": "fathers",
       "rename": ""
      }
     ]
    }
   },
   {
    "id": "c_age",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "First child",
    "inputs": {
     "data": "first_named.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "mothers",
      "fathers"
     ],
     "type": "lines",
     "names": [
      {
       "column": "mothers",
       "name": "Mothers"
      },
      {
       "column": "fathers",
       "name": "Fathers"
      }
     ],
     "colours": [
      {
       "name": "mothers",
       "colour": "purple"
      },
      {
       "name": "fathers",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Average age at the first child"
    }
   },
   {
    "id": "first_l",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "first_named.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "first_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "In 2000",
    "inputs": {
     "data": "first_named.data"
    },
    "params": {
     "order_by": "year",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "c_first",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "First child",
    "inputs": {
     "data": "first_named.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "mothers",
      "fathers"
     ],
     "type": "lines",
     "title": "Average age at the first child, years"
    }
   },
   {
    "id": "places",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Women by municipality",
    "params": {
     "data": "places",
     "columns": [
      "Region_title",
      "UtbildningsNiva",
      "value"
     ]
    }
   },
   {
    "id": "places_known",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Known level of education",
    "inputs": {
     "data": "places.data"
    },
    "params": {
     "where": [
      {
       "column": "UtbildningsNiva",
       "op": "!=",
       "value": "US"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "places_high",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Three years or more at university",
    "inputs": {
     "data": "places_known.data"
    },
    "params": {
     "name": "high",
     "expr": "if_else(UtbildningsNiva == \"6\" or UtbildningsNiva == \"7\", value, 0)"
    }
   },
   {
    "id": "places_sums",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Per region",
    "inputs": {
     "data": "places_high.data"
    },
    "params": {
     "group_by": [
      "Region_title"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "high",
       "name": "high"
      },
      {
       "fn": "sum",
       "column": "value",
       "name": "all"
      }
     ]
    }
   },
   {
    "id": "places_share",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women with a degree, %",
    "inputs": {
     "data": "places_sums.data"
    },
    "params": {
     "name": "women_with_degree",
     "expr": "round(100 * high / all, 1)"
    }
   },
   {
    "id": "kind",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Kind of region",
    "inputs": {
     "data": "places_share.data"
    },
    "params": {
     "name": "kind",
     "expr": "if_else(contains(Region_title, \" county\") or Region_title == \"Sweden\", \"larger area\", \"municipality\")"
    }
   },
   {
    "id": "municipalities",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Municipalities only",
    "inputs": {
     "data": "kind.data"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "municipality"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "mothers",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Mothers, 2025",
    "inputs": {
     "data": "first.data"
    },
    "params": {
     "where": [
      {
       "column": "Foralder_title",
       "op": "==",
       "value": "mothers"
      },
      {
       "column": "Tid",
       "op": "==",
       "value": 2025
      },
      {
       "column": "value",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Education and first child",
    "inputs": {
     "left": "municipalities.data",
     "right": "mothers.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "Region_title"
     ]
    }
   },
   {
    "id": "result",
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
       "column": "Region_title",
       "rename": "municipality"
      },
      {
       "column": "women_with_degree",
       "rename": ""
      },
      {
       "column": "value",
       "rename": "age_at_first_child"
      },
      {
       "column": "all",
       "rename": "women_35_39"
      }
     ]
    }
   },
   {
    "id": "c_bub",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Municipalities",
    "inputs": {
     "data": "result.data"
    },
    "params": {
     "x": "women_with_degree",
     "primary": [
      "age_at_first_child"
     ],
     "type": "bubble",
     "size": "women_35_39",
     "names": [
      {
       "column": "age_at_first_child",
       "name": "Age at the first child"
      }
     ],
     "chart_size": "medium",
     "title": "Each circle is a municipality: women with a degree in %, and age at the first child"
    }
   },
   {
    "id": "sthlm",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Stockholm",
    "inputs": {
     "data": "result.data"
    },
    "params": {
     "where": [
      {
       "column": "municipality",
       "op": "==",
       "value": "Stockholm"
      }
     ]
    }
   },
   {
    "id": "top_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The highest",
    "inputs": {
     "data": "result.data"
    },
    "params": {
     "order_by": "women_with_degree",
     "n": 1
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Municipalities",
    "inputs": {
     "data": "result.data"
    },
    "params": {
     "x": "women_with_degree",
     "primary": [
      "age_at_first_child"
     ],
     "type": "bubble",
     "size": "women_35_39",
     "title": "Women aged 35–39 with a degree (%, across) and age of mothers at the first child (years, up), 2025; bubbles: number of women"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How strong is the relation?",
    "inputs": {
     "data": "result.data"
    },
    "params": {
     "dependent": "age_at_first_child",
     "predictors": [
      "women_with_degree"
     ]
    }
   },
   {
    "id": "co",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The best line in one row",
    "inputs": {
     "data": "relation.coefficients"
    },
    "params": {
     "rows": [],
     "key": "term",
     "values": "coefficient",
     "fn": "first"
    }
   },
   {
    "id": "co_a",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Start of the line",
    "inputs": {
     "data": "co.data"
    },
    "params": {
     "name": "base",
     "expr": "`(constant)`"
    }
   },
   {
    "id": "co_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Slope of the line",
    "inputs": {
     "data": "co_a.data"
    },
    "params": {
     "name": "per_point",
     "expr": "women_with_degree"
    }
   },
   {
    "id": "co_s",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The line",
    "inputs": {
     "data": "co_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "base"
      },
      {
       "column": "per_point"
      }
     ]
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
    "id": "own_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the line",
    "inputs": {
     "left": "choice_row.data",
     "right": "co_s.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your municipality",
    "inputs": {
     "data": "own_j.data"
    },
    "params": {
     "name": "age",
     "expr": "base + per_point * degree"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your municipality",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "margin",
     "expr": "1.96 * 5 / sqrt(babies)"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your municipality",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "low",
     "expr": "age - margin"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your municipality",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "high",
     "expr": "age + margin"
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
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Most women with a degree",
    "inputs": {
     "data": "result.data"
    },
    "params": {
     "order_by": "women_with_degree",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_best",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "%",
    "inputs": {
     "data": "top.data"
    },
    "params": {
     "x": "municipality",
     "primary": [
      "women_with_degree"
     ],
     "type": "bar",
     "names": [
      {
       "column": "women_with_degree",
       "name": "%"
      }
     ],
     "colours": [
      {
       "name": "women_with_degree",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Women aged 35–39 with a university degree: the twelve highest, %"
    }
   },
   {
    "id": "c_top",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Most graduates",
    "inputs": {
     "data": "top.data"
    },
    "params": {
     "x": "municipality",
     "primary": [
      "women_with_degree"
     ],
     "type": "bar",
     "title": "Women aged 35–39 with three years or more of university, %: the twelve highest municipalities"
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
       "step": "c_study",
       "width": 1,
       "caption": "35-year-olds with three years or more of university, %"
      },
      {
       "step": "c_first",
       "width": 1,
       "caption": "Average age at the first child, years"
      },
      {
       "step": "c_scatter",
       "width": 1,
       "caption": "Women aged 35–39 with a degree (%, across) and age of mothers at the first child (years, up), 2025; bubbles: number of women"
      },
      {
       "step": "c_top",
       "width": 1,
       "caption": "Women aged 35–39 with three years or more of university, %: the twelve highest municipalities"
      }
     ],
     "columns": 2,
     "title": "When women overtook men at university"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In 1985 the men and women of 35 had studied about equally often, men a little more. From the late nineties both gained, but women far more: in 2025 46% of the women had three years or more of university, and 29% of the men. The pattern is the same in most rich countries, and it changed more than careers: it changed who marries whom, who earns what, and when children come.\n\nThe second table gives the average age at the first child for mothers and fathers. The bubble chart puts the two tables together for the municipalities that have a figure in both, about 200 of the 290: the share of highly educated women in their late thirties against the age of new mothers. Longer study is one reason to wait; expensive housing in the cities is another, and both are found in the same places. The regression therefore measures how strongly they go together, not what causes what.\n\nIn a small municipality only a few dozen first children are born in a year, so its average jumps from year to year.\n\nReferences: Statistics Sweden, table TAB3981, Population 16–74 years of age by region, highest level of education, age and sex; Statistics Sweden, table TAB4804, Mean age at birth of child by live-birth order, region and sex; Goldin, C., Katz, L. F., & Kuziemko, I. (2006). The homecoming of American college women: The reversal of the college gender gap. Journal of Economic Perspectives, 20(4), 133–156\n\nData: Read live from Statistics Sweden when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC0, source Statistics Sweden.",
  "theory": "In 1985 the men and women of 35 had studied about equally often, men a little more. From the late nineties both gained, but women far more: in 2025 46% of the women had three years or more of university, and 29% of the men. The pattern is the same in most rich countries, and it changed more than careers: it changed who marries whom, who earns what, and when children come.\n\nThe second table gives the average age at the first child for mothers and fathers. The bubble chart puts the two tables together for the municipalities that have a figure in both, about 200 of the 290: the share of highly educated women in their late thirties against the age of new mothers. Longer study is one reason to wait; expensive housing in the cities is another, and both are found in the same places. The regression therefore measures how strongly they go together, not what causes what.\n\nIn a small municipality only a few dozen first children are born in a year, so its average jumps from year to year.",
  "references": [
   "Statistics Sweden, table TAB3981, Population 16–74 years of age by region, highest level of education, age and sex",
   "Statistics Sweden, table TAB4804, Mean age at birth of child by live-birth order, region and sex",
   "Goldin, C., Katz, L. F., & Kuziemko, I. (2006). The homecoming of American college women: The reversal of the college gender gap. Journal of Economic Perspectives, 20(4), 133–156"
  ],
  "exercises": [
   "In which year did women pass men?",
   "Change the age from 35 to 60 in the first table: when did women pass men there, and why later?",
   "How many years older is a first-time mother in Stockholm than in the north of the country?"
  ],
  "data": "Read live from Statistics Sweden when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC0, source Statistics Sweden."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "degree",
    "label": "Women with a degree",
    "cell": {
     "data": "choices",
     "row": {
      "name": "degree"
     },
     "column": "value"
    },
    "min": 10,
    "max": 80,
    "step": 1,
    "unit": "%",
    "note": "Start value 45: about the average of Sweden."
   },
   {
    "id": "babies",
    "label": "First children born in a year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "babies"
     },
     "column": "value"
    },
    "min": 10,
    "max": 2000,
    "step": 10,
    "unit": "",
    "note": "Start value 60: a small town."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# When women overtook men\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1985 the men of 35 in Sweden had studied a little more often than the women. Now it is {{study_l.women | decimals 0 | thousands}}% of the women against {{study_l.men | decimals 0 | thousands}}% of the men. In one generation the picture turned around. Does that also change when children come?\n\n**What you learn here:** how to follow a change over time, what a strong relation between places looks like, and why small places give wild figures."
   },
   {
    "type": "chart",
    "step": "c_uni"
   },
   {
    "type": "text",
    "text": "Until the mid-nineties the lines run close together. In 1998 women pass men for good, and then the gap opens."
   },
   {
    "type": "chart",
    "step": "c_age"
   },
   {
    "type": "text",
    "text": "Meanwhile the age at the first child rises too: for mothers from {{first_1.mothers | decimals 1 | thousands}} in 2000 to {{first_l.mothers | decimals 1 | thousands}} now."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n**Study.** The table counts everybody of 35. Of them the step takes the share that studied for three years or more. Thirty-five is a good age for this, because nearly everyone has finished by then.\n\n**Place.** For about 200 municipalities both figures are known: how many women have a degree, and how old they are at the first child. Each municipality becomes a circle, larger if more people live there. The best straight line is:\n\n**age = {{co_s.base | decimals 1 | thousands}} + {{co_s.per_point | decimals 2 | thousands}} × share with a degree**\n\nThat line explains {{r2.value | percent | decimals 0 | thousands}} of the differences. For figures about people that is a lot."
   },
   {
    "type": "text",
    "text": "## A municipality of your own\n\nPredict first, then move the sliders.\n\n1. Take a village where 20% have a degree, and a suburb with 70%. How many years apart are the ages?\n2. Make the municipality small: 10 first children a year. How far can its figure be off by chance?\n3. A newspaper writes: 'In village X mothers suddenly became two years younger!' What do you ask first?"
   },
   {
    "type": "sliders",
    "text": "**Age at the first child, by the line:** {{own.age | decimals 1 | thousands}} years, with your choices **{{own.age | choices | decimals 1 | thousands}} years**\n\n**By chance alone it can lie between:** {{own.low | decimals 1 | thousands}} and {{own.high | decimals 1 | thousands}}, with your choices **{{own.low | choices | decimals 1 | thousands}} and {{own.high | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nTen points more women with a degree goes with an age about a year higher. And in a village with 10 births a year the average can jump three years up or down for no reason at all. So never trust one year of a small place."
   },
   {
    "type": "chart",
    "step": "c_bub"
   },
   {
    "type": "chart",
    "step": "c_best"
   },
   {
    "type": "chart",
    "step": "c_ahead"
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
    "text": "## Work it out yourself\n\n1. **By hand:** 46 of 100 women and 29 of 100 men have a degree. How many women with a degree are there for every man with a degree? *(1.6.)*\n2. **By hand:** four times as many births. What happens to the margin? *(It halves.)*\n3. **Look it up:** who goes to university more often in your country, women or men? Since when?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nOnly 'three years or more of university' counts. A shorter course or a craft is not in it. For the margin we take a spread of 5 years in the age at the first child."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Statistics Sweden (SCB), tables TAB3981 (education) and TAB4804 (age at the first child), CC0.\n\n**The theory**\n\n- Goldin, C., Katz, L. F., & Kuziemko, I. (2006). [The homecoming of American college women](https://www.nber.org/papers/w12139). *Journal of Economic Perspectives*, 20(4), 133–156. The same turn in America.\n- Diez, D., Çetinkaya-Rundel, M., & Barr, C. [OpenIntro Statistics](https://www.openintro.org/book/os/). A free textbook. Chapter 8: the straight line.\n\n**Going further**\n\n- The example 'Who does the second shift?': what happens at home.\n- Lesthaeghe, R. (2014). [The second demographic transition](https://pmc.ncbi.nlm.nih.gov/articles/PMC4280616). Why children come later."
   }
  ],
  "questions": [
   {
    "question": "Do women have children later because they study?",
    "answer": "It plays a part, but the figure does not prove it. The places with many highly educated women are also the places with expensive houses and big-city jobs. That can postpone children as well."
   },
   {
    "question": "Why did women overtake men?",
    "answer": "Girls get better marks at school almost everywhere. Once they could make their own career, those marks began to pay off. For many jobs in care and teaching you now need a university degree, and those are often chosen by women."
   },
   {
    "question": "Do women now earn more?",
    "answer": "No. In Sweden too men earn more on average. The subject of study, part-time work and the choice of job all play a part."
   }
  ],
  "tour": {
   "title": "Sweden: when women overtook men at university: a short tour",
   "steps": [
    {
     "title": "Sweden: when women overtook men at university",
     "text": "Two tables of Statistics Sweden: the education of 35-year-olds since 1985, and the age at which parents have their first child. Women passed men for good in 1998 and are far ahead today. Do they also have children later where more of them studied?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In 1985 the men and women of 35 had studied about equally often, men a little more. From the late nineties both gained, but women far more: in 2025 46% of the women had three years or more of university, and 29% of the men. The pattern is the same in most rich countries, and it changed more than careers: it changed who marries whom, who earns what, and when children come.",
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
     "text": "Try these:\n\n1. In which year did women pass men?\n2. Change the age from 35 to 60 in the first table: when did women pass men there, and why later?\n3. How many years older is a first-time mother in Stockholm than in the north of the country?"
    }
   ]
  }
 }
}
