{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ebbinghaus-forgetting",
 "title": "Ebbinghaus's forgetting curve (1885)",
 "version": 1,
 "field": "psychology",
 "description": "Ebbinghaus learned lists of nonsense syllables and measured how much effort he saved when relearning them after 20 minutes up to 31 days. The savings fall fast at first and then slowly: the forgetting curve. This example was made with AI. It is for educational purposes only.",
 "data": {
  "savings": {
   "title": "Ebbinghaus's savings",
   "description": "Savings in relearning (% of the original learning time) after each interval; Ebbinghaus (1885), ch. 7.",
   "attribution": "Ebbinghaus, H. (1885). Über das Gedächtnis, ch. 7 (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "hours",
     "interval",
     "savings_percent"
    ],
    "rows": [
     [
      0.33,
      "20 minutes",
      58.2
     ],
     [
      1,
      "1 hour",
      44.2
     ],
     [
      8.8,
      "8.8 hours",
      35.8
     ],
     [
      24,
      "1 day",
      33.7
     ],
     [
      48,
      "2 days",
      27.8
     ],
     [
      144,
      "6 days",
      25.4
     ],
     [
      744,
      "31 days",
      21.1
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The line that you draw yourself, and the day you want to know.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "level",
      48
     ],
     [
      "lost",
      10.4
     ],
     [
      "days",
      365
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "hours": {
   "title": "Hours after learning",
   "description": "The values of hours along the curve. One row per value.",
   "embedded": {
    "columns": [
     "hours"
    ],
    "rows": [
     [
      0.33
     ],
     [
      0.5
     ],
     [
      1
     ],
     [
      2
     ],
     [
      4
     ],
     [
      8
     ],
     [
      12
     ],
     [
      24
     ],
     [
      36
     ],
     [
      48
     ],
     [
      72
     ],
     [
      96
     ],
     [
      120
     ],
     [
      144
     ],
     [
      192
     ],
     [
      240
     ],
     [
      336
     ],
     [
      432
     ],
     [
      528
     ],
     [
      648
     ],
     [
      744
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
  "id": "ebbinghaus-forgetting",
  "title": "Ebbinghaus's forgetting curve (1885)",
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
    "id": "hours",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Hours after learning",
    "params": {
     "data": "hours"
    }
   },
   {
    "id": "hours_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Hours after learning, with the constants",
    "inputs": {
     "left": "hours.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "curve_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your line for every hour",
    "inputs": {
     "data": "hours_k.data"
    },
    "params": {
     "name": "drawn",
     "expr": "level - lost * log(hours) / log(10)"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your line for every hour",
    "inputs": {
     "data": "curve_1.data"
    },
    "params": {
     "name": "day",
     "expr": "hours / 24"
    }
   },
   {
    "id": "later",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What is left after so many days",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "left",
     "expr": "max(level - lost * log(24 * days) / log(10), 0)"
    }
   },
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "savings"
    }
   },
   {
    "id": "own_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The seven measurements and your line",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How far your line is off",
    "inputs": {
     "data": "own_c.data"
    },
    "params": {
     "name": "drawn",
     "expr": "level - lost * log(hours) / log(10)"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How far your line is off",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "miss",
     "expr": "savings_percent - drawn"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How far your line is off",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "squared",
     "expr": "miss ** 2"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How far your line is off",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "size",
     "expr": "abs(miss)"
    }
   },
   {
    "id": "own_log",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "On a stretched axis",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "name": "log_hours",
     "expr": "log(hours)"
    }
   },
   {
    "id": "fits",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Your line in one number",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "size",
       "name": "miss"
      },
      {
       "fn": "sum",
       "column": "squared",
       "name": "squares"
      }
     ]
    }
   },
   {
    "id": "logt",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Log of the time",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "log_hours",
     "expr": "log(hours)"
    }
   },
   {
    "id": "fit",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "Savings against log time",
    "inputs": {
     "data": "logt.data"
    },
    "params": {
     "dependent": "savings_percent",
     "predictors": [
      "log_hours"
     ]
    }
   },
   {
    "id": "slope",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The slope of the best line",
    "inputs": {
     "data": "fit.coefficients"
    },
    "params": {
     "where": [
      {
       "column": "term",
       "op": "==",
       "value": "log_hours"
      }
     ]
    }
   },
   {
    "id": "own_fit",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Lost with every tenfold",
    "inputs": {
     "data": "slope.data"
    },
    "params": {
     "name": "lost",
     "expr": "-coefficient * log(10)"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Savings against ln(hours)",
    "inputs": {
     "data": "logt.data"
    },
    "params": {
     "x": "log_hours",
     "type": "scatter",
     "primary": [
      "savings_percent"
     ]
    }
   },
   {
    "id": "c_drawn",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Saved according to your line, %",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "day",
     "primary": [
      "drawn"
     ],
     "type": "line",
     "names": [
      {
       "column": "drawn",
       "name": "Saved according to your line, %"
      }
     ],
     "colours": [
      {
       "name": "drawn",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Saved according to your line, %, by the number of days"
    }
   },
   {
    "id": "c_time",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Saved time",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "x": "hours",
     "primary": [
      "savings_percent"
     ],
     "type": "lines",
     "names": [
      {
       "column": "savings_percent",
       "name": "Saved when learning again, %"
      }
     ],
     "colours": [
      {
       "name": "savings_percent",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Saved when learning again, %, by the number of hours"
    }
   },
   {
    "id": "c_miss",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Too low (+) or too high (−)",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "interval",
     "primary": [
      "miss"
     ],
     "type": "bar",
     "names": [
      {
       "column": "miss",
       "name": "Too low (+) or too high (−)"
      }
     ],
     "colours": [
      {
       "name": "miss",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "How far the measurement is above your line, percentage points"
    }
   },
   {
    "id": "c_log",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "On a stretched axis",
    "inputs": {
     "data": "own_log.data"
    },
    "params": {
     "x": "log_hours",
     "primary": [
      "savings_percent",
      "drawn"
     ],
     "type": "lines",
     "names": [
      {
       "column": "savings_percent",
       "name": "Measured"
      },
      {
       "column": "drawn",
       "name": "Your line"
      }
     ],
     "colours": [
      {
       "name": "savings_percent",
       "colour": "blue"
      },
      {
       "name": "drawn",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Measured and drawn, %, by the logarithm of the hours"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Ebbinghaus (1885) was the first to measure memory experimentally. He learned lists of nonsense syllables until he could recite them, and later measured the savings: the share of the original learning time he no longer needed when relearning.\n\nSavings fell from 58 % after 20 minutes to 21 % after a month. The curve is close to a straight line against the logarithm of time: forgetting is fast at first and slows down, roughly a power law. Later work (Murre & Dros 2015) replicated it closely. The model fits savings against ln(hours) with a regression.\n\nReferences: Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot (English: Memory, 1913, Teachers College); Murre, J. M. J., & Dros, J. (2015). Replication and analysis of Ebbinghaus' forgetting curve. PLoS ONE, 10(7), e0120644; Wixted, J. T., & Ebbesen, E. B. (1991). On the form of forgetting. Psychological Science, 2(6), 409–415\n\nData: Ebbinghaus's published savings percentages (1885), public domain facts.",
  "theory": "Ebbinghaus (1885) was the first to measure memory experimentally. He learned lists of nonsense syllables until he could recite them, and later measured the savings: the share of the original learning time he no longer needed when relearning.\n\nSavings fell from 58 % after 20 minutes to 21 % after a month. The curve is close to a straight line against the logarithm of time: forgetting is fast at first and slows down, roughly a power law. Later work (Murre & Dros 2015) replicated it closely. The model fits savings against ln(hours) with a regression.",
  "references": [
   "Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot (English: Memory, 1913, Teachers College)",
   "Murre, J. M. J., & Dros, J. (2015). Replication and analysis of Ebbinghaus' forgetting curve. PLoS ONE, 10(7), e0120644",
   "Wixted, J. T., & Ebbesen, E. B. (1991). On the form of forgetting. Psychological Science, 2(6), 409–415"
  ],
  "exercises": [
   "How many percentage points of savings are lost per tenfold increase in time? (slope × ln 10)",
   "Predict the savings after a year (8,760 hours). Is that plausible?",
   "Plot savings against hours instead of log hours. Which plot is straighter?"
  ],
  "data": "Ebbinghaus's published savings percentages (1885), public domain facts."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "level",
    "label": "Left after one hour",
    "cell": {
     "data": "choices",
     "row": {
      "name": "level"
     },
     "column": "value"
    },
    "min": 30,
    "max": 70,
    "step": 0.5,
    "unit": "%",
    "note": "Start value 48."
   },
   {
    "id": "lost",
    "label": "Lost with every tenfold of time",
    "cell": {
     "data": "choices",
     "row": {
      "name": "lost"
     },
     "column": "value"
    },
    "min": 0,
    "max": 25,
    "step": 0.2,
    "unit": "points",
    "note": "Start value 10.4."
   },
   {
    "id": "days",
    "label": "Look ahead",
    "cell": {
     "data": "choices",
     "row": {
      "name": "days"
     },
     "column": "value"
    },
    "min": 1,
    "max": 1000,
    "step": 1,
    "unit": "days",
    "note": "Start value 365."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Gone within an hour\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1879 Hermann Ebbinghaus began to learn rows of nonsense syllables by heart, such as WID, ZOF and KEL. He did that for years, with one test subject: himself. After twenty minutes he had already lost a good four tenths. After a month a fifth still helped him. That curve still stands.\n\n**What you learn here:** how fast you forget, how you measure memory without asking, and how to turn a curve into a straight line."
   },
   {
    "type": "chart",
    "step": "c_time"
   },
   {
    "type": "text",
    "text": "The curve seems to drop off a cliff and then to walk on along the bottom. Most of what you will ever forget, you forget on the first day."
   },
   {
    "type": "chart",
    "step": "c_log"
   },
   {
    "type": "text",
    "text": "The same seven measurements, but now each step to the right means that the time is a fixed number of times longer. Suddenly it is almost a straight line."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEbbinghaus did not ask himself 'do you still know it?', because you often think you know nothing any more. He learned the same row **again** and timed that. If it first took 1,000 seconds and later 700, he had saved 30%. That saving is his measure of memory.\n\nA line on that stretched axis means: with every **tenfold** of the time you lose the same amount. From one hour to ten hours just as much as from ten to a hundred. The computer finds the line that fits best: {{fit.coefficients.coefficient | term = (constant) | decimals 1 | thousands}} after an hour, and {{own_fit.lost | decimals 1 | thousands}} points less with each tenfold. It explains {{fit.fit.value | statistic = R² | percent | decimals 0 | thousands}} of the differences."
   },
   {
    "type": "text",
    "text": "## Draw the line yourself\n\nPredict first, then move the sliders.\n\n1. Move both sliders until the average miss is as small as possible. Can you do better than the start?\n2. Set the lost points to 0. What does your line say then about memory?\n3. What is left after a year according to the line? And after 1,000 days? Would you dare to bet on that?"
   },
   {
    "type": "sliders",
    "text": "**Your line is off on average by:** {{fits.miss | decimals 1 | thousands}} points, with your choices **{{fits.miss | choices | decimals 1 | thousands}} points**\n\n**Sum of the squares:** {{fits.squares | decimals 0 | thousands}}, with your choices **{{fits.squares | choices | decimals 0 | thousands}}**\n\n**Saved after so many days, according to your line:** {{later.left | decimals 0 | thousands}}%, with your choices **{{later.left | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_miss"
   },
   {
    "type": "chart",
    "step": "c_drawn"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA straight line through seven points already comes close. But look at the misses: at the beginning and at the end the measurement is above the line, in the middle below it. So the real curve bends slightly. And a line has no floor: after enough years you would have less than nothing left. Never extend a line much further than your measurements."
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
    "text": "## Work it out yourself\n\n1. **By hand:** learning took 20 minutes, learning again 14. What is the saving? *(30%.)*\n2. **By hand:** 44% after one hour, 10 points lost with every tenfold. What is left after 100 hours? *(24%.)*\n3. **Do it:** learn twelve words of a language that you do not know. Test yourself after 10 minutes, a day and a week. Draw your own curve."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nOne person, one kind of material. The points are averages of many attempts, and the spread around them is not shown."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Ebbinghaus, H. (1885). *Über das Gedächtnis*. Duncker & Humblot. In English: *Memory* (1913).\n\n**The theory**\n\n- Murre, J. M. J., & Dros, J. (2015). [Replication and analysis of Ebbinghaus' forgetting curve](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4492928/). *PLoS ONE*, 10(7), e0120644.\n\n**Going further**\n\n- Wixted, J. T., & Ebbesen, E. B. (1991). On the form of forgetting. *Psychological Science*, 2(6), 409–415. Which formula fits best?"
   }
  ],
  "questions": [
   {
    "question": "Can you trust a test with one person?",
    "answer": "Little, in principle. But in 2015 two Dutch researchers repeated it: one of them learned syllables for 70 hours. The curve was nearly the same."
   },
   {
    "question": "Do you forget your lessons this fast?",
    "answer": "No, slower. Nonsense syllables have no meaning. What you understand and can link to something you know, you remember much better."
   },
   {
    "question": "Does it help to repeat?",
    "answer": "Enormously, and the moment matters. That is what the example on spaced repetition is about."
   }
  ],
  "tour": {
   "title": "Ebbinghaus's forgetting curve (1885): a short tour",
   "steps": [
    {
     "title": "Ebbinghaus's forgetting curve (1885)",
     "text": "Ebbinghaus learned lists of nonsense syllables and measured how much effort he saved when relearning them after 20 minutes up to 31 days. The savings fall fast at first and then slowly: the forgetting curve.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Ebbinghaus (1885) was the first to measure memory experimentally. He learned lists of nonsense syllables until he could recite them, and later measured the savings: the share of the original learning time he no longer needed when relearning.",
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
      "id": "fit"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How many percentage points of savings are lost per tenfold increase in time? (slope × ln 10)\n2. Predict the savings after a year (8,760 hours). Is that plausible?\n3. Plot savings against hours instead of log hours. Which plot is straighter?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "fit.coefficients"
 }
}
