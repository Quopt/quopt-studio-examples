{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "darwin-maize",
 "title": "Darwin's maize: crossed against self-fertilised plants",
 "version": 1,
 "field": "statistics",
 "description": "Darwin grew 15 pairs of maize plants in the same pots, one cross-fertilised and one self-fertilised, and measured their heights. Fisher reanalysed the numbers in The Design of Experiments: are crossed plants taller? This example was made with AI. It is for educational purposes only.",
 "data": {
  "heights": {
   "title": "Plant heights (eighths of an inch)",
   "description": "Heights of 15 pairs of maize plants, in eighths of an inch, as tabulated by Fisher (1935) from Darwin (1876).",
   "attribution": "Darwin (1876); Fisher (1935) (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "pot_pair",
     "crossed",
     "self_fertilised"
    ],
    "rows": [
     [
      1,
      188,
      139
     ],
     [
      2,
      96,
      163
     ],
     [
      3,
      168,
      160
     ],
     [
      4,
      176,
      160
     ],
     [
      5,
      153,
      147
     ],
     [
      6,
      172,
      149
     ],
     [
      7,
      177,
      149
     ],
     [
      8,
      163,
      122
     ],
     [
      9,
      146,
      132
     ],
     [
      10,
      173,
      144
     ],
     [
      11,
      186,
      130
     ],
     [
      12,
      168,
      144
     ],
     [
      13,
      177,
      102
     ],
     [
      14,
      184,
      124
     ],
     [
      15,
      96,
      144
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "darwin-maize",
  "title": "Darwin's maize: crossed against self-fertilised plants",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "heights"
    }
   },
   {
    "id": "spread",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The two groups apart",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "crossed",
       "name": "mean_c"
      },
      {
       "fn": "std",
       "column": "crossed",
       "name": "std_c"
      },
      {
       "fn": "mean",
       "column": "self_fertilised",
       "name": "mean_s"
      },
      {
       "fn": "std",
       "column": "self_fertilised",
       "name": "std_s"
      }
     ]
    }
   },
   {
    "id": "loose",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "As if there were no pairs",
    "inputs": {
     "data": "spread.data"
    },
    "params": {
     "name": "t",
     "expr": "(mean_c - mean_s) / sqrt(std_c ** 2 / 15 + std_s ** 2 / 15)"
    }
   },
   {
    "id": "diff",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Difference per pair",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "difference",
     "expr": "crossed - self_fertilised"
    }
   },
   {
    "id": "by_height",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "From small to large",
    "inputs": {
     "data": "diff.data"
    },
    "params": {
     "by": [
      {
       "column": "difference"
      }
     ]
    }
   },
   {
    "id": "named",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Names for the pairs",
    "inputs": {
     "data": "by_height.data"
    },
    "params": {
     "name": "pair",
     "expr": "concat('pair ', pot_pair)"
    }
   },
   {
    "id": "signs_v_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Who won the pair",
    "inputs": {
     "data": "diff.data"
    },
    "params": {
     "name": "plus",
     "expr": "1 if difference > 0 else 0"
    }
   },
   {
    "id": "signs_v_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Who won the pair",
    "inputs": {
     "data": "signs_v_1.data"
    },
    "params": {
     "name": "minus",
     "expr": "1 if difference < 0 else 0"
    }
   },
   {
    "id": "signs_v",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Who won the pair",
    "inputs": {
     "data": "signs_v_2.data"
    },
    "params": {
     "name": "inches",
     "expr": "difference / 8"
    }
   },
   {
    "id": "signs",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Pairs won",
    "inputs": {
     "data": "signs_v.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "plus",
       "name": "plus"
      },
      {
       "fn": "sum",
       "column": "minus",
       "name": "minus"
      },
      {
       "fn": "sum",
       "column": "inches",
       "name": "inches"
      }
     ]
    }
   },
   {
    "id": "paired",
    "module": "stats.t_test",
    "version": "1.0.0",
    "title": "Paired t-test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "type": "paired",
     "value": "crossed",
     "second": "self_fertilised"
    }
   },
   {
    "id": "sign",
    "module": "stats.nonparametric",
    "version": "1.0.0",
    "title": "Sign test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "type": "sign",
     "value": "crossed",
     "second": "self_fertilised"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Crossed minus self-fertilised, per pair",
    "inputs": {
     "data": "diff.data"
    },
    "params": {
     "x": "pot_pair",
     "primary": [
      "difference"
     ],
     "type": "bar"
    }
   },
   {
    "id": "c_heights",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The heights",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "x": "pot_pair",
     "primary": [
      "crossed",
      "self_fertilised"
     ],
     "type": "lines",
     "names": [
      {
       "column": "crossed",
       "name": "Crossed"
      },
      {
       "column": "self_fertilised",
       "name": "Self-fertilised"
      }
     ],
     "colours": [
      {
       "name": "crossed",
       "colour": "blue"
      },
      {
       "name": "self_fertilised",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Height of the plants, in eighths of an inch, by pair"
    }
   },
   {
    "id": "c_diff",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Crossed minus self-fertilised",
    "inputs": {
     "data": "diff.data"
    },
    "params": {
     "x": "pot_pair",
     "primary": [
      "difference"
     ],
     "type": "column",
     "names": [
      {
       "column": "difference",
       "name": "Crossed minus self-fertilised"
      }
     ],
     "colours": [
      {
       "name": "difference",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "How much taller the crossed plant is, in eighths of an inch"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Darwin (1876) asked Galton for statistical advice, and Fisher (1935) used the data to show the paired t-test and the randomisation (permutation) test: under the null hypothesis the sign of each pair's difference is a coin toss.\n\nThe mean difference is 20.9 eighths of an inch (about 2.6 inches); the paired t-test gives t = 2.15 with 14 degrees of freedom, p ≈ 0.05. Two pairs have the self-fertilised plant much taller, which makes the result borderline. A sign test, robust to these outliers, can be compared.\n\nReferences: Darwin, C. (1876). The Effects of Cross and Self Fertilisation in the Vegetable Kingdom. John Murray, London; Fisher, R. A. (1935). The Design of Experiments, ch. 3. Oliver & Boyd\n\nData: Darwin (1876) as tabulated by Fisher (1935); public domain.",
  "theory": "Darwin (1876) asked Galton for statistical advice, and Fisher (1935) used the data to show the paired t-test and the randomisation (permutation) test: under the null hypothesis the sign of each pair's difference is a coin toss.\n\nThe mean difference is 20.9 eighths of an inch (about 2.6 inches); the paired t-test gives t = 2.15 with 14 degrees of freedom, p ≈ 0.05. Two pairs have the self-fertilised plant much taller, which makes the result borderline. A sign test, robust to these outliers, can be compared.",
  "references": [
   "Darwin, C. (1876). The Effects of Cross and Self Fertilisation in the Vegetable Kingdom. John Murray, London",
   "Fisher, R. A. (1935). The Design of Experiments, ch. 3. Oliver & Boyd"
  ],
  "exercises": [
   "How many of the 15 differences are positive? What does the sign test conclude?",
   "Remove the two pairs with large negative differences. How does the t-test change?",
   "Why did Darwin plant the pairs in the same pots?"
  ],
  "data": "Darwin (1876) as tabulated by Fisher (1935); public domain."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "pair_2",
    "label": "Crossed plant in pair 2",
    "cell": {
     "data": "heights",
     "row": {
      "pot_pair": 2
     },
     "column": "crossed"
    },
    "min": 90,
    "max": 190,
    "step": 1,
    "unit": "",
    "note": "Start value 96, in eighths of an inch."
   },
   {
    "id": "pair_15",
    "label": "Crossed plant in pair 15",
    "cell": {
     "data": "heights",
     "row": {
      "pot_pair": 15
     },
     "column": "crossed"
    },
    "min": 90,
    "max": 190,
    "step": 1,
    "unit": "",
    "note": "Start value 96, in eighths of an inch."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Are crossed plants taller?\n\n*This example was made with AI. It is for educational purposes only.*\n\nCharles Darwin suspected that plants grow weaker when they fertilise themselves. He grew maize in pairs: one plant from a cross with another plant, and next to it one that had fertilised itself. Out of 15 pairs the crossed plant won {{signs.plus | decimals 0 | thousands}} times. On average it was {{paired.result.mean_difference | decimals 0 | thousands}} eighths of an inch taller. Proof, or a lucky year?\n\n**What you learn here:** why you compare in pairs, what a t-test does, and what two odd plants can do to it."
   },
   {
    "type": "chart",
    "step": "c_diff"
   },
   {
    "type": "text",
    "text": "Thirteen columns point up. Two point down, and deep: in pairs 2 and 15 the crossed plant stayed very small. Eaten by a snail? Bad seed? Darwin did not know either."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe two plants of a pair stood in the same pot, with the same soil, light and water. So you look only at the **difference within each pair**. What the pots do to both plants drops out.\n\nThen the **t-test** asks: is the average difference large, compared with how much the differences jump about?\n\n**t = average difference ÷ (spread of the differences ÷ √15)**\n\nHere t = {{paired.result.t | decimals 2 | thousands}}. The **p-value** says how often you would find a difference this large or larger if crossing did nothing: {{paired.result.p | percent | decimals 1 | thousands}} of the time. By habit researchers draw the line at 5%. This is a hair's breadth under it."
   },
   {
    "type": "text",
    "text": "## Repair the two odd pairs\n\nPredict first, then move the sliders.\n\n1. Suppose nothing had happened to pair 2: give the crossed plant 180. What does the p-value do?\n2. Do the same with pair 15. How sure are you now?\n3. Back to the start. How much smaller must pair 2 become to push p above 5%?\n4. Is it honest to leave out two plants because they do not fit? When is it, and when is it not?"
   },
   {
    "type": "sliders",
    "text": "**Average difference, eighths of an inch:** {{paired.result.mean_difference | decimals 1 | thousands}}, with your choices **{{paired.result.mean_difference | choices | decimals 1 | thousands}}**\n\n**t:** {{paired.result.t | decimals 2 | thousands}}, with your choices **{{paired.result.t | choices | decimals 2 | thousands}}**\n\n**p-value of the t-test:** {{paired.result.p | percent | decimals 2 | thousands}}, with your choices **{{paired.result.p | choices | percent | decimals 2 | thousands}}**\n\n**95% interval:** {{paired.result.ci_low | decimals 0 | thousands}} to {{paired.result.ci_high | decimals 0 | thousands}}, with your choices **{{paired.result.ci_low | choices | decimals 0 | thousands}} to {{paired.result.ci_high | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_diff"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nTwo plants out of thirty decide whether this is 'significant'. If they had grown normally, nobody would have doubted. Look at the **sign test** too: it only counts who won, 13 against 2, and does not care how much. It gives p = {{sign.result.p | percent | decimals 1 | thousands}}, much clearer. That is because one very odd pair cannot spoil a count."
   },
   {
    "type": "chart",
    "step": "c_heights"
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
    "text": "## Work it out yourself\n\n1. **By hand:** differences of 4, 6 and 8. The average is 6 and the spread (standard deviation) 2. What is t? *(6 ÷ (2 ÷ √3) = 5.2.)*\n2. **By hand:** toss a coin 15 times. Is 13 heads or more likely? *(No: 121 of the 32,768 rows, 0.4%.)*\n3. **Design it:** you want to know if music helps plants to grow. What do you put in pairs, and who decides which plant gets the music?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe t-test expects differences that follow a bell curve. With these two odd pairs that is doubtful, and with 15 pairs you cannot check it well."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Darwin, C. (1876). [The Effects of Cross and Self Fertilisation in the Vegetable Kingdom](https://gutenberg.org/files/4346/4346-h/4346-h.htm). John Murray. Chapter 1 has these plants and the advice of his cousin Galton.\n\n**The theory**\n\n- Diez, D., Çetinkaya-Rundel, M., & Barr, C. [OpenIntro Statistics](https://www.openintro.org/book/os/). A free textbook. The chapter on means treats pairs.\n\n**Going further**\n\n- Fisher, R. A. (1935). *The Design of Experiments*, chapter 3. Oliver & Boyd. Here Fisher swaps the plants of each pair in all possible ways."
   }
  ],
  "questions": [
   {
    "question": "What if you forget the pairs?",
    "answer": "Then t becomes {{loose.t | decimals 2 | thousands}} instead of {{paired.result.t | decimals 2 | thousands}}. That is even a little higher, and it is a surprise: the two plants of one pair were not more alike than any other two. So the pairs did not help Darwin much here. With other experiments the pairs help enormously, as with the sleeping drugs of Student."
   },
   {
    "question": "So was Darwin right?",
    "answer": "Yes. He did this with dozens of species and found it nearly everywhere. Later it was explained: self-fertilisation makes harmful hidden traits come to the surface. One experiment is weak, many in the same direction are strong."
   },
   {
    "question": "Does p = 5% mean a 95% chance that he is right?",
    "answer": "No. It says how rare this result would be **if** crossing did nothing. It is not the chance that crossing does something."
   }
  ],
  "tour": {
   "title": "Darwin's maize: crossed against self-fertilised plants: a short tour",
   "steps": [
    {
     "title": "Darwin's maize: crossed against self-fertilised plants",
     "text": "Darwin grew 15 pairs of maize plants in the same pots, one cross-fertilised and one self-fertilised, and measured their heights. Fisher reanalysed the numbers in The Design of Experiments: are crossed plants taller?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Darwin (1876) asked Galton for statistical advice, and Fisher (1935) used the data to show the paired t-test and the randomisation (permutation) test: under the null hypothesis the sign of each pair's difference is a coin toss.",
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
      "id": "paired"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How many of the 15 differences are positive? What does the sign test conclude?\n2. Remove the two pairs with large negative differences. How does the t-test change?\n3. Why did Darwin plant the pairs in the same pots?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "sign.ranks"
 }
}
