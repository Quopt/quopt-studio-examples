{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "call-centre",
 "title": "Call centre: how many agents?",
 "version": 1,
 "field": "operations",
 "description": "Calls arrive about every 30 seconds and take four minutes on average. With nine agents callers wait a few minutes; one or two agents more make a big difference. The model shows Erlang's queueing theory at work.",
 "data": {
  "sources": {
   "title": "Arrivals",
   "description": "Where the entities come from: the time between two arrivals.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "interarrival",
     "first",
     "limit",
     "doc"
    ],
    "rows": [
     [
      "call",
      "exp(0.5)",
      0,
      null,
      "A call about every 30 seconds"
     ]
    ]
   }
  },
  "resources": {
   "title": "Resources",
   "description": "Staff, machines and desks with their capacity.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "capacity",
     "doc"
    ],
    "rows": [
     [
      "agent",
      9,
      "Agents on the phones"
     ]
    ]
   }
  },
  "processes": {
   "title": "Processes",
   "description": "The script every entity follows, one row per step.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "step",
     "action",
     "resource",
     "amount",
     "duration",
     "next",
     "probability",
     "doc"
    ],
    "rows": [
     [
      "call",
      "wait",
      "seize",
      "agent",
      1,
      null,
      null,
      null,
      "Wait for a free agent"
     ],
     [
      "call",
      "talk",
      "hold",
      null,
      null,
      "exp(4)",
      null,
      null,
      "Conversation of four minutes on average"
     ],
     [
      "call",
      "hang_up",
      "release",
      "agent",
      1,
      null,
      null,
      null,
      "The agent is free again"
     ]
    ]
   }
  }
 },
 "variants": {
  "eleven": {
   "of": "resources",
   "title": "11 agents",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "agent"
     },
     "column": "capacity",
     "value": 11,
     "was": 9
    }
   ]
  },
  "ten": {
   "of": "resources",
   "title": "10 agents",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "agent"
     },
     "column": "capacity",
     "value": 10,
     "was": 9
    }
   ]
  }
 },
 "scenarios": {
  "eleven": {
   "title": "11 agents",
   "variants": [
    "eleven"
   ]
  },
  "ten": {
   "title": "10 agents",
   "variants": [
    "ten"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "call-centre",
  "title": "Call centre: how many agents?",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sources"
    }
   },
   {
    "id": "res",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "resources"
    }
   },
   {
    "id": "proc",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "processes"
    }
   },
   {
    "id": "des",
    "module": "sim.discrete_event",
    "version": "1.0.0",
    "inputs": {
     "sources": "src.data",
     "resources": "res.data",
     "processes": "proc.data"
    },
    "params": {
     "stop": 480,
     "warmup": 30,
     "seed": 3,
     "save_every": 5,
     "entity": "calls",
     "time_unit": "minute"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Callers waiting and agents busy",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "in_system",
      "agent_queue",
      "agent_busy"
     ]
    }
   },
   {
    "id": "days",
    "module": "sim.replications",
    "version": "1.0.0",
    "title": "20 runs: the mean with a 95 % interval",
    "inputs": {
     "model": "des.summary"
    },
    "params": {
     "replications": 20,
     "seed": 1,
     "outputs": [
      "mean_wait",
      "utilisation"
     ],
     "confidence": 0.95,
     "precision": 0.1
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A call centre is a multi-server queue. With arrival rate λ, service rate μ per agent and c agents, the load is a = λ/μ (Erlang) and the utilisation ρ = a/c. Erlang (1917) derived the chance that a caller has to wait (Erlang C) and the mean wait for exponential arrivals and service times.\n\nWaiting grows steeply as the utilisation nears 100 %: going from 8 to 9 agents (ρ from 100 % to 89 %) cuts the waiting time far more than going from 11 to 12. Large centres are more efficient than small ones at the same service level (economies of scale). The simulation repeats the day 20 times to give the waiting time with a confidence interval.\n\nReferences: Erlang, A. K. (1917). Solution of some problems in the theory of probabilities of significance in automatic telephone exchanges. Elektroteknikeren, 13, 5–13; Gans, N., Koole, G., & Mandelbaum, A. (2003). Telephone call centers: tutorial, review, and research prospects. Manufacturing & Service Operations Management, 5(2), 79–141; Koole, G. (2013). Call Center Optimization. MG Books\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A call centre is a multi-server queue. With arrival rate λ, service rate μ per agent and c agents, the load is a = λ/μ (Erlang) and the utilisation ρ = a/c. Erlang (1917) derived the chance that a caller has to wait (Erlang C) and the mean wait for exponential arrivals and service times.\n\nWaiting grows steeply as the utilisation nears 100 %: going from 8 to 9 agents (ρ from 100 % to 89 %) cuts the waiting time far more than going from 11 to 12. Large centres are more efficient than small ones at the same service level (economies of scale). The simulation repeats the day 20 times to give the waiting time with a confidence interval.",
  "references": [
   "Erlang, A. K. (1917). Solution of some problems in the theory of probabilities of significance in automatic telephone exchanges. Elektroteknikeren, 13, 5–13",
   "Gans, N., Koole, G., & Mandelbaum, A. (2003). Telephone call centers: tutorial, review, and research prospects. Manufacturing & Service Operations Management, 5(2), 79–141",
   "Koole, G. (2013). Call Center Optimization. MG Books"
  ],
  "exercises": [
   "What is the utilisation with 9 agents? Compare with λ/(c·μ) = 2 × 4 / 9.",
   "How much shorter is the wait with 10 agents, and with 11? Is the gain the same?",
   "Your target: 80 % of callers answered within 20 seconds. How many agents do you need?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Call centre: how many agents?: a short tour",
   "steps": [
    {
     "title": "Call centre: how many agents?",
     "text": "Calls arrive about every 30 seconds and take four minutes on average. With nine agents callers wait a few minutes; one or two agents more make a big difference. The model shows Erlang's queueing theory at work.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A call centre is a multi-server queue. With arrival rate λ, service rate μ per agent and c agents, the load is a = λ/μ (Erlang) and the utilisation ρ = a/c. Erlang (1917) derived the chance that a caller has to wait (Erlang C) and the mean wait for exponential arrivals and service times.",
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
      "id": "des"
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
     "text": "Try these:\n\n1. What is the utilisation with 9 agents? Compare with λ/(c·μ) = 2 × 4 / 9.\n2. How much shorter is the wait with 10 agents, and with 11? Is the gain the same?\n3. Your target: 80 % of callers answered within 20 seconds. How many agents do you need?"
    }
   ]
  }
 }
}
