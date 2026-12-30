{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "monty-hall",
 "title": "The Monty Hall problem",
 "version": 1,
 "field": "statistics",
 "description": "A car is behind one of three doors. You pick one, the host opens another door with a goat, and offers you to switch. Should you? Thousands of simulated games settle the argument: switching wins two times out of three.",
 "assistant": {
  "main_variable": "car_door"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Selvin, S. (1975). A problem in probability (letter). The American Statistician, 29(1), 67",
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
      "car_door",
      "aux",
      "IF car < 1 THEN 1 ELSE IF car < 2 THEN 2 ELSE 3",
      "",
      "",
      "",
      "Game",
      "",
      "The door with the car (1, 2 or 3)"
     ],
     [
      "pick_door",
      "aux",
      "IF pick < 1 THEN 1 ELSE IF pick < 2 THEN 2 ELSE 3",
      "",
      "",
      "",
      "Game",
      "",
      "The door you pick first"
     ],
     [
      "stay_wins",
      "aux",
      "IF car_door = pick_door THEN 1 ELSE 0",
      "",
      "",
      "",
      "Game",
      "",
      "1 if staying wins the car"
     ],
     [
      "switch_wins",
      "aux",
      "1 - stay_wins",
      "",
      "",
      "",
      "Game",
      "",
      "1 if switching wins: the host has opened the other goat door"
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
      "car",
      1.5,
      "Drawn uniformly from 0 to 3: which door hides the car"
     ],
     [
      "pick",
      1.5,
      "Drawn uniformly from 0 to 3: your first pick"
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
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "monty-hall",
  "title": "The Monty Hall problem",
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The Monty Hall problem",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "car_door",
      "pick_door",
      "stay_wins"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "2000 random trials",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "car",
       "distribution": "uniform",
       "min": 0,
       "max": 3
      },
      {
       "name": "pick",
       "distribution": "uniform",
       "min": 0,
       "max": 3
      }
     ],
     "runs": 2000,
     "sampling": "random",
     "seed": 7,
     "outputs": [
      "stay_wins",
      "switch_wins"
     ],
     "confidence": 0.95
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Your first pick is right with chance 1/3. The host knows where the car is and always opens a goat door you did not pick, so his choice gives no information about your door: it stays at 1/3. The remaining closed door therefore has chance 2/3.\n\nThe puzzle became famous when Marilyn vos Savant answered it in Parade (1990) and thousands of readers, many with PhDs, wrote that she was wrong. It is a lesson in conditional probability and Bayes' rule, and in how a simulation can convince where an argument does not.\n\nReferences: Selvin, S. (1975). A problem in probability (letter). The American Statistician, 29(1), 67; vos Savant, M. (1990). Ask Marilyn. Parade Magazine, 9 September 1990, 16; Rosenhouse, J. (2009). The Monty Hall Problem. Oxford University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Your first pick is right with chance 1/3. The host knows where the car is and always opens a goat door you did not pick, so his choice gives no information about your door: it stays at 1/3. The remaining closed door therefore has chance 2/3.\n\nThe puzzle became famous when Marilyn vos Savant answered it in Parade (1990) and thousands of readers, many with PhDs, wrote that she was wrong. It is a lesson in conditional probability and Bayes' rule, and in how a simulation can convince where an argument does not.",
  "references": [
   "Selvin, S. (1975). A problem in probability (letter). The American Statistician, 29(1), 67",
   "vos Savant, M. (1990). Ask Marilyn. Parade Magazine, 9 September 1990, 16",
   "Rosenhouse, J. (2009). The Monty Hall Problem. Oxford University Press"
  ],
  "exercises": [
   "What share of the games does switching win? Is it close to 2/3?",
   "Why does the host's choice not change the chance of your first door?",
   "Suppose the host opens a door at random and it happens to show a goat. Is switching still better? (Hint: no, then it is 1/2.)"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The Monty Hall problem: a short tour",
   "steps": [
    {
     "title": "The Monty Hall problem",
     "text": "A car is behind one of three doors. You pick one, the host opens another door with a goat, and offers you to switch. Should you? Thousands of simulated games settle the argument: switching wins two times out of three.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Your first pick is right with chance 1/3. The host knows where the car is and always opens a goat door you did not pick, so his choice gives no information about your door: it stays at 1/3. The remaining closed door therefore has chance 2/3.",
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
     "ask": "Why does The door with the car (1, 2 or 3) change like this?",
     "object": {
      "type": "chart",
      "variable": "car_door"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What share of the games does switching win? Is it close to 2/3?\n2. Why does the host's choice not change the chance of your first door?\n3. Suppose the host opens a door at random and it happens to show a goat. Is switching still better? (Hint: no, then it is 1/2.)"
    }
   ]
  }
 }
}
