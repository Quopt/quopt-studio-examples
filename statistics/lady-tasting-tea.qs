{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "lady-tasting-tea",
 "title": "The lady tasting tea",
 "version": 1,
 "field": "statistics",
 "description": "A lady claimed she could taste whether the milk or the tea was poured first. Fisher gave her eight cups, four of each, in random order. She got all eight right. How likely is that by pure guessing? By guessing, one chance in 70. This example was made with AI. It is for educational purposes only.",
 "data": {
  "cups": {
   "title": "Eight cups",
   "description": "The eight cups in random order, what was poured first, and the lady's guess (the perfect result of Fisher's story).",
   "licence": "LicenseRef-Facts",
   "attribution": "Fisher, R. A. (1935). The Design of Experiments, ch. 2",
   "embedded": {
    "columns": [
     "cup",
     "poured_first",
     "her_guess"
    ],
    "rows": [
     [
      1,
      "milk",
      "milk"
     ],
     [
      2,
      "tea",
      "tea"
     ],
     [
      3,
      "tea",
      "tea"
     ],
     [
      4,
      "milk",
      "milk"
     ],
     [
      5,
      "milk",
      "milk"
     ],
     [
      6,
      "tea",
      "tea"
     ],
     [
      7,
      "milk",
      "milk"
     ],
     [
      8,
      "tea",
      "tea"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Cups of each kind, and how many of the milk cups she gets wrong.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "kind",
      4
     ],
     [
      "wrong",
      0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "ways": {
   "title": "The number of ways",
   "description": "For so many cups of each kind (cups) and so many milk cups found (found): the number of ways to pick them, and all ways together.",
   "embedded": {
    "columns": [
     "cups",
     "found",
     "ways",
     "all_ways"
    ],
    "rows": [
     [
      2,
      0,
      1,
      6
     ],
     [
      2,
      1,
      4,
      6
     ],
     [
      2,
      2,
      1,
      6
     ],
     [
      3,
      0,
      1,
      20
     ],
     [
      3,
      1,
      9,
      20
     ],
     [
      3,
      2,
      9,
      20
     ],
     [
      3,
      3,
      1,
      20
     ],
     [
      4,
      0,
      1,
      70
     ],
     [
      4,
      1,
      16,
      70
     ],
     [
      4,
      2,
      36,
      70
     ],
     [
      4,
      3,
      16,
      70
     ],
     [
      4,
      4,
      1,
      70
     ],
     [
      5,
      0,
      1,
      252
     ],
     [
      5,
      1,
      25,
      252
     ],
     [
      5,
      2,
      100,
      252
     ],
     [
      5,
      3,
      100,
      252
     ],
     [
      5,
      4,
      25,
      252
     ],
     [
      5,
      5,
      1,
      252
     ],
     [
      6,
      0,
      1,
      924
     ],
     [
      6,
      1,
      36,
      924
     ],
     [
      6,
      2,
      225,
      924
     ],
     [
      6,
      3,
      400,
      924
     ],
     [
      6,
      4,
      225,
      924
     ],
     [
      6,
      5,
      36,
      924
     ],
     [
      6,
      6,
      1,
      924
     ],
     [
      7,
      0,
      1,
      3432
     ],
     [
      7,
      1,
      49,
      3432
     ],
     [
      7,
      2,
      441,
      3432
     ],
     [
      7,
      3,
      1225,
      3432
     ],
     [
      7,
      4,
      1225,
      3432
     ],
     [
      7,
      5,
      441,
      3432
     ],
     [
      7,
      6,
      49,
      3432
     ],
     [
      7,
      7,
      1,
      3432
     ],
     [
      8,
      0,
      1,
      12870
     ],
     [
      8,
      1,
      64,
      12870
     ],
     [
      8,
      2,
      784,
      12870
     ],
     [
      8,
      3,
      3136,
      12870
     ],
     [
      8,
      4,
      4900,
      12870
     ],
     [
      8,
      5,
      3136,
      12870
     ],
     [
      8,
      6,
      784,
      12870
     ],
     [
      8,
      7,
      64,
      12870
     ],
     [
      8,
      8,
      1,
      12870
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
  "id": "lady-tasting-tea",
  "title": "The lady tasting tea",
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
    "id": "ways",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "The number of ways",
    "params": {
     "data": "ways"
    }
   },
   {
    "id": "ways_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "ways.data",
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
    "title": "Your test",
    "inputs": {
     "data": "ways_c.data"
    },
    "params": {
     "name": "chance",
     "expr": "100 * ways / all_ways if cups == kind else 0"
    }
   },
   {
    "id": "mine_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your test",
    "inputs": {
     "data": "mine_1.data"
    },
    "params": {
     "name": "as_good",
     "expr": "chance if found >= kind - wrong else 0"
    }
   },
   {
    "id": "mine_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your test",
    "inputs": {
     "data": "mine_2.data"
    },
    "params": {
     "name": "good_ways",
     "expr": "ways if cups == kind and found >= kind - wrong else 0"
    }
   },
   {
    "id": "mine",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your test",
    "inputs": {
     "data": "mine_3.data"
    },
    "params": {
     "name": "all_mine",
     "expr": "all_ways if cups == kind else 0"
    }
   },
   {
    "id": "p",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "This good or better by guessing",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "as_good",
       "name": "p"
      },
      {
       "fn": "sum",
       "column": "good_ways",
       "name": "ways"
      },
      {
       "fn": "max",
       "column": "all_mine",
       "name": "all"
      }
     ]
    }
   },
   {
    "id": "bars_",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The chance of each result",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "group_by": [
      "found"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "chance",
       "name": "chance"
      }
     ]
    }
   },
   {
    "id": "c_chance",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance, %",
    "inputs": {
     "data": "bars_.data"
    },
    "params": {
     "x": "found",
     "primary": [
      "chance"
     ],
     "type": "column",
     "names": [
      {
       "column": "chance",
       "name": "Chance, %"
      }
     ],
     "colours": [
      {
       "name": "chance",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "If she only guesses: the chance of each result, %, by the number of milk cups found"
    }
   },
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "cups"
    }
   },
   {
    "id": "table",
    "module": "stats.crosstab",
    "version": "1.0.0",
    "title": "Guesses against truth with Fisher's exact test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "rows": "poured_first",
     "columns": "her_guess",
     "test": true,
     "exact": true
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Fisher (1935) used this story to explain the design of experiments: randomise, fix the null hypothesis (she cannot tell the difference) and work out the chance of the result under it.\n\nShe knows there are four of each, so she picks 4 cups out of 8 as 'milk first'. There are C(8, 4) = 70 ways; only one is entirely right, so p = 1/70 = 0.014. With three right the one-sided p-value is 17/70 = 0.24, not convincing. Fisher's exact test computes these hypergeometric chances for any 2×2 table. The table here holds the eight cups of the perfect outcome.\n\nReferences: Fisher, R. A. (1935). The Design of Experiments, ch. 2. Oliver & Boyd; Salsburg, D. (2001). The Lady Tasting Tea: How Statistics Revolutionized Science in the Twentieth Century. W. H. Freeman; Agresti, A. (2013). Categorical Data Analysis (3rd ed.), ch. 3.5. Wiley\n\nData: The eight cups of Fisher's thought experiment.",
  "theory": "Fisher (1935) used this story to explain the design of experiments: randomise, fix the null hypothesis (she cannot tell the difference) and work out the chance of the result under it.\n\nShe knows there are four of each, so she picks 4 cups out of 8 as 'milk first'. There are C(8, 4) = 70 ways; only one is entirely right, so p = 1/70 = 0.014. With three right the one-sided p-value is 17/70 = 0.24, not convincing. Fisher's exact test computes these hypergeometric chances for any 2×2 table. The table here holds the eight cups of the perfect outcome.",
  "references": [
   "Fisher, R. A. (1935). The Design of Experiments, ch. 2. Oliver & Boyd",
   "Salsburg, D. (2001). The Lady Tasting Tea: How Statistics Revolutionized Science in the Twentieth Century. W. H. Freeman",
   "Agresti, A. (2013). Categorical Data Analysis (3rd ed.), ch. 3.5. Wiley"
  ],
  "exercises": [
   "What is the two-sided p-value of Fisher's exact test? Why is it 2/70?",
   "Change the guesses of cups 1 and 2 (three right). Is the result still significant?",
   "Why would the chi-square test be unreliable here?"
  ],
  "data": "The eight cups of Fisher's thought experiment."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "kind",
    "label": "Cups of each kind",
    "cell": {
     "data": "choices",
     "row": {
      "name": "kind"
     },
     "column": "value"
    },
    "min": 2,
    "max": 8,
    "step": 1,
    "unit": "cups",
    "note": "Start value 4: eight cups in total."
   },
   {
    "id": "wrong",
    "label": "Milk cups that she gets wrong",
    "cell": {
     "data": "choices",
     "row": {
      "name": "wrong"
     },
     "column": "value"
    },
    "min": 0,
    "max": 4,
    "step": 1,
    "unit": "cups",
    "note": "Start value 0. Each one wrong also makes one tea cup wrong."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Tea first or milk first?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA lady at a tea party says she can taste whether the milk or the tea went into the cup first. Ronald Fisher does not laugh. He gives her eight cups, four of each, in random order. She gets all eight right. By pure guessing that succeeds only once in 70 times.\n\n**What you learn here:** how to put a claim to a fair test, and what a p-value is."
   },
   {
    "type": "chart",
    "step": "c_chance"
   },
   {
    "type": "text",
    "text": "This is what guessing gives. Two of the four milk cups right is the most common result. All four right is the tiny column on the far side."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nShe knows that there are four cups of each kind. So she has to point out four cups as 'milk first'. From eight cups you can choose four in **70** ways. Only one of them is completely right. So whoever guesses has a chance of 1 in 70.\n\nFisher's reasoning goes like this:\n\n1. Suppose she tastes nothing. This is the **null hypothesis**.\n2. How likely is a result this good, or better? That is the **p-value**.\n3. Is that chance very small? Then you no longer believe that she is guessing.\n\nThe order is decided by lot. Otherwise she might read it from something else, such as the cups or your face."
   },
   {
    "type": "text",
    "text": "## Design your own test\n\nPredict first, then move the sliders.\n\n1. She gets one milk cup wrong. Would you still believe her?\n2. What if there were only two cups of each kind, and all right? Is that convincing?\n3. With eight cups of each kind: how many mistakes may she make while the chance stays below 5%?"
   },
   {
    "type": "sliders",
    "text": "**This good or better by guessing:** {{p.p | decimals 1 | thousands}}%, with your choices **{{p.p | choices | decimals 1 | thousands}}%**\n\n**Ways that are this good:** {{p.ways | decimals 0 | thousands}}, with your choices **{{p.ways | choices | decimals 0 | thousands}}**\n\n**All ways:** {{p.all | decimals 0 | thousands}}, with your choices **{{p.all | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_chance"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith a test that is too small even a perfect score proves nothing: with two cups of each kind she guesses it one time in six. And with four of each kind there is no room for a single mistake: 17 of the 70 ways are that good, 24%. So you must decide **beforehand** how many cups you need. A larger test forgives mistakes."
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
    "text": "## Work it out yourself\n\n1. **By hand:** three cups of each kind. In how many ways can you choose three out of six? *(20, so 5% by guessing.)*\n2. **By hand:** she must say of ten separate cups what it is, each time a coin toss. What is the chance of all ten right? *(1 in 1,024.)*\n3. **Do it:** test somebody who says they can taste the difference between two brands of cola. Decide beforehand how many cups, and what counts as proof."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIt tests one lady on one afternoon. Whether people in general can taste it is another question, and needs more people."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Fisher, R. A. (1935). *The Design of Experiments*, chapter 2. Oliver & Boyd. [The chapter to read](https://web.ma.utexas.edu/users/mcudina/m358k-lady-tasting-tea-original.pdf), University of Texas.\n\n**The theory**\n\n- Diez, D., Çetinkaya-Rundel, M., & Barr, C. [OpenIntro Statistics](https://www.openintro.org/book/os/). A free textbook.\n\n**Going further**\n\n- Salsburg, D. (2001). *The Lady Tasting Tea: How Statistics Revolutionized Science in the Twentieth Century*. W. H. Freeman.\n- Agresti, A. (2013). *Categorical Data Analysis* (3rd ed.), chapter 3.5. Wiley."
   }
  ],
  "questions": [
   {
    "question": "Did it really happen?",
    "answer": "Probably. The lady was Muriel Bristol, who worked at Rothamsted with Fisher. According to a colleague she got them all right. Fisher himself does not tell the outcome in his book."
   },
   {
    "question": "Does she definitely taste it now?",
    "answer": "No. One in 70 does happen. The test says that guessing is a poor explanation. It does not say why she is right: perhaps she sees the difference in colour."
   },
   {
    "question": "Why do some programs give 2 in 70?",
    "answer": "They also count the opposite: all cups wrong. That would be just as remarkable, for whoever gets everything wrong also tastes the difference. This is called testing on two sides. The step *table* gives {{table.test.p | statistic = Fisher's exact test (two-sided) | percent | decimals 1 | thousands}}."
   }
  ],
  "tour": {
   "title": "The lady tasting tea: a short tour",
   "steps": [
    {
     "title": "The lady tasting tea",
     "text": "A lady claimed she could taste whether the milk or the tea was poured first. Fisher gave her eight cups, four of each, in random order. She got all eight right. How likely is that by pure guessing? By guessing, one chance in 70.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Fisher (1935) used this story to explain the design of experiments: randomise, fix the null hypothesis (she cannot tell the difference) and work out the chance of the result under it.",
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
      "id": "table"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What is the two-sided p-value of Fisher's exact test? Why is it 2/70?\n2. Change the guesses of cups 1 and 2 (three right). Is the result still significant?\n3. Why would the chi-square test be unreliable here?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "table.table"
 }
}
