{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "spaced-repetition",
 "title": "Spaced repetition: when to review",
 "version": 1,
 "field": "psychology",
 "description": "A student learns 100 words and reviews them on day 1, 3, 7 and 14, or crams them all on day 1. Each review makes memory last longer. The model shows why spacing beats cramming. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "retention"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Pimsleur, P. (1967). A memory schedule. Modern Language Journal, 51(2), 73–75",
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
      "retention",
      "stock",
      "100",
      "relearn",
      "forgetting",
      "",
      "Memory",
      "words",
      "Words remembered"
     ],
     [
      "stability",
      "stock",
      "1",
      "strengthen",
      "",
      "",
      "Memory",
      "days",
      "Memory stability S"
     ],
     [
      "forgetting",
      "flow",
      "retention / stability",
      "",
      "",
      "",
      "Memory",
      "words/day",
      "Exponential forgetting at the current stability"
     ],
     [
      "review_now",
      "aux",
      "IF spaced = 1 THEN (IF (TIME >= 1 AND TIME < 1 + DT) OR (TIME >= 3 AND TIME < 3 + DT) OR (TIME >= 7 AND TIME < 7 + DT) OR (TIME >= 14 AND TIME < 14 + DT) THEN 1 ELSE 0) ELSE (IF TIME >= 1 AND TIME < 1 + 4 * DT THEN 1 ELSE 0)",
      "",
      "",
      "",
      "Reviews",
      "",
      "1 at a review moment"
     ],
     [
      "relearn",
      "flow",
      "review_now * (100 - retention) / DT",
      "",
      "",
      "",
      "Memory",
      "words/day",
      "A review brings every word back"
     ],
     [
      "strengthen",
      "flow",
      "review_now * gain * stability * (1 - retention / 100 + 0.1) / DT",
      "",
      "",
      "",
      "Memory",
      "days/day",
      "Stability grows more when more was forgotten"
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
      "spaced",
      1,
      "1 = reviews on day 1, 3, 7 and 14; 0 = four reviews crammed on day 1"
     ],
     [
      "gain",
      3,
      "How strongly a review raises stability"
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
   "description": "The days on which you repeat.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "day_1",
      1
     ],
     [
      "day_2",
      3
     ],
     [
      "day_3",
      7
     ],
     [
      "day_4",
      14
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "cramming": {
   "of": "constants",
   "title": "Four reviews crammed on day 1",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "spaced"
     },
     "column": "value",
     "value": 0,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "cramming": {
   "title": "Four reviews crammed on day 1",
   "variants": [
    "cramming"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "spaced-repetition",
  "title": "Spaced repetition: when to review",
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
    "id": "eq_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The model with your days: the choices next to it",
    "inputs": {
     "left": "eq.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "eq_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The model with your days",
    "inputs": {
     "data": "eq_ready_c.data"
    },
    "params": {
     "name": "equation",
     "expr": "concat('IF spaced = 1 THEN (IF ', '(TIME >= ', day_1, ' AND TIME < ', day_1, ' + DT)', ' OR (TIME >= ', day_2, ' AND TIME < ', day_2, ' + DT)', ' OR (TIME >= ', day_3, ' AND TIME < ', day_3, ' + DT)', ' OR (TIME >= ', day_4, ' AND TIME < ', day_4, ' + DT)', ' THEN 1 ELSE 0) ELSE (IF TIME >= 1 AND TIME < 1 + 4 * DT THEN 1 ELSE 0)') if name == 'review_now' else equation"
    }
   },
   {
    "id": "eq_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The model with your days",
    "inputs": {
     "data": "eq_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "name"
      },
      {
       "column": "kind"
      },
      {
       "column": "equation"
      },
      {
       "column": "inflows"
      },
      {
       "column": "outflows"
      },
      {
       "column": "table"
      },
      {
       "column": "group"
      },
      {
       "column": "units"
      },
      {
       "column": "doc"
      }
     ]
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
     "equations": "eq_ready.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 40,
     "dt": 0.05,
     "save_every": 4
    }
   },
   {
    "id": "c_strong",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Strength of the memory, days",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "stability"
     ],
     "type": "line",
     "names": [
      {
       "column": "stability",
       "name": "Strength of the memory, days"
      }
     ],
     "colours": [
      {
       "name": "stability",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "How long a word stays with you, days, per day"
    }
   },
   {
    "id": "c_words",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Words you still know",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "retention"
     ],
     "type": "line",
     "names": [
      {
       "column": "retention",
       "name": "Words you still know"
      }
     ],
     "colours": [
      {
       "name": "retention",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Words you still know, out of 100, per day"
    }
   },
   {
    "id": "after",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "From the first repetition on",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 1.2
      },
      {
       "column": "time",
       "op": "<=",
       "value": 30
      }
     ]
    }
   },
   {
    "id": "avg",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "In the first month",
    "inputs": {
     "data": "after.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "retention",
       "name": "mean"
      },
      {
       "fn": "min",
       "column": "retention",
       "name": "low"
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
    "title": "Words remembered",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "retention",
      "stability"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Memory of an item decays roughly exponentially, R = e^(−t/S), where S is its stability. Every successful review raises the stability, more so when the review comes after some forgetting (the spacing effect).\n\nReviews spread over expanding intervals keep retention high with few reviews; the same reviews crammed on one day leave stability low, so retention collapses afterwards. Pimsleur (1967) proposed graduated intervals for language learning; Leitner's flash-card box and today's apps follow the same idea. Cepeda et al. (2006) reviewed 184 studies on spacing.\n\nReferences: Pimsleur, P. (1967). A memory schedule. Modern Language Journal, 51(2), 73–75; Cepeda, N. J., Pashler, H., Vul, E., Wixted, J. T., & Rohrer, D. (2006). Distributed practice in verbal recall tasks. Psychological Bulletin, 132(3), 354–380; Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Memory of an item decays roughly exponentially, R = e^(−t/S), where S is its stability. Every successful review raises the stability, more so when the review comes after some forgetting (the spacing effect).\n\nReviews spread over expanding intervals keep retention high with few reviews; the same reviews crammed on one day leave stability low, so retention collapses afterwards. Pimsleur (1967) proposed graduated intervals for language learning; Leitner's flash-card box and today's apps follow the same idea. Cepeda et al. (2006) reviewed 184 studies on spacing.",
  "references": [
   "Pimsleur, P. (1967). A memory schedule. Modern Language Journal, 51(2), 73–75",
   "Cepeda, N. J., Pashler, H., Vul, E., Wixted, J. T., & Rohrer, D. (2006). Distributed practice in verbal recall tasks. Psychological Bulletin, 132(3), 354–380",
   "Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot"
  ],
  "exercises": [
   "How many words are remembered on day 30 with spaced reviews, and with cramming?",
   "Which review raises the stability most, and why?",
   "Try a smaller gain. Does spacing still win?"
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
    "id": "day_1",
    "label": "First repetition",
    "cell": {
     "data": "choices",
     "row": {
      "name": "day_1"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 5,
    "step": 0.5,
    "unit": "day",
    "note": "Start value 1."
   },
   {
    "id": "day_2",
    "label": "Second repetition",
    "cell": {
     "data": "choices",
     "row": {
      "name": "day_2"
     },
     "column": "value"
    },
    "min": 1,
    "max": 12,
    "step": 0.5,
    "unit": "day",
    "note": "Start value 3."
   },
   {
    "id": "day_3",
    "label": "Third repetition",
    "cell": {
     "data": "choices",
     "row": {
      "name": "day_3"
     },
     "column": "value"
    },
    "min": 2,
    "max": 20,
    "step": 0.5,
    "unit": "day",
    "note": "Start value 7."
   },
   {
    "id": "day_4",
    "label": "Fourth repetition",
    "cell": {
     "data": "choices",
     "row": {
      "name": "day_4"
     },
     "column": "value"
    },
    "min": 3,
    "max": 30,
    "step": 0.5,
    "unit": "day",
    "note": "Start value 14."
   },
   {
    "id": "gain",
    "label": "How much a repetition helps",
    "cell": {
     "data": "constants",
     "row": {
      "name": "gain"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 6,
    "step": 0.5,
    "unit": "",
    "note": "Start value 3. Testing yourself helps more than reading it again."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Learn less, know more\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo pupils learn a hundred words. Both repeat them four times. One does it all on day 1, the other on day 1, 3, 7 and 14. A month later one still knows {{sim.data.retention | time = 30 | scenario cramming | decimals 0 | thousands}} words and the other {{sim.data.retention | time = 30 | decimals 0 | thousands}}. The same words, the same amount of work.\n\n**What you learn here:** why it helps to wait until you have almost forgotten something, and how to plan your own learning."
   },
   {
    "type": "chart",
    "step": "c_words"
   },
   {
    "type": "text",
    "text": "After each repetition you know everything again. But look at the slopes: after every repetition the line falls less steeply. That is the profit."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nTwo things happen in your head:\n\n1. **You forget.** Every day a fixed share, and that share depends on how strong the memory is. With strength 1 almost two thirds are gone after a day, with strength 10 only a tenth.\n2. **You repeat.** Then you know everything again **and** the memory becomes stronger. The more you had to dig for it, the stronger.\n\nRepeating right away therefore yields hardly anything: you still knew it. It feels good, because it is easy. That is exactly why so many people learn in the wrong way.\n\nThe model takes strength × (1 + {{k_row.gain | decimals 0 | thousands}} × (share forgotten + 0.1)) at every repetition."
   },
   {
    "type": "text",
    "text": "## Plan your own repetitions\n\nPredict first, then move the sliders.\n\n1. Repeat on day 1, 2, 3 and 4. How many words are left on day 30?\n2. Find four days that give more on day 30 than the start. What does it cost in the meantime? Look at the average.\n3. The test is on day 15. Which days would you choose?"
   },
   {
    "type": "sliders",
    "text": "**Words known on day 30:** {{sim.data.retention | time = 30 | decimals 0 | thousands}}, with your choices **{{sim.data.retention | time = 30 | choices | decimals 0 | thousands}}**\n\n**On day 15:** {{sim.data.retention | time = 15 | decimals 0 | thousands}}, with your choices **{{sim.data.retention | time = 15 | choices | decimals 0 | thousands}}**\n\n**On average in the first month:** {{avg.mean | decimals 0 | thousands}}, with your choices **{{avg.mean | choices | decimals 0 | thousands}}**\n\n**Strength in the end:** {{sim.data.stability | time = last | decimals 0 | thousands}} days, with your choices **{{sim.data.stability | time = last | choices | decimals 0 | thousands}} days**"
   },
   {
    "type": "chart",
    "step": "c_words"
   },
   {
    "type": "chart",
    "step": "c_strong"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nGrowing gaps work: shortly after learning, and then longer and longer. Waiting very long gives the strongest memory, but only if there is still something left to repeat. And meanwhile you know little. So the best plan depends on when you need it."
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
    "text": "## Work it out yourself\n\n1. **By hand:** strength 5 days. What is left after 5 days? *(e^−1 = 37%.)*\n2. **By hand:** strength 2, 40% forgotten, gain 3. What is the new strength? *(2 × (1 + 3 × (0.4 + 0.1)) = 5.)*\n3. **Do it:** split 20 new words. Repeat ten of them three times tonight, and ten of them tonight, in two days and in a week. Test yourself after three weeks."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAll words are equally hard, and at every repetition you remember all of them again. Sleep, meaning and motivation are missing. The numbers show the pattern, not your own memory."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Cepeda, N. J., Pashler, H., Vul, E., Wixted, J. T., & Rohrer, D. (2006). Distributed practice in verbal recall tasks: a review and quantitative synthesis. *Psychological Bulletin*, 132(3), 354–380.\n\n**The theory**\n\n- Carnegie Mellon University, [Spaced practice](https://www.cmu.edu/teaching/resources/instructionalstrategies/activelearningstrategies/spacedopractice/index.html). For teachers.\n\n**Going further**\n\n- Carpenter, S. K., Pan, S. C., & Butler, A. C. (2022). [The science of effective learning with spacing and retrieval practice](https://www.nature.com/articles/s44159-022-00089-1). *Nature Reviews Psychology*, 1, 496–511."
   }
  ],
  "questions": [
   {
    "question": "Is this really proved?",
    "answer": "Yes, it is one of the most certain results of psychology. A review from 2006 counted 184 articles with hundreds of comparisons, and spreading won almost everywhere."
   },
   {
    "question": "Then why does cramming sometimes work?",
    "answer": "For a test tomorrow morning it does. Look at the first days: there is hardly any difference. The difference comes afterwards, when you need it for the next chapter."
   },
   {
    "question": "Do the apps do this?",
    "answer": "Yes. Apps for flash cards calculate per card when you will nearly have forgotten it. It also works with a shoebox with five compartments: that is what Sebastian Leitner thought up in 1972."
   }
  ],
  "tour": {
   "title": "Spaced repetition: when to review: a short tour",
   "steps": [
    {
     "title": "Spaced repetition: when to review",
     "text": "A student learns 100 words and reviews them on day 1, 3, 7 and 14, or crams them all on day 1. Each review makes memory last longer. The model shows why spacing beats cramming.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Memory of an item decays roughly exponentially, R = e^(−t/S), where S is its stability. Every successful review raises the stability, more so when the review comes after some forgetting (the spacing effect).",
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
     "ask": "Why does Words remembered [words] change like this?",
     "object": {
      "type": "chart",
      "variable": "retention"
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
     "text": "Try these:\n\n1. How many words are remembered on day 30 with spaced reviews, and with cramming?\n2. Which review raises the stability most, and why?\n3. Try a smaller gain. Does spacing still win?"
    }
   ]
  }
 }
}
