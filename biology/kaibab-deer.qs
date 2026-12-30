{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "kaibab-deer",
 "title": "Kaibab deer: overshoot and collapse",
 "version": 1,
 "field": "biology",
 "description": "When the predators on the Kaibab plateau were hunted away after 1907, the deer multiplied, ate the plateau bare and then starved. The model is the classic system dynamics teaching case of overshoot and collapse.",
 "assistant": {
  "main_variable": "deer"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Goodman, M. R. (1974). Study Notes in System Dynamics, the Kaibab plateau exercise. Wright-Allen Press",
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
      "deer",
      "stock",
      "4000",
      "births",
      "deaths",
      "",
      "Deer",
      "deer",
      "Deer on the plateau"
     ],
     [
      "predators",
      "stock",
      "500",
      "",
      "hunting",
      "",
      "Predators",
      "predators",
      "Wolves and pumas"
     ],
     [
      "vegetation",
      "stock",
      "355000",
      "regrowth",
      "grazing",
      "",
      "Vegetation",
      "tonnes",
      "Food on the plateau"
     ],
     [
      "births",
      "flow",
      "birth_rate * deer",
      "",
      "",
      "",
      "Deer",
      "deer/year",
      "Fawns born"
     ],
     [
      "food_per_deer",
      "aux",
      "vegetation / MAX(deer, 1) / (need_per_deer * reserve_years)",
      "",
      "",
      "",
      "Deer",
      "",
      "Standing food per deer, against what a deer needs to browse comfortably"
     ],
     [
      "hunger_death_rate",
      "aux",
      "normal_death_rate / MAX(food_effect(food_per_deer), 0.05)",
      "",
      "",
      "",
      "Deer",
      "1/year",
      "Deaths rise steeply when food is short"
     ],
     [
      "kills",
      "aux",
      "kill_per_predator * predators * deer / (deer + 5000)",
      "",
      "",
      "",
      "Predators",
      "deer/year",
      "Deer killed by predators"
     ],
     [
      "deaths",
      "flow",
      "hunger_death_rate * deer + kills",
      "",
      "",
      "",
      "Deer",
      "deer/year",
      "Deaths from hunger and predators"
     ],
     [
      "hunting",
      "flow",
      "IF TIME >= 1907 THEN bounty_rate * predators ELSE 0",
      "",
      "",
      "",
      "Predators",
      "predators/year",
      "Bounty hunting of predators from 1907"
     ],
     [
      "regrowth",
      "flow",
      "regrowth_rate * vegetation * (1 - vegetation / max_vegetation)",
      "",
      "",
      "",
      "Vegetation",
      "tonnes/year",
      "Vegetation grows back"
     ],
     [
      "grazing",
      "flow",
      "MIN(vegetation, deer * need_per_deer * MIN(food_effect(food_per_deer), 1))",
      "",
      "",
      "",
      "Vegetation",
      "tonnes/year",
      "Vegetation eaten"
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
      0.5,
      "Fawns per deer per year"
     ],
     [
      "normal_death_rate",
      0.1,
      "Deaths per deer per year with enough food"
     ],
     [
      "need_per_deer",
      1.5,
      "Food a deer needs per year (tonnes)"
     ],
     [
      "kill_per_predator",
      7.4,
      "Deer one predator kills per year when deer are plentiful"
     ],
     [
      "bounty_rate",
      0.5,
      "Share of the predators shot per year after 1907"
     ],
     [
      "regrowth_rate",
      0.15,
      "Regrowth rate of the vegetation per year"
     ],
     [
      "max_vegetation",
      400000,
      "Most vegetation the plateau holds (tonnes)"
     ],
     [
      "reserve_years",
      10,
      "Years of food a deer needs within reach to browse comfortably"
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
    "rows": [
     [
      "food_effect",
      0,
      0
     ],
     [
      "food_effect",
      0.25,
      0.3
     ],
     [
      "food_effect",
      0.5,
      0.6
     ],
     [
      "food_effect",
      0.75,
      0.85
     ],
     [
      "food_effect",
      1,
      1
     ],
     [
      "food_effect",
      1.5,
      1.1
     ],
     [
      "food_effect",
      2,
      1.15
     ]
    ]
   }
  }
 },
 "variants": {
  "no_bounty": {
   "of": "constants",
   "title": "No bounty hunting",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "bounty_rate"
     },
     "column": "value",
     "value": 0,
     "was": 0.5
    }
   ]
  },
  "hunters": {
   "of": "constants",
   "title": "Bounty, and deer hunting allowed",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "normal_death_rate"
     },
     "column": "value",
     "value": 0.3,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "no_bounty": {
   "title": "No bounty hunting",
   "variants": [
    "no_bounty"
   ]
  },
  "hunters": {
   "title": "Bounty, and deer hunting allowed",
   "variants": [
    "hunters"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "kaibab-deer",
  "title": "Kaibab deer: overshoot and collapse",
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
     "start": 1900,
     "stop": 1950,
     "dt": 0.02,
     "save_every": 12
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Deer, vegetation and predators",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "deer",
      "vegetation",
      "predators"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Deer grow by births and die of predators and hunger. Removing the predators takes away a balancing loop, so the herd grows far above what the vegetation can feed. The vegetation regrows slowly and is eaten faster than it recovers, so when food runs short the herd falls back on a plateau with far less vegetation than before.\n\nThe historical numbers (from 4,000 to perhaps 100,000 deer and back) are disputed (Caughley 1970), but the structure, a renewable resource eaten by a population that lost its control, is a standard lesson. The numbers here are illustrative.\n\nReferences: Goodman, M. R. (1974). Study Notes in System Dynamics, the Kaibab plateau exercise. Wright-Allen Press; Leopold, A. (1943). Deer irruptions. Wisconsin Conservation Bulletin, 8(8), 1–11; Caughley, G. (1970). Eruption of ungulate populations, with emphasis on Himalayan thar in New Zealand. Ecology, 51(1), 53–72\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Deer grow by births and die of predators and hunger. Removing the predators takes away a balancing loop, so the herd grows far above what the vegetation can feed. The vegetation regrows slowly and is eaten faster than it recovers, so when food runs short the herd falls back on a plateau with far less vegetation than before.\n\nThe historical numbers (from 4,000 to perhaps 100,000 deer and back) are disputed (Caughley 1970), but the structure, a renewable resource eaten by a population that lost its control, is a standard lesson. The numbers here are illustrative.",
  "references": [
   "Goodman, M. R. (1974). Study Notes in System Dynamics, the Kaibab plateau exercise. Wright-Allen Press",
   "Leopold, A. (1943). Deer irruptions. Wisconsin Conservation Bulletin, 8(8), 1–11",
   "Caughley, G. (1970). Eruption of ungulate populations, with emphasis on Himalayan thar in New Zealand. Ecology, 51(1), 53–72"
  ],
  "exercises": [
   "When does the herd peak, and how many deer does the plateau feed in 1950 compared with 1900?",
   "Without bounty hunting, does the herd stay stable?",
   "Which loop takes over when the vegetation runs out? Ask the app why the deer change."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Kaibab deer: overshoot and collapse: a short tour",
   "steps": [
    {
     "title": "Kaibab deer: overshoot and collapse",
     "text": "When the predators on the Kaibab plateau were hunted away after 1907, the deer multiplied, ate the plateau bare and then starved. The model is the classic system dynamics teaching case of overshoot and collapse.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Deer grow by births and die of predators and hunger. Removing the predators takes away a balancing loop, so the herd grows far above what the vegetation can feed. The vegetation regrows slowly and is eaten faster than it recovers, so when food runs short the herd falls back on a plateau with far less vegetation than before.",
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
     "ask": "Why does Deer on the plateau [deer] change like this?",
     "object": {
      "type": "chart",
      "variable": "deer"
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
     "text": "Try these:\n\n1. When does the herd peak, and how many deer does the plateau feed in 1950 compared with 1900?\n2. Without bounty hunting, does the herd stay stable?\n3. Which loop takes over when the vegetation runs out? Ask the app why the deer change."
    }
   ]
  }
 }
}
