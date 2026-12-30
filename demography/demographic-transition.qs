{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "demographic-transition",
 "title": "The demographic transition",
 "version": 1,
 "field": "demography",
 "description": "First death rates fall, thanks to food, hygiene and medicine; birth rates fall a few decades later, as children survive and families choose to have fewer. In between the population booms. The model follows a country through the four stages.",
 "assistant": {
  "main_variable": "population"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), Food for the World (pp. 36–57). University of Chicago Press",
   "embedded": {
    "columns": [
     "name",
     "kind",
     "equation",
     "inflows",
     "outflows",
     "table",
     "group",
     "units",
     "doc"
    ],
    "rows": [
     [
      "population",
      "stock",
      "10",
      "births",
      "deaths",
      "",
      "Population",
      "million",
      "Population"
     ],
     [
      "development",
      "stock",
      "0.01",
      "progress",
      "",
      "",
      "Development",
      "",
      "Development level from 0 to 1 (hygiene, medicine, schooling)"
     ],
     [
      "progress",
      "flow",
      "progress_rate * development * (1 - development)",
      "",
      "",
      "",
      "Development",
      "1/year",
      "Development spreads in an S-curve"
     ],
     [
      "death_rate",
      "aux",
      "high_death - (high_death - low_death) * development",
      "",
      "",
      "",
      "Rates",
      "1/1000/year",
      "Crude death rate"
     ],
     [
      "wanted_birth_rate",
      "aux",
      "low_birth + (high_birth - low_birth) * (death_rate - low_death) / (high_death - low_death)",
      "",
      "",
      "",
      "Rates",
      "1/1000/year",
      "Birth rate that fits current child survival"
     ],
     [
      "birth_rate",
      "aux",
      "DELAY3(wanted_birth_rate, adjustment_time)",
      "",
      "",
      "",
      "Rates",
      "1/1000/year",
      "Crude birth rate: follows survival with a delay"
     ],
     [
      "births",
      "flow",
      "birth_rate / 1000 * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Births"
     ],
     [
      "deaths",
      "flow",
      "death_rate / 1000 * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Deaths"
     ],
     [
      "natural_growth",
      "aux",
      "(birth_rate - death_rate) / 10",
      "",
      "",
      "",
      "Rates",
      "%/year",
      "Natural growth in % per year"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "high_death",
      35,
      "Death rate before the transition (per 1,000)"
     ],
     [
      "low_death",
      9,
      "Death rate after (per 1,000)"
     ],
     [
      "high_birth",
      38,
      "Birth rate before the transition (per 1,000)"
     ],
     [
      "low_birth",
      10,
      "Birth rate after (per 1,000)"
     ],
     [
      "progress_rate",
      0.05,
      "Speed of development"
     ],
     [
      "adjustment_time",
      40,
      "Years before birth rates follow survival"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": []
   }
  }
 },
 "variants": {
  "fast_fertility": {
   "of": "constants",
   "title": "Births follow fast (15 years)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "adjustment_time"
     },
     "column": "value",
     "value": 15,
     "was": 40
    }
   ]
  },
  "fast_development": {
   "of": "constants",
   "title": "Fast development",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "progress_rate"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.05
    }
   ]
  }
 },
 "scenarios": {
  "fast_fertility": {
   "title": "Births follow fast (15 years)",
   "variants": [
    "fast_fertility"
   ]
  },
  "fast_development": {
   "title": "Fast development",
   "variants": [
    "fast_development"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "demographic-transition",
  "title": "The demographic transition",
  "steps": [
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "equations"
    }
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constants"
    }
   },
   {
    "id": "lk",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "tables"
    }
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 1750,
     "stop": 2050,
     "dt": 0.25,
     "save_every": 6
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Birth and death rates through the transition",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "birth_rate",
      "death_rate",
      "natural_growth"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The demographic transition (Thompson 1929, Notestein 1945) describes how countries move from high birth and death rates to low ones. Stage 1: both high, slow growth. Stage 2: deaths fall, births stay high, fast growth. Stage 3: births fall too. Stage 4: both low, slow growth again.\n\nIn the model the death rate falls with development, and the birth rate follows the death rate with a delay of a generation, because parents adjust to the survival of their children slowly. The gap between the two drives a population boom that triples or quadruples the population, as in Europe in the 19th century and in Asia and Africa in the 20th.\n\nReferences: Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), Food for the World (pp. 36–57). University of Chicago Press; Kirk, D. (1996). Demographic transition theory. Population Studies, 50(3), 361–387; Lee, R. (2003). The demographic transition: three centuries of fundamental change. Journal of Economic Perspectives, 17(4), 167–190\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The demographic transition (Thompson 1929, Notestein 1945) describes how countries move from high birth and death rates to low ones. Stage 1: both high, slow growth. Stage 2: deaths fall, births stay high, fast growth. Stage 3: births fall too. Stage 4: both low, slow growth again.\n\nIn the model the death rate falls with development, and the birth rate follows the death rate with a delay of a generation, because parents adjust to the survival of their children slowly. The gap between the two drives a population boom that triples or quadruples the population, as in Europe in the 19th century and in Asia and Africa in the 20th.",
  "references": [
   "Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), Food for the World (pp. 36–57). University of Chicago Press",
   "Kirk, D. (1996). Demographic transition theory. Population Studies, 50(3), 361–387",
   "Lee, R. (2003). The demographic transition: three centuries of fundamental change. Journal of Economic Perspectives, 17(4), 167–190"
  ],
  "exercises": [
   "In which years is natural growth highest? Which stage is that?",
   "By how much does the population grow during the transition?",
   "If birth rates follow in 15 years instead of 40, how much smaller is the final population?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The demographic transition: a short tour",
   "steps": [
    {
     "title": "The demographic transition",
     "text": "First death rates fall, thanks to food, hygiene and medicine; birth rates fall a few decades later, as children survive and families choose to have fewer. In between the population booms. The model follows a country through the four stages.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The demographic transition (Thompson 1929, Notestein 1945) describes how countries move from high birth and death rates to low ones. Stage 1: both high, slow growth. Stage 2: deaths fall, births stay high, fast growth. Stage 3: births fall too. Stage 4: both low, slow growth again.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "Read the result",
     "text": "The app traces why the main variable moves as it does, back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does Population [million] change like this?",
     "object": {
      "type": "chart",
      "variable": "population"
     },
     "needs_run": true
    },
    {
     "title": "Compare the scenarios",
     "text": "Running the model runs the base and every scenario. Compare them with the base.",
     "action": "ask",
     "ask": "Compare the scenarios with the base",
     "object": {
      "type": "scenarios"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. In which years is natural growth highest? Which stage is that?\n2. By how much does the population grow during the transition?\n3. If birth rates follow in 15 years instead of 40, how much smaller is the final population?"
    }
   ]
  }
 }
}
