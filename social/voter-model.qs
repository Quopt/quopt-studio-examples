{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "voter-model",
 "title": "Voter model: how opinions take over",
 "version": 1,
 "field": "social",
 "description": "People on a grid hold one of two opinions and now and then copy a random neighbour. Without any reason to prefer either opinion, clusters form and grow, and given time one opinion may win everywhere.",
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
      "yes",
      1250
     ],
     [
      "no",
      1250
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
    "rows": [
     [
      "yes",
      "no",
      0.03,
      "no"
     ],
     [
      "no",
      "yes",
      0.03,
      "yes"
     ]
    ]
   }
  }
 },
 "variants": {
  "minority": {
   "of": "agents",
   "title": "Yes starts as a minority (30 %)",
   "key": [
    "state"
   ],
   "changes": [
    {
     "match": {
      "state": "yes"
     },
     "column": "count",
     "value": 750,
     "was": 1250
    },
    {
     "match": {
      "state": "no"
     },
     "column": "count",
     "value": 1750,
     "was": 1250
    }
   ]
  }
 },
 "scenarios": {
  "minority": {
   "title": "Yes starts as a minority (30 %)",
   "variants": [
    "minority"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "voter-model",
  "title": "Voter model: how opinions take over",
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
    "title": "Voter model: how opinions take over",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 300,
     "width": 50,
     "replications": 3,
     "seed": 2
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Opinions over time",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "yes",
      "no"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the voter model (Clifford & Sudbury 1973, Holley & Liggett 1975) each agent adopts the opinion of a randomly chosen neighbour. There is no persuasion and no preference, only imitation.\n\nStill, local agreement grows: clusters of the same opinion form and their boundaries move like random walks. On a finite grid one opinion eventually takes over, and the chance that an opinion wins equals its starting share. It is the simplest model of opinion dynamics and of how consensus can arise without coordination. Here an agent switches with a small chance per neighbour of the other opinion.\n\nReferences: Clifford, P., & Sudbury, A. (1973). A model for spatial conflict. Biometrika, 60(3), 581–588; Holley, R. A., & Liggett, T. M. (1975). Ergodic theorems for weakly interacting infinite systems and the voter model. Annals of Probability, 3(4), 643–663; Castellano, C., Fortunato, S., & Loreto, V. (2009). Statistical physics of social dynamics. Reviews of Modern Physics, 81(2), 591–646\n\nData: The model makes its own agents and draws; no observed data.",
  "theory": "In the voter model (Clifford & Sudbury 1973, Holley & Liggett 1975) each agent adopts the opinion of a randomly chosen neighbour. There is no persuasion and no preference, only imitation.\n\nStill, local agreement grows: clusters of the same opinion form and their boundaries move like random walks. On a finite grid one opinion eventually takes over, and the chance that an opinion wins equals its starting share. It is the simplest model of opinion dynamics and of how consensus can arise without coordination. Here an agent switches with a small chance per neighbour of the other opinion.",
  "references": [
   "Clifford, P., & Sudbury, A. (1973). A model for spatial conflict. Biometrika, 60(3), 581–588",
   "Holley, R. A., & Liggett, T. M. (1975). Ergodic theorems for weakly interacting infinite systems and the voter model. Annals of Probability, 3(4), 643–663",
   "Castellano, C., Fortunato, S., & Loreto, V. (2009). Statistical physics of social dynamics. Reviews of Modern Physics, 81(2), 591–646"
  ],
  "exercises": [
   "Does the number of yes-voters drift, or stay near half?",
   "Look at the final grid of the first run: do you see clusters?",
   "With yes at 30 %, how often does yes win over the replications?"
  ],
  "data": "The model makes its own agents and draws; no observed data."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Voter model: how opinions take over: a short tour",
   "steps": [
    {
     "title": "Voter model: how opinions take over",
     "text": "People on a grid hold one of two opinions and now and then copy a random neighbour. Without any reason to prefer either opinion, clusters form and grow, and given time one opinion may win everywhere.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the voter model (Clifford & Sudbury 1973, Holley & Liggett 1975) each agent adopts the opinion of a randomly chosen neighbour. There is no persuasion and no preference, only imitation.",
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
     "text": "Try these:\n\n1. Does the number of yes-voters drift, or stay near half?\n2. Look at the final grid of the first run: do you see clusters?\n3. With yes at 30 %, how often does yes win over the replications?"
    }
   ]
  }
 }
}
