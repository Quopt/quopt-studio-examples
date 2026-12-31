{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "consecutive-reactions",
 "title": "Consecutive reactions: when to stop the reactor",
 "version": 1,
 "field": "chemistry",
 "description": "A reacts to the wanted product B, which reacts further to the unwanted C. The amount of B rises, peaks and falls. The model shows the intermediate and the best moment to stop. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "a"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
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
      "a",
      "stock",
      "a0",
      "",
      "step1",
      "",
      "Reactor",
      "mol/L",
      "[A], the raw material"
     ],
     [
      "b",
      "stock",
      "0",
      "step1",
      "step2",
      "",
      "Reactor",
      "mol/L",
      "[B], the wanted product"
     ],
     [
      "c",
      "stock",
      "0",
      "step2",
      "",
      "",
      "Reactor",
      "mol/L",
      "[C], the unwanted by-product"
     ],
     [
      "step1",
      "flow",
      "k1 * a",
      "",
      "",
      "",
      "Reactor",
      "mol/(L·min)",
      "A → B"
     ],
     [
      "step2",
      "flow",
      "k2 * b",
      "",
      "",
      "",
      "Reactor",
      "mol/(L·min)",
      "B → C"
     ],
     [
      "yield_b",
      "aux",
      "b / a0",
      "",
      "",
      "",
      "Reactor",
      "",
      "Share of A turned into B"
     ],
     [
      "t_max",
      "aux",
      "LN(k1 / k2) / (k1 - k2)",
      "",
      "",
      "",
      "Reactor",
      "min",
      "Time of the highest [B] by the formula"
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
      "a0",
      1.0,
      "Starting concentration of A (mol/L)"
     ],
     [
      "k1",
      0.2,
      "Rate constant of A → B (1/min)"
     ],
     [
      "k2",
      0.05,
      "Rate constant of B → C (1/min)"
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
  }
 },
 "variants": {
  "fast_second": {
   "of": "constants",
   "title": "B reacts on fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "k2"
     },
     "column": "value",
     "value": 0.4,
     "was": 0.05
    }
   ]
  },
  "hotter": {
   "of": "constants",
   "title": "Hotter: both steps twice as fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "k1"
     },
     "column": "value",
     "value": 0.4,
     "was": 0.2
    },
    {
     "match": {
      "name": "k2"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.05
    }
   ]
  }
 },
 "scenarios": {
  "fast_second": {
   "title": "B reacts on fast",
   "variants": [
    "fast_second"
   ]
  },
  "hotter": {
   "title": "Hotter: both steps twice as fast",
   "variants": [
    "hotter"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "consecutive-reactions",
  "title": "Consecutive reactions: when to stop the reactor",
  "steps": [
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
     "stop": 80,
     "dt": 0.05,
     "save_every": 8
    }
   },
   {
    "id": "c_c",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Waste C, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "c"
     ],
     "type": "area",
     "names": [
      {
       "column": "c",
       "name": "Waste C, mol/L"
      }
     ],
     "colours": [
      {
       "name": "c",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Waste C, mol/L, per minute"
    }
   },
   {
    "id": "c_b",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Product B, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "b"
     ],
     "type": "line",
     "names": [
      {
       "column": "b",
       "name": "Product B, mol/L"
      }
     ],
     "colours": [
      {
       "name": "b",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Product B, mol/L, per minute"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The three substances",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a",
      "b",
      "c"
     ],
     "type": "lines",
     "names": [
      {
       "column": "a",
       "name": "Raw material A"
      },
      {
       "column": "b",
       "name": "Product B"
      },
      {
       "column": "c",
       "name": "Waste C"
      }
     ],
     "colours": [
      {
       "name": "a",
       "colour": "blue"
      },
      {
       "name": "b",
       "colour": "green"
      },
      {
       "name": "c",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration, mol/L, per minute"
    }
   },
   {
    "id": "top_b",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The most product",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "b",
     "n": 1
    }
   },
   {
    "id": "at_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Raw material, product and by-product",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a",
      "b",
      "c",
      "yield_b"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "For A → B → C with first-order steps k₁ and k₂, [A] falls exponentially, [B] rises while it is made faster than it reacts away, and peaks at t_max = ln(k₁/k₂)/(k₁ − k₂). The highest yield of B depends only on the ratio k₂/k₁. Process engineers stop a batch reactor at t_max, or change the temperature to shift the ratio.\n\nWhen k₂ ≫ k₁ the intermediate hardly builds up and its concentration follows the steady-state approximation d[B]/dt ≈ 0, a tool used throughout kinetics.\n\nReferences: Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press; Levenspiel, O. (1999). Chemical Reaction Engineering (3rd ed.), ch. 8 (reactions in series). Wiley; Fogler, H. S. (2016). Elements of Chemical Reaction Engineering (5th ed.), ch. 8. Prentice Hall\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "For A → B → C with first-order steps k₁ and k₂, [A] falls exponentially, [B] rises while it is made faster than it reacts away, and peaks at t_max = ln(k₁/k₂)/(k₁ − k₂). The highest yield of B depends only on the ratio k₂/k₁. Process engineers stop a batch reactor at t_max, or change the temperature to shift the ratio.\n\nWhen k₂ ≫ k₁ the intermediate hardly builds up and its concentration follows the steady-state approximation d[B]/dt ≈ 0, a tool used throughout kinetics.",
  "references": [
   "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
   "Levenspiel, O. (1999). Chemical Reaction Engineering (3rd ed.), ch. 8 (reactions in series). Wiley",
   "Fogler, H. S. (2016). Elements of Chemical Reaction Engineering (5th ed.), ch. 8. Prentice Hall"
  ],
  "exercises": [
   "When does B peak? Compare with t_max.",
   "Does heating (both steps twice as fast) change the highest yield, or only when it is reached?",
   "In the scenario where B reacts on fast, how high does B get?"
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
    "id": "k1",
    "label": "Speed constant from A to B",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k1"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 1,
    "step": 0.02,
    "unit": "per minute",
    "note": "Start value 0.2. Higher temperature makes both reactions faster."
   },
   {
    "id": "k2",
    "label": "Speed constant from B to C",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k2"
     },
     "column": "value"
    },
    "min": 0.01,
    "max": 0.49,
    "step": 0.02,
    "unit": "per minute",
    "note": "Start value 0.05. The right catalyst can keep this one low."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Stop at the right moment\n\n*This example was made with AI. It is for educational purposes only.*\n\nA factory turns raw material A into product B. But B reacts on, into waste. Stop too early and there is still raw material left. Stop too late and the product has become waste. The best moment here is after {{top_b.time | decimals 0 | thousands}} minutes, with {{top_b.yield_b | percent | decimals 0 | thousands}} of the material turned into product. How do you find it?\n\n**What you learn here:** how the amount of something in the middle of a chain rises and falls, and why the ratio of two speeds decides your yield."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "Look at the start of the waste line. It hardly rises at first: there has to be some B before B can go wrong."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nTwo reactions run one after the other:\n\n**A → B → C**\n\n- **A to B** = k₁ × amount of A\n- **B to C** = k₂ × amount of B\n\nAt the start there is a lot of A and no B, so B rises fast. Later there is little A left and much B, so more B disappears than is made. At the top both are equal. A formula gives that moment: **t = ln(k₁ ÷ k₂) ÷ (k₁ − k₂)**. Here that is {{sim.data.t_max | time = last | decimals 1 | thousands}} minutes."
   },
   {
    "type": "text",
    "text": "## Run the reactor\n\nPredict first, then move the sliders.\n\n1. Raise the speed from B to C step by step. What happens to the highest yield, and to the best moment?\n2. Make both constants twice as large, 0.4 and 0.11. Do you get more product, or only faster?\n3. Now make the first step slow and the second fast: 0.04 and 0.49. Where has B gone?"
   },
   {
    "type": "sliders",
    "text": "**Best moment to stop:** {{sim.data.t_max | time = last | decimals 1 | thousands}} minutes, with your choices **{{sim.data.t_max | time = last | choices | decimals 1 | thousands}} minutes**\n\n**Share turned into product then:** {{top_b.yield_b | percent | decimals 0 | thousands}}, with your choices **{{top_b.yield_b | choices | percent | decimals 0 | thousands}}**\n\n**Waste after 80 minutes:** {{sim.data.c | time = last | decimals 2 | thousands}} mol/L, with your choices **{{sim.data.c | time = last | choices | decimals 2 | thousands}} mol/L**"
   },
   {
    "type": "chart",
    "step": "c_b"
   },
   {
    "type": "chart",
    "step": "c_c"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nYour highest yield depends only on the **ratio** of the two speeds. Making everything faster gives the same yield sooner. If the second step is much faster than the first, B never piles up. It is gone as soon as it is made."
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
    "text": "## Work it out yourself\n\n1. **By hand:** check the best moment with the formula: ln(0.2 ÷ 0.05) ÷ (0.2 − 0.05). *(9.2 minutes.)*\n2. **By hand:** the highest yield is (k₂ ÷ k₁) to the power k₂ ÷ (k₁ − k₂). Check it. *(0.25 to the power one third is 0.63.)*\n3. **Think:** product is worth 100 a kilo, and cleaning out waste costs 20 a kilo. Do you stop earlier or later than at the top?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal reactors have side reactions, and the temperature is not the same everywhere. A step often depends on two substances at once. And stopping takes time: while you cool, the reaction goes on."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Harcourt, A. V., & Esson, W. (1866). On the laws of connexion between the conditions of a chemical change and its amount. *Philosophical Transactions of the Royal Society*, 156, 193–221. The first to work out such a chain.\n\n**The theory**\n\n- LibreTexts Chemistry, [Complex reaction mechanisms](https://chem.libretexts.org/Bookshelves/Organic_Chemistry/Intermediate_Physical_Organic_%28Morsch%29/02%3A_Reaction_Kinetics/2.02%3A_Introduction_to_reaction_kinetics-_Basic_rate_laws/2.2.02%3A_Complex_reaction_mechanisms).\n- Atkins, P., de Paula, J., & Keeler, J. (2018). *Physical Chemistry* (11th ed.), chapter 17. Oxford University Press.\n\n**Going further**\n\n- Levenspiel, O. (1999). *Chemical Reaction Engineering* (3rd ed.), chapter 8. Wiley. How to choose and run a reactor."
   }
  ],
  "questions": [
   {
    "question": "Can you see from the outside that B exists, if it never piles up?",
    "answer": "Hardly. You see A disappear and C appear. Chemists have to catch such a fleeting substance with fast measurements. Many reaction steps were found that way."
   },
   {
    "question": "What do factories do with this?",
    "answer": "They stop the reaction by cooling quickly, or take the product out while it is being made. Petrol, medicines and plastics are made with exactly this problem."
   },
   {
    "question": "Do you know this from your kitchen?",
    "answer": "Caramel. Sugar turns into caramel, and caramel turns into charcoal. You have to take the pan off at the right moment."
   }
  ],
  "tour": {
   "title": "Consecutive reactions: when to stop the reactor: a short tour",
   "steps": [
    {
     "title": "Consecutive reactions: when to stop the reactor",
     "text": "A reacts to the wanted product B, which reacts further to the unwanted C. The amount of B rises, peaks and falls. The model shows the intermediate and the best moment to stop.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "For A → B → C with first-order steps k₁ and k₂, [A] falls exponentially, [B] rises while it is made faster than it reacts away, and peaks at t_max = ln(k₁/k₂)/(k₁ − k₂). The highest yield of B depends only on the ratio k₂/k₁. Process engineers stop a batch reactor at t_max, or change the temperature to shift the ratio.",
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
     "ask": "Why does [A], the raw material [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "a"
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
     "text": "Try these:\n\n1. When does B peak? Compare with t_max.\n2. Does heating (both steps twice as fast) change the highest yield, or only when it is reached?\n3. In the scenario where B reacts on fast, how high does B get?"
    }
   ]
  }
 }
}
