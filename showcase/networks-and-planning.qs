{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "networks-and-planning",
 "title": "Network, distance and planning steps: deliver from where, and how much?",
 "version": 1,
 "field": "showcase",
 "description": "A wholesaler with three depots supplies twelve shops in the Netherlands. The steps measure each shop's distance to the nearest depot, analyse the road network to find the city every route runs through, and plan how many pallets each depot ships at the lowest cost. This example was made with AI. It is for educational purposes only.",
 "data": {
  "depots": {
   "title": "Depots",
   "description": "Longitude and latitude of the three depots (city centres).",
   "licence": "LicenseRef-Facts",
   "attribution": "Locations of Dutch city centres (geographic facts)",
   "embedded": {
    "columns": [
     "depot",
     "lon",
     "lat"
    ],
    "rows": [
     [
      "Utrecht",
      5.1214,
      52.0907
     ],
     [
      "Zwolle",
      6.083,
      52.5168
     ],
     [
      "Eindhoven",
      5.4697,
      51.4416
     ]
    ]
   }
  },
  "shops": {
   "title": "Shops",
   "description": "Longitude and latitude of the twelve shops (city centres).",
   "licence": "LicenseRef-Facts",
   "attribution": "Locations of Dutch city centres (geographic facts)",
   "embedded": {
    "columns": [
     "shop",
     "lon",
     "lat"
    ],
    "rows": [
     [
      "Amsterdam",
      4.9041,
      52.3676
     ],
     [
      "Rotterdam",
      4.4777,
      51.9244
     ],
     [
      "Den Haag",
      4.3007,
      52.0705
     ],
     [
      "Groningen",
      6.5665,
      53.2194
     ],
     [
      "Arnhem",
      5.8987,
      51.9851
     ],
     [
      "Maastricht",
      5.6909,
      50.8514
     ],
     [
      "Breda",
      4.776,
      51.5719
     ],
     [
      "Enschede",
      6.8937,
      52.2215
     ],
     [
      "Leeuwarden",
      5.7999,
      53.2012
     ],
     [
      "Nijmegen",
      5.8528,
      51.8126
     ],
     [
      "Tilburg",
      5.0913,
      51.5555
     ],
     [
      "Haarlem",
      4.6462,
      52.3874
     ]
    ]
   }
  },
  "roads": {
   "title": "Roads",
   "description": "Main road connections with an approximate length in km.",
   "licence": "LicenseRef-Facts",
   "attribution": "Dutch main roads, lengths rounded (geographic facts)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "km"
    ],
    "rows": [
     [
      "Amsterdam",
      "Utrecht",
      45
     ],
     [
      "Amsterdam",
      "Haarlem",
      20
     ],
     [
      "Haarlem",
      "Den Haag",
      50
     ],
     [
      "Den Haag",
      "Rotterdam",
      25
     ],
     [
      "Rotterdam",
      "Utrecht",
      60
     ],
     [
      "Rotterdam",
      "Breda",
      50
     ],
     [
      "Breda",
      "Tilburg",
      25
     ],
     [
      "Tilburg",
      "Eindhoven",
      35
     ],
     [
      "Eindhoven",
      "Maastricht",
      85
     ],
     [
      "Utrecht",
      "Arnhem",
      65
     ],
     [
      "Arnhem",
      "Nijmegen",
      20
     ],
     [
      "Nijmegen",
      "Eindhoven",
      65
     ],
     [
      "Utrecht",
      "Zwolle",
      90
     ],
     [
      "Zwolle",
      "Groningen",
      105
     ],
     [
      "Zwolle",
      "Leeuwarden",
      95
     ],
     [
      "Groningen",
      "Leeuwarden",
      60
     ],
     [
      "Zwolle",
      "Enschede",
      75
     ],
     [
      "Arnhem",
      "Enschede",
      95
     ],
     [
      "Amsterdam",
      "Zwolle",
      110
     ]
    ]
   }
  },
  "variables": {
   "title": "What each depot ships",
   "description": "The cost per pallet and the most each depot can ship per week.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "objective",
     "lower",
     "upper",
     "type",
     "doc"
    ],
    "rows": [
     [
      "from_utrecht",
      1.0,
      0,
      900,
      "continuous",
      "Pallets per week from Utrecht (cost 1.0 per pallet-km unit)"
     ],
     [
      "from_zwolle",
      1.3,
      0,
      500,
      "continuous",
      "Pallets per week from Zwolle"
     ],
     [
      "from_eindhoven",
      1.1,
      0,
      600,
      "continuous",
      "Pallets per week from Eindhoven"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Rules",
   "description": "1500 pallets a week in all; the north and the south need a minimum from their own depot.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "demand",
      "from_utrecht + from_zwolle + from_eindhoven >= 1500"
     ],
     [
      "north",
      "from_zwolle >= 300"
     ],
     [
      "south",
      "from_eindhoven >= 350"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "networks-and-planning",
  "title": "Network, distance and planning steps: deliver from where, and how much?",
  "steps": [
   {
    "id": "depots",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "depots"
    },
    "title": "Depots"
   },
   {
    "id": "shops",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "shops"
    },
    "title": "Shops"
   },
   {
    "id": "roads",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "roads"
    },
    "title": "Roads"
   },
   {
    "id": "near",
    "module": "geo.distance",
    "version": "1.0.0",
    "title": "Nearest depot",
    "inputs": {
     "from": "shops.data",
     "to": "depots.data"
    },
    "params": {
     "mode": "nearest",
     "x": "lon",
     "y": "lat",
     "to_label": "depot"
    }
   },
   {
    "id": "far_m",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "On average",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "nearest_km",
       "name": "km"
      }
     ]
    }
   },
   {
    "id": "far_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The furthest shop",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "order_by": "nearest_km",
     "n": 1
    }
   },
   {
    "id": "far_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "Far to near",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "by": [
      {
       "column": "nearest_km",
       "descending": true
      }
     ]
    }
   },
   {
    "id": "net",
    "module": "net.analyse",
    "version": "1.0.0",
    "title": "Road network",
    "inputs": {
     "edges": "roads.data"
    },
    "params": {
     "from": "from",
     "to": "to",
     "weight": "km",
     "weight_means": "distance",
     "measures": [
      "degree",
      "betweenness",
      "closeness",
      "communities",
      "paths"
     ],
     "source": "Utrecht"
    }
   },
   {
    "id": "to_r",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "To Rotterdam",
    "inputs": {
     "data": "net.paths"
    },
    "params": {
     "where": [
      {
       "column": "to",
       "op": "==",
       "value": "Rotterdam"
      }
     ]
    }
   },
   {
    "id": "mid_p",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percent",
    "inputs": {
     "data": "net.nodes"
    },
    "params": {
     "name": "share",
     "expr": "betweenness * 100"
    }
   },
   {
    "id": "mid_w",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "In one row",
    "inputs": {
     "data": "mid_p.data"
    },
    "params": {
     "rows": [],
     "key": "node",
     "values": "share",
     "fn": "first"
    }
   },
   {
    "id": "mid_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The busiest city",
    "inputs": {
     "data": "mid_p.data"
    },
    "params": {
     "order_by": "share",
     "n": 1
    }
   },
   {
    "id": "mid_s",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The six busiest",
    "inputs": {
     "data": "mid_p.data"
    },
    "params": {
     "order_by": "share",
     "n": 6
    }
   },
   {
    "id": "vars",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "variables"
    },
    "title": "Variables"
   },
   {
    "id": "cons",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constraints"
    },
    "title": "Constraints"
   },
   {
    "id": "plan",
    "module": "opt.linear",
    "version": "1.0.0",
    "title": "Cheapest plan",
    "inputs": {
     "variables": "vars.data",
     "constraints": "cons.data"
    },
    "params": {
     "direction": "minimise"
    }
   },
   {
    "id": "rule",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "One pallet more",
    "inputs": {
     "data": "plan.constraints"
    },
    "params": {
     "where": [
      {
       "column": "constraint",
       "op": "==",
       "value": "demand"
      }
     ]
    }
   },
   {
    "id": "plan_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "With the names of the depots",
    "inputs": {
     "data": "plan.solution"
    },
    "params": {
     "column": "variable",
     "mapping": [
      {
       "from": "from_utrecht",
       "to": "Utrecht"
      },
      {
       "from": "from_zwolle",
       "to": "Zwolle"
      },
      {
       "from": "from_eindhoven",
       "to": "Eindhoven"
      }
     ],
     "into": "depot"
    }
   },
   {
    "id": "plan_w",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "In one row",
    "inputs": {
     "data": "plan_n.data"
    },
    "params": {
     "rows": [],
     "key": "depot",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "cost",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The costs",
    "inputs": {
     "data": "plan.summary"
    },
    "params": {
     "where": [
      {
       "column": "statistic",
       "op": "==",
       "value": "objective"
      }
     ]
    }
   },
   {
    "id": "c_far",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bar chart",
    "inputs": {
     "data": "near.data"
    },
    "params": {
     "x": "shop",
     "primary": [
      "nearest_km"
     ],
     "type": "bar",
     "title": "Distance to the nearest depot (km)"
    }
   },
   {
    "id": "c_km",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Kilometres, as the crow flies",
    "inputs": {
     "data": "far_s.data"
    },
    "params": {
     "x": "shop",
     "primary": [
      "nearest_km"
     ],
     "type": "bar",
     "names": [
      {
       "column": "nearest_km",
       "name": "Kilometres, as the crow flies"
      }
     ],
     "colours": [
      {
       "name": "nearest_km",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Distance to the nearest depot, km"
    }
   },
   {
    "id": "c_mid",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Share of the shortest routes, %",
    "inputs": {
     "data": "mid_s.data"
    },
    "params": {
     "x": "node",
     "primary": [
      "share"
     ],
     "type": "bar",
     "names": [
      {
       "column": "share",
       "name": "Share of the shortest routes, %"
      }
     ],
     "colours": [
      {
       "name": "share",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Which share of the shortest routes runs through a city, %"
    }
   },
   {
    "id": "c_ship",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pallets per week",
    "inputs": {
     "data": "plan_n.data"
    },
    "params": {
     "x": "depot",
     "primary": [
      "value"
     ],
     "type": "column",
     "names": [
      {
       "column": "value",
       "name": "Pallets per week"
      }
     ],
     "colours": [
      {
       "name": "value",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "The cheapest plan: pallets per week"
    }
   },
   {
    "id": "c_btw",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bar chart",
    "inputs": {
     "data": "net.nodes"
    },
    "params": {
     "x": "node",
     "primary": [
      "betweenness"
     ],
     "type": "bar",
     "title": "Betweenness: how many shortest routes run through a city"
    }
   },
   {
    "id": "c_plan",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Column chart",
    "inputs": {
     "data": "plan.solution"
    },
    "params": {
     "x": "variable",
     "primary": [
      "value"
     ],
     "type": "column",
     "title": "Pallets per week from each depot"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Three kinds of question about the same supply chain. Distance: the great-circle (haversine) distance from each shop to its nearest depot shows which shops are far out. Network: a city with a high betweenness lies on many shortest routes; when that road is closed, deliveries suffer most. Communities show which cities belong together (Newman 2010).\n\nPlanning: linear programming finds the cheapest plan that meets every constraint (Hillier & Lieberman 2021). Its by-products answer the manager's next questions: the shadow price of a constraint says what one more unit of it would save, and a constraint with slack costs nothing.\n\nReferences: Newman, M. (2010). Networks: An Introduction. Oxford University Press; Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill; Freeman, L. C. (1977). A set of measures of centrality based on betweenness. Sociometry, 40(1), 35–41\n\nData: Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms.",
  "theory": "Three kinds of question about the same supply chain. Distance: the great-circle (haversine) distance from each shop to its nearest depot shows which shops are far out. Network: a city with a high betweenness lies on many shortest routes; when that road is closed, deliveries suffer most. Communities show which cities belong together (Newman 2010).\n\nPlanning: linear programming finds the cheapest plan that meets every constraint (Hillier & Lieberman 2021). Its by-products answer the manager's next questions: the shadow price of a constraint says what one more unit of it would save, and a constraint with slack costs nothing.",
  "references": [
   "Newman, M. (2010). Networks: An Introduction. Oxford University Press",
   "Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill",
   "Freeman, L. C. (1977). A set of measures of centrality based on betweenness. Sociometry, 40(1), 35–41"
  ],
  "exercises": [
   "Which shop is farthest from its nearest depot?",
   "Which city has the highest betweenness? What happens to routes from Utrecht if its roads close?",
   "What does the shadow price of the north rule say?"
  ],
  "data": "Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "max_u",
    "label": "Utrecht can ship at most",
    "cell": {
     "data": "variables",
     "row": {
      "name": "from_utrecht"
     },
     "column": "upper"
    },
    "min": 400,
    "max": 1200,
    "step": 50,
    "unit": "pallets",
    "note": "Start value 900."
   },
   {
    "id": "cost_u",
    "label": "Costs per pallet from Utrecht",
    "cell": {
     "data": "variables",
     "row": {
      "name": "from_utrecht"
     },
     "column": "objective"
    },
    "min": 0.8,
    "max": 1.6,
    "step": 0.05,
    "unit": "",
    "note": "Start value 1.0."
   },
   {
    "id": "cost_z",
    "label": "Costs per pallet from Zwolle",
    "cell": {
     "data": "variables",
     "row": {
      "name": "from_zwolle"
     },
     "column": "objective"
    },
    "min": 0.8,
    "max": 1.6,
    "step": 0.05,
    "unit": "",
    "note": "Start value 1.3."
   },
   {
    "id": "road",
    "label": "The road from Rotterdam to Utrecht",
    "cell": {
     "data": "roads",
     "row": {
      "from": "Rotterdam",
      "to": "Utrecht"
     },
     "column": "km"
    },
    "min": 60,
    "max": 300,
    "step": 10,
    "unit": "km",
    "note": "Start value 60. A detour makes it longer."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Three depots, twelve shops\n\n*This example was made with AI. It is for educational purposes only.*\n\nA wholesaler has depots in Utrecht, Zwolle and Eindhoven and delivers 1,500 pallets a week to shops all over the Netherlands. From where do you send what? The cheapest plan costs {{cost.value | decimals 0 | thousands}} units a week. And which city can the network not do without?\n\n**What you learn here:** how to measure what is 'near', how to find the weak spot of a network, and how to work out the cheapest plan."
   },
   {
    "type": "chart",
    "step": "c_km"
   },
   {
    "type": "text",
    "text": "**{{far_1.shop | decimals 0 | thousands}}** is furthest away: {{far_1.nearest_km | decimals 0 | thousands}} kilometres. On average a shop is {{far_m.km | decimals 0 | thousands}} kilometres from a depot."
   },
   {
    "type": "chart",
    "step": "c_mid"
   },
   {
    "type": "text",
    "text": "Of all shortest routes between two cities, {{mid_1.share | decimals 0 | thousands}}% run through **{{mid_1.node | decimals 0 | thousands}}**. If things go wrong there, the whole country notices."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThree tools.\n\n1. **Distance.** With longitude and latitude the step works out the distance over the globe, and picks the nearest depot. Over the road it is further.\n2. **Network.** Cities are dots, roads are lines. For each pair of cities the step looks for the shortest route. How often a city lies on such a route is its *betweenness*.\n3. **Plan.** *Linear programming* tries to make the costs as low as possible within the rules: together at least 1,500 pallets, at least 300 from Zwolle (the north) and 350 from Eindhoven (the south), and no depot above its maximum.\n\nUtrecht costs 1.0 per pallet, Eindhoven 1.1 and Zwolle 1.3. So: as much as the rules allow from Utrecht."
   },
   {
    "type": "text",
    "text": "## Now you are the planner\n\nPredict first, then move the sliders.\n\n1. Utrecht gets a larger building and can ship 1,200. Do the costs fall? Why (not)?\n2. Part of Utrecht burns down: at most 600. Which depot takes over, and what does it cost?\n3. How expensive must Utrecht become before the plan changes? Does it change gradually or all at once?\n4. The road between Rotterdam and Utrecht is closed: a detour of 300 km. Which city becomes busier?"
   },
   {
    "type": "sliders",
    "text": "**Costs per week:** {{cost.value | decimals 0 | thousands}}, with your choices **{{cost.value | choices | decimals 0 | thousands}}**\n\n**From Utrecht:** {{plan_w.Utrecht | decimals 0 | thousands}} pallets, with your choices **{{plan_w.Utrecht | choices | decimals 0 | thousands}} pallets**\n\n**From Zwolle:** {{plan_w.Zwolle | decimals 0 | thousands}} pallets, with your choices **{{plan_w.Zwolle | choices | decimals 0 | thousands}} pallets**\n\n**From Eindhoven:** {{plan_w.Eindhoven | decimals 0 | thousands}} pallets, with your choices **{{plan_w.Eindhoven | choices | decimals 0 | thousands}} pallets**\n\n**Shortest routes through Utrecht:** {{mid_w.Utrecht | decimals 0 | thousands}}%, with your choices **{{mid_w.Utrecht | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_ship"
   },
   {
    "type": "chart",
    "step": "c_mid"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA larger building in Utrecht brings nothing, because at the start it does not even use its 900. Only a rule that **binds** costs money. And a plan jumps: as long as Utrecht is cheapest nothing happens, and one step further hundreds of pallets move to another depot. That is typical of linear programming."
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
    "text": "## Work it out yourself\n\n1. **By hand:** Utrecht ships at most 600 pallets, Zwolle at least 300. How many come from Eindhoven at 1,500 in all? *(600, its maximum.)*\n2. **By hand:** what do 600, 300 and 600 pallets cost at 1.0, 1.3 and 1.1? *(1,650.)*\n3. **Draw it:** make a network of the corridors in your school. Which door must never be locked?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe amounts, costs and road distances are rounded and made up. The plan does not look at which shop gets which pallet, nor at lorries that must be full. The example 'Which truck drives where?' goes further with that."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Places of the cities: longitude and latitude. Everything else: made-up numbers.\n\n**The theory**\n\n- Plus Magazine, University of Cambridge, [Bridges and networks](https://plus.maths.org/bridges-networks-0). How the science of networks began with a walk.\n- Dantzig, G. B. (1963). *Linear Programming and Extensions*. Princeton University Press.\n\n**Going further**\n\n- Barabási, A.-L. (2016). *Network Science*. Cambridge University Press. Free to read on the author's website.\n- Bentzen, E. [An introduction to linear programming with applications](https://research-api.cbs.dk/ws/portalfiles/portal/88373654/eric_bentzen_an_introduction_to_linear_programming_with_applications_publishersversion.pdf). Copenhagen Business School."
   }
  ],
  "questions": [
   {
    "question": "What does one more pallet cost?",
    "answer": "{{rule.shadow_price | decimals 1 | thousands}}, the price of the cheapest depot that still has room. This is called the *shadow price*. It tells you where it pays to stretch a rule."
   },
   {
    "question": "Why is the city with most roads not always the most important?",
    "answer": "Because it is about position. A small town with the only bridge across a river can carry all traffic."
   },
   {
    "question": "Do companies really work like this?",
    "answer": "Yes. Parcel services, supermarkets and airlines solve such plans every day, with millions of unknowns."
   }
  ],
  "tour": {
   "title": "Network, distance and planning steps: deliver from where, and how much?: a short tour",
   "steps": [
    {
     "title": "Network, distance and planning steps: deliver from where, and how much?",
     "text": "A wholesaler with three depots supplies twelve shops in the Netherlands. The steps measure each shop's distance to the nearest depot, analyse the road network to find the city every route runs through, and plan how many pallets each depot ships at the lowest cost.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Three kinds of question about the same supply chain. Distance: the great-circle (haversine) distance from each shop to its nearest depot shows which shops are far out. Network: a city with a high betweenness lies on many shortest routes; when that road is closed, deliveries suffer most. Communities show which cities belong together (Newman 2010).",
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
      "id": "plan"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which shop is farthest from its nearest depot?\n2. Which city has the highest betweenness? What happens to routes from Utrecht if its roads close?\n3. What does the shadow price of the north rule say?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "plan.solution"
 }
}
