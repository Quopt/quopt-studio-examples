{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "monte-carlo-pi",
 "title": "Estimating π by throwing darts",
 "version": 1,
 "field": "statistics",
 "description": "Throw random darts at a square with a quarter circle inside. The share that lands inside the circle is π/4, so four times that share estimates π. The more darts, the closer the estimate, but slowly. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "estimate"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. Journal of the American Statistical Association, 44(247), 335–341",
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
      "estimate",
      "aux",
      "IF x * x + y * y <= 1 THEN 4 ELSE 0",
      "",
      "",
      "",
      "Dart",
      "",
      "4 if the dart lands inside the quarter circle, else 0: the mean estimates π"
     ],
     [
      "distance",
      "aux",
      "SQRT(x * x + y * y)",
      "",
      "",
      "",
      "Dart",
      "",
      "Distance of the dart from the corner"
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
      "x",
      0.5,
      "Horizontal position of the dart (drawn uniformly from 0 to 1)"
     ],
     [
      "y",
      0.5,
      "Vertical position (drawn uniformly from 0 to 1)"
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
  "choices": {
   "title": "Your choices",
   "description": "The number of darts, and the dart with which you start.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "darts",
      2000
     ],
     [
      "first",
      1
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
  "id": "monte-carlo-pi",
  "title": "Estimating π by throwing darts",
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Estimating π by throwing darts",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "estimate",
      "distance"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "2000 random trials",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "x",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "y",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      }
     ],
     "runs": 2000,
     "sampling": "random",
     "seed": 7,
     "outputs": [
      "estimate",
      "distance"
     ],
     "confidence": 0.95
    }
   },
   {
    "id": "throw_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "mc.draws",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "throw_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Inside or outside",
    "inputs": {
     "data": "throw_c.data"
    },
    "params": {
     "name": "counts",
     "expr": "1 if run >= first and run < first + darts else 0"
    }
   },
   {
    "id": "throw_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Inside or outside",
    "inputs": {
     "data": "throw_1.data"
    },
    "params": {
     "name": "inside",
     "expr": "counts if x * x + y * y <= 1 else 0"
    }
   },
   {
    "id": "throw",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Inside or outside",
    "inputs": {
     "data": "throw_2.data"
    },
    "params": {
     "name": "y_in",
     "expr": "y if x * x + y * y <= 1 and run <= 200 else 0 / 0"
    }
   },
   {
    "id": "first_200",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The first 200 darts",
    "inputs": {
     "data": "throw.data"
    },
    "params": {
     "where": [
      {
       "column": "run",
       "op": "<=",
       "value": 200
      }
     ]
    }
   },
   {
    "id": "c_board",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Darts inside",
    "inputs": {
     "data": "first_200.data"
    },
    "params": {
     "x": "x",
     "primary": [
      "y_in"
     ],
     "type": "scatter",
     "names": [
      {
       "column": "y_in",
       "name": "Darts inside"
      }
     ],
     "colours": [
      {
       "name": "y_in",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "The first 200 darts: the ones that land inside the quarter circle"
    }
   },
   {
    "id": "mine_s",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Your darts",
    "inputs": {
     "data": "throw.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "counts",
       "name": "n"
      },
      {
       "fn": "sum",
       "column": "inside",
       "name": "inside"
      }
     ]
    }
   },
   {
    "id": "mine_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your estimate",
    "inputs": {
     "data": "mine_s.data"
    },
    "params": {
     "name": "estimate",
     "expr": "4 * inside / n"
    }
   },
   {
    "id": "mine_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your estimate",
    "inputs": {
     "data": "mine_1.data"
    },
    "params": {
     "name": "off",
     "expr": "abs(estimate - 3.14159265)"
    }
   },
   {
    "id": "mine_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your estimate",
    "inputs": {
     "data": "mine_2.data"
    },
    "params": {
     "name": "margin",
     "expr": "1.96 * 1.642 / sqrt(n)"
    }
   },
   {
    "id": "mine",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your estimate",
    "inputs": {
     "data": "mine_3.data"
    },
    "params": {
     "name": "needed",
     "expr": "(1.96 * 1.642 / 0.005) ** 2"
    }
   },
   {
    "id": "sum_n",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Darts so far",
    "inputs": {
     "data": "throw.data"
    },
    "params": {
     "order_by": "run",
     "column": "counts",
     "function": "running_total",
     "into": "n"
    }
   },
   {
    "id": "sum_i",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Inside so far",
    "inputs": {
     "data": "sum_n.data"
    },
    "params": {
     "order_by": "run",
     "column": "inside",
     "function": "running_total",
     "into": "i"
    }
   },
   {
    "id": "way_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "sum_i.data"
    },
    "params": {
     "name": "estimate",
     "expr": "4 * i / n if n >= 10 and counts == 1 else 0 / 0"
    }
   },
   {
    "id": "way_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_1.data"
    },
    "params": {
     "name": "pi",
     "expr": "3.14159265"
    }
   },
   {
    "id": "way_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_2.data"
    },
    "params": {
     "name": "low",
     "expr": "pi - 1.96 * 1.642 / sqrt(n) if n >= 10 and counts == 1 else 0 / 0"
    }
   },
   {
    "id": "way_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_3.data"
    },
    "params": {
     "name": "high",
     "expr": "2 * pi - low"
    }
   },
   {
    "id": "way_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_4.data"
    },
    "params": {
     "name": "thrown",
     "expr": "10 * ceil(n / 10)"
    }
   },
   {
    "id": "way_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_5.data"
    },
    "params": {
     "name": "at_ten",
     "expr": "estimate if n == thrown else 0 / 0"
    }
   },
   {
    "id": "way_7",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_6.data"
    },
    "params": {
     "name": "low_ten",
     "expr": "low if n == thrown else 0 / 0"
    }
   },
   {
    "id": "way",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The estimate so far",
    "inputs": {
     "data": "way_7.data"
    },
    "params": {
     "name": "high_ten",
     "expr": "high if n == thrown else 0 / 0"
    }
   },
   {
    "id": "tens",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "After every ten darts",
    "inputs": {
     "data": "way.data"
    },
    "params": {
     "group_by": [
      "thrown"
     ],
     "aggregates": [
      {
       "fn": "max",
       "column": "at_ten",
       "name": "estimate"
      },
      {
       "fn": "max",
       "column": "low_ten",
       "name": "low"
      },
      {
       "fn": "max",
       "column": "high_ten",
       "name": "high"
      }
     ]
    }
   },
   {
    "id": "c_way",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Estimate of π",
    "inputs": {
     "data": "tens.data"
    },
    "params": {
     "x": "thrown",
     "primary": [
      "estimate"
     ],
     "type": "band",
     "names": [
      {
       "column": "estimate",
       "name": "Estimate of π"
      }
     ],
     "colours": [
      {
       "name": "estimate",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "The estimate of π, by the number of darts. 95% of all attempts stay inside the band",
     "low": "low",
     "high": "high",
     "axis_start": "data"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The quarter circle of radius 1 has area π/4; the unit square has area 1. A random point (x, y) falls inside the circle when x² + y² ≤ 1, with chance π/4. So 4 × (share inside) is an unbiased estimate of π.\n\nThis is the Monte Carlo method in its simplest form, named by Ulam, von Neumann and Metropolis at Los Alamos in the 1940s. Its error shrinks as 1/√n: a hundred times more darts gives one more correct digit. Buffon's needle (1777) was an earlier experiment of the same kind.\n\nReferences: Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. Journal of the American Statistical Association, 44(247), 335–341; Kroese, D. P., Taimre, T., & Botev, Z. I. (2011). Handbook of Monte Carlo Methods, ch. 1. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The quarter circle of radius 1 has area π/4; the unit square has area 1. A random point (x, y) falls inside the circle when x² + y² ≤ 1, with chance π/4. So 4 × (share inside) is an unbiased estimate of π.\n\nThis is the Monte Carlo method in its simplest form, named by Ulam, von Neumann and Metropolis at Los Alamos in the 1940s. Its error shrinks as 1/√n: a hundred times more darts gives one more correct digit. Buffon's needle (1777) was an earlier experiment of the same kind.",
  "references": [
   "Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. Journal of the American Statistical Association, 44(247), 335–341",
   "Kroese, D. P., Taimre, T., & Botev, Z. I. (2011). Handbook of Monte Carlo Methods, ch. 1. Wiley"
  ],
  "exercises": [
   "How close is the mean of 'estimate' to 3.14159? Does π fall inside the confidence interval?",
   "The standard error is about 1.64/√n. How many darts do you need for two correct decimals?",
   "Change the seed. How much does the estimate move?"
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
    "id": "darts",
    "label": "Number of darts",
    "cell": {
     "data": "choices",
     "row": {
      "name": "darts"
     },
     "column": "value"
    },
    "min": 20,
    "max": 2000,
    "step": 10,
    "unit": "darts",
    "note": "Start value 2,000."
   },
   {
    "id": "first",
    "label": "Start at dart number",
    "cell": {
     "data": "choices",
     "row": {
      "name": "first"
     },
     "column": "value"
    },
    "min": 1,
    "max": 1500,
    "step": 1,
    "unit": "",
    "note": "Start value 1. Start somewhere else and you get other darts: a new attempt."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Find π with your eyes closed\n\n*This example was made with AI. It is for educational purposes only.*\n\nThrow darts at a square with your eyes closed. Draw a quarter circle in it. Count how many darts land inside, multiply that share by four, and you have π. With 2,000 darts the computer gets **{{mine.estimate | decimals 3 | thousands}}**. Really? Yes, and this is how reactors, share prices and the weather are calculated too.\n\n**What you learn here:** how you can calculate with chance, and why precision gets more and more expensive."
   },
   {
    "type": "chart",
    "step": "c_board"
   },
   {
    "type": "text",
    "text": "The darts land anywhere. These are the ones inside the quarter circle. The empty corner at the top right belongs to the darts that missed. The quarter circle takes up π/4 of the square, so about 79% of the darts end up inside."
   },
   {
    "type": "chart",
    "step": "c_way"
   },
   {
    "type": "text",
    "text": "The estimate shoots about and then calms down. The band shows how far off you usually are. It closes quickly at first, and then more and more slowly."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe square is 1 by 1, so its area is 1. The quarter circle has a radius of 1, so its area is π × 1² ÷ 4.\n\n1. Draw two random numbers, x and y. That is one dart.\n2. Is x² + y² at most 1? Then, by Pythagoras, the dart is inside.\n3. **π ≈ 4 × darts inside ÷ all darts**\n\nThe margin of error is about **3.2 ÷ √(number of darts)**. That root is the catch: for a margin ten times smaller you need a hundred times as many darts."
   },
   {
    "type": "text",
    "text": "## How many darts are enough?\n\nPredict first, then move the sliders.\n\n1. Take 100 darts and try ten starting points. What are your lowest and highest estimate of π?\n2. Do the same with 400 darts. Are the estimates twice as close together, or four times?\n3. Can you find a start with which 100 darts come very close to 3.14? Is that skill or luck?"
   },
   {
    "type": "sliders",
    "text": "**Your estimate of π:** {{mine.estimate | decimals 3 | thousands}}, with your choices **{{mine.estimate | choices | decimals 3 | thousands}}**\n\n**Off by:** {{mine.off | decimals 3 | thousands}}, with your choices **{{mine.off | choices | decimals 3 | thousands}}**\n\n**Usual margin with so many darts:** {{mine.margin | decimals 3 | thousands}}, with your choices **{{mine.margin | choices | decimals 3 | thousands}}**\n\n**Darts used:** {{mine.n | decimals 0 | thousands}}, with your choices **{{mine.n | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_way"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nFour times as many darts give an estimate that is twice as good. With {{mine.margin | decimals 2 | thousands}} as margin even 2,000 darts do not promise two decimals. For that you need more than {{mine.needed | decimals 0 | thousands}} darts. A lucky hit with few darts proves nothing: you only know it is good because you already know π."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 40 darts, 31 inside. What is your π? *(4 × 31 ÷ 40 = 3.1.)*\n2. **By hand:** the margin with 100 darts is 0.32. With how many darts is it 0.032? *(10,000.)*\n3. **Do it:** draw a square of 20 by 20 cm with a quarter circle. Drop rice on it from a height and count. Where does it go wrong?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nA real dart thrower aims. Then the darts are not spread evenly, and the sum does not work."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Metropolis, N., & Ulam, S. (1949). [The Monte Carlo method](https://wucj.lab.westlake.edu.cn/Others/MetropolisUlam49.pdf). *Journal of the American Statistical Association*, 44(247), 335–341.\n\n**The theory**\n\n- [Seeing Theory](https://seeing-theory.brown.edu/), Brown University. Probability in moving pictures.\n\n**Going further**\n\n- Los Alamos National Laboratory (2023). [Hitting the jackpot: the birth of the Monte Carlo method](https://discover.lanl.gov/publications/actinide-research-quarterly/first-quarter-2023/hitting-the-jackpot-the-birth-of-the-monte-carlo-method/).\n- Kroese, D. P., Taimre, T., & Botev, Z. I. (2011). *Handbook of Monte Carlo Methods*, chapter 1. Wiley."
   }
  ],
  "questions": [
   {
    "question": "Why would anyone do it like this?",
    "answer": "For π nobody does: there are formulas that give millions of digits. But for a shape with a hundred dimensions, or a reactor with billions of particles, there often is no formula. Then this is the only way."
   },
   {
    "question": "Where does the name come from?",
    "answer": "From the casino of Monte Carlo. Stanislaw Ulam and John von Neumann worked it out around 1946 in Los Alamos. Ulam got the idea when he was ill and played patience."
   },
   {
    "question": "Is a computer random?",
    "answer": "Not really. It uses a sum that looks like chance. With the same start (the *seed*) you get exactly the same darts. That is handy: others can check your work."
   }
  ],
  "tour": {
   "title": "Estimating π by throwing darts: a short tour",
   "steps": [
    {
     "title": "Estimating π by throwing darts",
     "text": "Throw random darts at a square with a quarter circle inside. The share that lands inside the circle is π/4, so four times that share estimates π. The more darts, the closer the estimate, but slowly.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The quarter circle of radius 1 has area π/4; the unit square has area 1. A random point (x, y) falls inside the circle when x² + y² ≤ 1, with chance π/4. So 4 × (share inside) is an unbiased estimate of π.",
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
     "ask": "Why does 4 if the dart lands inside the quarter circle, else 0: the mean estimates π change like this?",
     "object": {
      "type": "chart",
      "variable": "estimate"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How close is the mean of 'estimate' to 3.14159? Does π fall inside the confidence interval?\n2. The standard error is about 1.64/√n. How many darts do you need for two correct decimals?\n3. Change the seed. How much does the estimate move?"
    }
   ]
  }
 }
}
