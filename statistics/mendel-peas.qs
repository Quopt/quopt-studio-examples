{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "mendel-peas",
 "title": "Mendel's peas: the 3 : 1 ratio",
 "version": 1,
 "field": "statistics",
 "description": "Mendel crossed pea plants and counted the second generation for seven traits: about three dominant to one recessive every time. A chi-square test checks the fit to 3 : 1, and Fisher's famous question was whether the fit is too good. This example was made with AI. It is for educational purposes only.",
 "data": {
  "counts": {
   "title": "Second-generation counts",
   "description": "Counts of the dominant and recessive forms in the second generation for Mendel's seven traits (Mendel 1866), with the share expected under 3 : 1.",
   "attribution": "Mendel (1866) (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "trait",
     "form",
     "count",
     "expected_share"
    ],
    "rows": [
     [
      "seed shape",
      "round",
      5474,
      0.75
     ],
     [
      "seed shape",
      "wrinkled",
      1850,
      0.25
     ],
     [
      "seed colour",
      "yellow",
      6022,
      0.75
     ],
     [
      "seed colour",
      "green",
      2001,
      0.25
     ],
     [
      "flower colour",
      "purple",
      705,
      0.75
     ],
     [
      "flower colour",
      "white",
      224,
      0.25
     ],
     [
      "pod shape",
      "inflated",
      882,
      0.75
     ],
     [
      "pod shape",
      "constricted",
      299,
      0.25
     ],
     [
      "pod colour",
      "green",
      428,
      0.75
     ],
     [
      "pod colour",
      "yellow",
      152,
      0.25
     ],
     [
      "flower position",
      "axial",
      651,
      0.75
     ],
     [
      "flower position",
      "terminal",
      207,
      0.25
     ],
     [
      "stem length",
      "long",
      787,
      0.75
     ],
     [
      "stem length",
      "short",
      277,
      0.25
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Your theory, and the number of plants.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "dominant",
      75
     ],
     [
      "plants_times",
      1
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "names": {
   "title": "Short names",
   "description": "A short name per trait, for the chart.",
   "embedded": {
    "columns": [
     "trait",
     "short"
    ],
    "rows": [
     [
      "seed shape",
      "Shape"
     ],
     [
      "seed colour",
      "Colour"
     ],
     [
      "flower colour",
      "Flower"
     ],
     [
      "pod shape",
      "Pod"
     ],
     [
      "pod colour",
      "Pod col."
     ],
     [
      "flower position",
      "Place"
     ],
     [
      "stem length",
      "Stem"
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
  "id": "mendel-peas",
  "title": "Mendel's peas: the 3 : 1 ratio",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "counts"
    }
   },
   {
    "id": "tot",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Plants per trait",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "group_by": [
      "trait"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "count",
       "name": "plants"
      }
     ]
    }
   },
   {
    "id": "join",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Add the totals",
    "inputs": {
     "left": "src.data",
     "right": "tot.data"
    },
    "params": {
     "on": [
      "trait"
     ]
    }
   },
   {
    "id": "top",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The dominant form of each trait",
    "inputs": {
     "data": "join.data"
    },
    "params": {
     "where": [
      {
       "column": "expected_share",
       "op": ">",
       "value": 0.5
      }
     ]
    }
   },
   {
    "id": "names",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Short names",
    "params": {
     "data": "names"
    }
   },
   {
    "id": "top_n",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With a short name",
    "inputs": {
     "left": "top.data",
     "right": "names.data"
    },
    "params": {
     "on": [
      "trait"
     ]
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
    "id": "own_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "top_n.data",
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
    "title": "Your theory against each trait",
    "inputs": {
     "data": "own_c.data"
    },
    "params": {
     "name": "share",
     "expr": "100 * count / plants"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your theory against each trait",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "part",
     "expr": "plants * plants_times * (count / plants - dominant / 100) ** 2 / (dominant / 100 * (1 - dominant / 100))"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your theory against each trait",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "over",
     "expr": "1 if part > 3.84 else 0"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your theory against each trait",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "ratio",
     "expr": "count / (plants - count)"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your theory against each trait",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "limit",
     "expr": "3.84"
    }
   },
   {
    "id": "own_s",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All seven together",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "part",
       "name": "chi"
      },
      {
       "fn": "sum",
       "column": "over",
       "name": "over"
      },
      {
       "fn": "sum",
       "column": "count",
       "name": "top"
      },
      {
       "fn": "sum",
       "column": "plants",
       "name": "all"
      },
      {
       "fn": "min",
       "column": "ratio",
       "name": "low"
      },
      {
       "fn": "max",
       "column": "ratio",
       "name": "high"
      }
     ]
    }
   },
   {
    "id": "all_r",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The ratio of all plants together",
    "inputs": {
     "data": "own_s.data"
    },
    "params": {
     "name": "ratio",
     "expr": "top / (all - top)"
    }
   },
   {
    "id": "exp",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Expected count under 3 : 1",
    "inputs": {
     "data": "join.data"
    },
    "params": {
     "name": "expected",
     "expr": "plants * expected_share"
    }
   },
   {
    "id": "chi",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Contribution to chi-square",
    "inputs": {
     "data": "exp.data"
    },
    "params": {
     "name": "chi_part",
     "expr": "(count - expected) ** 2 / expected"
    }
   },
   {
    "id": "per_trait",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Chi-square per trait (1 degree of freedom each)",
    "inputs": {
     "data": "chi.data"
    },
    "params": {
     "group_by": [
      "trait"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "chi_part",
       "name": "chi_square"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chi-square per trait (5 % critical value: 3.84)",
    "inputs": {
     "data": "per_trait.data"
    },
    "params": {
     "x": "trait",
     "primary": [
      "chi_square"
     ],
     "type": "bar"
    }
   },
   {
    "id": "c_chi",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Distance from your theory (chi-square)",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "short",
     "primary": [
      "part"
     ],
     "type": "column",
     "names": [
      {
       "column": "part",
       "name": "Distance from your theory (chi-square)"
      }
     ],
     "colours": [
      {
       "name": "part",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "How badly each trait fits your theory. Above 3.84 it is doubtful"
    }
   },
   {
    "id": "c_share",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Dominant form, %",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "short",
     "primary": [
      "share"
     ],
     "type": "column",
     "names": [
      {
       "column": "share",
       "name": "Dominant form, %"
      }
     ],
     "colours": [
      {
       "name": "share",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Plants with the dominant form, %"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Mendel (1866) explained the 3 : 1 ratio with paired hereditary factors, one from each parent, the dominant one hiding the recessive. Each of seven traits gave a second-generation ratio near 3 : 1.\n\nThe chi-square statistic Σ(observed − expected)²/expected measures the fit; for each trait it has 1 degree of freedom. Fisher (1936) added up the evidence of all of Mendel's experiments and found the agreement closer than chance would usually allow, starting a long debate about whether the data were 'cleaned'. Most historians now think there was no fraud but perhaps unconscious selection.\n\nReferences: Mendel, G. (1866). Versuche über Pflanzen-Hybriden. Verhandlungen des naturforschenden Vereines in Brünn, 4, 3–47; Fisher, R. A. (1936). Has Mendel's work been rediscovered? Annals of Science, 1(2), 115–137; Franklin, A., Edwards, A. W. F., Fairbanks, D. J., Hartl, D. L., & Seidenfeld, T. (2008). Ending the Mendel-Fisher Controversy. University of Pittsburgh Press\n\nData: Mendel (1866), public domain.",
  "theory": "Mendel (1866) explained the 3 : 1 ratio with paired hereditary factors, one from each parent, the dominant one hiding the recessive. Each of seven traits gave a second-generation ratio near 3 : 1.\n\nThe chi-square statistic Σ(observed − expected)²/expected measures the fit; for each trait it has 1 degree of freedom. Fisher (1936) added up the evidence of all of Mendel's experiments and found the agreement closer than chance would usually allow, starting a long debate about whether the data were 'cleaned'. Most historians now think there was no fraud but perhaps unconscious selection.",
  "references": [
   "Mendel, G. (1866). Versuche über Pflanzen-Hybriden. Verhandlungen des naturforschenden Vereines in Brünn, 4, 3–47",
   "Fisher, R. A. (1936). Has Mendel's work been rediscovered? Annals of Science, 1(2), 115–137",
   "Franklin, A., Edwards, A. W. F., Fairbanks, D. J., Hartl, D. L., & Seidenfeld, T. (2008). Ending the Mendel-Fisher Controversy. University of Pittsburgh Press"
  ],
  "exercises": [
   "Which trait fits 3 : 1 best, and which worst? Are any above the critical value 3.84?",
   "Add the seven chi-squares: with 7 degrees of freedom, is the total suspiciously small? (The expected value is 7.)",
   "What ratio would you expect in a cross of two traits at once (9 : 3 : 3 : 1)?"
  ],
  "data": "Mendel (1866), public domain."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "dominant",
    "label": "Your theory: share with the dominant form",
    "cell": {
     "data": "choices",
     "row": {
      "name": "dominant"
     },
     "column": "value"
    },
    "min": 60,
    "max": 90,
    "step": 0.5,
    "unit": "%",
    "note": "Start value 75, Mendel's 3 to 1."
   },
   {
    "id": "plants_times",
    "label": "Number of plants, compared with Mendel",
    "cell": {
     "data": "choices",
     "row": {
      "name": "plants_times"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 10,
    "step": 0.1,
    "unit": "×",
    "note": "Start value 1. The shares stay the same."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Three to one, and almost too good\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn a monastery garden in Brno Gregor Mendel crossed peas with round and with wrinkled seeds. All children were round. But among the grandchildren the wrinkled ones came back: 5,474 round against 1,850 wrinkled, nearly 3 to 1. He found that for all seven traits. So neatly, in fact, that people still argue about it.\n\n**What you learn here:** how heredity gives a fixed ratio, how to check a ratio, and why a result can also be **too** good."
   },
   {
    "type": "chart",
    "step": "c_share"
   },
   {
    "type": "text",
    "text": "Seven traits: the shape and colour of the seed, the colour of the flower, the shape and colour of the pod, the place of the flower and the length of the stem. Each time about 75%."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nMendel's idea: a plant has **two** factors for each trait, one from each parent. Call them A (round) and a (wrinkled). One A is enough to look round.\n\nCross two plants that both have Aa. Each passes on one factor, by lot:\n\n| | A | a |\n|---|---|---|\n| **A** | AA round | Aa round |\n| **a** | Aa round | aa wrinkled |\n\nThree of the four look round. That is 3 to 1. But it is chance, so you never get exactly 75%. The **chi-square** measures how far the counts are from the theory. If the theory is right it stays below 3.84 in 95 of 100 cases."
   },
   {
    "type": "text",
    "text": "## Try another theory\n\nPredict first, then move the sliders.\n\n1. Suppose somebody claims it is 4 to 1, so 80%. How many of the seven traits speak against it?\n2. Now 77%. Which traits can tell the difference, and which cannot? Why those?\n3. Keep 77% and take only 0.1 times as many plants. What can you still say?"
   },
   {
    "type": "sliders",
    "text": "**All seven chi-squares together (about 7 is normal):** {{own_s.chi | decimals 1 | thousands}}, with your choices **{{own_s.chi | choices | decimals 1 | thousands}}**\n\n**Traits that contradict your theory:** {{own_s.over | decimals 0 | thousands}}, with your choices **{{own_s.over | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_chi"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith 75% all seven fit. The two traits of the seeds, with thousands of peas, notice a wrong theory at once. The pod colour, with 580 plants, lets a lot pass. So 'it is not contradicted' says little if you have counted little."
   },
   {
    "type": "text",
    "text": "Now the other side. If the theory is right, the seven chi-squares together are about 7 on average, by chance alone. Mendel has **{{own_s.chi | decimals 1 | thousands}}**. By chance it is that low only about 5 times in 100. In 1936 Fisher added up all of Mendel's experiments, and there it was far more extreme. Did somebody help the figures a little?"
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
    "text": "## Work it out yourself\n\n1. **By hand:** 400 plants, 290 dominant. What did you expect, and what is the chi-square? *(300 and 100; 100/300 + 100/100 = 1.33.)*\n2. **By hand:** cross Aa with aa. Which ratio do you get? *(1 to 1.)*\n3. **Together:** two traits at once, AaBb with AaBb. Draw the table of 4 by 4. *(9 : 3 : 3 : 1.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEach trait hangs on one factor and each is passed on separately. In reality factors close together on a chromosome often travel together."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Mendel, G. (1866). Versuche über Pflanzen-Hybriden. *Verhandlungen des naturforschenden Vereines in Brünn*, 4, 3–47. In English, with notes, at [MendelWeb](https://cs.brown.edu/people/rblumber/MendelWeb/MWNotes.html).\n\n**The theory**\n\n- Fisher, R. A. (1936). [Has Mendel's work been rediscovered?](https://digital.library.adelaide.edu.au/items/787ddc2c-d9fc-4c10-826a-fb19d852176d) *Annals of Science*, 1(2), 115–137. He shows that the figures are too good.\n\n**Going further**\n\n- Pires, A. M., & Branco, J. A. (2010). [A statistical model to explain the Mendel–Fisher controversy](https://arxiv.org/pdf/1104.2975). *Statistical Science*, 25(4), 545–565.\n- Franklin, A., et al. (2008). *Ending the Mendel–Fisher Controversy*. University of Pittsburgh Press."
   }
  ],
  "questions": [
   {
    "question": "Did Mendel cheat?",
    "answer": "Most historians think not. Perhaps he stopped counting when it looked good, or he put a doubtful pea in the box that he expected. That still happens today, without bad intentions. That is why researchers now fix beforehand how much they will count."
   },
   {
    "question": "Why did nobody notice in his time?",
    "answer": "He published it in 1866, and for 34 years almost nobody understood it. In 1900 three botanists found the same and came across his article."
   },
   {
    "question": "Does it work like this in people?",
    "answer": "For some traits and diseases, yes. But most, such as height, depend on hundreds of factors and on how you live. Then you get no 3 to 1, but a bell curve."
   }
  ],
  "tour": {
   "title": "Mendel's peas: the 3 : 1 ratio: a short tour",
   "steps": [
    {
     "title": "Mendel's peas: the 3 : 1 ratio",
     "text": "Mendel crossed pea plants and counted the second generation for seven traits: about three dominant to one recessive every time. A chi-square test checks the fit to 3 : 1, and Fisher's famous question was whether the fit is too good.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Mendel (1866) explained the 3 : 1 ratio with paired hereditary factors, one from each parent, the dominant one hiding the recessive. Each of seven traits gave a second-generation ratio near 3 : 1.",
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
      "id": "per_trait"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which trait fits 3 : 1 best, and which worst? Are any above the critical value 3.84?\n2. Add the seven chi-squares: with 7 degrees of freedom, is the total suspiciously small? (The expected value is 7.)\n3. What ratio would you expect in a cross of two traits at once (9 : 3 : 3 : 1)?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "per_trait.data"
 }
}
