{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "galton-board",
 "title": "Galton's bean machine",
 "version": 1,
 "field": "statistics",
 "description": "Balls fall through twelve rows of pins and bounce left or right at each pin with equal chance. They pile up in a bell shape at the bottom. The Markov chain gives the exact binomial distribution. This example was made with AI. It is for educational purposes only.",
 "data": {
  "transitions": {
   "title": "Bounces",
   "description": "After each row a ball has made one more right bounce with chance 1/2; else the count stays.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability"
    ],
    "rows": [
     [
      "right_00",
      "right_01",
      0.5
     ],
     [
      "right_01",
      "right_02",
      0.5
     ],
     [
      "right_02",
      "right_03",
      0.5
     ],
     [
      "right_03",
      "right_04",
      0.5
     ],
     [
      "right_04",
      "right_05",
      0.5
     ],
     [
      "right_05",
      "right_06",
      0.5
     ],
     [
      "right_06",
      "right_07",
      0.5
     ],
     [
      "right_07",
      "right_08",
      0.5
     ],
     [
      "right_08",
      "right_09",
      0.5
     ],
     [
      "right_09",
      "right_10",
      0.5
     ],
     [
      "right_10",
      "right_11",
      0.5
     ],
     [
      "right_11",
      "right_12",
      0.5
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "4,096 balls start at the top.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "right_00",
      4096
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How the board leans, and the rows of pins that the balls have passed.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "lean",
      50
     ],
     [
      "rows",
      12
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "slots": {
   "title": "Slots",
   "description": "The slots at the bottom: the number of times that a ball went right.",
   "embedded": {
    "columns": [
     "state",
     "right"
    ],
    "rows": [
     [
      "right_00",
      0
     ],
     [
      "right_01",
      1
     ],
     [
      "right_02",
      2
     ],
     [
      "right_03",
      3
     ],
     [
      "right_04",
      4
     ],
     [
      "right_05",
      5
     ],
     [
      "right_06",
      6
     ],
     [
      "right_07",
      7
     ],
     [
      "right_08",
      8
     ],
     [
      "right_09",
      9
     ],
     [
      "right_10",
      10
     ],
     [
      "right_11",
      11
     ],
     [
      "right_12",
      12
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
  "id": "galton-board",
  "title": "Galton's bean machine",
  "steps": [
   {
    "id": "tr",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "transitions"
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
    "id": "tr_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every pin leans as you choose: the choices next to it",
    "inputs": {
     "left": "tr.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "tr_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every pin leans as you choose",
    "inputs": {
     "data": "tr_ready_c.data"
    },
    "params": {
     "name": "probability",
     "expr": "probability + (lean - 50) / 100"
    }
   },
   {
    "id": "tr_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Every pin leans as you choose",
    "inputs": {
     "data": "tr_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "from"
      },
      {
       "column": "to"
      },
      {
       "column": "probability"
      }
     ]
    }
   },
   {
    "id": "st",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "start"
    }
   },
   {
    "id": "chain",
    "module": "sim.markov",
    "version": "1.0.0",
    "title": "Twelve rows of pins",
    "inputs": {
     "transitions": "tr_ready.data",
     "start": "st.data"
    },
    "params": {
     "periods": 12
    }
   },
   {
    "id": "slots",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "The slots",
    "params": {
     "data": "slots"
    }
   },
   {
    "id": "land_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the number of the slot",
    "inputs": {
     "left": "chain.states",
     "right": "slots.data"
    },
    "params": {
     "on": [
      "state"
     ]
    }
   },
   {
    "id": "land_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "land_j.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "land_v",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Only the row that you look at",
    "inputs": {
     "data": "land_c.data"
    },
    "params": {
     "name": "here",
     "expr": "value if period == rows else 0"
    }
   },
   {
    "id": "land",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Balls per slot",
    "inputs": {
     "data": "land_v.data"
    },
    "params": {
     "group_by": [
      "right"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "here",
       "name": "balls"
      }
     ]
    }
   },
   {
    "id": "bell_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "land.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "bell_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "bell_c.data"
    },
    "params": {
     "name": "mid",
     "expr": "rows * lean / 100"
    }
   },
   {
    "id": "bell_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "bell_1.data"
    },
    "params": {
     "name": "sd",
     "expr": "sqrt(rows * lean / 100 * (1 - lean / 100))"
    }
   },
   {
    "id": "bell_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "bell_2.data"
    },
    "params": {
     "name": "bell",
     "expr": "4096 * exp(-(right - mid) ** 2 / (2 * sd ** 2)) / (sd * sqrt(2 * 3.14159265))"
    }
   },
   {
    "id": "bell_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "bell_3.data"
    },
    "params": {
     "name": "times",
     "expr": "right * balls / 4096"
    }
   },
   {
    "id": "bell_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "bell_4.data"
    },
    "params": {
     "name": "near",
     "expr": "100 * balls / 4096 if abs(right - mid) <= 2 * sd else 0"
    }
   },
   {
    "id": "bell",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Next to the bell curve",
    "inputs": {
     "data": "bell_5.data"
    },
    "params": {
     "name": "top",
     "expr": "balls / 40.96"
    }
   },
   {
    "id": "best",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The fullest slot",
    "inputs": {
     "data": "bell.data"
    },
    "params": {
     "order_by": "balls",
     "n": 1
    }
   },
   {
    "id": "sums",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The board in a few numbers",
    "inputs": {
     "data": "bell.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "times",
       "name": "mean"
      },
      {
       "fn": "sum",
       "column": "near",
       "name": "near"
      },
      {
       "fn": "max",
       "column": "top",
       "name": "top"
      },
      {
       "fn": "max",
       "column": "sd",
       "name": "sd"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Balls by number of right bounces, row by row",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "right_06",
      "right_04",
      "right_08",
      "right_00",
      "right_12"
     ]
    }
   },
   {
    "id": "c_bell",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Board and bell",
    "inputs": {
     "data": "bell.data"
    },
    "params": {
     "x": "right",
     "primary": [
      "balls",
      "bell"
     ],
     "type": "lines",
     "names": [
      {
       "column": "balls",
       "name": "Balls on this board"
      },
      {
       "column": "bell",
       "name": "The bell curve"
      }
     ],
     "colours": [
      {
       "name": "balls",
       "colour": "blue"
      },
      {
       "name": "bell",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Balls per slot and the bell curve, by the number of times right"
    }
   },
   {
    "id": "c_land",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Balls",
    "inputs": {
     "data": "bell.data"
    },
    "params": {
     "x": "right",
     "primary": [
      "balls"
     ],
     "type": "column",
     "names": [
      {
       "column": "balls",
       "name": "Balls"
      }
     ],
     "colours": [
      {
       "name": "balls",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Balls per slot, by the number of times right"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Galton (1889) built the quincunx to show how many small random effects add up to the normal curve. Each ball makes twelve independent left-or-right bounces; the number of right bounces is binomial(12, ½). The chance to end in slot k is C(12, k)/4096: 1/4096 at the edges, 924/4096 = 22.6 % in the middle.\n\nWith many rows the binomial approaches the normal distribution (de Moivre–Laplace), a special case of the central limit theorem. The model writes the board as a Markov chain: the state is the number of right bounces so far, and the chain runs for twelve rows.\n\nReferences: Galton, F. (1889). Natural Inheritance. Macmillan; Stigler, S. M. (1986). The History of Statistics, ch. 8. Harvard University Press\n\nData: The board is built from the bounce probabilities; no observed data.",
  "theory": "Galton (1889) built the quincunx to show how many small random effects add up to the normal curve. Each ball makes twelve independent left-or-right bounces; the number of right bounces is binomial(12, ½). The chance to end in slot k is C(12, k)/4096: 1/4096 at the edges, 924/4096 = 22.6 % in the middle.\n\nWith many rows the binomial approaches the normal distribution (de Moivre–Laplace), a special case of the central limit theorem. The model writes the board as a Markov chain: the state is the number of right bounces so far, and the chain runs for twelve rows.",
  "references": [
   "Galton, F. (1889). Natural Inheritance. Macmillan",
   "Stigler, S. M. (1986). The History of Statistics, ch. 8. Harvard University Press"
  ],
  "exercises": [
   "How many of the 4,096 balls end in the middle slot (6 right bounces)? Compare with C(12, 6) = 924.",
   "Which slots hold about 95 % of the balls?",
   "Make the pins lean: right with chance 0.6. Where is the peak now?"
  ],
  "data": "The board is built from the bounce probabilities; no observed data."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "lean",
    "label": "Chance that a ball goes right",
    "cell": {
     "data": "choices",
     "row": {
      "name": "lean"
     },
     "column": "value"
    },
    "min": 5,
    "max": 95,
    "step": 1,
    "unit": "%",
    "note": "Start value 50."
   },
   {
    "id": "rows",
    "label": "Rows of pins passed",
    "cell": {
     "data": "choices",
     "row": {
      "name": "rows"
     },
     "column": "value"
    },
    "min": 1,
    "max": 12,
    "step": 1,
    "unit": "rows",
    "note": "Start value 12, the bottom."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Twelve times left or right\n\n*This example was made with AI. It is for educational purposes only.*\n\nA ball falls on a pin and bounces left or right. Then on the next pin, twelve times in a row. Nobody can predict where one ball ends up. Yet you know quite precisely what 4,096 balls will do together. Francis Galton had this board built to show that chance has an order of its own.\n\n**What you learn here:** how a pile of small coincidences becomes a bell, and what changes if the board leans."
   },
   {
    "type": "chart",
    "step": "c_land"
   },
   {
    "type": "text",
    "text": "Right in the middle, slot 6, there are {{bell.balls | right = 6 | decimals 0 | thousands}} balls. At the far edge there is one. To get there a ball must go right twelve times in a row."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nTo end in slot 6 a ball goes right six times and left six times, in any order. There are 924 orders. For slot 12 there is only one: always right. In total there are 2 × 2 × 2 … = 4,096 routes, all equally likely.\n\nThe model does not throw balls. It splits them: at each pin half goes left and half goes right. So you see what happens **on average**. The number of times right follows the **binomial distribution**. The more rows, the closer it comes to the bell curve."
   },
   {
    "type": "text",
    "text": "## Tilt the board\n\nPredict first, then move the sliders.\n\n1. Look after 1 row, then after 2, 3 and 4. Which numbers do you see grow?\n2. Set the chance to 60%. Where is the top now? Is it still a bell?\n3. Now 90%. What is different about the shape? Look at the orange curve as well."
   },
   {
    "type": "sliders",
    "text": "**Average number of times right:** {{sums.mean | decimals 1 | thousands}}, with your choices **{{sums.mean | choices | decimals 1 | thousands}}**\n\n**In the fullest slot:** {{sums.top | decimals 1 | thousands}}%, with your choices **{{sums.top | choices | decimals 1 | thousands}}%**\n\n**Within two standard deviations:** {{sums.near | decimals 0 | thousands}}%, with your choices **{{sums.near | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_land"
   },
   {
    "type": "chart",
    "step": "c_bell"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA bit of a lean moves the whole heap, but it stays a heap. The top is at **rows × chance**. Close to the edge the heap becomes lopsided: a ball cannot go right more than twelve times. There the bell curve no longer fits so well."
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
    "text": "## Work it out yourself\n\n1. **By hand:** draw the board with four rows and count the routes to each slot. *(1, 4, 6, 4, 1.)*\n2. **By hand:** toss a coin twelve times. What is the chance of twelve heads? *(1 in 4,096.)*\n3. **Do it:** everybody tosses a coin twelve times and counts the heads. Put the results of the class in a chart. Is it a bell?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal balls bump into each other and can jump over a pin. Here every bounce is independent of the previous one."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Galton, F. (1889). *Natural Inheritance*. Macmillan.\n\n**The theory**\n\n- Math is Fun, [Quincunx explained](https://mathsisfun.com/data/quincunx-explained.html). The counting step by step.\n- MathWorld, [Galton board](https://mathworld.wolfram.com/GaltonBoard.html).\n\n**Going further**\n\n- Stigler, S. M. (1986). *The History of Statistics*, chapter 8. Harvard University Press.\n- The example 'Where the bell comes from' in this collection: the same with other chances."
   }
  ],
  "questions": [
   {
    "question": "Can you predict one ball?",
    "answer": "No. You can only say how likely each slot is. That is the difference between one case and a large number."
   },
   {
    "question": "Why did Galton think this important?",
    "answer": "He studied heredity. Height depends on a great many small influences. He saw the same heap in people's height as at the bottom of his board."
   },
   {
    "question": "Is it the same as tossing a coin?",
    "answer": "Exactly the same. Twelve pins are twelve tosses, and the slot is the number of heads."
   }
  ],
  "tour": {
   "title": "Galton's bean machine: a short tour",
   "steps": [
    {
     "title": "Galton's bean machine",
     "text": "Balls fall through twelve rows of pins and bounce left or right at each pin with equal chance. They pile up in a bell shape at the bottom. The Markov chain gives the exact binomial distribution.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Galton (1889) built the quincunx to show how many small random effects add up to the normal curve. Each ball makes twelve independent left-or-right bounces; the number of right bounces is binomial(12, ½). The chance to end in slot k is C(12, k)/4096: 1/4096 at the edges, 924/4096 = 22.6 % in the middle.",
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
      "id": "chain"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How many of the 4,096 balls end in the middle slot (6 right bounces)? Compare with C(12, 6) = 924.\n2. Which slots hold about 95 % of the balls?\n3. Make the pins lean: right with chance 0.6. Where is the peak now?"
    }
   ]
  }
 }
}
