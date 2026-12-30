{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "networks-and-planning",
 "title": "Network, distance and planning steps: deliver from where, and how much?",
 "version": 1,
 "field": "showcase",
 "description": "A wholesaler with three depots supplies twelve shops in the Netherlands. The steps measure each shop's distance to the nearest depot, analyse the road network to find the city every route runs through, and plan how many pallets each depot ships at the lowest cost.",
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
 }
}
