{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "dst-denmark-since-1901",
 "title": "Denmark since 1901: a century of family life",
 "version": 1,
 "field": "institutes",
 "description": "Statistics Denmark keeps one table with births, deaths, marriages, divorces and migration for every year since 1901. Together with the population by origin it tells how a country changed: infant deaths almost vanished, marriage became a choice, and newcomers arrived.",
 "assistant": {
  "main_result": "split.data"
 },
 "data": {
  "vital": {
   "title": "Births, deaths, marriages and migration since 1901, Statistics Denmark (HISB3)",
   "jsonstat": {
    "office": "DST",
    "table": "HISB3",
    "filter": {
     "BEVÆGELSE": [
      "*"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://api.statbank.dk/v1/data/HISB3/JSONSTAT?lang=en&BEV%C3%86GELSE=*&Tid=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Denmark",
   "description": "Summary vital statistics for every year since 1901: numbers and rates.",
   "definition": {
    "measure": "Vital statistics",
    "unit": "numbers, and rates per 1,000 births or 10,000 inhabitants",
    "method": "Registers",
    "frequency": "annual",
    "coverage": "Denmark"
   }
  },
  "origin": {
   "title": "Population by origin since 1980, Statistics Denmark (FOLK2)",
   "jsonstat": {
    "office": "DST",
    "table": "FOLK2",
    "filter": {
     "HERKOMST": [
      "*"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://api.statbank.dk/v1/data/FOLK2/JSONSTAT?lang=en&HERKOMST=*&Tid=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Denmark",
   "description": "Population on 1 January: persons of Danish origin, immigrants and descendants.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "method": "Population register",
    "frequency": "annual, 1 January",
    "coverage": "Denmark"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "dst-denmark-since-1901",
  "title": "Denmark since 1901: a century of family life",
  "steps": [
   {
    "id": "vital",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Every year since 1901",
    "params": {
     "data": "vital",
     "columns": [
      "BEVÆGELSE",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per measure",
    "inputs": {
     "data": "vital.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "BEVÆGELSE",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "named",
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
       "column": "Tid",
       "rename": "year"
      },
      {
       "column": "LEV",
       "rename": "births_per_10000"
      },
      {
       "column": "DØD",
       "rename": "deaths_per_10000"
      },
      {
       "column": "UÆF",
       "rename": "outside_marriage_per_1000"
      },
      {
       "column": "DU1",
       "rename": "infant_deaths_per_1000"
      },
      {
       "column": "VIT",
       "rename": "marriages"
      },
      {
       "column": "OSK",
       "rename": "divorces"
      },
      {
       "column": "IND",
       "rename": "immigrants"
      },
      {
       "column": "UDV",
       "rename": "emigrants"
      }
     ]
    }
   },
   {
    "id": "known",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Years with figures",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "where": [
      {
       "column": "births_per_10000",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "unmarried",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Births outside marriage, %",
    "inputs": {
     "data": "known.data"
    },
    "params": {
     "name": "outside_marriage_pct",
     "expr": "outside_marriage_per_1000 / 10"
    }
   },
   {
    "id": "split",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Divorces per 100 marriages",
    "inputs": {
     "data": "unmarried.data"
    },
    "params": {
     "name": "divorces_per_100_marriages",
     "expr": "round(100 * divorces / marriages, 1)"
    }
   },
   {
    "id": "c_vital",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Births and deaths",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "births_per_10000",
      "deaths_per_10000"
     ],
     "type": "lines",
     "title": "Births and deaths per 10,000 inhabitants"
    }
   },
   {
    "id": "c_infant",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Infant deaths",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "infant_deaths_per_1000"
     ],
     "type": "area",
     "title": "Children who die in their first year, per 1,000 births"
    }
   },
   {
    "id": "c_family",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Marriage as a choice",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "outside_marriage_pct",
      "divorces_per_100_marriages"
     ],
     "type": "lines",
     "title": "Births outside marriage (%) and divorces per 100 marriages of the same year"
    }
   },
   {
    "id": "origin",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Population by origin",
    "params": {
     "data": "origin",
     "columns": [
      "HERKOMST_title",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "origin_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per group",
    "inputs": {
     "data": "origin.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "HERKOMST_title",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "origin_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "origin_wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "Tid",
       "rename": "year"
      },
      {
       "column": "Persons of Danish origin",
       "rename": "danish_origin"
      },
      {
       "column": "Immigrants",
       "rename": "immigrants"
      },
      {
       "column": "Descendant",
       "rename": "descendants"
      }
     ]
    }
   },
   {
    "id": "imm",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Immigrants, %",
    "inputs": {
     "data": "origin_named.data"
    },
    "params": {
     "name": "immigrants_pct",
     "expr": "round(100 * immigrants / (danish_origin + immigrants + descendants), 1)"
    }
   },
   {
    "id": "desc",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Descendants, %",
    "inputs": {
     "data": "imm.data"
    },
    "params": {
     "name": "descendants_pct",
     "expr": "round(100 * descendants / (danish_origin + immigrants + descendants), 1)"
    }
   },
   {
    "id": "c_origin",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Newcomers",
    "inputs": {
     "data": "desc.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "immigrants_pct",
      "descendants_pct"
     ],
     "type": "stacked_area",
     "title": "Immigrants and their descendants, % of the population"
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
       "step": "c_vital",
       "width": 2,
       "caption": "Births and deaths per 10,000 inhabitants"
      },
      {
       "step": "c_infant",
       "width": 1,
       "caption": "Children who die in their first year, per 1,000 births"
      },
      {
       "step": "c_family",
       "width": 1,
       "caption": "Births outside marriage (%) and divorces per 100 marriages of the same year"
      },
      {
       "step": "c_origin",
       "width": 2,
       "caption": "Immigrants and their descendants, % of the population"
      }
     ],
     "columns": 2,
     "title": "Denmark since 1901"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Long series are the treasure of the Nordic offices. In one table you see the great changes of the twentieth century follow each other: the fall of infant mortality through hygiene, food and care; the decline of births, with a dip in the 1930s and a boom in the 1940s; and from the late 1960s the change that demographers call the second demographic transition: fewer marriages, more divorces, and children whose parents are not married.\n\nWatch the measures. A rate per 10,000 inhabitants depends on the age of the population: today's death rate is about what it was in 1950 although people live much longer, because there are more old people. And divorces per 100 marriages of the same year is a rough indicator, because the couples that divorce this year married in other years. The table counts migration from 1928; the zeros before that year mean not counted.\n\nReferences: Statistics Denmark, HISB3, Summary vital statistics by movement; Statistics Denmark, FOLK2, Population 1 January by sex, age, ancestry, country of origin and citizenship; van de Kaa, D. J. (1987). Europe's second demographic transition. Population Bulletin, 42(1), 1–59\n\nData: Read live from Statistics Denmark when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Statistics Denmark; percentages are own calculations based on data from Statistics Denmark.",
  "theory": "Long series are the treasure of the Nordic offices. In one table you see the great changes of the twentieth century follow each other: the fall of infant mortality through hygiene, food and care; the decline of births, with a dip in the 1930s and a boom in the 1940s; and from the late 1960s the change that demographers call the second demographic transition: fewer marriages, more divorces, and children whose parents are not married.\n\nWatch the measures. A rate per 10,000 inhabitants depends on the age of the population: today's death rate is about what it was in 1950 although people live much longer, because there are more old people. And divorces per 100 marriages of the same year is a rough indicator, because the couples that divorce this year married in other years. The table counts migration from 1928; the zeros before that year mean not counted.",
  "references": [
   "Statistics Denmark, HISB3, Summary vital statistics by movement",
   "Statistics Denmark, FOLK2, Population 1 January by sex, age, ancestry, country of origin and citizenship",
   "van de Kaa, D. J. (1987). Europe's second demographic transition. Population Bulletin, 42(1), 1–59"
  ],
  "exercises": [
   "The Spanish flu came in 1918. Can you find it in the yearly death rate, and what does that tell you?",
   "In which decade did births outside marriage rise fastest, and what has happened since?",
   "In which years did more people leave Denmark than arrive?"
  ],
  "data": "Read live from Statistics Denmark when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Statistics Denmark; percentages are own calculations based on data from Statistics Denmark."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Denmark since 1901: a century of family life: a short tour",
   "steps": [
    {
     "title": "Denmark since 1901: a century of family life",
     "text": "Statistics Denmark keeps one table with births, deaths, marriages, divorces and migration for every year since 1901. Together with the population by origin it tells how a country changed: infant deaths almost vanished, marriage became a choice, and newcomers arrived.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Long series are the treasure of the Nordic offices. In one table you see the great changes of the twentieth century follow each other: the fall of infant mortality through hygiene, food and care; the decline of births, with a dip in the 1930s and a boom in the 1940s; and from the late 1960s the change that demographers call the second demographic transition: fewer marriages, more divorces, and children whose parents are not married.",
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
      "id": "split"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. The Spanish flu came in 1918. Can you find it in the yearly death rate, and what does that tell you?\n2. In which decade did births outside marriage rise fastest, and what has happened since?\n3. In which years did more people leave Denmark than arrive?"
    }
   ]
  }
 }
}
