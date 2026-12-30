{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "schelling-segregation",
 "title": "Schelling's segregation model",
 "version": 1,
 "field": "social",
 "description": "Two groups live on a grid. Each person is content as long as at least a third of the neighbours are of their own group, and moves otherwise. Even this mild preference sorts the town into separate neighbourhoods.",
 "data": {
  "agents": {
   "title": "Agents",
   "description": "How many agents start in each state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "count"
    ],
    "rows": [
     [
      "red",
      1100
     ],
     [
      "blue",
      1100
     ],
     [
      "empty",
      300
     ]
    ]
   }
  },
  "rules": {
   "title": "Rules",
   "description": "The chance per step to change state; with a contact state, per neighbour in that state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability",
     "contact"
    ],
    "rows": []
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "schelling-segregation",
  "title": "Schelling's segregation model",
  "steps": [
   {
    "id": "ag",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "agents"
    }
   },
   {
    "id": "ru",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "rules"
    }
   },
   {
    "id": "abm",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Schelling's segregation model",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.34,
     "seed": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Share of like neighbours over time",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "similarity",
      "red",
      "blue"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Schelling (1971) placed two kinds of agents on a checkerboard with empty cells. An agent moves to a random empty cell when the share of like neighbours is below its threshold. With a threshold of only 1/3, so agents are content as a minority, the town ends up strongly segregated: around 75 % or more of neighbours alike.\n\nThe lesson: macro patterns need not reflect micro motives. Mild individual preferences can produce strong collective outcomes, a founding example of agent-based modelling and emergence. The output 'similarity' is the mean share of like neighbours.\n\nReferences: Schelling, T. C. (1971). Dynamic models of segregation. Journal of Mathematical Sociology, 1(2), 143–186; Schelling, T. C. (1978). Micromotives and Macrobehavior. W. W. Norton; Epstein, J. M., & Axtell, R. (1996). Growing Artificial Societies: Social Science from the Bottom Up. MIT Press\n\nData: The model makes its own agents and draws; no observed data.",
  "theory": "Schelling (1971) placed two kinds of agents on a checkerboard with empty cells. An agent moves to a random empty cell when the share of like neighbours is below its threshold. With a threshold of only 1/3, so agents are content as a minority, the town ends up strongly segregated: around 75 % or more of neighbours alike.\n\nThe lesson: macro patterns need not reflect micro motives. Mild individual preferences can produce strong collective outcomes, a founding example of agent-based modelling and emergence. The output 'similarity' is the mean share of like neighbours.",
  "references": [
   "Schelling, T. C. (1971). Dynamic models of segregation. Journal of Mathematical Sociology, 1(2), 143–186",
   "Schelling, T. C. (1978). Micromotives and Macrobehavior. W. W. Norton",
   "Epstein, J. M., & Axtell, R. (1996). Growing Artificial Societies: Social Science from the Bottom Up. MIT Press"
  ],
  "exercises": [
   "Where does the similarity start, and where does it end with a threshold of 1/3?",
   "Set the threshold to 0.5. How segregated does the town become?",
   "Remove most empty cells (counts 1240, 1240, 20). Does segregation still happen?"
  ],
  "data": "The model makes its own agents and draws; no observed data."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Schelling's segregation model: a short tour",
   "steps": [
    {
     "title": "Schelling's segregation model",
     "text": "Two groups live on a grid. Each person is content as long as at least a third of the neighbours are of their own group, and moves otherwise. Even this mild preference sorts the town into separate neighbourhoods.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Schelling (1971) placed two kinds of agents on a checkerboard with empty cells. An agent moves to a random empty cell when the share of like neighbours is below its threshold. With a threshold of only 1/3, so agents are content as a minority, the town ends up strongly segregated: around 75 % or more of neighbours alike.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "abm"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Where does the similarity start, and where does it end with a threshold of 1/3?\n2. Set the threshold to 0.5. How segregated does the town become?\n3. Remove most empty cells (counts 1240, 1240, 20). Does segregation still happen?"
    }
   ]
  }
 }
}
