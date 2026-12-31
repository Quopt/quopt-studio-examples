{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "supermarket-des",
 "title": "Supermarket checkout on Saturday",
 "version": 1,
 "assistant": {
  "main_variable": "till_queue"
 },
 "data": {
  "sources": {
   "title": "Arrivals",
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
      "customer",
      "exp(1)",
      0,
      null,
      "Customers reach the tills on average one a minute"
     ]
    ]
   }
  },
  "resources": {
   "title": "Tills",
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
      "till",
      3,
      "Tills that are open"
     ]
    ]
   }
  },
  "processes": {
   "title": "What a customer does",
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
      "customer",
      "queue",
      "seize",
      "till",
      1,
      null,
      null,
      null,
      "Join the queue for a till"
     ],
     [
      "customer",
      "pay",
      "hold",
      null,
      null,
      "exp(2.5)",
      null,
      null,
      "Scanning and paying take 2.5 minutes on average"
     ],
     [
      "customer",
      "leave_till",
      "release",
      "till",
      1,
      null,
      null,
      null,
      "Free the till"
     ],
     [
      "customer",
      "done",
      "leave",
      null,
      null,
      null,
      null,
      null,
      "Leave the shop"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How busy it is, and how long paying takes.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "per_hour",
      60
     ],
     [
      "minutes",
      2.5
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "minutes_": {
   "title": "Minutes of waiting",
   "description": "All bars of the chart.",
   "embedded": {
    "columns": [
     "minute"
    ],
    "rows": [
     [
      0
     ],
     [
      1
     ],
     [
      2
     ],
     [
      3
     ],
     [
      4
     ],
     [
      5
     ],
     [
      6
     ],
     [
      7
     ],
     [
      8
     ],
     [
      9
     ],
     [
      10
     ],
     [
      11
     ],
     [
      12
     ],
     [
      13
     ],
     [
      14
     ],
     [
      15
     ],
     [
      16
     ],
     [
      17
     ],
     [
      18
     ],
     [
      19
     ],
     [
      20
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "four_tills": {
   "of": "resources",
   "title": "Four tills open",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "till"
     },
     "column": "capacity",
     "value": 4,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "four_tills": {
   "title": "four tills",
   "variants": [
    "four_tills"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "supermarket",
  "title": "Supermarket checkout on Saturday",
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
     "expr": "concat('exp(', 60 / per_hour, ')')"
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
    "id": "res_one",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The number of tills",
    "inputs": {
     "data": "res.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "capacity"
      }
     ]
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Your choices and the number of tills",
    "inputs": {
     "left": "choice_row.data",
     "right": "res_one.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "erlang",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The amount of work",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "name": "work",
     "expr": "per_hour / 60 * minutes"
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
    "title": "Paying with your choices: the choices next to it",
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
    "title": "Paying with your choices",
    "inputs": {
     "data": "proc_ready_c.data"
    },
    "params": {
     "name": "duration",
     "expr": "concat('exp(', minutes, ')') if step == 'pay' else duration"
    }
   },
   {
    "id": "proc_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Paying with your choices",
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
     "seed": 11,
     "save_every": 5,
     "entity": "customers",
     "time_unit": "minute"
    }
   },
   {
    "id": "late",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Longer than five minutes",
    "inputs": {
     "data": "des.entities"
    },
    "params": {
     "name": "late",
     "expr": "100 if wait > 5 else 0"
    }
   },
   {
    "id": "late_s",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The customers together",
    "inputs": {
     "data": "late.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "late",
       "name": "late"
      },
      {
       "fn": "count",
       "column": "id",
       "name": "n"
      }
     ]
    }
   },
   {
    "id": "groups",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time in groups",
    "inputs": {
     "data": "des.entities"
    },
    "params": {
     "name": "minute",
     "expr": "min(floor(wait), 20)"
    }
   },
   {
    "id": "group_n",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Customers per minute of waiting",
    "inputs": {
     "data": "groups.data"
    },
    "params": {
     "group_by": [
      "minute"
     ],
     "aggregates": [
      {
       "fn": "count",
       "column": "id",
       "name": "n"
      }
     ]
    }
   },
   {
    "id": "minutes_",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "All minutes",
    "params": {
     "data": "minutes_"
    }
   },
   {
    "id": "wait_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every minute, also without customers",
    "inputs": {
     "left": "minutes_.data",
     "right": "group_n.data"
    },
    "params": {
     "on": [
      "minute"
     ],
     "how": "left"
    }
   },
   {
    "id": "wait_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Zero where there are none",
    "inputs": {
     "data": "wait_j.data"
    },
    "params": {
     "name": "customers",
     "expr": "coalesce(n, 0)"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "in_system",
      "till_queue",
      "till_busy"
     ],
     "title": "Customers at the tills"
    }
   },
   {
    "id": "c_queue",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People waiting",
    "inputs": {
     "data": "des.timeline"
    },
    "params": {
     "x": "time",
     "primary": [
      "till_queue"
     ],
     "type": "line",
     "names": [
      {
       "column": "till_queue",
       "name": "People waiting"
      }
     ],
     "colours": [
      {
       "name": "till_queue",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People waiting, by the minute since opening"
    }
   },
   {
    "id": "c_wait",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Customers",
    "inputs": {
     "data": "wait_h.data"
    },
    "params": {
     "x": "minute",
     "primary": [
      "customers"
     ],
     "type": "column",
     "names": [
      {
       "column": "customers",
       "name": "Customers"
      }
     ],
     "colours": [
      {
       "name": "customers",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Customers, by the number of minutes they wait (20 means: 20 or more)"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "How many tills keep the wait short (STEP_CATALOGUE §9.2)? Random arrivals and payment times make this the textbook M/M/c queue, whose mean wait is known exactly (Erlang C). Written for Quopt Studio; numbers are illustrative."
 },
 "description": "Customers reach the tills at random, one a minute on average. How many tills keep the queue short, and what does the last one cost? This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "till",
    "label": "Tills open",
    "cell": {
     "data": "resources",
     "row": {
      "name": "till"
     },
     "column": "capacity"
    },
    "min": 2,
    "max": 8,
    "step": 1,
    "unit": "",
    "note": "Start value 3."
   },
   {
    "id": "per_hour",
    "label": "Customers per hour",
    "cell": {
     "data": "choices",
     "row": {
      "name": "per_hour"
     },
     "column": "value"
    },
    "min": 20,
    "max": 120,
    "step": 1,
    "unit": "",
    "note": "Start value 60."
   },
   {
    "id": "minutes",
    "label": "Minutes to pay",
    "cell": {
     "data": "choices",
     "row": {
      "name": "minutes"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 5,
    "step": 0.1,
    "unit": "minutes",
    "note": "Start value 2.5."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How many tills on a Saturday?\n\n*This example was made with AI. It is for educational purposes only.*\n\nOn Saturday one customer a minute reaches the tills. Paying takes 2.5 minutes on average. So 2.5 tills would be enough, and three are open. Then why is there a queue of up to {{des.summary.max_queue | name = till | decimals 0 | thousands}} people?\n\n**What you learn here:** why 'just enough' is not enough with queues, and how to check a simulation with a formula."
   },
   {
    "type": "chart",
    "step": "c_queue"
   },
   {
    "type": "text",
    "text": "Often there is hardly a queue. Then a few people come at once, and it takes a very long time before the queue has gone. Afterwards everybody says: they should have opened a till sooner."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe computer imitates one Saturday, customer by customer. When they come and how long paying takes is drawn by lot: mostly short, now and then very long.\n\nThe amount of work is\n\n**customers per minute × minutes per customer** = {{erlang.work | decimals 1 | thousands}} tills\n\nWith three tills there is only half a till to spare. As soon as a queue has formed, only that half works it off. That is why it takes so long.\n\n**Is it right?** For this queue there is an exact formula, by Erlang. With these figures it gives an average wait of 3.5 minutes. The imitated Saturday gives {{des.summary.mean_wait | name = till | decimals 1 | thousands}}."
   },
   {
    "type": "text",
    "text": "## Open a till\n\nPredict first, then move the sliders.\n\n1. Open a fourth till. How much of the waiting is left? And with a fifth?\n2. The shop finds it too expensive. Can faster paying do the same? How many minutes must it take with three tills?\n3. Set the customers to 72 an hour with three tills. That is exactly what they can handle. What happens?"
   },
   {
    "type": "sliders",
    "text": "**Average wait:** {{des.summary.mean_wait | name = till | decimals 1 | thousands}} minutes, with your choices **{{des.summary.mean_wait | name = till | choices | decimals 1 | thousands}} minutes**\n\n**Longest queue:** {{des.summary.max_queue | name = till | decimals 0 | thousands}} people, with your choices **{{des.summary.max_queue | name = till | choices | decimals 0 | thousands}} people**\n\n**Waits longer than 5 minutes:** {{late_s.late | decimals 0 | thousands}}%, with your choices **{{late_s.late | choices | decimals 0 | thousands}}%**\n\n**Tills busy:** {{des.summary.utilisation | name = till | percent | decimals 0 | thousands}}, with your choices **{{des.summary.utilisation | name = till | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_wait"
   },
   {
    "type": "chart",
    "step": "c_queue"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe fourth till takes away nearly all the waiting, and is still busy most of the time. The fifth hardly adds anything. And if there is exactly enough capacity, the queue never goes away: it only grows. A shop that wants its tills always busy lets the customers wait."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 90 customers an hour, 2 minutes each. How much work is that, in tills? *(1.5 × 2 = 3.)*\n2. **By hand:** 3 minutes average wait and one customer a minute. How many people are in the queue on average? *(3: that is Little's law.)*\n3. **Do it:** count in a shop for ten minutes how many people come to pay and how long it takes. How many tills are needed?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nCustomers do not walk away, nobody opens an extra till when it is busy, and it is equally busy all day. There is one queue for all tills."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Erlang, A. K. (1917). Solution of some problems in the theory of probabilities of significance in automatic telephone exchanges. *Post Office Electrical Engineers' Journal*, 10, 189–197.\n\n**The theory**\n\n- Little, J. D. C. (2011). [Little's law as viewed on its 50th anniversary](https://projectproduction.org/journal/reprint-littles-law-as-viewed-on-its-50th-anniversary/). *Operations Research*, 59(3), 536–549.\n\n**Going further**\n\n- Wilson, G. (2026). [Pooled vs. separate queues](https://third-bit.com/2026/06/02/pooled-vs-separate/). One queue or several?\n- The example 'One more person, and the queue is gone' in this collection: the formula for every number of people."
   }
  ],
  "questions": [
   {
    "question": "Why does my queue always go slower?",
    "answer": "With four queues next to each other one of the others is faster three times out of four. You only notice it when it annoys you. One queue for all tills together is fairer, and on average also faster."
   },
   {
    "question": "Why does the simulation match the formula so well?",
    "answer": "Partly luck. Another Saturday can easily give 2 or 6 minutes. The formula is the average of endlessly many Saturdays."
   },
   {
    "question": "Do shops really calculate like this?",
    "answer": "Yes. They look at the hour of the day and the weather, and plan their staff with it. Self-scan tills are cheap extra capacity for the peaks."
   }
  ]
 }
}
