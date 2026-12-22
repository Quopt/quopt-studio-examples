{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "scb-sweden-women-ahead",
 "title": "Sweden: when women overtook men at university",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of Statistics Sweden: the education of 35-year-olds since 1985, and the age at which parents have their first child. Women passed men for good in 1998 and are far ahead today. Do they also have children later where more of them studied?",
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
