{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "central-limit",
 "title": "The central limit theorem",
 "version": 1,
 "field": "statistics",
 "description": "Add twelve random numbers between 0 and 1. Each one is flat, uniform, but their sum is close to a bell curve. The Monte Carlo step draws the sum 3,000 times and shows the normal distribution appear. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "z"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "de Moivre, A. (1738). The Doctrine of Chances (2nd ed.). London",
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
      "z",
      "aux",
      "u1 + u2 + u3 + u4 + u5 + u6 + u7 + u8 + u9 + u10 + u11 + u12 - 6",
      "",
      "",
      "",
      "Sum",
      "",
      "Sum of twelve uniform numbers minus 6"
     ],
     [
      "one_number",
      "aux",
      "u1 - 0.5",
      "",
      "",
      "",
      "Sum",
      "",
      "A single uniform number, centred: flat, not a bell"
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
      "u1",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u2",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u3",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u4",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u5",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u6",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u7",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u8",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u9",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u10",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u11",
      0.5,
      "A uniform random number between 0 and 1"
     ],
     [
      "u12",
      0.5,
      "A uniform random number between 0 and 1"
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
   "description": "How many numbers are added up, and how crooked each number is.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "how_many",
      12
     ],
     [
      "shape",
      1
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "classes": {
   "title": "Classes",
   "description": "The middle of every bar.",
   "embedded": {
    "columns": [
     "z_class"
    ],
    "rows": [
     [
      -4.0
     ],
     [
      -3.75
     ],
     [
      -3.5
     ],
     [
      -3.25
     ],
     [
      -3.0
     ],
     [
      -2.75
     ],
     [
      -2.5
     ],
     [
      -2.25
     ],
     [
      -2.0
     ],
     [
      -1.75
     ],
     [
      -1.5
     ],
     [
      -1.25
     ],
     [
      -1.0
     ],
     [
      -0.75
     ],
     [
      -0.5
     ],
     [
      -0.25
     ],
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
  "id": "central-limit",
  "title": "The central limit theorem",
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The central limit theorem",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "z",
      "one_number"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "3000 random trials",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "u1",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u2",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u3",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u4",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u5",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u6",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u7",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u8",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u9",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u10",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u11",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "u12",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      }
     ],
     "runs": 3000,
     "sampling": "random",
     "seed": 7,
     "outputs": [
      "z",
      "one_number"
     ],
     "confidence": 0.95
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
    "id": "mine_c",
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
    "id": "mine_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_c.data"
    },
    "params": {
     "name": "total",
     "expr": "(u1 ** shape if how_many >= 1 else 0) + (u2 ** shape if how_many >= 2 else 0) + (u3 ** shape if how_many >= 3 else 0) + (u4 ** shape if how_many >= 4 else 0) + (u5 ** shape if how_many >= 5 else 0) + (u6 ** shape if how_many >= 6 else 0) + (u7 ** shape if how_many >= 7 else 0) + (u8 ** shape if how_many >= 8 else 0) + (u9 ** shape if how_many >= 9 else 0) + (u10 ** shape if how_many >= 10 else 0) + (u11 ** shape if how_many >= 11 else 0) + (u12 ** shape if how_many >= 12 else 0)"
    }
   },
   {
    "id": "mine_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_1.data"
    },
    "params": {
     "name": "one_mean",
     "expr": "1 / (shape + 1)"
    }
   },
   {
    "id": "mine_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_2.data"
    },
    "params": {
     "name": "one_sd",
     "expr": "sqrt(1 / (2 * shape + 1) - one_mean ** 2)"
    }
   },
   {
    "id": "mine_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_3.data"
    },
    "params": {
     "name": "z_own",
     "expr": "(total - how_many * one_mean) / (one_sd * sqrt(how_many))"
    }
   },
   {
    "id": "mine_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_4.data"
    },
    "params": {
     "name": "z_class",
     "expr": "round(4 * z_own) / 4"
    }
   },
   {
    "id": "mine_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_5.data"
    },
    "params": {
     "name": "within_1",
     "expr": "100 if abs(z_own) <= 1 else 0"
    }
   },
   {
    "id": "mine_7",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_6.data"
    },
    "params": {
     "name": "within_2",
     "expr": "100 if abs(z_own) <= 2 else 0"
    }
   },
   {
    "id": "mine_8",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_7.data"
    },
    "params": {
     "name": "cubed",
     "expr": "z_own ** 3"
    }
   },
   {
    "id": "mine",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The sum of your numbers",
    "inputs": {
     "data": "mine_8.data"
    },
    "params": {
     "name": "single",
     "expr": "floor(10 * u1 ** shape) / 10 + 0.05 if u1 < 1 else 0.95"
    }
   },
   {
    "id": "ones",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The first number on its own",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "group_by": [
      "single"
     ],
     "aggregates": [
      {
       "fn": "count",
       "column": "run",
       "name": "n"
      }
     ]
    }
   },
   {
    "id": "ones_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "From low to high",
    "inputs": {
     "data": "ones.data"
    },
    "params": {
     "by": [
      {
       "column": "single"
      }
     ]
    }
   },
   {
    "id": "c_one",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "How often",
    "inputs": {
     "data": "ones_s.data"
    },
    "params": {
     "x": "single",
     "primary": [
      "n"
     ],
     "type": "column",
     "names": [
      {
       "column": "n",
       "name": "How often"
      }
     ],
     "colours": [
      {
       "name": "n",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "One number on its own: how often it falls in each tenth"
    }
   },
   {
    "id": "shares",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "How much lies in the middle",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "within_1",
       "name": "within_1"
      },
      {
       "fn": "mean",
       "column": "within_2",
       "name": "within_2"
      },
      {
       "fn": "mean",
       "column": "cubed",
       "name": "cubed"
      }
     ]
    }
   },
   {
    "id": "count",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Sums per class",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "group_by": [
      "z_class"
     ],
     "aggregates": [
      {
       "fn": "count",
       "column": "run",
       "name": "found"
      }
     ]
    }
   },
   {
    "id": "classes",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "All classes",
    "params": {
     "data": "classes"
    }
   },
   {
    "id": "hist_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every class, also the empty ones",
    "inputs": {
     "left": "classes.data",
     "right": "count.data"
    },
    "params": {
     "on": [
      "z_class"
     ],
     "how": "left"
    }
   },
   {
    "id": "hist_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "hist_j.data"
    },
    "params": {
     "name": "sums",
     "expr": "coalesce(found, 0)"
    }
   },
   {
    "id": "hist",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "hist_1.data"
    },
    "params": {
     "name": "bell",
     "expr": "3000 * 0.25 * exp(-z_class ** 2 / 2) / sqrt(2 * 3.14159265)"
    }
   },
   {
    "id": "c_hist",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The sums",
    "inputs": {
     "data": "hist.data"
    },
    "params": {
     "x": "z_class",
     "primary": [
      "sums",
      "bell"
     ],
     "type": "lines",
     "names": [
      {
       "column": "sums",
       "name": "Sums found"
      },
      {
       "column": "bell",
       "name": "The bell curve"
      }
     ],
     "colours": [
      {
       "name": "sums",
       "colour": "blue"
      },
      {
       "name": "bell",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "3,000 sums, by the distance from the average in standard deviations"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The central limit theorem says that the sum (or mean) of many independent random variables with a finite variance is approximately normally distributed, whatever their own distribution. A uniform number on [0, 1] has mean 1/2 and variance 1/12, so the sum of twelve has mean 6 and variance 1: sum − 6 is close to a standard normal.\n\nThis trick was once used to generate normal random numbers. The theorem explains why measurement errors, heights and sample means are often normal, and why confidence intervals work. Compare the percentiles in the summary with the normal ones: ±1.645 at 5 % and 95 %.\n\nReferences: de Moivre, A. (1738). The Doctrine of Chances (2nd ed.). London; Laplace, P.-S. (1812). Théorie analytique des probabilités. Paris; Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 5. Duxbury\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The central limit theorem says that the sum (or mean) of many independent random variables with a finite variance is approximately normally distributed, whatever their own distribution. A uniform number on [0, 1] has mean 1/2 and variance 1/12, so the sum of twelve has mean 6 and variance 1: sum − 6 is close to a standard normal.\n\nThis trick was once used to generate normal random numbers. The theorem explains why measurement errors, heights and sample means are often normal, and why confidence intervals work. Compare the percentiles in the summary with the normal ones: ±1.645 at 5 % and 95 %.",
  "references": [
   "de Moivre, A. (1738). The Doctrine of Chances (2nd ed.). London",
   "Laplace, P.-S. (1812). Théorie analytique des probabilités. Paris",
   "Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 5. Duxbury"
  ],
  "exercises": [
   "What are the mean and standard deviation of z? Are they close to 0 and 1?",
   "Compare the 5th and 95th percentiles of z with −1.645 and 1.645, and those of one_number.",
   "Use only the first three numbers (change z). Is the sum still close to normal?"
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
    "id": "how_many",
    "label": "Numbers added up",
    "cell": {
     "data": "choices",
     "row": {
      "name": "how_many"
     },
     "column": "value"
    },
    "min": 1,
    "max": 12,
    "step": 1,
    "unit": "",
    "note": "Start value 12."
   },
   {
    "id": "shape",
    "label": "How crooked one number is",
    "cell": {
     "data": "choices",
     "row": {
      "name": "shape"
     },
     "column": "value"
    },
    "min": 1,
    "max": 8,
    "step": 0.5,
    "unit": "",
    "note": "Start value 1: flat. Higher: mostly small numbers, now and then a large one."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Where the bell comes from\n\n*This example was made with AI. It is for educational purposes only.*\n\nLet a computer choose a number between 0 and 1. Every number is equally likely, so there is no middle and no bell. Add up twelve of those numbers and suddenly there is a bell. Nobody put it in. The same happens with dice, with heights and with measuring errors.\n\n**What you learn here:** the central limit theorem: what a sum of many chances looks like, and why the bell curve is everywhere."
   },
   {
    "type": "chart",
    "step": "c_one"
   },
   {
    "type": "text",
    "text": "This is one number on its own. All ten bars are about as high: no value is special."
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "text",
    "text": "And these are the sums of twelve such numbers, 3,000 times. Blue is what the computer found. Orange is the bell curve from the book. They nearly coincide."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nWhy does the middle win? For a very high sum all twelve numbers must be high at the same time. That hardly ever happens. A sum in the middle can come about in countless ways: high and low numbers cancel each other out.\n\nTo compare sums fairly, we put them on one scale. Subtract the average and divide by the **standard deviation**, the usual distance from the average. On that scale the bell curve is always the same: 68% within 1, and 95% within 2.\n\nOne flat number has an average of ½ and a variance of 1/12. Twelve of them together: average 6 and variance 1."
   },
   {
    "type": "text",
    "text": "## Break the bell\n\nPredict first, then move the sliders.\n\n1. Add up only 1 number, then 2, then 3. From where do you call it a bell?\n2. Set the numbers back to 12 and make each one crooked: 8. Is it still a bell?\n3. Which one needs more numbers for a good bell: a flat number or a crooked one? Why?"
   },
   {
    "type": "sliders",
    "text": "**Within 1 standard deviation (bell: 68%):** {{shares.within_1 | decimals 0 | thousands}}%, with your choices **{{shares.within_1 | choices | decimals 0 | thousands}}%**\n\n**Within 2 (bell: 95%):** {{shares.within_2 | decimals 0 | thousands}}%, with your choices **{{shares.within_2 | choices | decimals 0 | thousands}}%**\n\n**Lopsidedness (bell: 0):** {{shares.cubed | decimals 2 | thousands}}, with your choices **{{shares.cubed | choices | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "chart",
    "step": "c_one"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith three flat numbers it already looks like a bell. With crooked numbers a tail remains on the right, but that also fades the more you add. That is the **central limit theorem**: add up many independent chances, and whatever each looks like, the sum tends to the bell curve."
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
    "text": "## Work it out yourself\n\n1. **By hand:** two dice. In how many ways can you throw 7, and in how many 12? *(6 ways and 1 way.)*\n2. **Do it:** everybody throws ten dice and adds them up. Draw all the sums on the board. Where is the middle? *(About 35.)*\n3. **Think:** the sum of twelve numbers can never be higher than 12. What can the bell curve do that this sum cannot?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAll numbers are independent and come from the same source. The bell curve itself has no ends; this sum does."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Laplace, P.-S. (1812). *Théorie analytique des probabilités*. Paris.\n- de Moivre, A. (1738). *The Doctrine of Chances* (2nd ed.). London.\n\n**The theory**\n\n- [Seeing Theory](https://seeing-theory.brown.edu/), Brown University. Probability in moving pictures.\n- OpenStax, *Introductory Statistics*, chapter 7: [The central limit theorem](https://openstax.org/books/introductory-statistics/pages/7-introduction).\n\n**Going further**\n\n- Rice, J. A. (2007). *Mathematical Statistics and Data Analysis* (3rd ed.), chapter 5. Duxbury."
   }
  ],
  "questions": [
   {
    "question": "Why does that matter?",
    "answer": "An average is a sum divided by the number. So the average of a sample also follows the bell. That is what the margin of error in a poll rests on."
   },
   {
    "question": "Is everything a bell then?",
    "answer": "No. Incomes, for example, are not: there things multiply instead of adding up, and a few people earn enormous amounts. And if the parts hang together, as share prices do in a crash, the rule fails too."
   },
   {
    "question": "How many do you need?",
    "answer": "Books often say 30. For flat numbers twelve is plenty; for very crooked ones even 30 is not enough. Try it and look."
   }
  ],
  "tour": {
   "title": "The central limit theorem: a short tour",
   "steps": [
    {
     "title": "The central limit theorem",
     "text": "Add twelve random numbers between 0 and 1. Each one is flat, uniform, but their sum is close to a bell curve. The Monte Carlo step draws the sum 3,000 times and shows the normal distribution appear.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The central limit theorem says that the sum (or mean) of many independent random variables with a finite variance is approximately normally distributed, whatever their own distribution. A uniform number on [0, 1] has mean 1/2 and variance 1/12, so the sum of twelve has mean 6 and variance 1: sum − 6 is close to a standard normal.",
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
     "ask": "Why does Sum of twelve uniform numbers minus 6 change like this?",
     "object": {
      "type": "chart",
      "variable": "z"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What are the mean and standard deviation of z? Are they close to 0 and 1?\n2. Compare the 5th and 95th percentiles of z with −1.645 and 1.645, and those of one_number.\n3. Use only the first three numbers (change z). Is the sum still close to normal?"
    }
   ]
  }
 }
}
