{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "enzyme-kinetics",
 "title": "Enzyme kinetics: Michaelis–Menten",
 "version": 1,
 "field": "chemistry",
 "description": "An enzyme binds its substrate, forms a complex and releases the product. The model computes every step and compares the product formed with the Michaelis–Menten rate law. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "substrate"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. Biochemische Zeitschrift, 49, 333–369",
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
      "substrate",
      "stock",
      "s0",
      "",
      "binding",
      "",
      "Mechanism",
      "µmol/L",
      "Free substrate [S]"
     ],
     [
      "enzyme",
      "stock",
      "e0",
      "unbinding_e",
      "binding_e",
      "",
      "Mechanism",
      "µmol/L",
      "Free enzyme [E]"
     ],
     [
      "complex",
      "stock",
      "0",
      "binding_e",
      "unbinding_e",
      "",
      "Mechanism",
      "µmol/L",
      "Enzyme–substrate complex [ES]"
     ],
     [
      "product",
      "stock",
      "0",
      "catalysis",
      "",
      "",
      "Mechanism",
      "µmol/L",
      "Product [P]"
     ],
     [
      "binding",
      "flow",
      "k1 * enzyme * substrate - k_minus1 * complex",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Net binding of substrate"
     ],
     [
      "binding_e",
      "flow",
      "k1 * enzyme * substrate",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Complexes formed"
     ],
     [
      "unbinding_e",
      "flow",
      "k_minus1 * complex + kcat * complex",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Complexes falling apart or releasing product"
     ],
     [
      "catalysis",
      "flow",
      "kcat * complex",
      "",
      "",
      "",
      "Mechanism",
      "µmol/(L·s)",
      "Product released"
     ],
     [
      "mm_rate",
      "aux",
      "kcat * e0 * substrate / ((k_minus1 + kcat) / k1 + substrate)",
      "",
      "",
      "",
      "Rate law",
      "µmol/(L·s)",
      "Michaelis–Menten rate at this [S]"
     ],
     [
      "km",
      "aux",
      "(k_minus1 + kcat) / k1",
      "",
      "",
      "",
      "Rate law",
      "µmol/L",
      "Michaelis constant K_M"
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
      "s0",
      100,
      "Starting substrate (µmol/L)"
     ],
     [
      "e0",
      1,
      "Enzyme (µmol/L)"
     ],
     [
      "k1",
      0.1,
      "Binding rate (L/(µmol·s))"
     ],
     [
      "k_minus1",
      1,
      "Unbinding rate (1/s)"
     ],
     [
      "kcat",
      2,
      "Turnover number k_cat (1/s)"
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
  "amounts": {
   "title": "Amounts of substrate",
   "description": "The values of s along the curve. One row per value.",
   "embedded": {
    "columns": [
     "s"
    ],
    "rows": [
     [
      0
     ],
     [
      5
     ],
     [
      10
     ],
     [
      15
     ],
     [
      20
     ],
     [
      25
     ],
     [
      30
     ],
     [
      35
     ],
     [
      40
     ],
     [
      45
     ],
     [
      50
     ],
     [
      55
     ],
     [
      60
     ],
     [
      65
     ],
     [
      70
     ],
     [
      75
     ],
     [
      80
     ],
     [
      85
     ],
     [
      90
     ],
     [
      95
     ],
     [
      100
     ],
     [
      105
     ],
     [
      110
     ],
     [
      115
     ],
     [
      120
     ],
     [
      125
     ],
     [
      130
     ],
     [
      135
     ],
     [
      140
     ],
     [
      145
     ],
     [
      150
     ],
     [
      155
     ],
     [
      160
     ],
     [
      165
     ],
     [
      170
     ],
     [
      175
     ],
     [
      180
     ],
     [
      185
     ],
     [
      190
     ],
     [
      195
     ],
     [
      200
     ],
     [
      205
     ],
     [
      210
     ],
     [
      215
     ],
     [
      220
     ],
     [
      225
     ],
     [
      230
     ],
     [
      235
     ],
     [
      240
     ],
     [
      245
     ],
     [
      250
     ],
     [
      255
     ],
     [
      260
     ],
     [
      265
     ],
     [
      270
     ],
     [
      275
     ],
     [
      280
     ],
     [
      285
     ],
     [
      290
     ],
     [
      295
     ],
     [
      300
     ],
     [
      305
     ],
     [
      310
     ],
     [
      315
     ],
     [
      320
     ],
     [
      325
     ],
     [
      330
     ],
     [
      335
     ],
     [
      340
     ],
     [
      345
     ],
     [
      350
     ],
     [
      355
     ],
     [
      360
     ],
     [
      365
     ],
     [
      370
     ],
     [
      375
     ],
     [
      380
     ],
     [
      385
     ],
     [
      390
     ],
     [
      395
     ],
     [
      400
     ],
     [
      405
     ],
     [
      410
     ],
     [
      415
     ],
     [
      420
     ],
     [
      425
     ],
     [
      430
     ],
     [
      435
     ],
     [
      440
     ],
     [
      445
     ],
     [
      450
     ],
     [
      455
     ],
     [
      460
     ],
     [
      465
     ],
     [
      470
     ],
     [
      475
     ],
     [
      480
     ],
     [
      485
     ],
     [
      490
     ],
     [
      495
     ],
     [
      500
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "more_enzyme": {
   "of": "constants",
   "title": "Twice the enzyme",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "e0"
     },
     "column": "value",
     "value": 2,
     "was": 1
    }
   ]
  },
  "low_substrate": {
   "of": "constants",
   "title": "Little substrate",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "s0"
     },
     "column": "value",
     "value": 10,
     "was": 100
    }
   ]
  }
 },
 "scenarios": {
  "more_enzyme": {
   "title": "Twice the enzyme",
   "variants": [
    "more_enzyme"
   ]
  },
  "low_substrate": {
   "title": "Little substrate",
   "variants": [
    "low_substrate"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "enzyme-kinetics",
  "title": "Enzyme kinetics: Michaelis–Menten",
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
    "id": "amounts",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Amounts of substrate",
    "params": {
     "data": "amounts"
    }
   },
   {
    "id": "amounts_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Amounts of substrate, with the constants",
    "inputs": {
     "left": "amounts.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Speed by the formula",
    "inputs": {
     "data": "amounts_k.data"
    },
    "params": {
     "name": "speed",
     "expr": "kcat * e0 * s / ((k_minus1 + kcat) / k1 + s)"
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
     "stop": 120,
     "dt": 0.005,
     "save_every": 120
    }
   },
   {
    "id": "nolag",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Without the very first moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">",
       "value": 0
      }
     ]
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
    "title": "Substrate, product and rate",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "substrate",
      "product",
      "catalysis",
      "mm_rate"
     ]
    }
   },
   {
    "id": "c_curve",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed, µmol/L a second",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "s",
     "primary": [
      "speed"
     ],
     "type": "line",
     "names": [
      {
       "column": "speed",
       "name": "Speed, µmol/L a second"
      }
     ],
     "colours": [
      {
       "name": "speed",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Speed of the enzyme (upwards) at each amount of substrate, µmol/L (to the right)"
    }
   },
   {
    "id": "c_es",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Enzymes at work, µmol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "complex"
     ],
     "type": "area",
     "names": [
      {
       "column": "complex",
       "name": "Enzymes at work, µmol/L"
      }
     ],
     "colours": [
      {
       "name": "complex",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Enzymes that hold a substrate, µmol/L, per second"
    }
   },
   {
    "id": "c_p",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Product, µmol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "product"
     ],
     "type": "line",
     "names": [
      {
       "column": "product",
       "name": "Product, µmol/L"
      }
     ],
     "colours": [
      {
       "name": "product",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Product, µmol/L, per second"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Substrate and product",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "substrate",
      "product"
     ],
     "type": "lines",
     "names": [
      {
       "column": "substrate",
       "name": "Substrate"
      },
      {
       "column": "product",
       "name": "Product"
      }
     ],
     "colours": [
      {
       "name": "substrate",
       "colour": "blue"
      },
      {
       "name": "product",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration, µmol/L, per second"
    }
   },
   {
    "id": "c_rates",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two ways to calculate",
    "inputs": {
     "data": "nolag.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "catalysis",
      "mm_rate"
     ],
     "type": "lines",
     "names": [
      {
       "column": "catalysis",
       "name": "Every step worked out"
      },
      {
       "column": "mm_rate",
       "name": "The short formula"
      }
     ],
     "colours": [
      {
       "name": "catalysis",
       "colour": "blue"
      },
      {
       "name": "mm_rate",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Product made, µmol/L a second, per second"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Enzyme E and substrate S form a complex ES (rate k₁, back k₋₁), which releases product P (k_cat). Briggs and Haldane (1925) assumed ES stays nearly constant, which gives the Michaelis–Menten law: v = V_max·[S]/(K_M + [S]) with V_max = k_cat·[E]₀ and K_M = (k₋₁ + k_cat)/k₁.\n\nAt low [S] the rate is proportional to [S]; at high [S] the enzyme is saturated and the rate approaches V_max. K_M is the substrate concentration at half the maximum rate. The model runs the full mechanism and the rate law side by side; they agree once the complex has formed.\n\nReferences: Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. Biochemische Zeitschrift, 49, 333–369; Briggs, G. E., & Haldane, J. B. S. (1925). A note on the kinetics of enzyme action. Biochemical Journal, 19(2), 338–339; Berg, J. M., Tymoczko, J. L., & Stryer, L. (2015). Biochemistry (8th ed.), ch. 8. W. H. Freeman\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Enzyme E and substrate S form a complex ES (rate k₁, back k₋₁), which releases product P (k_cat). Briggs and Haldane (1925) assumed ES stays nearly constant, which gives the Michaelis–Menten law: v = V_max·[S]/(K_M + [S]) with V_max = k_cat·[E]₀ and K_M = (k₋₁ + k_cat)/k₁.\n\nAt low [S] the rate is proportional to [S]; at high [S] the enzyme is saturated and the rate approaches V_max. K_M is the substrate concentration at half the maximum rate. The model runs the full mechanism and the rate law side by side; they agree once the complex has formed.",
  "references": [
   "Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. Biochemische Zeitschrift, 49, 333–369",
   "Briggs, G. E., & Haldane, J. B. S. (1925). A note on the kinetics of enzyme action. Biochemical Journal, 19(2), 338–339",
   "Berg, J. M., Tymoczko, J. L., & Stryer, L. (2015). Biochemistry (8th ed.), ch. 8. W. H. Freeman"
  ],
  "exercises": [
   "After the first seconds, does catalysis match the Michaelis–Menten rate?",
   "At which [S] is the rate half its maximum? Compare with K_M.",
   "Twice the enzyme: is the product made twice as fast?"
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
    "id": "s0",
    "label": "Substrate at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "s0"
     },
     "column": "value"
    },
    "min": 5,
    "max": 500,
    "step": 5,
    "unit": "µmol/L",
    "note": "What the enzyme has to work on."
   },
   {
    "id": "e0",
    "label": "Amount of enzyme",
    "cell": {
     "data": "constants",
     "row": {
      "name": "e0"
     },
     "column": "value"
    },
    "min": 0.2,
    "max": 5,
    "step": 0.2,
    "unit": "µmol/L",
    "note": "Very little compared with the substrate, as in a cell."
   },
   {
    "id": "kcat",
    "label": "Molecules one enzyme handles a second",
    "cell": {
     "data": "constants",
     "row": {
      "name": "kcat"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 10,
    "step": 0.5,
    "unit": "a second",
    "note": "The fastest enzymes do a million a second."
   },
   {
    "id": "k1",
    "label": "How easily they find each other",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k1"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.5,
    "step": 0.02,
    "unit": "L/µmol a second",
    "note": "Better binding makes K-M smaller."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why more food does not make an enzyme faster\n\n*This example was made with AI. It is for educational purposes only.*\n\nAn enzyme is a molecule that speeds up one reaction. Each one here can handle {{k_row.kcat | decimals 0 | thousands}} molecules a second. Give it more to do and it works faster, but only up to a point. Then it is simply busy all the time. In 1913 Leonor Michaelis and Maud Menten caught that in one short formula.\n\n**What you learn here:** how an enzyme works, what saturation is, and what the two numbers V-max and K-M tell you about it."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "At first the product rises in an almost straight line. All enzymes are busy, so the speed is constant. Only when the substrate runs out does it bend."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nAn enzyme **E** grabs a molecule of substrate **S**. Together they form a pair **ES**. Then one of two things happens: the pair falls apart again, or the enzyme turns the substrate into product **P** and is free for the next one.\n\nThe model works out each of those steps. The short formula of Michaelis and Menten skips the pairs:\n\n**speed = V-max × S ÷ (K-M + S)**\n\n- **V-max** is the highest speed: all enzymes busy. It is kcat × the amount of enzyme.\n- **K-M** is the amount of substrate at which the enzyme works at half its highest speed. Here that is {{sim.data.km | time = last | decimals 0 | thousands}} µmol/L. A small K-M means that the enzyme already grabs well when there is little."
   },
   {
    "type": "text",
    "text": "## Feed the enzyme\n\nPredict first, then move the sliders.\n\n1. Five times as much substrate, 500. Is it converted five times as fast? Look at the product after two minutes.\n2. Twice as much enzyme. What happens to the curve of the speed, and what to K-M?\n3. Improve the binding instead. Does the highest speed change, or only the start of the curve?"
   },
   {
    "type": "sliders",
    "text": "**K-M:** {{sim.data.km | time = last | decimals 0 | thousands}} µmol/L, with your choices **{{sim.data.km | time = last | choices | decimals 0 | thousands}} µmol/L**\n\n**Product after two minutes:** {{sim.data.product | time = last | decimals 0 | thousands}} µmol/L, with your choices **{{sim.data.product | time = last | choices | decimals 0 | thousands}} µmol/L**\n\n**Substrate left:** {{sim.data.substrate | time = last | decimals 1 | thousands}} µmol/L, with your choices **{{sim.data.substrate | time = last | choices | decimals 1 | thousands}} µmol/L**"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "chart",
    "step": "c_p"
   },
   {
    "type": "chart",
    "step": "c_es"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith little substrate, twice as much gives twice the speed. With a lot of substrate it makes no difference: the enzyme is **saturated**. Then only more enzyme helps, or a faster one."
   },
   {
    "type": "chart",
    "step": "c_rates"
   },
   {
    "type": "text",
    "text": "This chart shows why the short formula is so popular. After the first moment, in which the pairs have to form, both ways give nearly the same speed."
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
    "text": "## Work it out yourself\n\n1. **By hand:** K-M = (k₋₁ + kcat) ÷ k₁ = (1 + 2) ÷ 0.1. *(30 µmol/L.)*\n2. **By hand:** at which share of the highest speed does the enzyme work with S = 90? *(90 ÷ 120 = 75%.)*\n3. **Do it:** one person picks up coins with a blindfold on and lays them aside. Count the coins in ten seconds with 5, 20 and 100 coins on the table."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe product never turns back here, and nothing gets in the way of the enzyme. Real cells have inhibitors, enzymes with several binding places, and a temperature and acidity that matter a lot."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Michaelis, L., & Menten, M. L. (1913). Die Kinetik der Invertinwirkung. *Biochemische Zeitschrift*, 49, 333–369.\n- Briggs, G. E., & Haldane, J. B. S. (1925). A note on the kinetics of enzyme action. *Biochemical Journal*, 19(2), 338–339.\n\n**The theory**\n\n- LibreTexts Chemistry, [Michaelis-Menten kinetics](https://chem.libretexts.org/Bookshelves/Biological_Chemistry/Supplemental_Modules_%28Biological_Chemistry%29/Enzymes/Enzymatic_Kinetics/Michaelis-Menten_Kinetics).\n\n**Going further**\n\n- Fundamentals of Biochemistry, [Kinetics with enzymes](https://bio.libretexts.org/Bookshelves/Biochemistry/Fundamentals_of_Biochemistry_%28Jakubowski_and_Flatt%29/01%3A_Unit_I-_Structure_and_Catalysis/06%3A_Enzyme_Activity/6.03%3A_Kinetics_with_Enzymes). With inhibitors.\n- Berg, J. M., Tymoczko, J. L., & Stryer, L. (2015). *Biochemistry* (8th ed.), chapter 8. W. H. Freeman."
   }
  ],
  "questions": [
   {
    "question": "Why does it matter for medicines?",
    "answer": "Many medicines block an enzyme by sitting in its place. How much you need depends on K-M and on how much substrate there is to compete with."
   },
   {
    "question": "Why does alcohol leave the blood in a straight line?",
    "answer": "The enzyme that breaks it down is saturated after about one glass. More alcohol does not go faster. It only takes longer."
   },
   {
    "question": "Is there anything else that works like this?",
    "answer": "A supermarket till. With few customers each one is helped at once. With a long queue the till works at its highest speed and the queue only gets longer. Predators and prey also follow this curve."
   }
  ],
  "tour": {
   "title": "Enzyme kinetics: Michaelis–Menten: a short tour",
   "steps": [
    {
     "title": "Enzyme kinetics: Michaelis–Menten",
     "text": "An enzyme binds its substrate, forms a complex and releases the product. The model computes every step and compares the product formed with the Michaelis–Menten rate law.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Enzyme E and substrate S form a complex ES (rate k₁, back k₋₁), which releases product P (k_cat). Briggs and Haldane (1925) assumed ES stays nearly constant, which gives the Michaelis–Menten law: v = V_max·[S]/(K_M + [S]) with V_max = k_cat·[E]₀ and K_M = (k₋₁ + k_cat)/k₁.",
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
     "ask": "Why does Free substrate [S] [µmol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "substrate"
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
     "text": "Try these:\n\n1. After the first seconds, does catalysis match the Michaelis–Menten rate?\n2. At which [S] is the rate half its maximum? Compare with K_M.\n3. Twice the enzyme: is the product made twice as fast?"
    }
   ]
  }
 }
}
