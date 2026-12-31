{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "product-mix",
 "title": "Product mix: linear programming",
 "version": 1,
 "field": "business",
 "description": "A glass factory makes doors and windows in three plants with limited hours. Which mix gives the most profit, and what is an extra hour in each plant worth? The Wyndor Glass problem from the textbook. This example was made with AI. It is for educational purposes only.",
 "data": {
  "variables": {
   "title": "Products",
   "description": "Decision variables with their profit per batch.",
   "attribution": "Hillier & Lieberman, Introduction to Operations Research, the Wyndor Glass example",
   "licence": "LicenseRef-Facts",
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
      "doors",
      3,
      0,
      null,
      "continuous",
      "Batches of doors per week (profit 3 thousand per batch)"
     ],
     [
      "windows",
      5,
      0,
      null,
      "continuous",
      "Batches of windows per week (profit 5 thousand per batch)"
     ]
    ]
   }
  },
  "constraints": {
   "title": "Plant hours",
   "description": "Hours per batch and hours available per plant per week.",
   "attribution": "Hillier & Lieberman, Introduction to Operations Research, the Wyndor Glass example",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "name",
     "expression"
    ],
    "rows": [
     [
      "plant_1",
      "doors <= 4"
     ],
     [
      "plant_2",
      "2 windows <= 12"
     ],
     [
      "plant_3",
      "3 doors + 2 windows <= 18"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Hours available in each hall.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "hours_1",
      4
     ],
     [
      "hours_2",
      12
     ],
     [
      "hours_3",
      18
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "batches": {
   "title": "Batches of doors",
   "description": "The values of doors along the curve. One row per value.",
   "embedded": {
    "columns": [
     "doors"
    ],
    "rows": [
     [
      0.0
     ],
     [
      0.25
     ],
     [
      0.5
     ],
     [
      0.75
     ],
     [
      1.0
     ],
     [
      1.25
     ],
     [
      1.5
     ],
     [
      1.75
     ],
     [
      2.0
     ],
     [
      2.25
     ],
     [
      2.5
     ],
     [
      2.75
     ],
     [
      3.0
     ],
     [
      3.25
     ],
     [
      3.5
     ],
     [
      3.75
     ],
     [
      4.0
     ],
     [
      4.25
     ],
     [
      4.5
     ],
     [
      4.75
     ],
     [
      5.0
     ],
     [
      5.25
     ],
     [
      5.5
     ],
     [
      5.75
     ],
     [
      6.0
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
  "id": "product-mix",
  "title": "Product mix: linear programming",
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
    "id": "batches",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Batches of doors",
    "params": {
     "data": "batches"
    }
   },
   {
    "id": "batches_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Batches of doors, with the constants",
    "inputs": {
     "left": "batches.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "edge_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How many windows are still possible",
    "inputs": {
     "data": "batches_k.data"
    },
    "params": {
     "name": "hall_2",
     "expr": "hours_2 / 2"
    }
   },
   {
    "id": "edge_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How many windows are still possible",
    "inputs": {
     "data": "edge_1.data"
    },
    "params": {
     "name": "hall_3",
     "expr": "(hours_3 - 3 * doors) / 2"
    }
   },
   {
    "id": "edge",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How many windows are still possible",
    "inputs": {
     "data": "edge_2.data"
    },
    "params": {
     "name": "most",
     "expr": "min(hall_2, hall_3) if doors <= hours_1 and hall_3 >= 0 else 0 / 0"
    }
   },
   {
    "id": "c_edge",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Most windows possible",
    "inputs": {
     "data": "edge.data"
    },
    "params": {
     "x": "doors",
     "primary": [
      "most"
     ],
     "type": "area",
     "names": [
      {
       "column": "most",
       "name": "Most windows possible"
      }
     ],
     "colours": [
      {
       "name": "most",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Batches of windows that are still possible, by the number of batches of doors"
    }
   },
   {
    "id": "v",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "variables"
    }
   },
   {
    "id": "obj",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Profit per batch",
    "inputs": {
     "data": "v.data"
    },
    "params": {
     "rows": [
      "type"
     ],
     "key": "name",
     "values": "objective",
     "fn": "first"
    }
   },
   {
    "id": "obj_n",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Profit per batch, named",
    "inputs": {
     "data": "obj.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "doors",
       "rename": "p_doors"
      },
      {
       "column": "windows",
       "rename": "p_windows"
      }
     ]
    }
   },
   {
    "id": "edge_p",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The edge with the profit",
    "inputs": {
     "left": "edge.data",
     "right": "obj_n.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "edge_v",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Profit along the edge",
    "inputs": {
     "data": "edge_p.data"
    },
    "params": {
     "name": "profit",
     "expr": "p_doors * doors + p_windows * most"
    }
   },
   {
    "id": "c_profit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Profit along the edge",
    "inputs": {
     "data": "edge_v.data"
    },
    "params": {
     "x": "doors",
     "primary": [
      "profit"
     ],
     "type": "line",
     "names": [
      {
       "column": "profit",
       "name": "Profit along the edge"
      }
     ],
     "colours": [
      {
       "name": "profit",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Profit, thousand euros a week, by the number of batches of doors"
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
     "expr": "concat('doors <= ', hours_1) if name == 'plant_1' else (concat('2 windows <= ', hours_2) if name == 'plant_2' else concat('3 doors + 2 windows <= ', hours_3))"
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
    "title": "Most profitable mix",
    "inputs": {
     "variables": "v.data",
     "constraints": "c_ready.data"
    },
    "params": {
     "direction": "maximise"
    }
   },
   {
    "id": "plan",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The plan",
    "inputs": {
     "data": "lp.solution"
    },
    "params": {
     "name": "product",
     "expr": "'Doors' if variable == 'doors' else 'Windows'"
    }
   },
   {
    "id": "c_plan",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Batches",
    "inputs": {
     "data": "plan.data"
    },
    "params": {
     "x": "product",
     "primary": [
      "value"
     ],
     "type": "bar",
     "names": [
      {
       "column": "value",
       "name": "Batches"
      }
     ],
     "colours": [
      {
       "name": "value",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "The best plan, batches a week"
    }
   },
   {
    "id": "halls",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The halls",
    "inputs": {
     "data": "lp.constraints"
    },
    "params": {
     "name": "hall",
     "expr": "'Hall 1: doors' if constraint == 'plant_1' else ('Hall 2: windows' if constraint == 'plant_2' else 'Hall 3: both')"
    }
   },
   {
    "id": "c_price",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Worth of an extra hour",
    "inputs": {
     "data": "halls.data"
    },
    "params": {
     "x": "hall",
     "primary": [
      "shadow_price"
     ],
     "type": "bar",
     "names": [
      {
       "column": "shadow_price",
       "name": "Worth of an extra hour"
      }
     ],
     "colours": [
      {
       "name": "shadow_price",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "What an extra hour in each hall yields, thousand euros"
    }
   },
   {
    "id": "total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Total profit",
    "inputs": {
     "data": "lp.solution"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "contribution",
       "name": "profit"
      }
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Linear programming (Dantzig 1947) maximises a linear objective under linear constraints. Wyndor Glass makes doors (x₁, profit 3 per batch) and windows (x₂, profit 5): plant 1 has 4 hours (x₁ ≤ 4), plant 2 12 hours (2x₂ ≤ 12), plant 3 18 hours (3x₁ + 2x₂ ≤ 18).\n\nThe optimum lies at a corner of the feasible region: x₁ = 2, x₂ = 6, profit 36. The shadow price of a constraint is the extra profit of one more unit of it: an hour in plant 2 is worth 1.5, in plant 3 worth 1, in plant 1 nothing, because it has hours left. Shadow prices tell a manager where extra capacity pays.\n\nReferences: Dantzig, G. B. (1963). Linear Programming and Extensions. Princeton University Press; Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 3–4 (the Wyndor Glass example)\n\nData: The textbook's numbers (Hillier & Lieberman); facts of a published example.",
  "theory": "Linear programming (Dantzig 1947) maximises a linear objective under linear constraints. Wyndor Glass makes doors (x₁, profit 3 per batch) and windows (x₂, profit 5): plant 1 has 4 hours (x₁ ≤ 4), plant 2 12 hours (2x₂ ≤ 12), plant 3 18 hours (3x₁ + 2x₂ ≤ 18).\n\nThe optimum lies at a corner of the feasible region: x₁ = 2, x₂ = 6, profit 36. The shadow price of a constraint is the extra profit of one more unit of it: an hour in plant 2 is worth 1.5, in plant 3 worth 1, in plant 1 nothing, because it has hours left. Shadow prices tell a manager where extra capacity pays.",
  "references": [
   "Dantzig, G. B. (1963). Linear Programming and Extensions. Princeton University Press",
   "Hillier, F. S., & Lieberman, G. J. (2021). Introduction to Operations Research (11th ed.). McGraw-Hill, ch. 3–4 (the Wyndor Glass example)"
  ],
  "exercises": [
   "Which plants are binding, and what is one more hour in each worth?",
   "Raise the profit of doors to 8. Does the best mix change?",
   "Give plant 2 four more hours. Does the profit rise by 4 × 1.5?"
  ],
  "data": "The textbook's numbers (Hillier & Lieberman); facts of a published example."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "doors",
    "label": "Profit on a batch of doors",
    "cell": {
     "data": "variables",
     "row": {
      "name": "doors"
     },
     "column": "objective"
    },
    "min": 0,
    "max": 12,
    "step": 0.5,
    "unit": "thousand euros",
    "note": "Start value 3."
   },
   {
    "id": "windows",
    "label": "Profit on a batch of windows",
    "cell": {
     "data": "variables",
     "row": {
      "name": "windows"
     },
     "column": "objective"
    },
    "min": 0,
    "max": 12,
    "step": 0.5,
    "unit": "thousand euros",
    "note": "Start value 5."
   },
   {
    "id": "hours_1",
    "label": "Hours in hall 1",
    "cell": {
     "data": "choices",
     "row": {
      "name": "hours_1"
     },
     "column": "value"
    },
    "min": 1,
    "max": 6,
    "step": 1,
    "unit": "hours",
    "note": "Start value 4."
   },
   {
    "id": "hours_2",
    "label": "Hours in hall 2",
    "cell": {
     "data": "choices",
     "row": {
      "name": "hours_2"
     },
     "column": "value"
    },
    "min": 2,
    "max": 24,
    "step": 1,
    "unit": "hours",
    "note": "Start value 12."
   },
   {
    "id": "hours_3",
    "label": "Hours in hall 3",
    "cell": {
     "data": "choices",
     "row": {
      "name": "hours_3"
     },
     "column": "value"
    },
    "min": 6,
    "max": 30,
    "step": 1,
    "unit": "hours",
    "note": "Start value 18."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Doors or windows?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA factory makes doors and windows. A batch of windows yields 5 thousand euros and a batch of doors 3. So make only windows? No. The best is {{lp.solution.value | variable = doors | decimals 0 | thousands}} batches of doors and {{lp.solution.value | variable = windows | decimals 0 | thousands}} of windows, for {{total.profit | decimals 0 | thousands}} thousand euros a week. And one of the three halls is standing partly idle in that best plan.\n\n**What you learn here:** how you get the most out of limited means, and what an extra hour is worth in each place."
   },
   {
    "type": "chart",
    "step": "c_edge"
   },
   {
    "type": "text",
    "text": "Everything under the line is possible, everything above it is not. Up to two batches of doors you can go on making six of windows. After that, every batch of doors costs you one and a half of windows."
   },
   {
    "type": "chart",
    "step": "c_profit"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nWrite down what you want and what is not possible:\n\n- **As much as possible:** 3 × doors + 5 × windows\n- **Hall 1** (doors): doors ≤ {{choice_row.hours_1 | decimals 0 | thousands}}\n- **Hall 2** (windows): 2 × windows ≤ {{choice_row.hours_2 | decimals 0 | thousands}}\n- **Hall 3** (both): 3 × doors + 2 × windows ≤ {{choice_row.hours_3 | decimals 0 | thousands}}\n\nAll limits are straight lines. Then the best plan is always at a **corner** of the area that is possible. A computer therefore only has to walk from corner to corner, uphill each time. George Dantzig invented that in 1947: the simplex method. Airlines, oil companies and hospitals calculate with it every day, with millions of unknowns."
   },
   {
    "type": "text",
    "text": "## Change the factory\n\nPredict first, then move the sliders.\n\n1. Raise the profit on doors slowly: 4, 5, 6, 7, 8. When does the plan change, and does it change bit by bit or all at once?\n2. Give hall 1 two extra hours. What does it yield? Look at the chart of what an extra hour is worth.\n3. Now give hall 2 one extra hour. Does the profit go up by what the chart said?\n4. And six extra hours in hall 2, and then eight? Does the yield keep growing?"
   },
   {
    "type": "sliders",
    "text": "**Batches of doors:** {{lp.solution.value | variable = doors | decimals 1 | thousands}}, with your choices **{{lp.solution.value | variable = doors | choices | decimals 1 | thousands}}**\n\n**Batches of windows:** {{lp.solution.value | variable = windows | decimals 1 | thousands}}, with your choices **{{lp.solution.value | variable = windows | choices | decimals 1 | thousands}}**\n\n**Profit:** {{total.profit | decimals 1 | thousands}} thousand euros a week, with your choices **{{total.profit | choices | decimals 1 | thousands}} thousand euros a week**\n\n**An extra hour in hall 2 is worth:** {{lp.constraints.shadow_price | constraint = plant_2 | decimals 1 | thousands}} thousand, with your choices **{{lp.constraints.shadow_price | constraint = plant_2 | choices | decimals 1 | thousands}} thousand**"
   },
   {
    "type": "chart",
    "step": "c_plan"
   },
   {
    "type": "chart",
    "step": "c_price"
   },
   {
    "type": "chart",
    "step": "c_edge"
   },
   {
    "type": "chart",
    "step": "c_profit"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe plan stays the same for a long time and then jumps to another corner. And an extra hour is only worth something where there is a shortage. That value is called the **shadow price**. It tells you exactly how much you may at most pay for overtime in each hall."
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
    "text": "## Work it out yourself\n\n1. **By hand:** work out the profit at the four corners: (4 doors, 0 windows), (4, 3), (2, 6) and (0, 6). *(12, 27, 36 and 30.)*\n2. **By hand:** hall 2 gets 13 hours. Find the new corner. *(6.5 windows, 5 ÷ 3 doors: 37.5. That is 1.5 more.)*\n3. **Make one:** you have two hours for homework and two subjects. What are your limits, and what do you want to maximise?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEverything is proportional: twice as many hours, twice as many windows. Everything that is made is sold, and all numbers are exactly known."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Dantzig, G. B. (1963). *Linear Programming and Extensions*. Princeton University Press.\n\n**The theory**\n\n- Bradley, S. P., Hax, A. C., & Magnanti, T. L. (1977). [Applied Mathematical Programming](https://web.mit.edu/15.053/www/AMP.htm). The whole book is free to read at MIT.\n\n**Going further**\n\n- Hillier, F. S., & Lieberman, G. J. (2021). *Introduction to Operations Research* (11th ed.), chapters 3–4. McGraw-Hill. This factory, Wyndor Glass, comes from there."
   }
  ],
  "questions": [
   {
    "question": "Why is an extra hour in hall 1 worth nothing?",
    "answer": "There are already hours left there: two batches of doors need two of the four hours. More of what you have left over is of no use."
   },
   {
    "question": "What if you can only make whole batches?",
    "answer": "Then the best plan is not always at a corner any more, and it becomes much harder to calculate. The example with the nurses is about that."
   },
   {
    "question": "Does the shadow price stay the same?",
    "answer": "Only for a while. If hall 2 gets more than six extra hours, hall 3 is what holds you back, and more hours in hall 2 yield nothing."
   }
  ],
  "tour": {
   "title": "Product mix: linear programming: a short tour",
   "steps": [
    {
     "title": "Product mix: linear programming",
     "text": "A glass factory makes doors and windows in three plants with limited hours. Which mix gives the most profit, and what is an extra hour in each plant worth? The Wyndor Glass problem from the textbook.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Linear programming (Dantzig 1947) maximises a linear objective under linear constraints. Wyndor Glass makes doors (x₁, profit 3 per batch) and windows (x₂, profit 5): plant 1 has 4 hours (x₁ ≤ 4), plant 2 12 hours (2x₂ ≤ 12), plant 3 18 hours (3x₁ + 2x₂ ≤ 18).",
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
     "text": "Try these:\n\n1. Which plants are binding, and what is one more hour in each worth?\n2. Raise the profit of doors to 8. Does the best mix change?\n3. Give plant 2 four more hours. Does the profit rise by 4 × 1.5?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "lp.solution"
 }
}
