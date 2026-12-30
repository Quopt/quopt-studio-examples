{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "malthus",
 "title": "Malthus: population against food",
 "version": 1,
 "field": "demography",
 "description": "Population grows geometrically, food only arithmetically, said Malthus in 1798. The model lets both grow and shows how food per person falls until hunger raises deaths and stops the growth: the Malthusian trap.",
 "assistant": {
  "main_variable": "population"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Malthus, T. R. (1798). An Essay on the Principle of Population. J. Johnson, London",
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
      "5",
      "births",
      "deaths",
      "",
      "Population",
      "million",
      "Population"
     ],
     [
      "food",
      "stock",
      "6",
      "food_growth",
      "",
      "",
      "Food",
      "million rations",
      "Food produced per year"
     ],
     [
      "food_growth",
      "flow",
      "food_increment",
      "",
      "",
      "",
      "Food",
      "million rations/year",
      "Food grows arithmetically: a fixed amount each year"
     ],
     [
      "births",
      "flow",
      "birth_rate * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Births: a fixed share of the population"
     ],
     [
      "food_per_person",
      "aux",
      "food / population",
      "",
      "",
      "",
      "Food",
      "rations",
      "Food per person (1 = what a person needs)"
     ],
     [
      "death_rate",
      "aux",
      "IF food_per_person >= 1 THEN base_death_rate ELSE base_death_rate / (food_per_person ^ 6)",
      "",
      "",
      "",
      "Population",
      "1/year",
      "Deaths rise steeply below one ration per person"
     ],
     [
      "deaths",
      "flow",
      "death_rate * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Deaths"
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
      "birth_rate",
      0.035,
      "Births per person per year"
     ],
     [
      "base_death_rate",
      0.02,
      "Deaths per person per year when food is enough"
     ],
     [
      "food_increment",
      0.05,
      "Extra food each year (million rations)"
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
  "more_food": {
   "of": "constants",
   "title": "Food grows twice as fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "food_increment"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.05
    }
   ]
  },
  "fewer_births": {
   "of": "constants",
   "title": "Preventive check: fewer births",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "birth_rate"
     },
     "column": "value",
     "value": 0.025,
     "was": 0.035
    }
   ]
  }
 },
 "scenarios": {
  "more_food": {
   "title": "Food grows twice as fast",
   "variants": [
    "more_food"
   ]
  },
  "fewer_births": {
   "title": "Preventive check: fewer births",
   "variants": [
    "fewer_births"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "malthus",
  "title": "Malthus: population against food",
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
     "start": 0,
     "stop": 300,
     "dt": 0.25,
     "save_every": 6
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Population and food",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "population",
      "food",
      "food_per_person"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Malthus (1798) argued that population, when unchecked, grows geometrically (1, 2, 4, 8, …) while the means of subsistence grow at best arithmetically (1, 2, 3, 4, …). Population must therefore be held down by 'positive checks' (famine, disease) or 'preventive checks' (later marriage).\n\nIn the model, food production rises by a fixed amount each year, while births are a fixed share of the population. Deaths rise steeply when food per person falls below what is needed. Food per person falls until hunger deaths balance the births, just below what a person needs; from then on the population grows only as fast as the food. Income per person stays near subsistence however much food production grows. The industrial revolution broke this trap through technology and falling fertility, the subject of the demographic transition.\n\nReferences: Malthus, T. R. (1798). An Essay on the Principle of Population. J. Johnson, London; Clark, G. (2007). A Farewell to Alms: A Brief Economic History of the World, ch. 2–3. Princeton University Press; Galor, O. (2011). Unified Growth Theory. Princeton University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Malthus (1798) argued that population, when unchecked, grows geometrically (1, 2, 4, 8, …) while the means of subsistence grow at best arithmetically (1, 2, 3, 4, …). Population must therefore be held down by 'positive checks' (famine, disease) or 'preventive checks' (later marriage).\n\nIn the model, food production rises by a fixed amount each year, while births are a fixed share of the population. Deaths rise steeply when food per person falls below what is needed. Food per person falls until hunger deaths balance the births, just below what a person needs; from then on the population grows only as fast as the food. Income per person stays near subsistence however much food production grows. The industrial revolution broke this trap through technology and falling fertility, the subject of the demographic transition.",
  "references": [
   "Malthus, T. R. (1798). An Essay on the Principle of Population. J. Johnson, London",
   "Clark, G. (2007). A Farewell to Alms: A Brief Economic History of the World, ch. 2–3. Princeton University Press",
   "Galor, O. (2011). Unified Growth Theory. Princeton University Press"
  ],
  "exercises": [
   "When does food per person fall to 1, and what happens to growth then?",
   "With twice the food growth, is food per person higher in the long run? Why not?",
   "With fewer births, does the population still hit the food limit?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Malthus: population against food: a short tour",
   "steps": [
    {
     "title": "Malthus: population against food",
     "text": "Population grows geometrically, food only arithmetically, said Malthus in 1798. The model lets both grow and shows how food per person falls until hunger raises deaths and stops the growth: the Malthusian trap.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Malthus (1798) argued that population, when unchecked, grows geometrically (1, 2, 4, 8, …) while the means of subsistence grow at best arithmetically (1, 2, 3, 4, …). Population must therefore be held down by 'positive checks' (famine, disease) or 'preventive checks' (later marriage).",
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
     "text": "Try these:\n\n1. When does food per person fall to 1, and what happens to growth then?\n2. With twice the food growth, is food per person higher in the long run? Why not?\n3. With fewer births, does the population still hit the food limit?"
    }
   ]
  }
 }
}
