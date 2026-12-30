{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "production-line",
 "title": "Production line: the bottleneck",
 "version": 1,
 "field": "operations",
 "description": "Parts go through cutting, welding and painting. Welding is the slowest station, so work piles up in front of it and the line produces no more than welding can handle. Adding capacity elsewhere does nothing.",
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
      "part",
      "exp(5)",
      0,
      null,
      "A part every 5 minutes"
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
      "cutter",
      1,
      "Cutting machine"
     ],
     [
      "welder",
      1,
      "Welding station: the slowest"
     ],
     [
      "painter",
      1,
      "Paint booth"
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
      "part",
      "wait_cut",
      "seize",
      "cutter",
      1,
      null,
      null,
      null,
      "Wait for the cutter"
     ],
     [
      "part",
      "cut",
      "hold",
      null,
      null,
      "exp(3)",
      null,
      null,
      "Cutting: 3 minutes on average"
     ],
     [
      "part",
      "done_cut",
      "release",
      "cutter",
      1,
      null,
      null,
      null,
      "Cutter free"
     ],
     [
      "part",
      "wait_weld",
      "seize",
      "welder",
      1,
      null,
      null,
      null,
      "Wait for the welder"
     ],
     [
      "part",
      "weld",
      "hold",
      null,
      null,
      "exp(4.5)",
      null,
      null,
      "Welding: 4.5 minutes on average"
     ],
     [
      "part",
      "done_weld",
      "release",
      "welder",
      1,
      null,
      null,
      null,
      "Welder free"
     ],
     [
      "part",
      "wait_paint",
      "seize",
      "painter",
      1,
      null,
      null,
      null,
      "Wait for the paint booth"
     ],
     [
      "part",
      "paint",
      "hold",
      null,
      null,
      "exp(3.5)",
      null,
      null,
      "Painting: 3.5 minutes on average"
     ],
     [
      "part",
      "done_paint",
      "release",
      "painter",
      1,
      null,
      null,
      null,
      "Paint booth free"
     ]
    ]
   }
  }
 },
 "variants": {
  "second_welder": {
   "of": "resources",
   "title": "A second welder",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "welder"
     },
     "column": "capacity",
     "value": 2,
     "was": 1
    }
   ]
  },
  "second_painter": {
   "of": "resources",
   "title": "A second painter",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "painter"
     },
     "column": "capacity",
     "value": 2,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "second_welder": {
   "title": "A second welder",
   "variants": [
    "second_welder"
   ]
  },
  "second_painter": {
   "title": "A second painter",
   "variants": [
    "second_painter"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "production-line",
  "title": "Production line: the bottleneck",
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
     "stop": 2400,
     "warmup": 240,
     "seed": 2,
     "save_every": 10,
     "entity": "parts",
     "time_unit": "minute"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Queues in front of each station",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "welder_queue",
      "cutter_queue",
      "painter_queue",
      "in_system"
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
      "count",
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
  "notes": "A serial line's throughput is set by its bottleneck, the station with the highest utilisation. Little's law ties the averages together: work in process = throughput × lead time. Variability in arrivals and process times adds queues in front of busy stations (Kingman's formula: waiting grows with utilisation/(1 − utilisation) times the variability).\n\nGoldratt's theory of constraints says: find the bottleneck, exploit it, subordinate everything else to it, then elevate it. In the scenarios a second welder doubles the bottleneck's capacity, while a second painter changes almost nothing.\n\nReferences: Goldratt, E. M., & Cox, J. (1984). The Goal. North River Press; Little, J. D. C. (1961). A proof for the queuing formula L = λW. Operations Research, 9(3), 383–387; Hopp, W. J., & Spearman, M. L. (2011). Factory Physics (3rd ed.). Waveland Press, ch. 7–8\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A serial line's throughput is set by its bottleneck, the station with the highest utilisation. Little's law ties the averages together: work in process = throughput × lead time. Variability in arrivals and process times adds queues in front of busy stations (Kingman's formula: waiting grows with utilisation/(1 − utilisation) times the variability).\n\nGoldratt's theory of constraints says: find the bottleneck, exploit it, subordinate everything else to it, then elevate it. In the scenarios a second welder doubles the bottleneck's capacity, while a second painter changes almost nothing.",
  "references": [
   "Goldratt, E. M., & Cox, J. (1984). The Goal. North River Press",
   "Little, J. D. C. (1961). A proof for the queuing formula L = λW. Operations Research, 9(3), 383–387",
   "Hopp, W. J., & Spearman, M. L. (2011). Factory Physics (3rd ed.). Waveland Press, ch. 7–8"
  ],
  "exercises": [
   "Which station has the highest utilisation? Is that where the queue is?",
   "Check Little's law with the summary: work in process against throughput times time in the system.",
   "Compare a second welder with a second painter. Which one pays?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Production line: the bottleneck: a short tour",
   "steps": [
    {
     "title": "Production line: the bottleneck",
     "text": "Parts go through cutting, welding and painting. Welding is the slowest station, so work piles up in front of it and the line produces no more than welding can handle. Adding capacity elsewhere does nothing.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A serial line's throughput is set by its bottleneck, the station with the highest utilisation. Little's law ties the averages together: work in process = throughput × lead time. Variability in arrivals and process times adds queues in front of busy stations (Kingman's formula: waiting grows with utilisation/(1 − utilisation) times the variability).",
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
     "text": "Try these:\n\n1. Which station has the highest utilisation? Is that where the queue is?\n2. Check Little's law with the summary: work in process against throughput times time in the system.\n3. Compare a second welder with a second painter. Which one pays?"
    }
   ]
  }
 }
}
