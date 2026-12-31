{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "telecom-fraud",
 "title": "Fraud that keeps changing",
 "version": 1,
 "field": "advanced",
 "description": "A fictional American phone company against fraud that keeps changing. A year, day by day: circles of fraud grow on a map of the states, cards move over the boards of the three lines of defence, and new tricks appear when a check works. Then: where does the next dollar do the most? This example was made with AI. Fictional, for educational use only. The company, its people, its fraud cases and its losses do not exist.",
 "assistant": {
  "main_result": "run.summary"
 },
 "data": {
  "threats": {
   "title": "Threats",
   "description": "The eleven tricks: what happens, how it shows without a check, how many tries, how much per try and what it is worth.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made up for this example",
   "embedded": {
    "columns": [
     "threat",
     "how",
     "sign",
     "weight",
     "opens",
     "tries_min",
     "tries_max",
     "gap",
     "size_min",
     "size_max",
     "value",
     "found_after",
     "inside",
     "tip_days",
     "feeds",
     "report",
     "cap",
     "cap_customers"
    ],
    "rows": [
     [
      "Many phones to one address",
      "stolen identities are used to order phones, all to one address",
      "Unpaid bills of customers who say they never ordered",
      1,
      0,
      6,
      12,
      1,
      1,
      1,
      900,
      50,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "Recruited account holders",
      "people are pressured to sign contracts, all paid from one bank account",
      "Unpaid bills, and a customer who was forced to sign",
      1,
      0,
      6,
      12,
      1,
      1,
      1,
      900,
      50,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "Hacked office phones",
      "hacked office exchanges call expensive numbers at night",
      "A company disputes its phone bill",
      1,
      0,
      3,
      12,
      1,
      150,
      235,
      5,
      30,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "Misled help desk",
      "a caller who poses as the IT desk gets access to customer records and copies them",
      "Customer records turn up for sale",
      0.3,
      null,
      2,
      6,
      1,
      500,
      1100,
      1,
      25,
      0,
      null,
      "Account takeover",
      1,
      null,
      null
     ],
     [
      "Account takeover",
      "with stolen records they pose as a customer, change the address and order a phone",
      "A customer gets a bill for a phone they never ordered",
      1,
      null,
      4,
      9,
      2,
      1,
      1,
      900,
      14,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "Call shops on false names",
      "a line on a false name sells cheap calls to passers-by, and the bill is never paid",
      "A very high first bill that nobody pays",
      1,
      null,
      15,
      40,
      1,
      280,
      450,
      1,
      45,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "SIM swap",
      "a customer's number moves to their SIM card, with the codes of the bank",
      "Customers lose their signal, then money",
      1,
      null,
      4,
      9,
      1,
      12,
      30,
      100,
      4,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "SIM cards from smart devices",
      "SIM cards from chargers and lifts are used for huge amounts of data",
      "A charger company disputes its data bill",
      1,
      null,
      20,
      60,
      1,
      36,
      58,
      5,
      35,
      0,
      null,
      null,
      0,
      null,
      null
     ],
     [
      "Empty companies",
      "a brand-new company orders phones for staff it does not have",
      "A new business customer cannot be reached",
      1,
      null,
      3,
      5,
      3,
      3,
      6,
      900,
      50,
      0,
      null,
      null,
      0,
      3,
      0.31
     ],
     [
      "Stealing technicians",
      "technicians book out more equipment than they install and sell the rest",
      "A colleague reports equipment offered for sale",
      5,
      null,
      25,
      40,
      7,
      250,
      700,
      1,
      null,
      1,
      365,
      null,
      0,
      null,
      null
     ],
     [
      "Staff discount for family",
      "colleagues approve each other's orders with a large staff discount, for resale",
      "A colleague reports that discounts are traded",
      3,
      null,
      40,
      90,
      2,
      1,
      1,
      400,
      null,
      1,
      365,
      null,
      0,
      null,
      null
     ]
    ]
   }
  },
  "checks": {
   "title": "Checks",
   "description": "The check for each trick: how far it looks back, from which size it makes a case, and how many honest customers it sees.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made up for this example",
   "embedded": {
    "columns": [
     "threat",
     "check",
     "department",
     "text",
     "look_back",
     "limit",
     "live",
     "holds",
     "split",
     "honest_per_day",
     "honest_mean",
     "lines"
    ],
    "rows": [
     [
      "Many phones to one address",
      "Delivery address check",
      "Supply chain",
      "{n} orders to one address in two weeks",
      14,
      4,
      1,
      1,
      0,
      6,
      0.75,
      3
     ],
     [
      "Recruited account holders",
      "Shared bank account check",
      "Finance",
      "{n} contracts from one bank account in two weeks",
      14,
      4,
      0,
      1,
      0,
      6,
      0.75,
      3
     ],
     [
      "Hacked office phones",
      "Night calls check",
      "Network",
      "{n} minutes to premium numbers in one night",
      1,
      120,
      1,
      1,
      1,
      12,
      30,
      10
     ],
     [
      "Misled help desk",
      "Customer record access check",
      "IT and data",
      "one employee opened {n} records without a call",
      1,
      400,
      0,
      0,
      0,
      1,
      250,
      3
     ],
     [
      "Account takeover",
      "Upgrade after address change check",
      "Customer service",
      "new phone within a week after an address change",
      7,
      1,
      0,
      1,
      0,
      0.25,
      1,
      3
     ],
     [
      "Call shops on false names",
      "New line with very many calls check",
      "Network",
      "new line called {n} minutes in three days",
      3,
      700,
      0,
      0,
      1,
      6,
      150,
      3
     ],
     [
      "SIM swap",
      "SIM change after failed questions check",
      "Customer service",
      "SIM change after failed security questions",
      30,
      30,
      0,
      1,
      0,
      2,
      9,
      3
     ],
     [
      "SIM cards from smart devices",
      "Device data use check",
      "Network",
      "one smart device used {n} GB in a day",
      1,
      30,
      0,
      1,
      1,
      3,
      10,
      3
     ],
     [
      "Empty companies",
      "New company with many lines check",
      "Business sales",
      "new company ordered {n} lines",
      14,
      6,
      0,
      1,
      0,
      1.2,
      2.2,
      5
     ],
     [
      "Stealing technicians",
      "Stock against jobs check",
      "Field service",
      "${n} of equipment missing in four weeks",
      28,
      900,
      0,
      0,
      0,
      4,
      150,
      3
     ],
     [
      "Staff discount for family",
      "Discount orders per employee check",
      "Staff and HR",
      "{n} discount orders by one employee in two months",
      60,
      4,
      0,
      0,
      0,
      1,
      0.9,
      3
     ]
    ]
   }
  },
  "teams": {
   "title": "Teams",
   "description": "The three lines of defence: people, hours and wages.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made up for this example; wages after the US Bureau of Labor Statistics, via O*NET OnLine",
   "embedded": {
    "columns": [
     "name",
     "line",
     "capacity",
     "hours",
     "at_once",
     "wage",
     "weekend",
     "people"
    ],
    "rows": [
     [
      "Fraud team",
      1,
      3,
      6,
      3,
      74.27,
      5,
      "Ana, Ben, Cleo, Dev, Eli, Fay, Gus, Hana"
     ],
     [
      "Risk and integrity desk",
      2,
      1,
      8,
      5,
      74.27,
      0,
      "Iris"
     ],
     [
      "Internal audit",
      3,
      1,
      4,
      3,
      74.27,
      0,
      "Lee"
     ]
    ]
   }
  },
  "settings": {
   "title": "Settings",
   "description": "What you can change: how strict, how fast, with or without a cap.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made up for this example; the price of a check after a wage of the US Bureau of Labor Statistics, via O*NET OnLine",
   "embedded": {
    "columns": [
     "name",
     "value",
     "explanation"
    ],
    "rows": [
     [
      "strict",
      0,
      "1: every limit is a quarter lower; -1: a quarter higher"
     ],
     [
      "build_days",
      20,
      "Working days to build a new check"
     ],
     [
      "build_cost",
      29804,
      "Price in dollars of a check that is built in 20 working days: two developers"
     ],
     [
      "use_caps",
      0,
      "1: a new company gets at most three phones in its first month"
     ],
     [
      "adapt_days",
      21,
      "Days until fraudsters notice that a trick pays less"
     ],
     [
      "leave_pct",
      20,
      "Of 100 honest customers who wait a week, this many leave"
     ],
     [
      "customer_value",
      611,
      "Margin in dollars on one contract over two years"
     ],
     [
      "loss_limit",
      110000,
      "Limit of the second line: confirmed loss in four weeks, in dollars"
     ],
     [
      "honest_limit",
      14,
      "Limit of the second line: honest customers hit in four weeks"
     ],
     [
      "joined",
      1,
      "1: the records of the Ericsson and Nokia networks are together; 0: each network apart"
     ],
     [
      "improve",
      1,
      "1: new checks are built; 0: never"
     ]
    ]
   }
  },
  "tasks": {
   "title": "Recurring work",
   "description": "What the second and third line do every week, month or quarter.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made up for this example",
   "embedded": {
    "columns": [
     "line",
     "title",
     "why",
     "first",
     "every",
     "hours",
     "kind"
    ],
    "rows": [
     [
      2,
      "Reread ten closed cases",
      "was the decision fair and well explained?",
      9,
      14,
      9,
      null
     ],
     [
      2,
      "Fraud report for the board",
      "every month",
      2,
      28,
      10,
      null
     ],
     [
      3,
      "Audit: who can open customer records?",
      "from the yearly plan",
      42,
      182,
      36,
      null
     ],
     [
      3,
      "Audit: are the records of both networks complete?",
      "from the yearly plan",
      95,
      178,
      36,
      null
     ],
     [
      3,
      "Read 300 contracts nobody flagged",
      "the sample of this quarter",
      21,
      91,
      40,
      "sample"
     ],
     [
      3,
      "Count the stock of 30 vans",
      "a surprise count",
      63,
      91,
      24,
      "count"
     ],
     [
      3,
      "Audit: does the second line test its checks?",
      "every year",
      185,
      364,
      30,
      null
     ]
    ]
   }
  },
  "places": {
   "title": "States",
   "description": "More cases arise where more people live: inhabitants in millions, 2020.",
   "licence": "Public domain (US government)",
   "attribution": "US Census Bureau, 2020",
   "embedded": {
    "columns": [
     "region",
     "weight"
    ],
    "rows": [
     [
      "US-CA",
      39.5
     ],
     [
      "US-TX",
      29.1
     ],
     [
      "US-FL",
      21.5
     ],
     [
      "US-NY",
      20.2
     ],
     [
      "US-PA",
      13.0
     ],
     [
      "US-IL",
      12.8
     ],
     [
      "US-OH",
      11.8
     ],
     [
      "US-GA",
      10.7
     ],
     [
      "US-NC",
      10.4
     ],
     [
      "US-MI",
      10.1
     ],
     [
      "US-NJ",
      9.3
     ],
     [
      "US-VA",
      8.6
     ],
     [
      "US-WA",
      7.7
     ],
     [
      "US-AZ",
      7.2
     ],
     [
      "US-MA",
      7.0
     ],
     [
      "US-TN",
      6.9
     ],
     [
      "US-IN",
      6.8
     ],
     [
      "US-MD",
      6.2
     ],
     [
      "US-MO",
      6.2
     ],
     [
      "US-WI",
      5.9
     ],
     [
      "US-CO",
      5.8
     ],
     [
      "US-MN",
      5.7
     ],
     [
      "US-SC",
      5.1
     ],
     [
      "US-AL",
      5.0
     ],
     [
      "US-LA",
      4.7
     ],
     [
      "US-KY",
      4.5
     ],
     [
      "US-OR",
      4.2
     ],
     [
      "US-OK",
      4.0
     ],
     [
      "US-CT",
      3.6
     ],
     [
      "US-UT",
      3.3
     ],
     [
      "US-IA",
      3.2
     ],
     [
      "US-NV",
      3.1
     ],
     [
      "US-AR",
      3.0
     ],
     [
      "US-MS",
      3.0
     ],
     [
      "US-KS",
      2.9
     ],
     [
      "US-NM",
      2.1
     ],
     [
      "US-NE",
      2.0
     ],
     [
      "US-ID",
      1.8
     ],
     [
      "US-WV",
      1.8
     ],
     [
      "US-HI",
      1.5
     ],
     [
      "US-NH",
      1.4
     ],
     [
      "US-ME",
      1.4
     ],
     [
      "US-RI",
      1.1
     ],
     [
      "US-MT",
      1.1
     ],
     [
      "US-DE",
      1.0
     ],
     [
      "US-SD",
      0.9
     ],
     [
      "US-ND",
      0.8
     ],
     [
      "US-AK",
      0.7
     ],
     [
      "US-DC",
      0.7
     ],
     [
      "US-VT",
      0.6
     ],
     [
      "US-WY",
      0.6
     ]
    ]
   }
  }
 },
 "variants": {
  "cap": {
   "of": "settings",
   "title": "At most 3 phones for a new company",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "use_caps"
     },
     "column": "value",
     "value": 1,
     "was": 0
    }
   ]
  },
  "never": {
   "of": "settings",
   "title": "Never build a new check",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "improve"
     },
     "column": "value",
     "value": 0,
     "was": 1
    }
   ]
  },
  "strict": {
   "of": "settings",
   "title": "Stricter checks",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "strict"
     },
     "column": "value",
     "value": 1,
     "was": 0
    }
   ]
  },
  "apart": {
   "of": "settings",
   "title": "The two networks apart",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "joined"
     },
     "column": "value",
     "value": 0,
     "was": 1
    }
   ]
  },
  "fast": {
   "of": "settings",
   "title": "Build a check in 10 days",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "build_days"
     },
     "column": "value",
     "value": 10,
     "was": 20
    }
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "telecom-fraud",
  "title": "Fraud that keeps changing",
  "steps": [
   {
    "id": "t_threats",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Threats",
    "params": {
     "data": "threats"
    }
   },
   {
    "id": "t_checks",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Checks",
    "params": {
     "data": "checks"
    }
   },
   {
    "id": "t_teams",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Teams",
    "params": {
     "data": "teams"
    }
   },
   {
    "id": "t_settings",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Settings",
    "params": {
     "data": "settings"
    }
   },
   {
    "id": "t_tasks",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Recurring work",
    "params": {
     "data": "tasks"
    }
   },
   {
    "id": "t_places",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "States",
    "params": {
     "data": "places"
    }
   },
   {
    "id": "run",
    "module": "sim.cases_and_checks",
    "version": "1.0.0",
    "title": "A year of fraud and checks",
    "inputs": {
     "threats": "t_threats.data",
     "checks": "t_checks.data",
     "resources": "t_teams.data",
     "constants": "t_settings.data",
     "tasks": "t_tasks.data",
     "places": "t_places.data"
    },
    "params": {
     "days": 364,
     "start_date": "2027-01-04",
     "seed": 7,
     "currency": "$"
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Where the fraud is",
    "inputs": {
     "data": "run.places"
    },
    "params": {
     "region": "region",
     "value": "loss",
     "level": "state",
     "country": "US",
     "show": "circles",
     "group": "status",
     "group_order": [
      "Nobody has seen it",
      "Seen, on a board"
     ],
     "label": "what",
     "moment": "date",
     "chart_size": "full",
     "title": "Open cases: the larger the circle, the larger the loss"
    }
   },
   {
    "id": "board",
    "module": "viz.kanban",
    "version": "1.0.0",
    "title": "The boards of the three lines",
    "inputs": {
     "data": "run.cards"
    },
    "params": {
     "card": "card",
     "column": "column",
     "lane": "line",
     "lanes": [
      "First line",
      "Second line",
      "Third line"
     ],
     "columns": [
      "Plan",
      "Fieldwork",
      "To do",
      "Working on it",
      "Waiting for an answer",
      "Report",
      "Follow-up of findings",
      "Done",
      "Closed"
     ],
     "title": "title",
     "note": "note",
     "done": "done",
     "owner": "owner",
     "due": "due",
     "amount": "amount",
     "amount_unit": "$",
     "badge": "badge",
     "mark": "mark",
     "moment": "date",
     "max_cards": 3,
     "heading": "Three boards, one per line",
     "chart_size": "full"
    }
   },
   {
    "id": "c_loss",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Lost and known",
    "inputs": {
     "data": "run.days"
    },
    "params": {
     "x": "date",
     "primary": [
      "lost_so_far",
      "known_so_far",
      "stopped_so_far"
     ],
     "type": "lines",
     "title": "Dollars since the start of the year",
     "chart_size": "full",
     "names": [
      {
       "column": "lost_so_far",
       "name": "Lost"
      },
      {
       "column": "known_so_far",
       "name": "Lost and known to the company"
      },
      {
       "column": "stopped_so_far",
       "name": "Stopped by a check"
      }
     ],
     "colours": [
      {
       "name": "lost_so_far",
       "colour": "orange"
      },
      {
       "name": "known_so_far",
       "colour": "blue"
      },
      {
       "name": "stopped_so_far",
       "colour": "green"
      }
     ]
    }
   },
   {
    "id": "c_limit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The limits of the second line",
    "inputs": {
     "data": "run.days"
    },
    "params": {
     "x": "date",
     "primary": [
      "honest_4_weeks",
      "honest_limit"
     ],
     "type": "lines",
     "title": "Honest customers hit in four weeks, and the limit",
     "chart_size": "full",
     "names": [
      {
       "column": "honest_4_weeks",
       "name": "Honest customers hit"
      },
      {
       "column": "honest_limit",
       "name": "Limit"
      }
     ]
    }
   },
   {
    "id": "by_trick",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "Tricks, the most expensive first",
    "inputs": {
     "data": "run.checks"
    },
    "params": {
     "by": [
      {
       "column": "lost",
       "descending": true
      }
     ]
    }
   },
   {
    "id": "c_trick",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Cost per trick",
    "inputs": {
     "data": "by_trick.data"
    },
    "params": {
     "x": "threat",
     "primary": [
      "lost",
      "stopped"
     ],
     "type": "bar",
     "title": "Lost and stopped per trick, in dollars",
     "chart_size": "full",
     "names": [
      {
       "column": "lost",
       "name": "Lost"
      },
      {
       "column": "stopped",
       "name": "Stopped by a check"
      }
     ],
     "colours": [
      {
       "name": "lost",
       "colour": "orange"
      },
      {
       "name": "stopped",
       "colour": "green"
      }
     ]
    }
   },
   {
    "id": "compare",
    "module": "stats.scenario_compare",
    "version": "1.0.0",
    "title": "Six choices, each in twenty years",
    "inputs": {
     "model": "run.summary"
    },
    "params": {
     "scenarios": [
      {
       "scenario": "At most 3 phones for a new company",
       "change": "use_caps",
       "value": 1
      },
      {
       "scenario": "Build a check in 10 days",
       "change": "build_days",
       "value": 10
      },
      {
       "scenario": "One analyst more",
       "change": "Fraud team",
       "value": 4
      },
      {
       "scenario": "One analyst fewer",
       "change": "Fraud team",
       "value": 2
      },
      {
       "scenario": "Stricter checks",
       "change": "strict",
       "value": 1
      },
      {
       "scenario": "The two networks apart",
       "change": "joined",
       "value": 0
      }
     ],
     "base": "As it is now",
     "indicators": [
      "total_cost",
      "lost",
      "customers"
     ],
     "replications": 20
    }
   },
   {
    "id": "total",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Only the total cost",
    "inputs": {
     "data": "compare.comparison"
    },
    "params": {
     "where": [
      {
       "column": "indicator",
       "op": "==",
       "value": "total_cost"
      }
     ]
    }
   },
   {
    "id": "saving",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What a choice saves",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "name": "saves",
     "expr": "0 - difference"
    }
   },
   {
    "id": "choice",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Name of the choice",
    "inputs": {
     "data": "saving.data"
    },
    "params": {
     "name": "choice",
     "expr": "scenario"
    }
   },
   {
    "id": "best",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "The best choice first",
    "inputs": {
     "data": "choice.data"
    },
    "params": {
     "by": [
      {
       "column": "saves",
       "descending": true
      }
     ]
    }
   },
   {
    "id": "c_best",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "What each choice saves",
    "inputs": {
     "data": "best.data"
    },
    "params": {
     "x": "choice",
     "primary": [
      "saves"
     ],
     "type": "bar",
     "title": "What each choice saves in a year, in dollars (below zero: it costs more)",
     "chart_size": "full",
     "names": [
      {
       "column": "saves",
       "name": "Saves a year"
      }
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "This example was made with AI. Fictional, for educational use only. The company, its people, its fraud cases and its losses do not exist. Wage of a fraud analyst: $81,100 a year, the 2024 median for fraud examiners, investigators and analysts (O*NET). Benefits: 30% of the cost of an hour (US Bureau of Labor Statistics). Software developer, for the price of a check: $135,980 (O*NET 2025). What comes back of a loss: of 100 cases nothing in 56, a part in 29, everything in 15 (ACFE, Report to the Nations). Inhabitants per state: US Census Bureau, 2020. Every other number is made up."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true,
   "calculate": true,
   "hide": [
    "pipeline",
    "run"
   ]
  },
  "time": {
   "step": "run",
   "column": "days.date",
   "label": "Day",
   "start": "2027-01-04"
  },
  "story": [
   {
    "type": "text",
    "text": "# Fraud that keeps changing\n\n*This example was made with AI. Fictional, for educational use only. The company, its people, its fraud cases and its losses do not exist.*\n\nAn American phone company loses money to fraud. It builds a check, and the fraudsters try something else. This model plays one year, day by day. Press ▶ in the bar at the top and watch."
   },
   {
    "type": "text",
    "text": "Up to this day fraudsters took **${{run.days.lost_so_far | date = chosen | decimals 0 | thousands}}**. The company knows about **${{run.days.known_so_far | date = chosen | decimals 0 | thousands}}** of it. The checks stopped **${{run.days.stopped_so_far | date = chosen | decimals 0 | thousands}}**. Now {{run.days.running | date = chosen | decimals 0 | thousands}} cases are running, and the first line has {{run.days.open_cases | date = chosen | decimals 0 | thousands}} open."
   },
   {
    "type": "chart",
    "step": "map"
   },
   {
    "type": "text",
    "text": "A dark circle is fraud that nobody in the company has seen. It grows with the loss. As soon as a check, a customer or a colleague notices it, it changes colour, and a card appears on a board.\n\nThe number at a circle stands on its card too, so you can follow a case from the map to the boards. When the number of an open card is not on the map, it is an honest customer, or somebody who did not pay a bill. Hold the pointer on a card or a circle to read all of it."
   },
   {
    "type": "chart",
    "step": "board"
   },
   {
    "type": "text",
    "text": "**The first line** handles the cases and builds new checks. **The second line** approves those checks, tests them, and handles confidential reports about colleagues. **The third line** audits both. Its findings get a deadline. The purple edge marks work on a check."
   },
   {
    "type": "text",
    "text": "## What the company does not know\n\nThe orange line is what is really gone. The blue line is what the books say. At the end of the year the two are ${{run.summary.lost | decimals 0 | thousands}} and ${{run.days.known_so_far | date = last | decimals 0 | thousands}}. A quiet month in the books can be a bad month in reality."
   },
   {
    "type": "chart",
    "step": "c_loss"
   },
   {
    "type": "text",
    "text": "## One trick goes, another comes\n\nThree tricks run from the first day. Two of them have a check. When a check works, that trick pays less, and after three weeks the fraudsters notice. Then something new starts. Some tricks come from inside: technicians and other staff. Those hardly show in any system."
   },
   {
    "type": "chart",
    "step": "c_trick"
   },
   {
    "type": "text",
    "text": "## Honest customers pay too\n\nA check also stops people who did nothing wrong. This year that happened in {{run.summary.honest_cases | decimals 0 | thousands}} cases, and {{run.summary.customers_left | decimals 0 | thousands}} customers left because of it. When too many are hit in four weeks, the second line raises the limit of a check."
   },
   {
    "type": "chart",
    "step": "c_limit"
   },
   {
    "type": "text",
    "text": "## Where does the next dollar do the most?\n\nThe year costs **${{run.summary.total_cost | decimals 0 | thousands}}** in all: ${{run.summary.lost | decimals 0 | thousands}} lost, of which ${{run.summary.recovered | decimals 0 | thousands}} came back, ${{run.summary.wages | decimals 0 | thousands}} for wages, ${{run.summary.building | decimals 0 | thousands}} for building checks and ${{run.summary.customers | decimals 0 | thousands}} for customers who left.\n\nOne year is luck as well. So each choice below was played for twenty different years, against the same twenty years without it."
   },
   {
    "type": "chart",
    "step": "c_best"
   },
   {
    "type": "text",
    "text": "A simple rule does the most: a new company gets at most three phones at first. It saves about **${{best.saves | choice = At most 3 phones for a new company | decimals 0 | thousands}}** a year, and it was cheaper in {{best.runs_lower | choice = At most 3 phones for a new company | decimals 0 | thousands}} of the 20 years. Building checks twice as fast was cheaper in {{best.runs_lower | choice = Build a check in 10 days | decimals 0 | thousands}} of the 20 years, so that is hardly more than chance. One analyst more was cheaper in {{best.runs_lower | choice = One analyst more | decimals 0 | thousands}}, because the wage costs more than the extra fraud that is found."
   },
   {
    "type": "text",
    "text": "## Questions"
   },
   {
    "type": "questions"
   },
   {
    "type": "calculation",
    "notes": {
     "run": "Every day new cases start and running ones grow. Checks look at the records, and the three teams work on their cards.",
     "map": "The loss of the open cases per state, for cases nobody has seen and cases on a board.",
     "board": "Every change of a card, put on the board of its line on the day it happened.",
     "compare": "The same twenty years again for each choice, with one thing changed."
    }
   }
  ],
  "questions": [
   {
    "question": "Is this a real company?",
    "answer": "No. Fictional, for educational use only. The company, its people, its fraud cases and its losses do not exist. It shows how checks, people and fraudsters react to each other. It gives no advice about a real company, and nothing in it is about a real person."
   },
   {
    "question": "Which numbers are real?",
    "answer": "Wage of a fraud analyst: $81,100 a year, the 2024 median for fraud examiners, investigators and analysts (O*NET). Benefits: 30% of the cost of an hour (US Bureau of Labor Statistics). Software developer, for the price of a check: $135,980 (O*NET 2025). What comes back of a loss: of 100 cases nothing in 56, a part in 29, everything in 15 (ACFE, Report to the Nations). Inhabitants per state: US Census Bureau, 2020. Every other number is made up."
   },
   {
    "question": "Why is one analyst fewer not a clear saving?",
    "answer": "It saves a wage, and more fraud keeps running because cards wait longer. On average it changes the cost of a year by ${{best.difference | choice = One analyst fewer | decimals 0 | thousands | sign}}; it was cheaper in {{best.runs_lower | choice = One analyst fewer | decimals 0 | thousands}} of 20 years."
   },
   {
    "question": "What happens when Ericsson and Nokia records stay apart?",
    "answer": "Calls on the two networks are then counted separately, so a fraudster who uses both stays under the limit longer. That costs ${{best.difference | choice = The two networks apart | decimals 0 | thousands}} a year more."
   },
   {
    "question": "Why not make every check stricter?",
    "answer": "Stricter checks stop fraud earlier. They also stop more honest customers, some of whom leave, and the first line loses time on them. Together that costs ${{best.difference | choice = Stricter checks | decimals 0 | thousands}} a year more."
   },
   {
    "question": "Can I use this for something else than phones?",
    "answer": "Yes. The tricks, checks, teams and tasks are tables. Put false insurance claims or wrong invoices in them, and the same step plays that."
   }
  ],
  "tour": {
   "title": "Fraud that keeps changing: a short tour",
   "steps": [
    {
     "title": "One year of fraud",
     "text": "Fictional, for educational use only. The company, its people, its fraud cases and its losses do not exist. The notebook of this model reads as a story.",
     "action": "goto",
     "goto": "#output"
    },
    {
     "title": "Let the days go by",
     "text": "Press ▶ in the bar at the top. Dark circles are fraud that nobody has seen. When it is noticed, the circle changes colour and a card with the same number appears on a board.",
     "action": "goto",
     "goto": "#output"
    },
    {
     "title": "The tables behind it",
     "text": "On the Data page you find the tricks, the checks, the teams and the settings. Change a number and run again.",
     "action": "goto",
     "goto": "#data"
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Set improve to 0 in Settings. What happens to the orange line?\n2. Give the fraud team five people. Do the boards get emptier, and is it worth the wages?\n3. Add a trick of your own to Threats, with a check for it in Checks."
    }
   ]
  }
 }
}
