{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cso-ireland-famine",
 "title": "Ireland: the country that lost half its people",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of the Central Statistics Office: every census since 1841 for each county, and births, deaths and migration since 1951. Ireland has fewer inhabitants today than before the Great Famine. Which counties recovered, and which never did?",
 "assistant": {
  "main_result": "back.data"
 },
 "data": {
  "census": {
   "title": "Population at each census since 1841 by county, CSO (FY001)",
   "jsonstat": {
    "office": "CSO",
    "table": "FY001"
   },
   "source": "https://ws.cso.ie/public/api.restful/PxStat.Data.Cube_API.ReadDataset/FY001/JSON-stat/2.0/en#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CSO Ireland",
   "description": "Population at each census from 1841 to 2022, the State and the 26 counties, by sex.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "sex": "total, men, women",
    "method": "Census",
    "frequency": "per census",
    "coverage": "Republic of Ireland, 26 counties"
   }
  },
  "change": {
   "title": "Births, deaths and migration since 1951, CSO (PEA15)",
   "jsonstat": {
    "office": "CSO",
    "table": "PEA15"
   },
   "source": "https://ws.cso.ie/public/api.restful/PxStat.Data.Cube_API.ReadDataset/PEA15/JSON-stat/2.0/en#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CSO Ireland",
   "description": "Components of the annual population change, thousands, years to April.",
   "definition": {
    "measure": "Births, deaths, immigrants, emigrants, population change",
    "unit": "1,000 persons",
    "method": "Registers and estimates",
    "frequency": "annual, year to April",
    "coverage": "Republic of Ireland"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "cso-ireland-famine",
  "title": "Ireland: the country that lost half its people",
  "steps": [
   {
    "id": "census",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Every census since 1841",
    "params": {
     "data": "census",
     "columns": [
      "TLIST(A1)",
      "C02779V03348_title",
      "C02199V02655_title",
      "value"
     ]
    }
   },
   {
    "id": "named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "census.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "TLIST(A1)",
       "rename": "year"
      },
      {
       "column": "C02779V03348_title",
       "rename": "county"
      },
      {
       "column": "C02199V02655_title",
       "rename": "sex"
      },
      {
       "column": "value",
       "rename": "population"
      }
     ]
    }
   },
   {
    "id": "total",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Women and men together",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "where": [
      {
       "column": "sex",
       "op": "==",
       "value": "Both sexes"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "state",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The whole country",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "where": [
      {
       "column": "county",
       "op": "==",
       "value": "State"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "millions",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In millions",
    "inputs": {
     "data": "state.data"
    },
    "params": {
     "name": "millions",
     "expr": "round(population / 1000000, 2)"
    }
   },
   {
    "id": "c_state",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 1841",
    "inputs": {
     "data": "millions.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "millions"
     ],
     "type": "column",
     "title": "Population of Ireland (the 26 counties) at each census, millions"
    }
   },
   {
    "id": "ends",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "1841 and 2022, counties",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "in",
       "value": [
        1841,
        2022
       ]
      },
      {
       "column": "county",
       "op": "!=",
       "value": "State"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "ends_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Then and now",
    "inputs": {
     "data": "ends.data"
    },
    "params": {
     "rows": [
      "county"
     ],
     "key": "year",
     "values": "population",
     "fn": "first"
    }
   },
   {
    "id": "back",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Today as % of 1841",
    "inputs": {
     "data": "ends_wide.data"
    },
    "params": {
     "name": "pct_of_1841",
     "expr": "round(100 * `2022` / `1841`, 0)"
    }
   },
   {
    "id": "sorted",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "From high to low",
    "inputs": {
     "data": "back.data"
    },
    "params": {
     "order_by": "pct_of_1841",
     "n": 26,
     "largest": true
    }
   },
   {
    "id": "c_counties",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Which counties recovered",
    "inputs": {
     "data": "sorted.data"
    },
    "params": {
     "x": "county",
     "primary": [
      "pct_of_1841"
     ],
     "type": "bar",
     "title": "Population in 2022 as % of 1841, per county (100 = as many people as before the famine)"
    }
   },
   {
    "id": "change",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Births, deaths, migration",
    "params": {
     "data": "change",
     "columns": [
      "TLIST(A1)",
      "C02541V03076_title",
      "value"
     ]
    }
   },
   {
    "id": "change_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "change.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "TLIST(A1)",
       "rename": "year"
      },
      {
       "column": "C02541V03076_title",
       "rename": "part"
      },
      {
       "column": "value",
       "rename": "thousands"
      }
     ]
    }
   },
   {
    "id": "change_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per part",
    "inputs": {
     "data": "change_named.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "part",
     "values": "thousands",
     "fn": "first"
    }
   },
   {
    "id": "c_parts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two causes of growth",
    "inputs": {
     "data": "change_wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Natural increase",
      "Net migration"
     ],
     "type": "lines",
     "title": "Natural increase and net migration, thousands of people per year"
    }
   },
   {
    "id": "flows",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Years with both flows",
    "inputs": {
     "data": "change_wide.data"
    },
    "params": {
     "where": [
      {
       "column": "Immigrants",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "c_flows",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Coming and going",
    "inputs": {
     "data": "flows.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Immigrants",
      "Emigrants"
     ],
     "type": "lines",
     "title": "Immigrants and emigrants, thousands per year"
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
       "step": "c_state",
       "width": 2,
       "caption": "Population of Ireland (the 26 counties) at each census, millions"
      },
      {
       "step": "c_counties",
       "width": 1,
       "caption": "Population in 2022 as % of 1841, per county (100 = as many people as before the famine)"
      },
      {
       "step": "c_parts",
       "width": 1,
       "caption": "Natural increase and net migration, thousands of people per year"
      },
      {
       "step": "c_flows",
       "width": 2,
       "caption": "Immigrants and emigrants, thousands per year"
      }
     ],
     "columns": 2,
     "title": "The country that lost half its people"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In 1841 more than six and a half million people lived in what is now the Republic of Ireland. The potato blight of 1845 to 1849 killed about a million people on the whole island and drove a million more away, and emigration went on for more than a century. The lowest point came as late as 1961.\n\nPopulation change has two parts: natural increase (births minus deaths) and net migration (arrivals minus departures). Until 1961 Ireland had many births and still shrank, because the young left. The second table shows the turn. In the 1970s more people came than left for the first time, but not for long; from 1996, and again a few years after the crisis of 2008, the country of emigrants was a country of immigrants.\n\nThe county figures show that recovery is local. The change from 1841 to today is a percentage of the old number, so it says how much of the lost population came back, not how large a county is.\n\nReferences: Central Statistics Office, FY001, Population at each census 1841 to 2022; Central Statistics Office, PEA15, Annual population change; Ó Gráda, C. (1999). Black '47 and beyond: The Great Irish Famine in history, economy, and memory. Princeton University Press\n\nData: Read live from the CSO when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source CSO Ireland.",
  "theory": "In 1841 more than six and a half million people lived in what is now the Republic of Ireland. The potato blight of 1845 to 1849 killed about a million people on the whole island and drove a million more away, and emigration went on for more than a century. The lowest point came as late as 1961.\n\nPopulation change has two parts: natural increase (births minus deaths) and net migration (arrivals minus departures). Until 1961 Ireland had many births and still shrank, because the young left. The second table shows the turn. In the 1970s more people came than left for the first time, but not for long; from 1996, and again a few years after the crisis of 2008, the country of emigrants was a country of immigrants.\n\nThe county figures show that recovery is local. The change from 1841 to today is a percentage of the old number, so it says how much of the lost population came back, not how large a county is.",
  "references": [
   "Central Statistics Office, FY001, Population at each census 1841 to 2022",
   "Central Statistics Office, PEA15, Annual population change",
   "Ó Gráda, C. (1999). Black '47 and beyond: The Great Irish Famine in history, economy, and memory. Princeton University Press"
  ],
  "exercises": [
   "Which counties have more people today than in 1841, and what do they have in common?",
   "In which years did more people leave than were added by natural increase?",
   "Use women and men separately in 1901: are there more men or more women in the west, and why?"
  ],
  "data": "Read live from the CSO when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source CSO Ireland."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Ireland: the country that lost half its people: a short tour",
   "steps": [
    {
     "title": "Ireland: the country that lost half its people",
     "text": "Two tables of the Central Statistics Office: every census since 1841 for each county, and births, deaths and migration since 1951. Ireland has fewer inhabitants today than before the Great Famine. Which counties recovered, and which never did?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In 1841 more than six and a half million people lived in what is now the Republic of Ireland. The potato blight of 1845 to 1849 killed about a million people on the whole island and drove a million more away, and emigration went on for more than a century. The lowest point came as late as 1961.",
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
      "id": "back"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which counties have more people today than in 1841, and what do they have in common?\n2. In which years did more people leave than were added by natural increase?\n3. Use women and men separately in 1901: are there more men or more women in the west, and why?"
    }
   ]
  }
 }
}
