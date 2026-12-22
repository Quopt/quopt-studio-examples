{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "owid-fewer-children-die",
 "title": "Our World in Data: fewer children die, and fewer are born",
 "version": 1,
 "field": "institutes",
 "description": "Two series of Our World in Data since 1950: how many children die before their fifth birthday, and how many children a woman has. In country after country both fall: the demographic transition.",
 "assistant": {
  "main_result": "both.data"
 },
 "data": {
  "deaths": {
   "title": "Child mortality since 1950, Our World in Data",
   "owid": {
    "chart": "child-mortality-around-the-world"
   },
   "source": "https://ourworldindata.org/grapher/child-mortality-around-the-world.csv?csvType=full&useColumnShortNames=true#owid",
   "read_only": true,
   "licence": "CC BY 4.0; original figures CC BY 3.0 IGO",
   "attribution": "Source: Our World in Data",
   "description": "Share of newborns who die before the age of five, all countries.",
   "definition": {
    "measure": "Child mortality rate, under five",
    "unit": "% of newborns",
    "method": "UN World Population Prospects 2024, estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "births": {
   "title": "Children per woman since 1950, Our World in Data",
   "owid": {
    "chart": "children-per-woman-un"
   },
   "source": "https://ourworldindata.org/grapher/children-per-woman-un.csv?csvType=full&useColumnShortNames=true#owid",
   "read_only": true,
   "licence": "CC BY 4.0; original figures CC BY 3.0 IGO",
   "attribution": "Source: Our World in Data",
   "description": "Total fertility rate, all countries.",
   "definition": {
    "measure": "Total fertility rate",
    "unit": "live births per woman",
    "method": "UN World Population Prospects 2024, estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "owid-fewer-children-die",
  "title": "Our World in Data: fewer children die, and fewer are born",
  "steps": [
   {
    "id": "deaths",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Child mortality",
    "params": {
     "data": "deaths",
     "columns": [
      "ref_area",
      "country",
      "is_aggregate",
      "year",
      "mortality_rate__sex_all__age_0_4__variant_estimates"
     ]
    }
   },
   {
    "id": "deaths_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "deaths.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "country",
       "rename": ""
      },
      {
       "column": "year",
       "rename": ""
      },
      {
       "column": "mortality_rate__sex_all__age_0_4__variant_estimates",
       "rename": "child_mortality_rate"
      }
     ]
    }
   },
   {
    "id": "deaths_some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Six countries",
    "inputs": {
     "data": "deaths_named.data"
    },
    "params": {
     "where": [
      {
       "column": "country",
       "op": "in",
       "value": [
        "Sweden",
        "United States",
        "Brazil",
        "India",
        "South Korea",
        "Nigeria"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "deaths_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "deaths_some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "child_mortality_rate",
     "fn": "first"
    }
   },
   {
    "id": "deaths_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of time",
    "inputs": {
     "data": "deaths_wide.data"
    },
    "params": {
     "by": [
      {
       "column": "year"
      }
     ]
    }
   },
   {
    "id": "c_deaths",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children who die",
    "inputs": {
     "data": "deaths_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Sweden",
      "United States",
      "Brazil",
      "India",
      "South Korea",
      "Nigeria"
     ],
     "type": "lines",
     "title": "Children who die before their fifth birthday, %, since 1950"
    }
   },
   {
    "id": "births",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Children per woman",
    "params": {
     "data": "births",
     "columns": [
      "ref_area",
      "country",
      "is_aggregate",
      "year",
      "fertility_rate__sex_all__age_all__variant_estimates"
     ]
    }
   },
   {
    "id": "births_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "births.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "country",
       "rename": ""
      },
      {
       "column": "is_aggregate",
       "rename": ""
      },
      {
       "column": "year",
       "rename": ""
      },
      {
       "column": "fertility_rate__sex_all__age_all__variant_estimates",
       "rename": "children_per_woman"
      }
     ]
    }
   },
   {
    "id": "births_some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The same six",
    "inputs": {
     "data": "births_named.data"
    },
    "params": {
     "where": [
      {
       "column": "country",
       "op": "in",
       "value": [
        "Sweden",
        "United States",
        "Brazil",
        "India",
        "South Korea",
        "Nigeria"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "births_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "births_some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "children_per_woman",
     "fn": "first"
    }
   },
   {
    "id": "births_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of time",
    "inputs": {
     "data": "births_wide.data"
    },
    "params": {
     "by": [
      {
       "column": "year"
      }
     ]
    }
   },
   {
    "id": "c_births",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Children who are born",
    "inputs": {
     "data": "births_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Sweden",
      "United States",
      "Brazil",
      "India",
      "South Korea",
      "Nigeria"
     ],
     "type": "lines",
     "title": "Children per woman since 1950"
    }
   },
   {
    "id": "now",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "All countries, 2023",
    "inputs": {
     "data": "births_named.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 2023
      },
      {
       "column": "is_aggregate",
       "op": "==",
       "value": 0
      }
     ],
     "columns": []
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Births and deaths, 2023",
    "inputs": {
     "left": "now.data",
     "right": "deaths_named.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area",
      "year"
     ],
     "suffix": "_deaths"
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of the world",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "region": "ref_area",
     "value": "children_per_woman",
     "level": "country",
     "area": "world",
     "classes": "natural_breaks",
     "n_classes": 6,
     "title": "Children per woman, 2023"
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Both together",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "child_mortality_rate",
     "primary": [
      "children_per_woman"
     ],
     "type": "scatter",
     "title": "Children who die before five (%, across) and children per woman (up), 2023"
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
     "dependent": "children_per_woman",
     "predictors": [
      "child_mortality_rate"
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
       "step": "c_deaths",
       "width": 1,
       "caption": "Children who die before their fifth birthday, %, since 1950"
      },
      {
       "step": "c_births",
       "width": 1,
       "caption": "Children per woman since 1950"
      },
      {
       "step": "map",
       "width": 2,
       "caption": "Children per woman, 2023"
      },
      {
       "step": "c_scatter",
       "width": 2,
       "caption": "Children who die before five (%, across) and children per woman (up), 2023"
      }
     ],
     "columns": 2,
     "title": "Fewer children die, and fewer are born"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Two centuries ago more than a third of all children died before the age of five, in rich countries too. When that changes, families change with it. This is the demographic transition: first mortality falls and the population grows fast, a generation or more later the number of births falls too, and growth slows down.\n\nWhy births follow is still debated. Parents who can trust that their children live need fewer of them; schooling makes children more expensive and gives women other choices; contraception makes it possible. What stands out is the speed. Sweden had most of its transition behind it in 1950; in South Korea more than a third of the children died then, and fewer than one in twenty by 1974.\n\nThe scatter chart compares countries in one year, the lines follow countries over time. That the same pattern shows in both is a strong hint, not a proof, that one thing leads to the other.\n\nReferences: Our World in Data, Child mortality rate: UN, World Population Prospects (2024); Our World in Data, Fertility rate: UN, World Population Prospects (2024); Notestein, F. W. (1945). Population: The long view. In T. W. Schultz (Ed.), Food for the world. University of Chicago Press\n\nData: Read live from Our World in Data when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Our World in Data: CC BY 4.0; the original figures CC BY 3.0 IGO (UN Population Division). The longer series of child mortality on the same site is not used: part of its figures is copyright UNICEF. Map: Natural Earth (public domain).",
  "theory": "Two centuries ago more than a third of all children died before the age of five, in rich countries too. When that changes, families change with it. This is the demographic transition: first mortality falls and the population grows fast, a generation or more later the number of births falls too, and growth slows down.\n\nWhy births follow is still debated. Parents who can trust that their children live need fewer of them; schooling makes children more expensive and gives women other choices; contraception makes it possible. What stands out is the speed. Sweden had most of its transition behind it in 1950; in South Korea more than a third of the children died then, and fewer than one in twenty by 1974.\n\nThe scatter chart compares countries in one year, the lines follow countries over time. That the same pattern shows in both is a strong hint, not a proof, that one thing leads to the other.",
  "references": [
   "Our World in Data, Child mortality rate: UN, World Population Prospects (2024)",
   "Our World in Data, Fertility rate: UN, World Population Prospects (2024)",
   "Notestein, F. W. (1945). Population: The long view. In T. W. Schultz (Ed.), Food for the world. University of Chicago Press"
  ],
  "exercises": [
   "In which decade did South Korea fall below two children per woman, and when Sweden?",
   "Choose your own six countries in the filter steps and the charts.",
   "How many countries have fewer than 2.1 children per woman, the number at which a population keeps its size?"
  ],
  "data": "Read live from Our World in Data when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Our World in Data: CC BY 4.0; the original figures CC BY 3.0 IGO (UN Population Division). The longer series of child mortality on the same site is not used: part of its figures is copyright UNICEF. Map: Natural Earth (public domain)."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Our World in Data: fewer children die, and fewer are born: a short tour",
   "steps": [
    {
     "title": "Our World in Data: fewer children die, and fewer are born",
     "text": "Two series of Our World in Data since 1950: how many children die before their fifth birthday, and how many children a woman has. In country after country both fall: the demographic transition.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Two centuries ago more than a third of all children died before the age of five, in rich countries too. When that changes, families change with it. This is the demographic transition: first mortality falls and the population grows fast, a generation or more later the number of births falls too, and growth slows down.",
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
     "text": "Try these:\n\n1. In which decade did South Korea fall below two children per woman, and when Sweden?\n2. Choose your own six countries in the filter steps and the charts.\n3. How many countries have fewer than 2.1 children per woman, the number at which a population keeps its size?"
    }
   ]
  }
 }
}
