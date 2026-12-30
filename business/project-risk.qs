{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "project-risk",
 "title": "Project risk: will we finish on time?",
 "version": 1,
 "field": "business",
 "description": "A software project has five tasks on two paths. Each task's duration is uncertain (optimistic, likely, pessimistic). The Monte Carlo step runs the plan 500 times and gives the chance to finish within 40 weeks.",
 "assistant": {
  "main_variable": "finish"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. Operations Research, 7(5), 646–669",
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
      "weeks_planned",
      "stock",
      "0",
      "plan",
      "",
      "",
      "Plan",
      "weeks",
      "Helper: one run is one plan"
     ],
     [
      "plan",
      "flow",
      "1",
      "",
      "",
      "",
      "Plan",
      "weeks",
      "One plan per run"
     ],
     [
      "path_build",
      "aux",
      "design + build + test",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Design, build, test"
     ],
     [
      "path_infra",
      "aux",
      "design + infrastructure + test",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Design, infrastructure, test"
     ],
     [
      "finish",
      "aux",
      "MAX(path_build, path_infra) + rollout",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Project finish: the slowest path plus roll-out"
     ],
     [
      "late",
      "aux",
      "IF finish > deadline THEN 1 ELSE 0",
      "",
      "",
      "",
      "Paths",
      "",
      "1 when the project misses the deadline"
     ],
     [
      "likely_finish",
      "aux",
      "MAX(6 + 16 + 6, 6 + 15 + 6) + 3",
      "",
      "",
      "",
      "Paths",
      "weeks",
      "Finish with the most likely durations"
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
      "design",
      6,
      "Design (weeks; 4, 6, 10)"
     ],
     [
      "build",
      16,
      "Build (weeks; 12, 16, 26)"
     ],
     [
      "infrastructure",
      15,
      "Infrastructure (weeks; 10, 15, 24)"
     ],
     [
      "test",
      6,
      "Test (weeks; 4, 6, 10)"
     ],
     [
      "rollout",
      3,
      "Roll-out (weeks; 2, 3, 6)"
     ],
     [
      "deadline",
      40,
      "Deadline (weeks)"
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
  "id": "project-risk",
  "title": "Project risk: will we finish on time?",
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
    "title": "One plan with the most likely durations",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "finish",
      "late"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "500 plans with uncertain durations",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "design",
       "distribution": "triangular",
       "min": 4,
       "mode": 6,
       "max": 10
      },
      {
       "name": "build",
       "distribution": "triangular",
       "min": 12,
       "mode": 16,
       "max": 26
      },
      {
       "name": "infrastructure",
       "distribution": "triangular",
       "min": 10,
       "mode": 15,
       "max": 24
      },
      {
       "name": "test",
       "distribution": "triangular",
       "min": 4,
       "mode": 6,
       "max": 10
      },
      {
       "name": "rollout",
       "distribution": "triangular",
       "min": 2,
       "mode": 3,
       "max": 6
      }
     ],
     "runs": 500,
     "sampling": "latin_hypercube",
     "seed": 1,
     "outputs": [
      "finish",
      "late"
     ],
     "confidence": 0.95
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "PERT (Malcolm et al. 1959) gave every task three estimates and used the critical path, the longest chain of dependent tasks, to plan. Adding up the most likely durations underestimates the project: uncertainty on parallel paths makes the finish later on average, because the project waits for whichever path is slowest (merge bias).\n\nMonte Carlo simulation draws every duration from a triangular distribution and computes the finish each time. The result is a distribution of finish dates and the chance to meet a deadline. The sensitivity output shows which task drives the risk.\n\nReferences: Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. Operations Research, 7(5), 646–669; Vose, D. (2008). Risk Analysis: A Quantitative Guide (3rd ed.), ch. 19. Wiley; Project Management Institute (2021). A Guide to the Project Management Body of Knowledge (7th ed.)\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "PERT (Malcolm et al. 1959) gave every task three estimates and used the critical path, the longest chain of dependent tasks, to plan. Adding up the most likely durations underestimates the project: uncertainty on parallel paths makes the finish later on average, because the project waits for whichever path is slowest (merge bias).\n\nMonte Carlo simulation draws every duration from a triangular distribution and computes the finish each time. The result is a distribution of finish dates and the chance to meet a deadline. The sensitivity output shows which task drives the risk.",
  "references": [
   "Malcolm, D. G., Roseboom, J. H., Clark, C. E., & Fazar, W. (1959). Application of a technique for research and development program evaluation. Operations Research, 7(5), 646–669",
   "Vose, D. (2008). Risk Analysis: A Quantitative Guide (3rd ed.), ch. 19. Wiley",
   "Project Management Institute (2021). A Guide to the Project Management Body of Knowledge (7th ed.)"
  ],
  "exercises": [
   "The most likely durations give 31 weeks. What is the mean finish in the simulation, and why is it later?",
   "What is the chance of missing the 40-week deadline?",
   "Which task matters most for the finish (sensitivity)? Where would you add people?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Project risk: will we finish on time?: a short tour",
   "steps": [
    {
     "title": "Project risk: will we finish on time?",
     "text": "A software project has five tasks on two paths. Each task's duration is uncertain (optimistic, likely, pessimistic). The Monte Carlo step runs the plan 500 times and gives the chance to finish within 40 weeks.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "PERT (Malcolm et al. 1959) gave every task three estimates and used the critical path, the longest chain of dependent tasks, to plan. Adding up the most likely durations underestimates the project: uncertainty on parallel paths makes the finish later on average, because the project waits for whichever path is slowest (merge bias).",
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
     "ask": "Why does Project finish: the slowest path plus roll-out [weeks] change like this?",
     "object": {
      "type": "chart",
      "variable": "finish"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. The most likely durations give 31 weeks. What is the mean finish in the simulation, and why is it later?\n2. What is the chance of missing the 40-week deadline?\n3. Which task matters most for the finish (sensitivity)? Where would you add people?"
    }
   ]
  }
 }
}
