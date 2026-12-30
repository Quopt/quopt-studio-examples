{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "competition",
 "title": "Competition: two species, one niche",
 "version": 1,
 "field": "biology",
 "description": "Two species compete for the same food. Depending on how strongly each hinders the other, one wins and the other dies out, or both live on together. The model shows Gause's competitive exclusion principle.",
 "assistant": {
  "main_variable": "species_1"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Lotka, A. J. (1925). Elements of Physical Biology. Williams & Wilkins",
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
      "species_1",
      "stock",
      "10",
      "growth_1",
      "",
      "",
      "Species 1",
      "individuals",
      "Species 1"
     ],
     [
      "species_2",
      "stock",
      "10",
      "growth_2",
      "",
      "",
      "Species 2",
      "individuals",
      "Species 2"
     ],
     [
      "growth_1",
      "flow",
      "r1 * species_1 * (k1 - species_1 - alpha * species_2) / k1",
      "",
      "",
      "",
      "Species 1",
      "individuals/day",
      "Growth of species 1, hindered by both"
     ],
     [
      "growth_2",
      "flow",
      "r2 * species_2 * (k2 - species_2 - beta * species_1) / k2",
      "",
      "",
      "",
      "Species 2",
      "individuals/day",
      "Growth of species 2, hindered by both"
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
      "r1",
      0.8,
      "Growth rate of species 1 per day"
     ],
     [
      "r2",
      0.6,
      "Growth rate of species 2 per day"
     ],
     [
      "k1",
      500,
      "Carrying capacity of species 1 alone"
     ],
     [
      "k2",
      400,
      "Carrying capacity of species 2 alone"
     ],
     [
      "alpha",
      0.5,
      "Effect of one individual of species 2 on species 1"
     ],
     [
      "beta",
      0.5,
      "Effect of one individual of species 1 on species 2"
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
  "exclusion": {
   "of": "constants",
   "title": "Strong competition: species 1 wins",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "alpha"
     },
     "column": "value",
     "value": 0.7,
     "was": 0.5
    },
    {
     "match": {
      "name": "beta"
     },
     "column": "value",
     "value": 1.4,
     "was": 0.5
    }
   ]
  },
  "equal": {
   "of": "constants",
   "title": "Complete competitors",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "alpha"
     },
     "column": "value",
     "value": 1,
     "was": 0.5
    },
    {
     "match": {
      "name": "beta"
     },
     "column": "value",
     "value": 1,
     "was": 0.5
    }
   ]
  }
 },
 "scenarios": {
  "exclusion": {
   "title": "Strong competition: species 1 wins",
   "variants": [
    "exclusion"
   ]
  },
  "equal": {
   "title": "Complete competitors",
   "variants": [
    "equal"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "competition",
  "title": "Competition: two species, one niche",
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
     "stop": 80,
     "dt": 0.05,
     "save_every": 8
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two competing species",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species_1",
      "species_2"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The Lotka–Volterra competition model gives each species logistic growth in which the other species also uses up capacity: dN₁/dt = r₁·N₁·(K₁ − N₁ − α·N₂)/K₁ and the same for N₂ with β. α says how much one individual of species 2 counts against species 1.\n\nWhen each species hinders itself more than the other (α < K₁/K₂ and β < K₂/K₁) they coexist; otherwise one wins. Gause (1934) showed it with two Paramecium species: in one tube one always drove the other out. Complete competitors cannot coexist.\n\nReferences: Lotka, A. J. (1925). Elements of Physical Biology. Williams & Wilkins; Volterra, V. (1926). Variazioni e fluttuazioni del numero d'individui in specie animali conviventi. Memorie della Regia Accademia dei Lincei, 2, 31–113; Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins; Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 5\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The Lotka–Volterra competition model gives each species logistic growth in which the other species also uses up capacity: dN₁/dt = r₁·N₁·(K₁ − N₁ − α·N₂)/K₁ and the same for N₂ with β. α says how much one individual of species 2 counts against species 1.\n\nWhen each species hinders itself more than the other (α < K₁/K₂ and β < K₂/K₁) they coexist; otherwise one wins. Gause (1934) showed it with two Paramecium species: in one tube one always drove the other out. Complete competitors cannot coexist.",
  "references": [
   "Lotka, A. J. (1925). Elements of Physical Biology. Williams & Wilkins",
   "Volterra, V. (1926). Variazioni e fluttuazioni del numero d'individui in specie animali conviventi. Memorie della Regia Accademia dei Lincei, 2, 31–113",
   "Gause, G. F. (1934). The Struggle for Existence. Williams & Wilkins",
   "Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 5"
  ],
  "exercises": [
   "Where do the two species settle when they coexist? Solve the two equilibrium equations and compare.",
   "In the strong competition scenario, how long does species 2 last?",
   "Find the value of β at which species 2 can no longer survive."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Competition: two species, one niche: a short tour",
   "steps": [
    {
     "title": "Competition: two species, one niche",
     "text": "Two species compete for the same food. Depending on how strongly each hinders the other, one wins and the other dies out, or both live on together. The model shows Gause's competitive exclusion principle.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The Lotka–Volterra competition model gives each species logistic growth in which the other species also uses up capacity: dN₁/dt = r₁·N₁·(K₁ − N₁ − α·N₂)/K₁ and the same for N₂ with β. α says how much one individual of species 2 counts against species 1.",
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
     "ask": "Why does Species 1 [individuals] change like this?",
     "object": {
      "type": "chart",
      "variable": "species_1"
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
     "text": "Try these:\n\n1. Where do the two species settle when they coexist? Solve the two equilibrium equations and compare.\n2. In the strong competition scenario, how long does species 2 last?\n3. Find the value of β at which species 2 can no longer survive."
    }
   ]
  }
 }
}
