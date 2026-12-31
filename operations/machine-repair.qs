{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "machine-repair",
 "title": "Machine repair: how many mechanics?",
 "version": 1,
 "field": "operations",
 "description": "Ten machines run, break down now and then, and wait for one of two mechanics. While they wait, they produce nothing. The model is the classic finite-source queue: how many mechanics are worth paying for? This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "The machines and the money.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "run_hours",
      8
     ],
     [
      "repair_minutes",
      60
     ],
     [
      "wage",
      40
     ],
     [
      "earns",
      100
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "factorials": {
   "title": "Logarithms of factorials",
   "description": "ln(n!) for the exact formula.",
   "embedded": {
    "columns": [
     "f",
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
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "cases": {
   "title": "Mechanics and broken machines",
   "description": "Every combination of a number of mechanics (c) and a number of broken machines (n), with the logarithms of n! and c!.",
   "embedded": {
    "columns": [
     "c",
     "n",
     "ln_n",
     "ln_c"
    ],
    "rows": [
     [
      1,
      0,
      0.0,
      0.0
     ],
     [
      1,
      1,
      0.0,
      0.0
     ],
     [
      1,
      2,
      0.693147181,
      0.0
     ],
     [
      1,
      3,
      1.791759469,
      0.0
     ],
     [
      1,
      4,
      3.17805383,
      0.0
     ],
     [
      1,
      5,
      4.787491743,
      0.0
     ],
     [
      1,
      6,
      6.579251212,
      0.0
     ],
     [
      1,
      7,
      8.525161361,
      0.0
     ],
     [
      1,
      8,
      10.604602903,
      0.0
     ],
     [
      1,
      9,
      12.80182748,
      0.0
     ],
     [
      1,
      10,
      15.104412573,
      0.0
     ],
     [
      1,
      11,
      17.502307846,
      0.0
     ],
     [
      1,
      12,
      19.987214496,
      0.0
     ],
     [
      1,
      13,
      22.552163853,
      0.0
     ],
     [
      1,
      14,
      25.191221183,
      0.0
     ],
     [
      1,
      15,
      27.899271384,
      0.0
     ],
     [
      1,
      16,
      30.671860106,
      0.0
     ],
     [
      1,
      17,
      33.50507345,
      0.0
     ],
     [
      1,
      18,
      36.395445208,
      0.0
     ],
     [
      1,
      19,
      39.339884187,
      0.0
     ],
     [
      1,
      20,
      42.335616461,
      0.0
     ],
     [
      2,
      0,
      0.0,
      0.693147181
     ],
     [
      2,
      1,
      0.0,
      0.693147181
     ],
     [
      2,
      2,
      0.693147181,
      0.693147181
     ],
     [
      2,
      3,
      1.791759469,
      0.693147181
     ],
     [
      2,
      4,
      3.17805383,
      0.693147181
     ],
     [
      2,
      5,
      4.787491743,
      0.693147181
     ],
     [
      2,
      6,
      6.579251212,
      0.693147181
     ],
     [
      2,
      7,
      8.525161361,
      0.693147181
     ],
     [
      2,
      8,
      10.604602903,
      0.693147181
     ],
     [
      2,
      9,
      12.80182748,
      0.693147181
     ],
     [
      2,
      10,
      15.104412573,
      0.693147181
     ],
     [
      2,
      11,
      17.502307846,
      0.693147181
     ],
     [
      2,
      12,
      19.987214496,
      0.693147181
     ],
     [
      2,
      13,
      22.552163853,
      0.693147181
     ],
     [
      2,
      14,
      25.191221183,
      0.693147181
     ],
     [
      2,
      15,
      27.899271384,
      0.693147181
     ],
     [
      2,
      16,
      30.671860106,
      0.693147181
     ],
     [
      2,
      17,
      33.50507345,
      0.693147181
     ],
     [
      2,
      18,
      36.395445208,
      0.693147181
     ],
     [
      2,
      19,
      39.339884187,
      0.693147181
     ],
     [
      2,
      20,
      42.335616461,
      0.693147181
     ],
     [
      3,
      0,
      0.0,
      1.791759469
     ],
     [
      3,
      1,
      0.0,
      1.791759469
     ],
     [
      3,
      2,
      0.693147181,
      1.791759469
     ],
     [
      3,
      3,
      1.791759469,
      1.791759469
     ],
     [
      3,
      4,
      3.17805383,
      1.791759469
     ],
     [
      3,
      5,
      4.787491743,
      1.791759469
     ],
     [
      3,
      6,
      6.579251212,
      1.791759469
     ],
     [
      3,
      7,
      8.525161361,
      1.791759469
     ],
     [
      3,
      8,
      10.604602903,
      1.791759469
     ],
     [
      3,
      9,
      12.80182748,
      1.791759469
     ],
     [
      3,
      10,
      15.104412573,
      1.791759469
     ],
     [
      3,
      11,
      17.502307846,
      1.791759469
     ],
     [
      3,
      12,
      19.987214496,
      1.791759469
     ],
     [
      3,
      13,
      22.552163853,
      1.791759469
     ],
     [
      3,
      14,
      25.191221183,
      1.791759469
     ],
     [
      3,
      15,
      27.899271384,
      1.791759469
     ],
     [
      3,
      16,
      30.671860106,
      1.791759469
     ],
     [
      3,
      17,
      33.50507345,
      1.791759469
     ],
     [
      3,
      18,
      36.395445208,
      1.791759469
     ],
     [
      3,
      19,
      39.339884187,
      1.791759469
     ],
     [
      3,
      20,
      42.335616461,
      1.791759469
     ],
     [
      4,
      0,
      0.0,
      3.17805383
     ],
     [
      4,
      1,
      0.0,
      3.17805383
     ],
     [
      4,
      2,
      0.693147181,
      3.17805383
     ],
     [
      4,
      3,
      1.791759469,
      3.17805383
     ],
     [
      4,
      4,
      3.17805383,
      3.17805383
     ],
     [
      4,
      5,
      4.787491743,
      3.17805383
     ],
     [
      4,
      6,
      6.579251212,
      3.17805383
     ],
     [
      4,
      7,
      8.525161361,
      3.17805383
     ],
     [
      4,
      8,
      10.604602903,
      3.17805383
     ],
     [
      4,
      9,
      12.80182748,
      3.17805383
     ],
     [
      4,
      10,
      15.104412573,
      3.17805383
     ],
     [
      4,
      11,
      17.502307846,
      3.17805383
     ],
     [
      4,
      12,
      19.987214496,
      3.17805383
     ],
     [
      4,
      13,
      22.552163853,
      3.17805383
     ],
     [
      4,
      14,
      25.191221183,
      3.17805383
     ],
     [
      4,
      15,
      27.899271384,
      3.17805383
     ],
     [
      4,
      16,
      30.671860106,
      3.17805383
     ],
     [
      4,
      17,
      33.50507345,
      3.17805383
     ],
     [
      4,
      18,
      36.395445208,
      3.17805383
     ],
     [
      4,
      19,
      39.339884187,
      3.17805383
     ],
     [
      4,
      20,
      42.335616461,
      3.17805383
     ],
     [
      5,
      0,
      0.0,
      4.787491743
     ],
     [
      5,
      1,
      0.0,
      4.787491743
     ],
     [
      5,
      2,
      0.693147181,
      4.787491743
     ],
     [
      5,
      3,
      1.791759469,
      4.787491743
     ],
     [
      5,
      4,
      3.17805383,
      4.787491743
     ],
     [
      5,
      5,
      4.787491743,
      4.787491743
     ],
     [
      5,
      6,
      6.579251212,
      4.787491743
     ],
     [
      5,
      7,
      8.525161361,
      4.787491743
     ],
     [
      5,
      8,
      10.604602903,
      4.787491743
     ],
     [
      5,
      9,
      12.80182748,
      4.787491743
     ],
     [
      5,
      10,
      15.104412573,
      4.787491743
     ],
     [
      5,
      11,
      17.502307846,
      4.787491743
     ],
     [
      5,
      12,
      19.987214496,
      4.787491743
     ],
     [
      5,
      13,
      22.552163853,
      4.787491743
     ],
     [
      5,
      14,
      25.191221183,
      4.787491743
     ],
     [
      5,
      15,
      27.899271384,
      4.787491743
     ],
     [
      5,
      16,
      30.671860106,
      4.787491743
     ],
     [
      5,
      17,
      33.50507345,
      4.787491743
     ],
     [
      5,
      18,
      36.395445208,
      4.787491743
     ],
     [
      5,
      19,
      39.339884187,
      4.787491743
     ],
     [
      5,
      20,
      42.335616461,
      4.787491743
     ],
     [
      6,
      0,
      0.0,
      6.579251212
     ],
     [
      6,
      1,
      0.0,
      6.579251212
     ],
     [
      6,
      2,
      0.693147181,
      6.579251212
     ],
     [
      6,
      3,
      1.791759469,
      6.579251212
     ],
     [
      6,
      4,
      3.17805383,
      6.579251212
     ],
     [
      6,
      5,
      4.787491743,
      6.579251212
     ],
     [
      6,
      6,
      6.579251212,
      6.579251212
     ],
     [
      6,
      7,
      8.525161361,
      6.579251212
     ],
     [
      6,
      8,
      10.604602903,
      6.579251212
     ],
     [
      6,
      9,
      12.80182748,
      6.579251212
     ],
     [
      6,
      10,
      15.104412573,
      6.579251212
     ],
     [
      6,
      11,
      17.502307846,
      6.579251212
     ],
     [
      6,
      12,
      19.987214496,
      6.579251212
     ],
     [
      6,
      13,
      22.552163853,
      6.579251212
     ],
     [
      6,
      14,
      25.191221183,
      6.579251212
     ],
     [
      6,
      15,
      27.899271384,
      6.579251212
     ],
     [
      6,
      16,
      30.671860106,
      6.579251212
     ],
     [
      6,
      17,
      33.50507345,
      6.579251212
     ],
     [
      6,
      18,
      36.395445208,
      6.579251212
     ],
     [
      6,
      19,
      39.339884187,
      6.579251212
     ],
     [
      6,
      20,
      42.335616461,
      6.579251212
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "cases",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Mechanics and broken machines",
    "params": {
     "data": "cases"
    }
   },
   {
    "id": "factorials",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Logarithms of factorials",
    "params": {
     "data": "factorials"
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
    "id": "cases_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "cases.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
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
    "id": "k_machines",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Number of machines",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "limit",
       "rename": "machines"
      }
     ]
    }
   },
   {
    "id": "cases_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the number of machines",
    "inputs": {
     "left": "cases_c.data",
     "right": "k_machines.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "cases_f",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Machines that run",
    "inputs": {
     "data": "cases_k.data"
    },
    "params": {
     "name": "f",
     "expr": "machines - n"
    }
   },
   {
    "id": "cases_l",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the factorial of that",
    "inputs": {
     "left": "cases_f.data",
     "right": "factorials.data"
    },
    "params": {
     "on": [
      "f"
     ],
     "how": "inner"
    }
   },
   {
    "id": "chance_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula of Palm",
    "inputs": {
     "data": "cases_l.data"
    },
    "params": {
     "name": "r",
     "expr": "repair_minutes / (60 * run_hours)"
    }
   },
   {
    "id": "chance_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula of Palm",
    "inputs": {
     "data": "chance_1.data"
    },
    "params": {
     "name": "w",
     "expr": "exp(n * log(r) - ln_factorial - (ln_n if n <= c else ln_c + (n - c) * log(c)))"
    }
   },
   {
    "id": "chance_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula of Palm",
    "inputs": {
     "data": "chance_2.data"
    },
    "params": {
     "name": "wn",
     "expr": "w * n"
    }
   },
   {
    "id": "chance",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The formula of Palm",
    "inputs": {
     "data": "chance_3.data"
    },
    "params": {
     "name": "wq",
     "expr": "w * max(n - c, 0)"
    }
   },
   {
    "id": "per_c",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Per number of mechanics",
    "inputs": {
     "data": "chance.data"
    },
    "params": {
     "group_by": [
      "c"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "w",
       "name": "w"
      },
      {
       "fn": "sum",
       "column": "wn",
       "name": "wn"
      },
      {
       "fn": "sum",
       "column": "wq",
       "name": "wq"
      },
      {
       "fn": "max",
       "column": "machines",
       "name": "machines"
      },
      {
       "fn": "max",
       "column": "earns",
       "name": "earns"
      },
      {
       "fn": "max",
       "column": "wage",
       "name": "wage"
      }
     ]
    }
   },
   {
    "id": "money_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What it yields",
    "inputs": {
     "data": "per_c.data"
    },
    "params": {
     "name": "broken",
     "expr": "wn / w"
    }
   },
   {
    "id": "money_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What it yields",
    "inputs": {
     "data": "money_1.data"
    },
    "params": {
     "name": "waiting",
     "expr": "wq / w"
    }
   },
   {
    "id": "money",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What it yields",
    "inputs": {
     "data": "money_2.data"
    },
    "params": {
     "name": "profit",
     "expr": "earns * (machines - broken) - wage * c"
    }
   },
   {
    "id": "best",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The best number",
    "inputs": {
     "data": "money.data"
    },
    "params": {
     "order_by": "profit",
     "n": 1
    }
   },
   {
    "id": "money_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order",
    "inputs": {
     "data": "money.data"
    },
    "params": {
     "by": [
      {
       "column": "c"
      }
     ]
    }
   },
   {
    "id": "c_broken",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Machines that stand still",
    "inputs": {
     "data": "money_sorted.data"
    },
    "params": {
     "x": "c",
     "primary": [
      "broken"
     ],
     "type": "line",
     "names": [
      {
       "column": "broken",
       "name": "Machines that stand still"
      }
     ],
     "colours": [
      {
       "name": "broken",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Machines that stand still on average, by the number of mechanics"
    }
   },
   {
    "id": "c_profit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Profit, € an hour",
    "inputs": {
     "data": "money_sorted.data"
    },
    "params": {
     "x": "c",
     "primary": [
      "profit"
     ],
     "type": "line",
     "names": [
      {
       "column": "profit",
       "name": "Profit, € an hour"
      }
     ],
     "colours": [
      {
       "name": "profit",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "What the hall earns per hour minus the wages, euros, by the number of mechanics"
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
    "title": "Your number of mechanics",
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
    "title": "Next to your number",
    "inputs": {
     "left": "money.data",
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
    "title": "Your number",
    "inputs": {
     "data": "with_yours.data"
    },
    "params": {
     "name": "apart",
     "expr": "abs(c - capacity)"
    }
   },
   {
    "id": "yours",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Your number",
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
    "title": "Breakdowns and repairs with your choices: the choices next to it",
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
    "title": "Breakdowns and repairs with your choices",
    "inputs": {
     "data": "proc_ready_c.data"
    },
    "params": {
     "name": "duration",
     "expr": "concat('exp(', 60 * run_hours, ')') if step == 'run' else (concat('exp(', repair_minutes, ')') if step == 'repair' else duration)"
    }
   },
   {
    "id": "proc_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Breakdowns and repairs with your choices",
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
     "sources": "src.data",
     "resources": "res.data",
     "processes": "proc_ready.data"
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
    "id": "weeks",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The first hundred hours",
    "inputs": {
     "data": "des.timeline"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "<=",
       "value": 6000
      }
     ]
    }
   },
   {
    "id": "weeks_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Time in hours",
    "inputs": {
     "data": "weeks.data"
    },
    "params": {
     "name": "hour",
     "expr": "time / 60"
    }
   },
   {
    "id": "c_queue",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Broken machines that wait",
    "inputs": {
     "data": "weeks_h.data"
    },
    "params": {
     "x": "hour",
     "primary": [
      "mechanic_queue"
     ],
     "type": "line",
     "names": [
      {
       "column": "mechanic_queue",
       "name": "Broken machines that wait"
      }
     ],
     "colours": [
      {
       "name": "mechanic_queue",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Broken machines waiting for a mechanic, the first 100 hours"
    }
   },
   {
    "id": "mechanic",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The mechanics",
    "inputs": {
     "data": "des.summary"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "resource"
      }
     ]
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "mechanic",
    "label": "Mechanics",
    "cell": {
     "data": "resources",
     "row": {
      "name": "mechanic"
     },
     "column": "capacity"
    },
    "min": 1,
    "max": 6,
    "step": 1,
    "unit": "",
    "note": "Start value 2."
   },
   {
    "id": "machine",
    "label": "Machines",
    "cell": {
     "data": "sources",
     "row": {
      "process": "machine"
     },
     "column": "limit"
    },
    "min": 2,
    "max": 20,
    "step": 1,
    "unit": "",
    "note": "Start value 10."
   },
   {
    "id": "run_hours",
    "label": "Hours between two breakdowns",
    "cell": {
     "data": "choices",
     "row": {
      "name": "run_hours"
     },
     "column": "value"
    },
    "min": 2,
    "max": 40,
    "step": 1,
    "unit": "hours",
    "note": "Start value 8."
   },
   {
    "id": "repair_minutes",
    "label": "Time for a repair",
    "cell": {
     "data": "choices",
     "row": {
      "name": "repair_minutes"
     },
     "column": "value"
    },
    "min": 10,
    "max": 180,
    "step": 5,
    "unit": "minutes",
    "note": "Start value 60."
   },
   {
    "id": "earns",
    "label": "A running machine earns per hour",
    "cell": {
     "data": "choices",
     "row": {
      "name": "earns"
     },
     "column": "value"
    },
    "min": 10,
    "max": 500,
    "step": 10,
    "unit": "euros",
    "note": "Start value 100."
   },
   {
    "id": "wage",
    "label": "A mechanic costs per hour",
    "cell": {
     "data": "choices",
     "row": {
      "name": "wage"
     },
     "column": "value"
    },
    "min": 10,
    "max": 150,
    "step": 5,
    "unit": "euros",
    "note": "Start value 40."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Is a mechanic with nothing to do too expensive?\n\n*This example was made with AI. It is for educational purposes only.*\n\nTen machines run. Each breaks down once in {{choice_row.run_hours | decimals 0 | thousands}} hours and the repair takes an hour. Two mechanics are busy only {{des.summary.utilisation | kind = resource | percent | decimals 0 | thousands}} of the time. The boss sees them drinking coffee and wants to dismiss one. Work out what that costs.\n\n**What you learn here:** why people with slack can be the cheapest choice, and how you weigh waiting against wages."
   },
   {
    "type": "chart",
    "step": "c_queue"
   },
   {
    "type": "text",
    "text": "Most of the time nobody has to wait. But now and then three or four machines break down close together, and then expensive machines stand still."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach machine goes round in a circle: run, break, wait, be repaired, run again. The more machines are broken, the fewer there are left that **can** break. So the queue limits itself: it never gets longer than the number of machines.\n\nThe Swede Conny Palm worked out in 1947 how often each number is broken. The model does it twice: with his formula, and by imitating 400 hours machine by machine.\n\nThen comes the money: a running machine earns {{choice_row.earns | decimals 0 | thousands}} euros an hour, a mechanic costs {{choice_row.wage | decimals 0 | thousands}}."
   },
   {
    "type": "text",
    "text": "## Find the best number\n\nPredict first, then move the sliders.\n\n1. Do what the boss wants: one mechanic. How much does the hall earn less per hour?\n2. When does a third mechanic pay? Raise what a machine earns.\n3. Buy better machines that break down once in 16 hours. How many mechanics do you need then?"
   },
   {
    "type": "sliders",
    "text": "**Machines standing still:** {{yours.broken | decimals 2 | thousands}}, with your choices **{{yours.broken | choices | decimals 2 | thousands}}**\n\n**of which waiting for a mechanic:** {{yours.waiting | decimals 2 | thousands}}, with your choices **{{yours.waiting | choices | decimals 2 | thousands}}**\n\n**Earnings minus wages:** {{yours.profit | decimals 0 | thousands}} euros an hour, with your choices **{{yours.profit | choices | decimals 0 | thousands}} euros an hour**\n\n**Best number of mechanics:** {{best.c | decimals 0 | thousands}}, with your choices **{{best.c | choices | decimals 0 | thousands}}**\n\n**Mechanics busy, in the imitated weeks:** {{mechanic.utilisation | percent | decimals 0 | thousands}}, with your choices **{{mechanic.utilisation | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_profit"
   },
   {
    "type": "chart",
    "step": "c_broken"
   },
   {
    "type": "chart",
    "step": "c_queue"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nTwo mechanics who have time for coffee yield more than one who is always busy. If one person has work all the time, that means that someone or something is waiting all the time. The fire brigade is an extreme case: you hope that they sit still."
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
    "text": "## Work it out yourself\n\n1. **By hand:** ten machines, each broken once in 8 hours, one hour of work. How many hours of repair arise per hour, roughly? *(10 ÷ 9 ≈ 1.1. One mechanic cannot keep up.)*\n2. **By hand:** 0.5 of a machine less standing still, at 100 euros an hour. Is a mechanic of 40 euros worth it? *(Yes: 50 against 40.)*\n3. **Think:** when would you choose more reliable machines instead of more mechanics?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAll machines are alike and old ones do not break down more often. There are always spare parts. Mechanics do not get tired and do not work together on one machine."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Palm, C. (1947). The distribution of repairmen in servicing automatic machines. *Industritidningen Norden*, 75, 75–80, 90–94, 119–123.\n\n**The theory**\n\n- Sztrik, J. [Finite-source queueing systems and their applications](https://irh.inf.unideb.hu/user/jsztrik/education/Slides/fsqs.pdf). Slides of the University of Debrecen.\n\n**Going further**\n\n- Shortle, J. F., Thompson, J. M., Gross, D., & Harris, C. M. (2018). *Fundamentals of Queueing Theory* (5th ed.). Wiley."
   }
  ],
  "questions": [
   {
    "question": "Can the mechanic do something useful while waiting?",
    "answer": "Certainly, and that is what good companies do: maintenance that prevents breakdowns. As long as it can be interrupted."
   },
   {
    "question": "Why does the imitation differ a little from the formula?",
    "answer": "Chance. Four hundred hours is not very long. If you imitate ten times as long, the difference gets smaller."
   },
   {
    "question": "Is this only about machines?",
    "answer": "No. A teacher with twenty pupils who raise their hands, a nurse with ten beds, a server with a hundred users: the same model."
   }
  ],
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
