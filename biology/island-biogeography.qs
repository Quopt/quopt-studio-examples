{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "island-biogeography",
 "title": "Island biogeography: how many species?",
 "version": 1,
 "field": "biology",
 "description": "New species reach an island from the mainland and species on the island die out. The number of species settles where the two balance, and that number depends on the island's size and distance.",
 "assistant": {
  "main_variable": "species"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "MacArthur, R. H., & Wilson, E. O. (1967). The Theory of Island Biogeography. Princeton University Press",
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
      "species",
      "stock",
      "0",
      "immigration",
      "extinction",
      "",
      "Island",
      "species",
      "Species on the island"
     ],
     [
      "immigration",
      "flow",
      "immigration_max * (1 - species / pool)",
      "",
      "",
      "",
      "Island",
      "species/year",
      "New species arriving"
     ],
     [
      "extinction",
      "flow",
      "extinction_max * species / pool",
      "",
      "",
      "",
      "Island",
      "species/year",
      "Species dying out"
     ],
     [
      "equilibrium",
      "aux",
      "pool * immigration_max / (immigration_max + extinction_max)",
      "",
      "",
      "",
      "Island",
      "species",
      "Equilibrium number S*"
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
      "pool",
      100,
      "Species on the mainland"
     ],
     [
      "immigration_max",
      10,
      "Arrivals per year on an empty island (near: high)"
     ],
     [
      "extinction_max",
      15,
      "Extinctions per year if every species were present (small: high)"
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
  "far": {
   "of": "constants",
   "title": "Far island",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "immigration_max"
     },
     "column": "value",
     "value": 3,
     "was": 10
    }
   ]
  },
  "large": {
   "of": "constants",
   "title": "Large island",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "extinction_max"
     },
     "column": "value",
     "value": 5,
     "was": 15
    }
   ]
  }
 },
 "scenarios": {
  "far": {
   "title": "Far island",
   "variants": [
    "far"
   ]
  },
  "large": {
   "title": "Large island",
   "variants": [
    "large"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "island-biogeography",
  "title": "Island biogeography: how many species?",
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
     "stop": 50,
     "dt": 0.05,
     "save_every": 5
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Species on the island",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "species",
      "immigration",
      "extinction",
      "equilibrium"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "MacArthur and Wilson (1963, 1967) explained species numbers on islands by a balance. Immigration falls as the island fills: I = I₀·(1 − S/P), with P the mainland pool. Extinction rises with the number of species: E = E₀·S/P. The equilibrium S* = P·I₀/(I₀ + E₀) has a steady turnover: species keep changing while the number stays.\n\nNear islands get more immigrants (higher I₀) and large islands fewer extinctions (lower E₀), so large, near islands hold the most species. Simberloff and Wilson (1969) tested it by fumigating small mangrove islands and watching the insects come back to the old number.\n\nReferences: MacArthur, R. H., & Wilson, E. O. (1967). The Theory of Island Biogeography. Princeton University Press; Simberloff, D. S., & Wilson, E. O. (1969). Experimental zoogeography of islands: the colonization of empty islands. Ecology, 50(2), 278–296; Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 7\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "MacArthur and Wilson (1963, 1967) explained species numbers on islands by a balance. Immigration falls as the island fills: I = I₀·(1 − S/P), with P the mainland pool. Extinction rises with the number of species: E = E₀·S/P. The equilibrium S* = P·I₀/(I₀ + E₀) has a steady turnover: species keep changing while the number stays.\n\nNear islands get more immigrants (higher I₀) and large islands fewer extinctions (lower E₀), so large, near islands hold the most species. Simberloff and Wilson (1969) tested it by fumigating small mangrove islands and watching the insects come back to the old number.",
  "references": [
   "MacArthur, R. H., & Wilson, E. O. (1967). The Theory of Island Biogeography. Princeton University Press",
   "Simberloff, D. S., & Wilson, E. O. (1969). Experimental zoogeography of islands: the colonization of empty islands. Ecology, 50(2), 278–296",
   "Gotelli, N. J. (2008). A Primer of Ecology (4th ed.). Sinauer, ch. 7"
  ],
  "exercises": [
   "Where does the number settle? Compare with S* = P·I₀/(I₀ + E₀).",
   "Which matters more here: being near or being large?",
   "At equilibrium, how many species arrive and die out per year?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Island biogeography: how many species?: a short tour",
   "steps": [
    {
     "title": "Island biogeography: how many species?",
     "text": "New species reach an island from the mainland and species on the island die out. The number of species settles where the two balance, and that number depends on the island's size and distance.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "MacArthur and Wilson (1963, 1967) explained species numbers on islands by a balance. Immigration falls as the island fills: I = I₀·(1 − S/P), with P the mainland pool. Extinction rises with the number of species: E = E₀·S/P. The equilibrium S* = P·I₀/(I₀ + E₀) has a steady turnover: species keep changing while the number stays.",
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
     "ask": "Why does Species on the island [species] change like this?",
     "object": {
      "type": "chart",
      "variable": "species"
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
     "text": "Try these:\n\n1. Where does the number settle? Compare with S* = P·I₀/(I₀ + E₀).\n2. Which matters more here: being near or being large?\n3. At equilibrium, how many species arrive and die out per year?"
    }
   ]
  }
 }
}
