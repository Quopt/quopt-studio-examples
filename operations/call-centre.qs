{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "call-centre",
 "title": "Call centre: how many agents?",
 "version": 1,
 "field": "operations",
 "description": "Calls arrive about every 30 seconds and take four minutes on average. With nine agents callers wait a few minutes; one or two agents more make a big difference. The model shows Erlang's queueing theory at work. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "How busy it is.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "calls",
      120
     ],
     [
      "talk",
      4
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "agents": {
   "title": "Numbers of agents",
   "description": "The formula of Erlang for every number of agents. ln_factorial is the logarithm of n!.",
   "embedded": {
    "columns": [
     "n",
     "ln_factorial"
    ],
    "rows": [
     [
      0,
      0.0
     ],
     [
      1,
      0.0
     ],
     [
      2,
      0.693147181
     ],
     [
      3,
      1.791759469
     ],
     [
      4,
      3.17805383
     ],
     [
      5,
      4.787491743
     ],
     [
      6,
      6.579251212
     ],
     [
      7,
      8.525161361
     ],
     [
      8,
      10.604602903
     ],
     [
      9,
      12.80182748
     ],
     [
      10,
      15.104412573
     ],
     [
      11,
      17.502307846
     ],
     [
      12,
      19.987214496
     ],
     [
      13,
      22.552163853
     ],
     [
      14,
      25.191221183
     ],
     [
      15,
      27.899271384
     ],
     [
      16,
      30.671860106
     ],
     [
      17,
      33.50507345
     ],
     [
      18,
      36.395445208
     ],
     [
      19,
      39.339884187
     ],
     [
      20,
      42.335616461
     ],
     [
      21,
      45.380138898
     ],
     [
      22,
      48.471181352
     ],
     [
      23,
      51.606675568
     ],
     [
      24,
      54.784729398
     ],
     [
      25,
      58.003605223
     ],
     [
      26,
      61.261701761
     ],
     [
      27,
      64.557538627
     ],
     [
      28,
      67.889743137
     ],
     [
      29,
      71.257038967
     ],
     [
      30,
      74.658236349
     ],
     [
      31,
      78.092223553
     ],
     [
      32,
      81.557959456
     ],
     [
      33,
      85.054467018
     ],
     [
      34,
      88.580827542
     ],
     [
      35,
      92.136175604
     ],
     [
      36,
      95.719694542
     ],
     [
      37,
      99.330612455
     ],
     [
      38,
      102.968198615
     ],
     [
      39,
      106.631760261
     ],
     [
      40,
      110.320639715
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "agents",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Numbers of agents",
    "params": {
     "data": "agents"
    }
   },
   {
    "id": "agents_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Numbers of agents with your choices",
    "inputs": {
     "left": "agents.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "terms_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula of Erlang",
    "inputs": {
     "data": "agents_c.data"
    },
    "params": {
     "name": "work",
     "expr": "calls / 60 * talk"
    }
   },
   {
    "id": "terms",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula of Erlang",
    "inputs": {
     "data": "terms_1.data"
    },
    "params": {
     "name": "term",
     "expr": "exp(n * log(work) - ln_factorial)"
    }
   },
   {
    "id": "sums",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Added up so far",
    "inputs": {
     "data": "terms.data"
    },
    "params": {
     "order_by": "n",
     "column": "term",
     "function": "running_total",
     "into": "so_far"
    }
   },
   {
    "id": "erlang_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by the number of agents",
    "inputs": {
     "data": "sums.data"
    },
    "params": {
     "name": "all_busy",
     "expr": "term * n / (n - work) / (so_far - term + term * n / (n - work)) if n > work else 0 / 0"
    }
   },
   {
    "id": "erlang_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by the number of agents",
    "inputs": {
     "data": "erlang_1.data"
    },
    "params": {
     "name": "wait",
     "expr": "60 * all_busy * talk / (n - work) if n > work else 0 / 0"
    }
   },
   {
    "id": "erlang_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by the number of agents",
    "inputs": {
     "data": "erlang_2.data"
    },
    "params": {
     "name": "quick",
     "expr": "100 * (1 - all_busy * exp(-(n - work) / (3 * talk))) if n > work else 0 / 0"
    }
   },
   {
    "id": "erlang",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Waiting time by the number of agents",
    "inputs": {
     "data": "erlang_3.data"
    },
    "params": {
     "name": "shown",
     "expr": "wait if wait < 600 else 0 / 0"
    }
   },
   {
    "id": "near",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Up to 24 agents",
    "inputs": {
     "data": "erlang.data"
    },
    "params": {
     "where": [
      {
       "column": "n",
       "op": ">=",
       "value": 1
      },
      {
       "column": "n",
       "op": "<=",
       "value": 24
      }
     ]
    }
   },
   {
    "id": "c_quick",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Answered within 20 seconds, %",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "x": "n",
     "primary": [
      "quick"
     ],
     "type": "line",
     "names": [
      {
       "column": "quick",
       "name": "Answered within 20 seconds, %"
      }
     ],
     "colours": [
      {
       "name": "quick",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Answered within 20 seconds, %, by the number of agents"
    }
   },
   {
    "id": "c_wait",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Average wait, seconds",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "x": "n",
     "primary": [
      "shown"
     ],
     "type": "line",
     "names": [
      {
       "column": "shown",
       "name": "Average wait, seconds"
      }
     ],
     "colours": [
      {
       "name": "shown",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Average wait by the number of agents, seconds (formula of Erlang)"
    }
   },
   {
    "id": "enough_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where 80% is answered within 20 seconds",
    "inputs": {
     "data": "erlang.data"
    },
    "params": {
     "name": "agents",
     "expr": "n if coalesce(quick, 0) >= 80 else 0 / 0"
    }
   },
   {
    "id": "enough",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The smallest number that is enough",
    "inputs": {
     "data": "enough_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "agents",
       "name": "agents"
      }
     ]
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
    "title": "Calls with your choices: the choices next to it",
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
    "title": "Calls with your choices",
    "inputs": {
     "data": "src_ready_c.data"
    },
    "params": {
     "name": "interarrival",
     "expr": "concat('exp(', 60 / calls, ')')"
    }
   },
   {
    "id": "src_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Calls with your choices",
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
    "title": "Your number of agents",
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
    "id": "with_yours",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to your number of agents",
    "inputs": {
     "left": "erlang.data",
     "right": "res_one.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "yours_d",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula for your number of agents",
    "inputs": {
     "data": "with_yours.data"
    },
    "params": {
     "name": "apart",
     "expr": "abs(n - capacity)"
    }
   },
   {
    "id": "yours",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The formula for your number of agents",
    "inputs": {
     "data": "yours_d.data"
    },
    "params": {
     "where": [
      {
       "column": "apart",
       "op": "==",
       "value": 0
      }
     ]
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
    "title": "Conversations with your choices: the choices next to it",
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
    "title": "Conversations with your choices",
    "inputs": {
     "data": "proc_ready_c.data"
    },
    "params": {
     "name": "duration",
     "expr": "concat('exp(', talk, ')') if step == 'talk' else duration"
    }
   },
   {
    "id": "proc_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Conversations with your choices",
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
     "stop": 480,
     "warmup": 30,
     "seed": 3,
     "save_every": 5,
     "entity": "calls",
     "time_unit": "minute"
    }
   },
   {
    "id": "c_queue",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Callers waiting",
    "inputs": {
     "data": "des.timeline"
    },
    "params": {
     "x": "time",
     "primary": [
      "agent_queue"
     ],
     "type": "line",
     "names": [
      {
       "column": "agent_queue",
       "name": "Callers waiting"
      }
     ],
     "colours": [
      {
       "name": "agent_queue",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Callers waiting, in one working day, per 5 minutes"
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
       "column": "name",
       "op": "==",
       "value": "agent"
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
      "name"
     ],
     "key": "variable",
     "values": "mean",
     "fn": "first"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "agent",
    "label": "Agents",
    "cell": {
     "data": "resources",
     "row": {
      "name": "agent"
     },
     "column": "capacity"
    },
    "min": 3,
    "max": 24,
    "step": 1,
    "unit": "",
    "note": "Start value 9."
   },
   {
    "id": "calls",
    "label": "Calls an hour",
    "cell": {
     "data": "choices",
     "row": {
      "name": "calls"
     },
     "column": "value"
    },
    "min": 30,
    "max": 180,
    "step": 5,
    "unit": "",
    "note": "Start value 120."
   },
   {
    "id": "talk",
    "label": "Minutes per call",
    "cell": {
     "data": "choices",
     "row": {
      "name": "talk"
     },
     "column": "value"
    },
    "min": 1,
    "max": 6,
    "step": 0.5,
    "unit": "",
    "note": "Start value 4."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# One more person, and the queue is gone\n\n*This example was made with AI. It is for educational purposes only.*\n\nA call centre gets {{choice_row.calls | decimals 0 | thousands}} calls an hour. A call takes {{choice_row.talk | decimals 0 | thousands}} minutes. That is work for exactly eight people. With nine agents you would say that one is always free. Yet callers wait more than two minutes on average. Where does that queue come from?\n\n**What you learn here:** why a queue arises even with enough staff, why the last bit of slack is so valuable, and how you calculate how many people you need."
   },
   {
    "type": "chart",
    "step": "c_queue"
   },
   {
    "type": "text",
    "text": "One simulated day. Sometimes nobody is waiting for a long time, and then suddenly there are ten or twenty. Nothing special happened. There were just a few calls close together, or a few long ones."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nCalls do not come neatly every half minute, but at random. Conversations do not all take four minutes either. If it is quiet for a moment, agents have nothing to do, and you cannot store that lost time for later. If it is busy, a queue forms.\n\nThe Danish engineer **Erlang** worked this out in 1917 for the telephone exchange of Copenhagen. The amount of work is\n\n**calls per minute × minutes per call** = {{yours.work | decimals 1 | thousands}} people at the same time.\n\nYou always need more than that. The closer to that number, the longer the queue, and it rises ever more steeply. The model does it in two ways: it imitates a working day call by call, twenty times over, and it uses Erlang's formula."
   },
   {
    "type": "text",
    "text": "## Plan the staff\n\nPredict first, then move the sliders.\n\n1. Add one agent: 10. How much of the waiting time remains, according to the formula? And with 11?\n2. How many agents do you need so that 80% of the callers wait less than 20 seconds? That is a common norm.\n3. Halve the number of calls to 60 and take 5 agents. Is a small call centre just as good with the same share of extra people?"
   },
   {
    "type": "sliders",
    "text": "**Average wait, 20 imitated days:** {{mean.mean_wait | decimals 1 | thousands}} minutes, with your choices **{{mean.mean_wait | choices | decimals 1 | thousands}} minutes**\n\n**Average wait, formula:** {{yours.wait | decimals 0 | thousands}} seconds, with your choices **{{yours.wait | choices | decimals 0 | thousands}} seconds**\n\n**Answered within 20 seconds, formula:** {{yours.quick | decimals 0 | thousands}}%, with your choices **{{yours.quick | choices | decimals 0 | thousands}}%**\n\n**Agents needed for 80% within 20 seconds:** {{enough.agents | decimals 0 | thousands}}, with your choices **{{enough.agents | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_wait"
   },
   {
    "type": "chart",
    "step": "c_quick"
   },
   {
    "type": "chart",
    "step": "c_queue"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe first extra agent takes away most of the waiting, the second much less. Slack is therefore not waste: it is what keeps the queue short. And large is easier than small, because in a large group busy and quiet callers cancel each other out."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 90 calls an hour of 6 minutes. For how many people is that work? *(1.5 × 6 = 9.)*\n2. **By hand:** 8 agents' worth of work and 10 agents. What share of the time are they busy? *(80%.)*\n3. **Do it:** count for ten minutes how many people arrive per minute at a counter in a shop. Is it regular?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nCallers here never hang up and never call back. The day has no rush hour, and agents take no breaks. Planners therefore use an extended formula, Erlang A."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Erlang, A. K. (1917). Solution of some problems in the theory of probabilities of significance in automatic telephone exchanges. *Elektroteknikeren*, 13, 5–13.\n\n**The theory**\n\n- Koole, G. [Call Center Mathematics](https://freecomputerbooks.com/Call-Center-Mathematics.html). A free book, written for people who are not mathematicians.\n\n**Going further**\n\n- Gans, N., Koole, G., & Mandelbaum, A. (2003). [Telephone call centers: tutorial, review, and research prospects](https://aviman.technion.ac.il/files/References/Gans-Koole-Mandelbaum-CCReview.pdf). *Manufacturing & Service Operations Management*, 5(2), 79–141."
   }
  ],
  "questions": [
   {
    "question": "Why do the imitated days differ from the formula?",
    "answer": "The formula is about a centre that stays equally busy for ever. A day begins empty and ends after eight hours. Besides, no two days are the same: with nine agents the average wait is one minute on a good day and five on a bad one."
   },
   {
    "question": "What happens with exactly eight agents?",
    "answer": "Then there is no slack left and the queue keeps growing, on average. The formula has no answer. In reality people hang up."
   },
   {
    "question": "Where else does this hold?",
    "answer": "In a hospital with beds, at the checkout, on the motorway and in your computer. A road that is 95% full jams at the smallest disturbance."
   }
  ],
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
