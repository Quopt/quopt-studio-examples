{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "logistic-growth",
 "title": "Population growth: exponential and logistic",
 "version": 1,
 "field": "biology",
 "description": "Two populations start with ten individuals. One grows without limit, the other runs into the carrying capacity of its environment and levels off in an S-curve.",
 "assistant": {
  "main_variable": "logistic"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Malthus, T. R. (1798). An Essay on the Principle of Population. London",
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
      "exponential",
      "stock",
      "start",
      "growth_exponential",
      "",
      "",
      "Exponential",
      "individuals",
      "Population without limits"
     ],
     [
      "growth_exponential",
      "flow",
      "r * exponential",
      "",
      "",
      "",
      "Exponential",
      "individuals/day",
      "Growth proportional to the population"
     ],
     [
      "logistic",
      "stock",
      "start",
      "growth_logistic",
      "",
      "",
      "Logistic",
      "individuals",
      "Population with a carrying capacity"
     ],
     [
      "growth_logistic",
      "flow",
      "r * logistic * (1 - logistic / capacity)",
      "",
      "",
      "",
      "Logistic",
      "individuals/day",
      "Growth that slows near the carrying capacity"
     ],
     [
      "doubling_time",
      "aux",
      "0.693147 / r",
      "",
      "",
      "",
      "Exponential",
      "days",
      "Doubling time of exponential growth"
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
      "start",
      10,
      "Starting population"
     ],
     [
      "r",
      0.5,
      "Growth rate per day"
     ],
     [
      "capacity",
      500,
      "Carrying capacity K"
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
  "slow": {
   "of": "constants",
   "title": "Half the growth rate",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "r"
     },
     "column": "value",
     "value": 0.25,
     "was": 0.5
    }
   ]
  },
  "bigger_dish": {
   "of": "constants",
   "title": "Twice the carrying capacity",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "capacity"
     },
     "column": "value",
     "value": 1000,
     "was": 500
    }
   ]
  }
 },
 "scenarios": {
  "slow": {
   "title": "Half the growth rate",
   "variants": [
    "slow"
   ]
  },
  "bigger_dish": {
   "title": "Twice the carrying capacity",
   "variants": [
    "bigger_dish"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "logistic-growth",
  "title": "Population growth: exponential and logistic",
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
     "stop": 25,
     "dt": 0.05,
     "save_every": 2
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Exponential and logistic growth",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "logistic",
      "exponential",
      "growth_logistic"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With plenty of food every individual has the same chance to reproduce, so the growth is proportional to the population: dN/dt = r·N, exponential growth with doubling time ln 2 / r (Malthus 1798).\n\nVerhulst (1838) added that growth slows as the population nears the carrying capacity K: dN/dt = r·N·(1 − N/K). The result is an S-shaped (logistic) curve whose growth is fastest at N = K/2. Gause (1934) confirmed it with yeast and Paramecium in the lab. The model runs both curves side by side.\n\nReferences: Malthus, T. R. (1798). An Essay on the Principle of Population. London; Verhulst, P.-F. (1838). Notice sur la loi que la population suit dans son accroissement. Correspondance mathématique et physique, 10, 113–121; Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins; Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 1–2\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "With plenty of food every individual has the same chance to reproduce, so the growth is proportional to the population: dN/dt = r·N, exponential growth with doubling time ln 2 / r (Malthus 1798).\n\nVerhulst (1838) added that growth slows as the population nears the carrying capacity K: dN/dt = r·N·(1 − N/K). The result is an S-shaped (logistic) curve whose growth is fastest at N = K/2. Gause (1934) confirmed it with yeast and Paramecium in the lab. The model runs both curves side by side.",
  "references": [
   "Malthus, T. R. (1798). An Essay on the Principle of Population. London",
   "Verhulst, P.-F. (1838). Notice sur la loi que la population suit dans son accroissement. Correspondance mathématique et physique, 10, 113–121",
   "Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins",
   "Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 1–2"
  ],
  "exercises": [
   "When is the logistic population half the carrying capacity? Is the growth fastest then?",
   "How long does the exponential population take to double? Compare with ln 2 / r.",
   "With twice the carrying capacity, does the population take twice as long to fill it?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Population growth: exponential and logistic: a short tour",
   "steps": [
    {
     "title": "Population growth: exponential and logistic",
     "text": "Two populations start with ten individuals. One grows without limit, the other runs into the carrying capacity of its environment and levels off in an S-curve.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With plenty of food every individual has the same chance to reproduce, so the growth is proportional to the population: dN/dt = r·N, exponential growth with doubling time ln 2 / r (Malthus 1798).",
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
     "ask": "Why does Population with a carrying capacity [individuals] change like this?",
     "object": {
      "type": "chart",
      "variable": "logistic"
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
     "text": "Try these:\n\n1. When is the logistic population half the carrying capacity? Is the growth fastest then?\n2. How long does the exponential population take to double? Compare with ln 2 / r.\n3. With twice the carrying capacity, does the population take twice as long to fill it?"
    }
   ]
  }
 }
}
