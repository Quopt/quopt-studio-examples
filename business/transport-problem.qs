{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "transport-problem",
 "title": "Transportation problem: shipping at lowest cost",
 "version": 1,
 "field": "business",
 "description": "Three warehouses supply four cities. Each route has its own cost per pallet. Which shipments meet every city's demand at the lowest total cost? The classic transportation problem as a linear program. This example was made with AI. It is for educational purposes only.",
 "data": {
  "variables": {
   "title": "Routes",
   "description": "One variable per route with its cost per pallet; illustrative costs.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "objective",
     "lower",
     "doc"
    ],
    "rows": [
     [
      "gro_ams",
      18,
      0,
      "Pallets from Groningen to Amsterdam (€18 each)"
     ],
     [
      "gro_rot",
      24,
      0,
      "Pallets from Groningen to Rotterdam (€24 each)"
     ],
     [
      "gro_utr",
      19,
      0,
      "Pallets from Groningen to Utrecht (€19 each)"
     ],
     [
      "gro_ein",
      26,
      0,
      "Pallets from Groningen to Eindhoven (€26 each)"
     ],
     [
      "ven_ams",
      18,
      0,
      "Pallets from Venlo to Amsterdam (€18 each)"
     ],
     [
      "ven_rot",
      15,
      0,
      "Pallets from Venlo to Rotterdam (€15 each)"
     ],
     [
      "ven_utr",
      13,
      0,
      "Pallets from Venlo to Utrecht (€13 each)"
     ],
     [
      "ven_ein",
      6,
      0,
      "Pallets from Venlo to Eindhoven (€6 each)"
     ],
     [
      "zwo_ams",
      11,
      0,
      "Pallets from Zwolle to Amsterdam (€11 each)"
     ],
     [
      "zwo_rot",
      14,
      0,
      "Pallets from Zwolle to Rotterdam (€14 each)"
     ],
     [
      "zwo_utr",
      9,
      0,
      "Pallets from Zwolle to Utrecht (€9 each)"
     ],
     [
      "zwo_ein",
      14,
      0,
      "Pallets from Zwolle to Eindhoven (€14 each)"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Supply and demand",
   "description": "Each warehouse ships at most its stock; each city gets at least what it needs.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "supply_Groningen",
      "gro_ams + gro_rot + gro_utr + gro_ein <= 300"
     ],
     [
      "supply_Venlo",
      "ven_ams + ven_rot + ven_utr + ven_ein <= 400"
     ],
     [
      "supply_Zwolle",
      "zwo_ams + zwo_rot + zwo_utr + zwo_ein <= 200"
     ],
     [
      "demand_Amsterdam",
      "gro_ams + ven_ams + zwo_ams >= 250"
     ],
     [
      "demand_Rotterdam",
      "gro_rot + ven_rot + zwo_rot >= 300"
     ],
     [
      "demand_Utrecht",
      "gro_utr + ven_utr + zwo_utr >= 150"
     ],
     [
      "demand_Eindhoven",
      "gro_ein + ven_ein + zwo_ein >= 200"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "What the warehouses have in stock.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "stock_gro",
      300
     ],
     [
      "stock_ven",
      400
     ],
     [
      "stock_zwo",
      200
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "routes": {
   "title": "Routes",
   "description": "The two ends of each route.",
   "embedded": {
    "columns": [
     "variable",
     "short",
     "route",
     "warehouse",
     "city"
    ],
    "rows": [
     [
      "gro_ams",
      "Gr–Am",
      "Groningen – Amsterdam",
      "Groningen",
      "Amsterdam"
     ],
     [
      "gro_rot",
      "Gr–Ro",
      "Groningen – Rotterdam",
      "Groningen",
      "Rotterdam"
     ],
     [
      "gro_utr",
      "Gr–Ut",
      "Groningen – Utrecht",
      "Groningen",
      "Utrecht"
     ],
     [
      "gro_ein",
      "Gr–Ei",
      "Groningen – Eindhoven",
      "Groningen",
      "Eindhoven"
     ],
     [
      "ven_ams",
      "Ve–Am",
      "Venlo – Amsterdam",
      "Venlo",
      "Amsterdam"
     ],
     [
      "ven_rot",
      "Ve–Ro",
      "Venlo – Rotterdam",
      "Venlo",
      "Rotterdam"
     ],
     [
      "ven_utr",
      "Ve–Ut",
      "Venlo – Utrecht",
      "Venlo",
      "Utrecht"
     ],
     [
      "ven_ein",
      "Ve–Ei",
      "Venlo – Eindhoven",
      "Venlo",
      "Eindhoven"
     ],
     [
      "zwo_ams",
      "Zw–Am",
      "Zwolle – Amsterdam",
      "Zwolle",
      "Amsterdam"
     ],
     [
      "zwo_rot",
      "Zw–Ro",
      "Zwolle – Rotterdam",
      "Zwolle",
      "Rotterdam"
     ],
     [
      "zwo_utr",
      "Zw–Ut",
      "Zwolle – Utrecht",
      "Zwolle",
      "Utrecht"
     ],
     [
      "zwo_ein",
      "Zw–Ei",
      "Zwolle – Eindhoven",
      "Zwolle",
      "Eindhoven"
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
  "id": "transport-problem",
  "title": "Transportation problem: shipping at lowest cost",
  "steps": [
   {
    "id": "v",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "variables"
    }
   },
   {
    "id": "c",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constraints"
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
    "id": "c_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Limits with your choices: the choices next to it",
    "inputs": {
     "left": "c.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "c_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Limits with your choices",
    "inputs": {
     "data": "c_ready_c.data"
    },
    "params": {
     "name": "expression",
     "expr": "concat('gro_ams + gro_rot + gro_utr + gro_ein <= ', stock_gro) if name == 'supply_Groningen' else (concat('ven_ams + ven_rot + ven_utr + ven_ein <= ', stock_ven) if name == 'supply_Venlo' else (concat('zwo_ams + zwo_rot + zwo_utr + zwo_ein <= ', stock_zwo) if name == 'supply_Zwolle' else expression))"
    }
   },
   {
    "id": "c_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Limits with your choices",
    "inputs": {
     "data": "c_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "name"
      },
      {
       "column": "expression"
      }
     ]
    }
   },
   {
    "id": "lp",
    "module": "opt.linear",
    "version": "1.0.0",
    "title": "Cheapest shipments",
    "inputs": {
     "variables": "v.data",
     "constraints": "c_ready.data"
    },
    "params": {
     "direction": "minimise"
    }
   },
   {
    "id": "supplies",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The warehouses",
    "inputs": {
     "data": "lp.constraints"
    },
    "params": {
     "where": [
      {
       "column": "op",
       "op": "==",
       "value": "<="
      }
     ]
    }
   },
   {
    "id": "worth_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What an extra pallet is worth",
    "inputs": {
     "data": "supplies.data"
    },
    "params": {
     "name": "warehouse",
     "expr": "'Groningen' if constraint == 'supply_Groningen' else ('Venlo' if constraint == 'supply_Venlo' else 'Zwolle')"
    }
   },
   {
    "id": "worth",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What an extra pallet is worth",
    "inputs": {
     "data": "worth_1.data"
    },
    "params": {
     "name": "saves",
     "expr": "abs(shadow_price)"
    }
   },
   {
    "id": "c_worth",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Saves, €",
    "inputs": {
     "data": "worth.data"
    },
    "params": {
     "x": "warehouse",
     "primary": [
      "saves"
     ],
     "type": "bar",
     "names": [
      {
       "column": "saves",
       "name": "Saves, €"
      }
     ],
     "colours": [
      {
       "name": "saves",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "What an extra pallet in stock saves, euros, per warehouse"
    }
   },
   {
    "id": "used_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Used or not",
    "inputs": {
     "data": "lp.solution"
    },
    "params": {
     "name": "used",
     "expr": "1 if value > 0.001 else 0"
    }
   },
   {
    "id": "used",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Routes in use",
    "inputs": {
     "data": "used_n.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "used",
       "name": "routes"
      }
     ]
    }
   },
   {
    "id": "routes",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Routes",
    "params": {
     "data": "routes"
    }
   },
   {
    "id": "trips",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Pallets per route",
    "inputs": {
     "left": "lp.solution",
     "right": "routes.data"
    },
    "params": {
     "on": [
      "variable"
     ],
     "how": "inner"
    }
   },
   {
    "id": "c_price",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Price, €",
    "inputs": {
     "data": "trips.data"
    },
    "params": {
     "x": "route",
     "primary": [
      "objective_coefficient"
     ],
     "type": "bar",
     "names": [
      {
       "column": "objective_coefficient",
       "name": "Price, €"
      }
     ],
     "colours": [
      {
       "name": "objective_coefficient",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Price per pallet on each route, euros"
    }
   },
   {
    "id": "c_trips",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pallets",
    "inputs": {
     "data": "trips.data"
    },
    "params": {
     "x": "short",
     "primary": [
      "value"
     ],
     "type": "bar",
     "names": [
      {
       "column": "value",
       "name": "Pallets"
      }
     ],
     "colours": [
      {
       "name": "value",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Pallets per route in the cheapest plan"
    }
   },
   {
    "id": "total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Total cost",
    "inputs": {
     "data": "lp.solution"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "contribution",
       "name": "cost"
      },
      {
       "fn": "sum",
       "column": "value",
       "name": "pallets"
      }
     ]
    }
   },
   {
    "id": "per",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Cost per pallet",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "name": "each",
     "expr": "cost / pallets"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Hitchcock (1941) formulated the transportation problem: ship x_ij units from supply point i to demand point j at cost c_ij, minimise Σ c_ij·x_ij, ship no more than each supply and at least each demand.\n\nThe optimum uses at most (supplies + demands − 1) routes. The shadow prices of the demand constraints are the marginal cost of serving one more pallet in each city, and of the supplies the value of one more pallet in each warehouse. The same structure solves assignment, distribution and many scheduling problems.\n\nReferences: Hitchcock, F. L. (1941). The distribution of a product from several sources to numerous localities. Journal of Mathematics and Physics, 20, 224–230; Koopmans, T. C. (1949). Optimum utilization of the transportation system. Econometrica, 17, 136–146; Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 9\n\nData: Illustrative stocks, demands and costs per pallet.",
  "theory": "Hitchcock (1941) formulated the transportation problem: ship x_ij units from supply point i to demand point j at cost c_ij, minimise Σ c_ij·x_ij, ship no more than each supply and at least each demand.\n\nThe optimum uses at most (supplies + demands − 1) routes. The shadow prices of the demand constraints are the marginal cost of serving one more pallet in each city, and of the supplies the value of one more pallet in each warehouse. The same structure solves assignment, distribution and many scheduling problems.",
  "references": [
   "Hitchcock, F. L. (1941). The distribution of a product from several sources to numerous localities. Journal of Mathematics and Physics, 20, 224–230",
   "Koopmans, T. C. (1949). Optimum utilization of the transportation system. Econometrica, 17, 136–146",
   "Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 9"
  ],
  "exercises": [
   "Which routes are used? Is it at most 3 + 4 − 1 = 6?",
   "What does one more pallet for Rotterdam cost (its shadow price)?",
   "Close the route from Venlo to Eindhoven (upper 0). How much more does it cost?"
  ],
  "data": "Illustrative stocks, demands and costs per pallet."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "stock_gro",
    "label": "Stock in Groningen",
    "cell": {
     "data": "choices",
     "row": {
      "name": "stock_gro"
     },
     "column": "value"
    },
    "min": 300,
    "max": 700,
    "step": 50,
    "unit": "pallets",
    "note": "Start value 300."
   },
   {
    "id": "stock_ven",
    "label": "Stock in Venlo",
    "cell": {
     "data": "choices",
     "row": {
      "name": "stock_ven"
     },
     "column": "value"
    },
    "min": 400,
    "max": 800,
    "step": 50,
    "unit": "pallets",
    "note": "Start value 400."
   },
   {
    "id": "stock_zwo",
    "label": "Stock in Zwolle",
    "cell": {
     "data": "choices",
     "row": {
      "name": "stock_zwo"
     },
     "column": "value"
    },
    "min": 200,
    "max": 600,
    "step": 50,
    "unit": "pallets",
    "note": "Start value 200."
   },
   {
    "id": "zwo_utr",
    "label": "Zwolle – Utrecht",
    "cell": {
     "data": "variables",
     "row": {
      "name": "zwo_utr"
     },
     "column": "objective"
    },
    "min": 1,
    "max": 30,
    "step": 1,
    "unit": "euros",
    "note": "Start value 9."
   },
   {
    "id": "gro_rot",
    "label": "Groningen – Rotterdam",
    "cell": {
     "data": "variables",
     "row": {
      "name": "gro_rot"
     },
     "column": "objective"
    },
    "min": 10,
    "max": 40,
    "step": 1,
    "unit": "euros",
    "note": "Start value 24."
   },
   {
    "id": "ven_ein",
    "label": "Venlo – Eindhoven",
    "cell": {
     "data": "variables",
     "row": {
      "name": "ven_ein"
     },
     "column": "objective"
    },
    "min": 1,
    "max": 40,
    "step": 1,
    "unit": "euros",
    "note": "Start value 6."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Which truck drives where?\n\n*This example was made with AI. It is for educational purposes only.*\n\nThree warehouses and four cities. Each city wants its pallets, each route has its price. You would give each city the nearest warehouse. But from Zwolle to Amsterdam, only 11 euros, go {{lp.solution.value | variable = zwo_ams | decimals 0 | thousands}} pallets. Amsterdam gets everything from Groningen, for 18 euros each. Still nobody can do it for less than {{total.cost | decimals 0 | thousands}} euros.\n\n**What you learn here:** why the best plan as a whole is not the best for every truck, and what one extra pallet in a warehouse is worth."
   },
   {
    "type": "chart",
    "step": "c_trips"
   },
   {
    "type": "text",
    "text": "Gr–Am is Groningen to Amsterdam, Ve–Ro is Venlo to Rotterdam, and so on. Only {{used.routes | decimals 0 | thousands}} of the twelve routes are used. That is no coincidence: with 3 warehouses and 4 cities you never need more than 3 + 4 − 1 = 6."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe unknowns are twelve numbers: how many pallets go over each route. The rules:\n\n- a warehouse cannot send more than it has\n- a city must get what it asked for\n\nAnd make the total price as low as possible. These are only straight lines, so the computer solves it with **linear programming**, the same method as in the example with the doors and windows.\n\nWhy does Zwolle not serve Amsterdam? Compared with Groningen that would save 18 − 11 = 7 euros a pallet. But for Utrecht Zwolle saves 19 − 9 = 10, and for Rotterdam 24 − 14 = 10. The 200 pallets in Zwolle are scarce, and what counts is not how cheap a route is but how much you save compared with the alternative."
   },
   {
    "type": "text",
    "text": "## Change the prices and the stocks\n\nPredict first, then move the sliders.\n\n1. In which warehouse does an extra 100 pallets in stock save the most? Look at the last chart first, then try it.\n2. Does an extra 100 in Groningen help?\n3. The road Venlo – Eindhoven gets a toll. From which price does the plan change?"
   },
   {
    "type": "sliders",
    "text": "**Total cost:** {{total.cost | decimals 0 | thousands}} euros, with your choices **{{total.cost | choices | decimals 0 | thousands}} euros**\n\n**Per pallet:** {{per.each | decimals 2 | thousands}} euros, with your choices **{{per.each | choices | decimals 2 | thousands}} euros**\n\n**Routes in use:** {{used.routes | decimals 0 | thousands}}, with your choices **{{used.routes | choices | decimals 0 | thousands}}**\n\n**Groningen – Rotterdam:** {{lp.solution.value | variable = gro_rot | decimals 0 | thousands}} pallets, with your choices **{{lp.solution.value | variable = gro_rot | choices | decimals 0 | thousands}} pallets**"
   },
   {
    "type": "chart",
    "step": "c_trips"
   },
   {
    "type": "chart",
    "step": "c_worth"
   },
   {
    "type": "chart",
    "step": "c_price"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nIf every warehouse chooses the route that is cheapest for itself, the total is more expensive. Only someone who looks at everything at once can find the best plan. The value of an extra pallet also shows where you should build your next warehouse."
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
    "text": "## Work it out yourself\n\n1. **By hand:** give Eindhoven to Venlo and Amsterdam to Groningen. Work out what that costs. *(200 × 6 + 250 × 18 = 5,700.)*\n2. **By hand:** Zwolle – Rotterdam costs 14 and Groningen – Rotterdam 24. What do you save if Zwolle has one more pallet? *(10.)*\n3. **Think:** what would you count besides euros? How would that change the plan?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nHalf a truck costs half as much here, and that is not so in reality. No opening hours, no traffic jams, and the prices are invented."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Hitchcock, F. L. (1941). The distribution of a product from several sources to numerous localities. *Journal of Mathematics and Physics*, 20, 224–230.\n\n**The theory**\n\n- Bradley, S. P., Hax, A. C., & Magnanti, T. L. (1977). [Applied Mathematical Programming](https://web.mit.edu/15.053/www/AMP.htm), chapter 8. Free to read.\n\n**Going further**\n\n- Schrijver, A. (2002). On the history of the transportation and maximum flow problems. *Mathematical Programming*, 91, 437–445."
   }
  ],
  "questions": [
   {
    "question": "Can several plans be equally cheap?",
    "answer": "Yes. The computer then gives one of them. If you change a price by one euro, the plan can suddenly look completely different, while the cost is hardly different."
   },
   {
    "question": "Was this used for something serious?",
    "answer": "Yes. The Russian Tolstoi worked on it in 1930 for goods trains, and Tjalling Koopmans in the Second World War for ships of the Allies that often sailed back empty. Koopmans won the Nobel prize for it in 1975."
   },
   {
    "question": "What about trucks that visit several cities?",
    "answer": "That is a different and much harder problem: that of the travelling salesman."
   }
  ],
  "tour": {
   "title": "Transportation problem: shipping at lowest cost: a short tour",
   "steps": [
    {
     "title": "Transportation problem: shipping at lowest cost",
     "text": "Three warehouses supply four cities. Each route has its own cost per pallet. Which shipments meet every city's demand at the lowest total cost? The classic transportation problem as a linear program.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Hitchcock (1941) formulated the transportation problem: ship x_ij units from supply point i to demand point j at cost c_ij, minimise Σ c_ij·x_ij, ship no more than each supply and at least each demand.",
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
      "id": "lp"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which routes are used? Is it at most 3 + 4 − 1 = 6?\n2. What does one more pallet for Rotterdam cost (its shadow price)?\n3. Close the route from Venlo to Eindhoven (upper 0). How much more does it cost?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "lp.solution"
 }
}
