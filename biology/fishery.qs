{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "fishery",
 "title": "Fishery: sustainable yield and collapse",
 "version": 1,
 "field": "biology",
 "description": "A fish stock grows logistically and a fleet fishes it with a given effort. Moderate effort gives a steady catch; too much effort first catches more, then destroys the stock. The step Optimise looks for the effort with the highest lasting catch.",
 "assistant": {
  "main_variable": "catch"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Schaefer, M. B. (1954). Some aspects of the dynamics of populations important to the management of commercial marine fisheries. Bulletin of the Inter-American Tropical Tuna Commission, 1(2), 27–56",
   "embedded": {
    "columns": [
     "name",
     "kind",
     "equation",
     "inflows",
     "outflows",
     "table",
     "group",
     "units",
     "doc"
    ],
    "rows": [
     [
      "fish",
      "stock",
      "capacity",
      "regrowth",
      "catch",
      "",
      "Stock",
      "tonnes",
      "Fish stock"
     ],
     [
      "regrowth",
      "flow",
      "r * fish * (1 - fish / capacity)",
      "",
      "",
      "",
      "Stock",
      "tonnes/year",
      "Natural growth of the stock"
     ],
     [
      "catch",
      "flow",
      "catchability * effort * fish",
      "",
      "",
      "",
      "Fleet",
      "tonnes/year",
      "Catch: effort times stock"
     ],
     [
      "total_catch",
      "stock",
      "0",
      "catch",
      "",
      "",
      "Fleet",
      "tonnes",
      "Catch since the start"
     ],
     [
      "msy",
      "aux",
      "r * capacity / 4",
      "",
      "",
      "",
      "Theory",
      "tonnes/year",
      "Maximum sustainable yield r·K/4"
     ],
     [
      "msy_effort",
      "aux",
      "r / (2 * catchability)",
      "",
      "",
      "",
      "Theory",
      "boats",
      "Effort that gives the maximum sustainable yield"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "capacity",
      100000,
      "Carrying capacity (tonnes)"
     ],
     [
      "r",
      0.4,
      "Growth rate per year"
     ],
     [
      "catchability",
      0.001,
      "Share of the stock one boat catches per year"
     ],
     [
      "effort",
      150,
      "Boats fishing"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": []
   }
  },
  "fleets": {
   "title": "Sizes of the fleet",
   "description": "The numbers of boats for which the lasting catch is worked out. One row per size.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "boats"
    ],
    "rows": [
     [
      0
     ],
     [
      10
     ],
     [
      20
     ],
     [
      30
     ],
     [
      40
     ],
     [
      50
     ],
     [
      60
     ],
     [
      70
     ],
     [
      80
     ],
     [
      90
     ],
     [
      100
     ],
     [
      110
     ],
     [
      120
     ],
     [
      130
     ],
     [
      140
     ],
     [
      150
     ],
     [
      160
     ],
     [
      170
     ],
     [
      180
     ],
     [
      190
     ],
     [
      200
     ],
     [
      210
     ],
     [
      220
     ],
     [
      230
     ],
     [
      240
     ],
     [
      250
     ],
     [
      260
     ],
     [
      270
     ],
     [
      280
     ],
     [
      290
     ],
     [
      300
     ],
     [
      310
     ],
     [
      320
     ],
     [
      330
     ],
     [
      340
     ],
     [
      350
     ],
     [
      360
     ],
     [
      370
     ],
     [
      380
     ],
     [
      390
     ],
     [
      400
     ],
     [
      410
     ],
     [
      420
     ],
     [
      430
     ],
     [
      440
     ],
     [
      450
     ],
     [
      460
     ],
     [
      470
     ],
     [
      480
     ],
     [
      490
     ],
     [
      500
     ]
    ]
   }
  }
 },
 "variants": {
  "msy_effort": {
   "of": "constants",
   "title": "Effort at the maximum sustainable yield",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "effort"
     },
     "column": "value",
     "value": 200,
     "was": 150
    }
   ]
  },
  "overfishing": {
   "of": "constants",
   "title": "Overfishing",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "effort"
     },
     "column": "value",
     "value": 380,
     "was": 150
    }
   ]
  }
 },
 "scenarios": {
  "msy_effort": {
   "title": "Effort at the maximum sustainable yield",
   "variants": [
    "msy_effort"
   ]
  },
  "overfishing": {
   "title": "Overfishing",
   "variants": [
    "overfishing"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "fishery",
  "title": "Fishery: sustainable yield and collapse",
  "steps": [
   {
    "id": "fleets",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Sizes of the fleet",
    "params": {
     "data": "fleets"
    }
   },
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "equations"
    }
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constants"
    }
   },
   {
    "id": "k_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The constants in one row",
    "inputs": {
     "data": "k.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "fleet_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every size of the fleet with the constants",
    "inputs": {
     "left": "fleets.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "lasting",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Catch that lasts, per size of the fleet",
    "inputs": {
     "data": "fleet_k.data"
    },
    "params": {
     "name": "lasting_catch",
     "expr": "max(0, catchability * boats * capacity * (1 - catchability * boats / r))"
    }
   },
   {
    "id": "c_lasting",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Catch that lasts",
    "inputs": {
     "data": "lasting.data"
    },
    "params": {
     "x": "boats",
     "primary": [
      "lasting_catch"
     ],
     "type": "line",
     "names": [
      {
       "column": "lasting_catch",
       "name": "Catch that lasts"
      }
     ],
     "chart_size": "full",
     "title": "Catch a year that lasts, tonnes, by number of boats"
    }
   },
   {
    "id": "lk",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "tables"
    }
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 50,
     "dt": 0.05,
     "save_every": 5
    }
   },
   {
    "id": "c_stock",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Fish in the sea",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "fish"
     ],
     "type": "area",
     "names": [
      {
       "column": "fish",
       "name": "Fish in the sea"
      }
     ],
     "colours": [
      {
       "name": "fish",
       "colour": "teal"
      }
     ],
     "chart_size": "full",
     "title": "Fish in the sea, tonnes"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Catch a year",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "catch"
     ],
     "type": "line",
     "names": [
      {
       "column": "catch",
       "name": "Catch a year"
      }
     ],
     "chart_size": "full",
     "title": "Catch a year, tonnes"
    }
   },
   {
    "id": "best",
    "module": "sim.optimise",
    "version": "1.0.0",
    "title": "Which effort gives the highest catch after 50 years?",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "decisions": [
      {
       "name": "effort",
       "min": 0,
       "max": 400
      }
     ],
     "objective": "catch",
     "at": "last",
     "direction": "maximise",
     "method": "nelder_mead",
     "budget": 60,
     "seed": 1
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Schaefer (1954) combined logistic growth with a catch proportional to effort and stock: dN/dt = r·N·(1 − N/K) − q·E·N. At equilibrium the catch is q·E·K·(1 − q·E/r). It is highest, the maximum sustainable yield r·K/4, at the effort E = r/(2q), which leaves the stock at half its carrying capacity.\n\nMore effort catches more for a while, but the lasting catch falls and above E = r/q the stock dies out. Gordon (1954) showed that open access drives effort past this point, the tragedy of the commons in a lake.\n\nReferences: Schaefer, M. B. (1954). Some aspects of the dynamics of populations important to the management of commercial marine fisheries. Bulletin of the Inter-American Tropical Tuna Commission, 1(2), 27–56; Gordon, H. S. (1954). The economic theory of a common-property resource: the fishery. Journal of Political Economy, 62(2), 124–142; Clark, C. W. (2010). Mathematical Bioeconomics (3rd ed.), ch. 1. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Schaefer (1954) combined logistic growth with a catch proportional to effort and stock: dN/dt = r·N·(1 − N/K) − q·E·N. At equilibrium the catch is q·E·K·(1 − q·E/r). It is highest, the maximum sustainable yield r·K/4, at the effort E = r/(2q), which leaves the stock at half its carrying capacity.\n\nMore effort catches more for a while, but the lasting catch falls and above E = r/q the stock dies out. Gordon (1954) showed that open access drives effort past this point, the tragedy of the commons in a lake.",
  "references": [
   "Schaefer, M. B. (1954). Some aspects of the dynamics of populations important to the management of commercial marine fisheries. Bulletin of the Inter-American Tropical Tuna Commission, 1(2), 27–56",
   "Gordon, H. S. (1954). The economic theory of a common-property resource: the fishery. Journal of Political Economy, 62(2), 124–142",
   "Clark, C. W. (2010). Mathematical Bioeconomics (3rd ed.), ch. 1. Wiley"
  ],
  "exercises": [
   "Which effort does the optimiser find? Compare with r/(2q) = 200 boats.",
   "In the overfishing scenario the catch is high in the first years. When does it fall below the sustainable catch?",
   "Above which effort does the stock die out? Check with r/q."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "time": {
   "step": "sim",
   "column": "time",
   "label": "Year",
   "start": 0
  },
  "sliders": [
   {
    "id": "effort",
    "label": "Boats at sea",
    "cell": {
     "data": "constants",
     "row": {
      "name": "effort"
     },
     "column": "value"
    },
    "min": 0,
    "max": 500,
    "step": 10,
    "unit": "boats",
    "note": "Each boat catches a fixed share of the fish that are there. More boats catch more today.",
    "note_moved": "After 50 years this fleet catches {{sim.data.catch | time = last | choices | decimals 0 | thousands}} tonnes a year.",
    "min_text": "nobody fishes"
   },
   {
    "id": "r",
    "label": "How fast the fish multiply",
    "cell": {
     "data": "constants",
     "row": {
      "name": "r"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 1,
    "step": 0.05,
    "unit": "a year",
    "note": "Herring multiplies fast, a deep-sea fish slowly. The slower the fish, the smaller the fleet it can bear.",
    "note_moved": "The highest catch that lasts now needs {{sim.data.msy_effort | time = last | choices | decimals 0}} boats.",
    "min_text": "slow",
    "max_text": "fast"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How many boats can a sea bear?\n\nA fleet of {{k_row.effort | decimals 0}} boats fishes a sea that nobody fished before. In the first year the nets are full. After fifty years the catch is {{sim.data.catch | time = last | decimals 0 | thousands}} tonnes a year, and {{sim.data.fish | time = last | decimals 0 | thousands}} tonnes of fish are left of the {{k_row.capacity | decimals 0 | thousands}} at the start."
   },
   {
    "type": "text",
    "text": "In year {{sim.data.time | time = chosen | decimals 0}} there are **{{sim.data.fish | time = chosen | decimals 0 | thousands}}** tonnes of fish, and the fleet catches **{{sim.data.catch | time = chosen | decimals 0 | thousands}}** tonnes a year. Press ▶ in the bar at the top to let the years go by."
   },
   {
    "type": "chart",
    "step": "c_stock"
   },
   {
    "type": "chart",
    "step": "chart"
   },
   {
    "type": "text",
    "text": "## Now you are in charge of the fleet\n\nMove the sliders. Which fleet still has the best catch after fifty years?"
   },
   {
    "type": "sliders",
    "text": "**Catch in year 50:** {{sim.data.catch | time = last | decimals 0 | thousands}} tonnes a year, with your choices **{{sim.data.catch | time = last | choices | decimals 0 | thousands}}**\n\n**Fish left in year 50:** {{sim.data.fish | time = last | decimals 0 | thousands}} tonnes, with your choices **{{sim.data.fish | time = last | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "text",
    "text": "## More boats, less fish\n\nThe line shows the catch that a fleet can keep up for ever. It rises, reaches a top and falls. The computer tried many fleets and found the top at **{{best.best.effort | decimals 0}} boats**, good for {{best.best.catch | decimals 0 | thousands}} tonnes a year."
   },
   {
    "type": "chart",
    "step": "c_lasting"
   },
   {
    "type": "text",
    "text": "| Fleet | Catch in the first year | Catch after 50 years |\n|---|---|---|\n| {{k_row.effort | decimals 0}} boats | {{sim.data.total_catch | time = 1 | decimals 0 | thousands}} | {{sim.data.catch | time = last | decimals 0 | thousands}} |\n| 200 boats | {{sim.data.total_catch | time = 1 | scenario msy_effort | decimals 0 | thousands}} | {{sim.data.catch | time = last | scenario msy_effort | decimals 0 | thousands}} |\n| 380 boats | {{sim.data.total_catch | time = 1 | scenario overfishing | decimals 0 | thousands}} | {{sim.data.catch | time = last | scenario overfishing | decimals 0 | thousands}} |\n\nThe largest fleet has the best first year and the worst fiftieth. Every skipper gains from one more boat, and together they lose. That is why a sea needs an agreement."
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
     "sim": "Every small step in time: fish are born, fish are caught, and the rest is the stock of the next step.",
     "best": "Runs the model again and again with another number of boats, and keeps the one with the highest catch in year 50.",
     "lasting": "The catch at which as many fish are born as are caught, for each number of boats."
    }
   },
   {
    "type": "text",
    "text": "## About this model\n\nThis is the model of Schaefer (1954), still the start of every course on fisheries. The numbers are made up and of a realistic order. A real sea has good and bad years, several kinds of fish and skippers who go home when the catch no longer pays. The theory, the sources and exercises are on the Model page."
   }
  ],
  "questions": [
   {
    "question": "Why does the catch fall when nothing changes?",
    "answer": "At the start the sea is full, so every net is full. The fleet takes more than is born, and the stock shrinks until births and catch are equal. With {{k_row.effort | decimals 0}} boats that is at {{sim.data.fish | time = last | decimals 0 | thousands}} tonnes of fish."
   },
   {
    "question": "When do fish multiply fastest?",
    "answer": "When the sea is half full. In an empty sea there are few parents, in a full sea there is no food left. Half full is {{sim.data.msy | time = last | decimals 0 | thousands}} tonnes of new fish a year here, and that is the most a fleet can take for ever."
   },
   {
    "question": "At how many boats do the fish die out?",
    "answer": "When a fleet takes a larger share each year than the fish can multiply by. Here that is at 400 boats: 400 times 0.1% is 40%, and the fish multiply by at most 40% a year."
   }
  ],
  "tour": {
   "title": "Fishery: sustainable yield and collapse: a short tour",
   "steps": [
    {
     "title": "Fishery: sustainable yield and collapse",
     "text": "A fish stock grows logistically and a fleet fishes it with a given effort. Moderate effort gives a steady catch; too much effort first catches more, then destroys the stock. The step Optimise looks for the effort with the highest lasting catch.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Schaefer (1954) combined logistic growth with a catch proportional to effort and stock: dN/dt = r·N·(1 − N/K) − q·E·N. At equilibrium the catch is q·E·K·(1 − q·E/r). It is highest, the maximum sustainable yield r·K/4, at the effort E = r/(2q), which leaves the stock at half its carrying capacity.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "Read the result",
     "text": "The app traces why the main variable moves as it does, back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does Catch: effort times stock [tonnes/year] change like this?",
     "object": {
      "type": "chart",
      "variable": "catch"
     },
     "needs_run": true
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
     "text": "Try these:\n\n1. Which effort does the optimiser find? Compare with r/(2q) = 200 boats.\n2. In the overfishing scenario the catch is high in the first years. When does it fall below the sustainable catch?\n3. Above which effort does the stock die out? Check with r/q."
    }
   ]
  }
 }
}
