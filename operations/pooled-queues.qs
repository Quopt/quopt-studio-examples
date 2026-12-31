{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "pooled-queues",
 "title": "One queue or several: the pooling effect",
 "version": 1,
 "field": "operations",
 "description": "Two counters serve customers in two ways at once: on the left each counter has its own queue and customers pick one at random; on the right one shared queue feeds both counters. Same staff, same customers, very different waiting times. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "How busy the counters are.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "gap",
      1.25
     ],
     [
      "service",
      2
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "busy": {
   "title": "How busy",
   "description": "Share of the time that a counter is busy. One row per point of the curve.",
   "embedded": {
    "columns": [
     "busy"
    ],
    "rows": [
     [
      0.05
     ],
     [
      0.1
     ],
     [
      0.15
     ],
     [
      0.2
     ],
     [
      0.25
     ],
     [
      0.3
     ],
     [
      0.35
     ],
     [
      0.4
     ],
     [
      0.45
     ],
     [
      0.5
     ],
     [
      0.55
     ],
     [
      0.6
     ],
     [
      0.65
     ],
     [
      0.7
     ],
     [
      0.75
     ],
     [
      0.8
     ],
     [
      0.85
     ],
     [
      0.9
     ],
     [
      0.95
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "busy",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "How busy",
    "params": {
     "data": "busy"
    }
   },
   {
    "id": "busy_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "How busy, with your choices",
    "inputs": {
     "left": "busy.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "curve_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by how busy it is",
    "inputs": {
     "data": "busy_c.data"
    },
    "params": {
     "name": "separate",
     "expr": "busy / (1 - busy) * service"
    }
   },
   {
    "id": "curve_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by how busy it is",
    "inputs": {
     "data": "curve_1.data"
    },
    "params": {
     "name": "pooled",
     "expr": "busy ** 2 / (1 - busy ** 2) * service"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by how busy it is",
    "inputs": {
     "data": "curve_2.data"
    },
    "params": {
     "name": "pct",
     "expr": "100 * busy"
    }
   },
   {
    "id": "c_curve",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Waiting by how busy it is",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "pct",
     "primary": [
      "separate",
      "pooled"
     ],
     "type": "lines",
     "names": [
      {
       "column": "separate",
       "name": "Own queue per counter"
      },
      {
       "column": "pooled",
       "name": "One shared queue"
      }
     ],
     "colours": [
      {
       "name": "separate",
       "colour": "orange"
      },
      {
       "name": "pooled",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Average wait, minutes, by how busy the counters are, %"
    }
   },
   {
    "id": "theory_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formulas",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "busy",
     "expr": "service / (2 * gap)"
    }
   },
   {
    "id": "theory_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formulas",
    "inputs": {
     "data": "theory_1.data"
    },
    "params": {
     "name": "separate",
     "expr": "busy / (1 - busy) * service"
    }
   },
   {
    "id": "theory_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formulas",
    "inputs": {
     "data": "theory_2.data"
    },
    "params": {
     "name": "pooled",
     "expr": "busy ** 2 / (1 - busy ** 2) * service"
    }
   },
   {
    "id": "theory",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formulas",
    "inputs": {
     "data": "theory_3.data"
    },
    "params": {
     "name": "times",
     "expr": "separate / pooled"
    }
   },
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sources"
    }
   },
   {
    "id": "src_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Customers with your choices: the choices next to it",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "src_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Customers with your choices",
    "inputs": {
     "data": "src_ready_c.data"
    },
    "params": {
     "name": "interarrival",
     "expr": "concat('exp(', gap, ')')"
    }
   },
   {
    "id": "src_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Customers with your choices",
    "inputs": {
     "data": "src_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "process"
      },
      {
       "column": "interarrival"
      },
      {
       "column": "first"
      },
      {
       "column": "limit"
      },
      {
       "column": "doc"
      }
     ]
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
    "id": "proc_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Service with your choices: the choices next to it",
    "inputs": {
     "left": "proc.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "proc_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Service with your choices",
    "inputs": {
     "data": "proc_ready_c.data"
    },
    "params": {
     "name": "duration",
     "expr": "concat('exp(', service, ')') if action == 'hold' else duration"
    }
   },
   {
    "id": "proc_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Service with your choices",
    "inputs": {
     "data": "proc_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "process"
      },
      {
       "column": "step"
      },
      {
       "column": "action"
      },
      {
       "column": "resource"
      },
      {
       "column": "amount"
      },
      {
       "column": "duration"
      },
      {
       "column": "next"
      },
      {
       "column": "probability"
      },
      {
       "column": "doc"
      }
     ]
    }
   },
   {
    "id": "des",
    "module": "sim.discrete_event",
    "version": "1.0.0",
    "inputs": {
     "sources": "src_ready.data",
     "resources": "res.data",
     "processes": "proc_ready.data"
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
    "id": "two",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting at the two counters together",
    "inputs": {
     "data": "des.timeline"
    },
    "params": {
     "name": "both",
     "expr": "counter_a_queue + counter_b_queue"
    }
   },
   {
    "id": "c_shared",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Waiting, one shared queue",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "shared_queue"
     ],
     "type": "line",
     "names": [
      {
       "column": "shared_queue",
       "name": "Waiting, one shared queue"
      }
     ],
     "colours": [
      {
       "name": "shared_queue",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People waiting in the shared queue, one day"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Waiting, own queue per counter",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "both"
     ],
     "type": "line",
     "names": [
      {
       "column": "both",
       "name": "Waiting, own queue per counter"
      }
     ],
     "colours": [
      {
       "name": "both",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People waiting in the two separate queues together, one day"
    }
   },
   {
    "id": "c_day",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People waiting",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "both",
      "shared_queue"
     ],
     "type": "lines",
     "names": [
      {
       "column": "both",
       "name": "Own queue per counter"
      },
      {
       "column": "shared_queue",
       "name": "One shared queue"
      }
     ],
     "colours": [
      {
       "name": "both",
       "colour": "orange"
      },
      {
       "name": "shared_queue",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People waiting, one day, per 5 minutes"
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
   },
   {
    "id": "of_days",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The averages of all repetitions",
    "inputs": {
     "data": "days.summary"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "process"
      }
     ]
    }
   },
   {
    "id": "mean",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The averages side by side",
    "inputs": {
     "data": "of_days.data"
    },
    "params": {
     "rows": [
      "variable"
     ],
     "key": "name",
     "values": "mean",
     "fn": "first"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "gap",
    "label": "Minutes between two customers",
    "cell": {
     "data": "choices",
     "row": {
      "name": "gap"
     },
     "column": "value"
    },
    "min": 1.05,
    "max": 5,
    "step": 0.05,
    "unit": "",
    "note": "Start value 1.25. Smaller is busier."
   },
   {
    "id": "service",
    "label": "Minutes per customer",
    "cell": {
     "data": "choices",
     "row": {
      "name": "service"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 2,
    "step": 0.1,
    "unit": "",
    "note": "Start value 2."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The other queue is always faster\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo counters. In the first bank everyone chooses a queue. In the second there is one long queue with ribbons, and whoever is in front goes to the first free counter. The same customers, the same staff. In the first bank you wait {{mean.separate | decimals 1 | thousands}} minutes on average, in the second {{mean.pooled | decimals 1 | thousands}}.\n\n**What you learn here:** why one queue for several counters is so much better, and when the difference is largest."
   },
   {
    "type": "chart",
    "step": "c_day"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "text",
    "text": "Look at the second chart. As long as it is quiet, there is little difference in minutes. The busier it gets, the more the lines drift apart."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nWith separate queues this can happen: at counter A four people are waiting, and at counter B someone sits with nothing to do. In that minute work is lost that you never get back. With one queue it cannot happen: if someone waits, both counters are busy.\n\nCustomers come in at random, one every {{choice_row.gap | decimals 2 | thousands}} minutes, and stay about {{choice_row.service | decimals 0 | thousands}} minutes. So each counter is busy {{theory.busy | percent | decimals 0 | thousands}} of the time. For the average wait there are neat formulas, with ρ for how busy it is:\n\n- **separate:** ρ ÷ (1 − ρ) × service time\n- **shared:** ρ² ÷ (1 − ρ²) × service time\n\nThe model imitates both banks side by side as well, twenty days."
   },
   {
    "type": "text",
    "text": "## Make it busier or quieter\n\nPredict first, then move the sliders.\n\n1. Make it quiet: a customer every 4 minutes. How many times longer do you wait with separate queues now? And how many minutes is that?\n2. Make it as busy as you can: 1.05. What do you see?\n3. Which helps more in the bank with separate queues: one shared queue, or serving everyone 20% faster (1.6 minutes)?"
   },
   {
    "type": "sliders",
    "text": "**Own queue per counter, imitated:** {{mean.separate | decimals 1 | thousands}} minutes, with your choices **{{mean.separate | choices | decimals 1 | thousands}} minutes**\n\n**One shared queue, imitated:** {{mean.pooled | decimals 1 | thousands}} minutes, with your choices **{{mean.pooled | choices | decimals 1 | thousands}} minutes**\n\n**Own queue per counter, formula:** {{theory.separate | decimals 1 | thousands}} minutes, with your choices **{{theory.separate | choices | decimals 1 | thousands}} minutes**\n\n**One shared queue, formula:** {{theory.pooled | decimals 1 | thousands}} minutes, with your choices **{{theory.pooled | choices | decimals 1 | thousands}} minutes**\n\n**How many times longer:** {{theory.times | decimals 1 | thousands}}, with your choices **{{theory.times | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "chart",
    "step": "c_shared"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nOne queue costs nothing and more than halves the wait. The gain in minutes is largest when it is busy. That is called the **pooling effect**. And it is fairer too: whoever comes first is helped first."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** ρ = 0.5 and 4 minutes of service. Work out both waits. *(4 and 1.33 minutes.)*\n2. **By hand:** what is ρ with a customer every 2 minutes, two counters and 3 minutes of service? *(3 ÷ 4 = 0.75.)*\n3. **Do it:** time in the supermarket how long you wait in the queue you chose, and how long someone in the queue next to you."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn the first bank people choose blindly. If they looked for the shortest queue, the difference would be much smaller, but the shared queue would still win. Nobody walks away."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Kleinrock, L. (1975). *Queueing Systems, Volume 1: Theory*, chapter 3. Wiley.\n\n**The theory**\n\n- Wilson, G. (2026). [Pooled vs. separate queues](https://third-bit.com/2026/06/02/pooled-vs-separate/). With code.\n\n**Going further**\n\n- Brooker, M. (2025). [Two queues](https://brooker.co.za/blog/2025/03/25/two-queues). An engineer on the same question in computers.\n- Little, J. D. C. (2011). [Little's law as viewed on its 50th anniversary](https://projectproduction.org/journal/reprint-littles-law-as-viewed-on-its-50th-anniversary/). *Operations Research*, 59(3), 536–549."
   }
  ],
  "questions": [
   {
    "question": "Why do supermarkets not do this?",
    "answer": "There you can see which queue is short, and people switch. That helps already. Besides, a trolley takes up a lot of room, and it takes time to walk to a free checkout."
   },
   {
    "question": "Is the other queue really always faster?",
    "answer": "With three queues, the chance that yours is the fastest is only one in three. So usually another one is faster. And you notice that more than the times when you were lucky."
   },
   {
    "question": "Why do the imitated days give less than the formula?",
    "answer": "The formula is for a bank that never closes. Here every day begins with an empty hall, and it takes hours before the queue has reached its normal length."
   }
  ],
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
