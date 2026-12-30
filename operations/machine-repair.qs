{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "machine-repair",
 "title": "Machine repair: how many mechanics?",
 "version": 1,
 "field": "operations",
 "description": "Ten machines run, break down now and then, and wait for one of two mechanics. While they wait, they produce nothing. The model is the classic finite-source queue: how many mechanics are worth paying for?",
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
      "machine",
      "0.01",
      0,
      10,
      "Ten machines start at once"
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
      "mechanic",
      2,
      "Mechanics"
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
      "machine",
      "run",
      "hold",
      null,
      null,
      "exp(480)",
      null,
      null,
      "Run until it breaks: 8 hours on average"
     ],
     [
      "machine",
      "wait",
      "seize",
      "mechanic",
      1,
      null,
      null,
      null,
      "Broken: wait for a mechanic"
     ],
     [
      "machine",
      "repair",
      "hold",
      null,
      null,
      "exp(60)",
      null,
      null,
      "Repair: one hour on average"
     ],
     [
      "machine",
      "fixed",
      "release",
      "mechanic",
      1,
      null,
      null,
      null,
      "The mechanic is free"
     ],
     [
      "machine",
      "again",
      "goto",
      null,
      null,
      null,
      "run",
      null,
      "Back to work"
     ]
    ]
   }
  }
 },
 "variants": {
  "one_mechanic": {
   "of": "resources",
   "title": "One mechanic",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "mechanic"
     },
     "column": "capacity",
     "value": 1,
     "was": 2
    }
   ]
  },
  "three": {
   "of": "resources",
   "title": "Three mechanics",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "mechanic"
     },
     "column": "capacity",
     "value": 3,
     "was": 2
    }
   ]
  }
 },
 "scenarios": {
  "one_mechanic": {
   "title": "One mechanic",
   "variants": [
    "one_mechanic"
   ]
  },
  "three": {
   "title": "Three mechanics",
   "variants": [
    "three"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "machine-repair",
  "title": "Machine repair: how many mechanics?",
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
     "stop": 24000,
     "warmup": 480,
     "seed": 4,
     "save_every": 60,
     "entity": "machines",
     "time_unit": "minute"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Machines waiting for repair and mechanics busy",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "mechanic_queue",
      "mechanic_busy"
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
  "notes": "In the machine-repair (finite-source) model the customers are the machines themselves. A broken machine leaves the working pool, so the more machines are down, the fewer new breakdowns arrive. Palm (1947) worked out the exact probabilities for exponential run and repair times.\n\nThe trade-off: each extra mechanic costs wages but returns machine hours. With 10 machines, a mean time between failures of 8 hours and a mean repair of 1 hour, two mechanics keep most machines running. In the model each machine is an entity that loops: run, break, wait, get repaired, run again.\n\nReferences: Palm, C. (1947). The distribution of repairmen in servicing automatic machines. Industritidningen Norden, 75, 75–80, 90–94, 119–123; Gross, D., Shortle, J. F., Thompson, J. M., & Harris, C. M. (2008). Fundamentals of Queueing Theory (4th ed.), ch. 2.7. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In the machine-repair (finite-source) model the customers are the machines themselves. A broken machine leaves the working pool, so the more machines are down, the fewer new breakdowns arrive. Palm (1947) worked out the exact probabilities for exponential run and repair times.\n\nThe trade-off: each extra mechanic costs wages but returns machine hours. With 10 machines, a mean time between failures of 8 hours and a mean repair of 1 hour, two mechanics keep most machines running. In the model each machine is an entity that loops: run, break, wait, get repaired, run again.",
  "references": [
   "Palm, C. (1947). The distribution of repairmen in servicing automatic machines. Industritidningen Norden, 75, 75–80, 90–94, 119–123",
   "Gross, D., Shortle, J. F., Thompson, J. M., & Harris, C. M. (2008). Fundamentals of Queueing Theory (4th ed.), ch. 2.7. Wiley"
  ],
  "exercises": [
   "How many machines are waiting on average with two mechanics?",
   "One mechanic costs €40 an hour and a machine earns €100 an hour. Is a second mechanic worth it? A third?",
   "Why does the queue never grow above 10?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Machine repair: how many mechanics?: a short tour",
   "steps": [
    {
     "title": "Machine repair: how many mechanics?",
     "text": "Ten machines run, break down now and then, and wait for one of two mechanics. While they wait, they produce nothing. The model is the classic finite-source queue: how many mechanics are worth paying for?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the machine-repair (finite-source) model the customers are the machines themselves. A broken machine leaves the working pool, so the more machines are down, the fewer new breakdowns arrive. Palm (1947) worked out the exact probabilities for exponential run and repair times.",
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
     "text": "Try these:\n\n1. How many machines are waiting on average with two mechanics?\n2. One mechanic costs €40 an hour and a machine earns €100 an hour. Is a second mechanic worth it? A third?\n3. Why does the queue never grow above 10?"
    }
   ]
  }
 }
}
