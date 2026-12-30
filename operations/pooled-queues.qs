{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "pooled-queues",
 "title": "One queue or several: the pooling effect",
 "version": 1,
 "field": "operations",
 "description": "Two counters serve customers in two ways at once: on the left each counter has its own queue and customers pick one at random; on the right one shared queue feeds both counters. Same staff, same customers, very different waiting times.",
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
      "separate",
      "exp(1.25)",
      0,
      null,
      "Customers for the separate queues: one every 1.25 minutes"
     ],
     [
      "pooled",
      "exp(1.25)",
      0,
      null,
      "Customers for the shared queue: one every 1.25 minutes"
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
      "counter_a",
      1,
      "Counter A with its own queue"
     ],
     [
      "counter_b",
      1,
      "Counter B with its own queue"
     ],
     [
      "shared",
      2,
      "Two counters behind one shared queue"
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
      "separate",
      "choose",
      "branch",
      null,
      null,
      null,
      "to_b",
      0.5,
      "Half pick counter B"
     ],
     [
      "separate",
      "queue_a",
      "seize",
      "counter_a",
      1,
      null,
      null,
      null,
      "Queue at counter A"
     ],
     [
      "separate",
      "serve_a",
      "hold",
      null,
      null,
      "exp(2)",
      null,
      null,
      "Service of two minutes on average"
     ],
     [
      "separate",
      "leave_a",
      "release",
      "counter_a",
      1,
      null,
      null,
      null,
      "Counter A is free"
     ],
     [
      "separate",
      "done_a",
      "leave",
      null,
      null,
      null,
      null,
      null,
      "Leave"
     ],
     [
      "separate",
      "to_b",
      "seize",
      "counter_b",
      1,
      null,
      null,
      null,
      "Queue at counter B"
     ],
     [
      "separate",
      "serve_b",
      "hold",
      null,
      null,
      "exp(2)",
      null,
      null,
      "Service of two minutes on average"
     ],
     [
      "separate",
      "leave_b",
      "release",
      "counter_b",
      1,
      null,
      null,
      null,
      "Counter B is free"
     ],
     [
      "pooled",
      "queue",
      "seize",
      "shared",
      1,
      null,
      null,
      null,
      "One queue for both counters"
     ],
     [
      "pooled",
      "serve",
      "hold",
      null,
      null,
      "exp(2)",
      null,
      null,
      "Service of two minutes on average"
     ],
     [
      "pooled",
      "leave",
      "release",
      "shared",
      1,
      null,
      null,
      null,
      "A counter is free"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "pooled-queues",
  "title": "One queue or several: the pooling effect",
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
     "stop": 600,
     "warmup": 60,
     "seed": 5,
     "save_every": 5,
     "entity": "customers",
     "time_unit": "minute"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Separate queues against one shared queue",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "counter_a_queue",
      "counter_b_queue",
      "shared_queue"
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
      "mean_wait"
     ],
     "confidence": 0.95,
     "precision": 0.1
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With separate queues one counter can stand idle while the other has a line. A shared queue never lets that happen: it behaves as one M/M/2 system instead of two M/M/1 systems. At 80 % utilisation the mean wait in an M/M/1 queue is ρ/(1 − ρ) service times = 4; a shared queue for two servers cuts it to about 1.8.\n\nThis pooling effect is why banks, airports and post offices use one snake queue, and why merging resources (beds, call centres, spare parts) pays. The model runs both designs side by side with the same arrival rate.\n\nReferences: Kleinrock, L. (1975). Queueing Systems, vol. 1: Theory, ch. 3. Wiley; Cachon, G., & Terwiesch, C. (2019). Matching Supply with Demand (4th ed.), ch. 9 (the pooling effect). McGraw-Hill; Law, A. M. (2015). Simulation Modeling and Analysis (5th ed.). McGraw-Hill, ch. 1\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "With separate queues one counter can stand idle while the other has a line. A shared queue never lets that happen: it behaves as one M/M/2 system instead of two M/M/1 systems. At 80 % utilisation the mean wait in an M/M/1 queue is ρ/(1 − ρ) service times = 4; a shared queue for two servers cuts it to about 1.8.\n\nThis pooling effect is why banks, airports and post offices use one snake queue, and why merging resources (beds, call centres, spare parts) pays. The model runs both designs side by side with the same arrival rate.",
  "references": [
   "Kleinrock, L. (1975). Queueing Systems, vol. 1: Theory, ch. 3. Wiley",
   "Cachon, G., & Terwiesch, C. (2019). Matching Supply with Demand (4th ed.), ch. 9 (the pooling effect). McGraw-Hill",
   "Law, A. M. (2015). Simulation Modeling and Analysis (5th ed.). McGraw-Hill, ch. 1"
  ],
  "exercises": [
   "Compare the waiting times in the summary per process: separate against pooled.",
   "Theory says about 4 against 1.8 service times at 80 % load. Does the simulation agree?",
   "Make service faster (exp(1.5)). Does the advantage of pooling shrink?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "One queue or several: the pooling effect: a short tour",
   "steps": [
    {
     "title": "One queue or several: the pooling effect",
     "text": "Two counters serve customers in two ways at once: on the left each counter has its own queue and customers pick one at random; on the right one shared queue feeds both counters. Same staff, same customers, very different waiting times.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With separate queues one counter can stand idle while the other has a line. A shared queue never lets that happen: it behaves as one M/M/2 system instead of two M/M/1 systems. At 80 % utilisation the mean wait in an M/M/1 queue is ρ/(1 − ρ) service times = 4; a shared queue for two servers cuts it to about 1.8.",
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
     "title": "Your turn",
     "text": "Try these:\n\n1. Compare the waiting times in the summary per process: separate against pooled.\n2. Theory says about 4 against 1.8 service times at 80 % load. Does the simulation agree?\n3. Make service faster (exp(1.5)). Does the advantage of pooling shrink?"
    }
   ]
  }
 }
}
