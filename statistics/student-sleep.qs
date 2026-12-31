{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "student-sleep",
 "title": "Student's sleep data: the first t-test",
 "version": 1,
 "field": "statistics",
 "description": "Ten patients took two sleeping drugs on different nights; the extra hours of sleep were recorded. Gosset, writing as 'Student', used these numbers in 1908 to introduce the t-distribution for small samples. This example was made with AI. It is for educational purposes only.",
 "data": {
  "sleep": {
   "title": "Extra hours of sleep",
   "description": "Extra hours of sleep per patient compared with no drug, for two drugs (Cushny & Peebles 1905, as used by Student 1908).",
   "attribution": "Cushny & Peebles (1905); Student (1908) (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "patient",
     "drug_1",
     "drug_2"
    ],
    "rows": [
     [
      1,
      0.7,
      1.9
     ],
     [
      2,
      -1.6,
      0.8
     ],
     [
      3,
      -0.2,
      1.1
     ],
     [
      4,
      -1.2,
      0.1
     ],
     [
      5,
      -0.1,
      -0.1
     ],
     [
      6,
      3.4,
      4.4
     ],
     [
      7,
      3.7,
      5.5
     ],
     [
      8,
      0.8,
      1.6
     ],
     [
      9,
      0.0,
      4.6
     ],
     [
      10,
      2.0,
      3.4
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Extra hours of sleep with drug 2, for everybody.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "shift",
      0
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
  "id": "student-sleep",
  "title": "Student's sleep data: the first t-test",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sleep"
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
    "id": "src_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Drug 2 as you choose: the choices next to it",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "src_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Drug 2 as you choose",
    "inputs": {
     "data": "src_ready_c.data"
    },
    "params": {
     "name": "drug_2",
     "expr": "drug_2 + shift"
    }
   },
   {
    "id": "src_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Drug 2 as you choose",
    "inputs": {
     "data": "src_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "patient"
      },
      {
       "column": "drug_1"
      },
      {
       "column": "drug_2"
      }
     ]
    }
   },
   {
    "id": "gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The difference per patient",
    "inputs": {
     "data": "src_ready.data"
    },
    "params": {
     "name": "gap",
     "expr": "drug_2 - drug_1"
    }
   },
   {
    "id": "spread",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The two drugs apart",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "drug_1",
       "name": "mean_1"
      },
      {
       "fn": "std",
       "column": "drug_1",
       "name": "std_1"
      },
      {
       "fn": "mean",
       "column": "drug_2",
       "name": "mean_2"
      },
      {
       "fn": "std",
       "column": "drug_2",
       "name": "std_2"
      },
      {
       "fn": "mean",
       "column": "gap",
       "name": "mean_gap"
      },
      {
       "fn": "std",
       "column": "gap",
       "name": "std_gap"
      }
     ]
    }
   },
   {
    "id": "loose_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "As if they were twenty people",
    "inputs": {
     "data": "spread.data"
    },
    "params": {
     "name": "se",
     "expr": "sqrt((std_1 ** 2 + std_2 ** 2) / 10)"
    }
   },
   {
    "id": "loose_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "As if they were twenty people",
    "inputs": {
     "data": "loose_1.data"
    },
    "params": {
     "name": "t",
     "expr": "(mean_2 - mean_1) / se"
    }
   },
   {
    "id": "loose_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "As if they were twenty people",
    "inputs": {
     "data": "loose_2.data"
    },
    "params": {
     "name": "low",
     "expr": "mean_gap - 2.101 * se"
    }
   },
   {
    "id": "loose",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "As if they were twenty people",
    "inputs": {
     "data": "loose_3.data"
    },
    "params": {
     "name": "high",
     "expr": "mean_gap + 2.101 * se"
    }
   },
   {
    "id": "paired",
    "module": "stats.t_test",
    "version": "1.0.0",
    "title": "Paired t-test",
    "inputs": {
     "data": "src_ready.data"
    },
    "params": {
     "type": "paired",
     "value": "drug_2",
     "second": "drug_1"
    }
   },
   {
    "id": "wilcoxon",
    "module": "stats.nonparametric",
    "version": "1.0.0",
    "title": "Wilcoxon signed-rank test",
    "inputs": {
     "data": "src_ready.data"
    },
    "params": {
     "type": "wilcoxon",
     "value": "drug_2",
     "second": "drug_1"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Extra sleep per patient",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "x": "patient",
     "primary": [
      "drug_1",
      "drug_2"
     ],
     "type": "bar"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Extra sleep",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "x": "patient",
     "primary": [
      "drug_1",
      "drug_2"
     ],
     "type": "column",
     "names": [
      {
       "column": "drug_1",
       "name": "Drug 1"
      },
      {
       "column": "drug_2",
       "name": "Drug 2"
      }
     ],
     "colours": [
      {
       "name": "drug_1",
       "colour": "blue"
      },
      {
       "name": "drug_2",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Extra hours of sleep compared with no drug, per patient"
    }
   },
   {
    "id": "c_gap",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Longer sleep with drug 2 than with drug 1",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "x": "patient",
     "primary": [
      "gap"
     ],
     "type": "column",
     "names": [
      {
       "column": "gap",
       "name": "Longer sleep with drug 2 than with drug 1"
      }
     ],
     "colours": [
      {
       "name": "gap",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Hours longer with drug 2 than with drug 1, per patient"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With few observations the sample standard deviation is itself uncertain, so the normal distribution understates the spread of the mean. Student (1908) derived the distribution of t = (mean − μ)/(s/√n), with n − 1 degrees of freedom.\n\nBecause the same ten patients took both drugs, the right test is the paired t-test on the differences: the mean extra sleep with drug 2 is 1.58 hours more than with drug 1, t = 4.06 with 9 degrees of freedom, p = 0.003. An independent-samples test on the same numbers ignores the pairing and is far weaker (p ≈ 0.08): a lesson in design.\n\nReferences: Student (1908). The probable error of a mean. Biometrika, 6(1), 1–25; Cushny, A. R., & Peebles, A. R. (1905). The action of optical isomers II: Hyoscines. Journal of Physiology, 32(5–6), 501–510; Senn, S., & Richardson, W. (1994). The first t-test. Statistics in Medicine, 13(8), 785–803\n\nData: Cushny & Peebles (1905), as published by Student (1908); public domain.",
  "theory": "With few observations the sample standard deviation is itself uncertain, so the normal distribution understates the spread of the mean. Student (1908) derived the distribution of t = (mean − μ)/(s/√n), with n − 1 degrees of freedom.\n\nBecause the same ten patients took both drugs, the right test is the paired t-test on the differences: the mean extra sleep with drug 2 is 1.58 hours more than with drug 1, t = 4.06 with 9 degrees of freedom, p = 0.003. An independent-samples test on the same numbers ignores the pairing and is far weaker (p ≈ 0.08): a lesson in design.",
  "references": [
   "Student (1908). The probable error of a mean. Biometrika, 6(1), 1–25",
   "Cushny, A. R., & Peebles, A. R. (1905). The action of optical isomers II: Hyoscines. Journal of Physiology, 32(5–6), 501–510",
   "Senn, S., & Richardson, W. (1994). The first t-test. Statistics in Medicine, 13(8), 785–803"
  ],
  "exercises": [
   "What is the mean difference between the drugs, and its 95 % confidence interval?",
   "Does the Wilcoxon test agree with the t-test?",
   "Why would an independent-samples t-test be wrong here?"
  ],
  "data": "Cushny & Peebles (1905), as published by Student (1908); public domain."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "shift",
    "label": "Extra hours with drug 2, for everybody",
    "cell": {
     "data": "choices",
     "row": {
      "name": "shift"
     },
     "column": "value"
    },
    "min": -4,
    "max": 2,
    "step": 0.05,
    "unit": "hours",
    "note": "Start value 0: the figures as they were measured."
   },
   {
    "id": "patient_9",
    "label": "Patient 9 with drug 2",
    "cell": {
     "data": "sleep",
     "row": {
      "patient": 9
     },
     "column": "drug_2"
    },
    "min": -2,
    "max": 10,
    "step": 0.1,
    "unit": "hours",
    "note": "Start value 4.6."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Ten patients and a brewer\n\n*This example was made with AI. It is for educational purposes only.*\n\nTen patients took two sleeping drugs on different nights. With drug 2 they slept on average {{paired.result.mean_difference | decimals 1 | thousands}} hours longer than with drug 1. But ten people, is that not far too few? In 1908 a chemist at the Guinness brewery, William Gosset, worked out how to handle such small samples. He was not allowed to use his own name, so he signed as 'Student'.\n\n**What you learn here:** what a t-test and a confidence interval are, and why the same people in both groups help so much."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "The patients differ enormously. Patient 7 sleeps hours longer with both drugs, patient 4 hardly benefits. That hides the difference between the drugs."
   },
   {
    "type": "chart",
    "step": "c_gap"
   },
   {
    "type": "text",
    "text": "Now look per patient at the difference. Nobody sleeps shorter with drug 2, one patient sleeps the same, and nine sleep longer."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe test looks only at those ten differences:\n\n**t = average difference ÷ (spread of the differences ÷ √10)**\n\nBelow the line is how far an average of ten people is usually off. So t says how many times larger the difference is than that uncertainty. Here {{paired.result.t | decimals 1 | thousands}} times.\n\nWith few people you do not know the spread well either. Gosset's discovery was that you then have to be more careful than the bell curve says. For ten patients the limit is 2.26 instead of 1.96. From t follows the **p-value**: how often you would find this if the drugs were equally good. Here {{paired.result.p | percent | decimals 1 | thousands}}."
   },
   {
    "type": "text",
    "text": "## Make the drug better or worse\n\nPredict first, then move the sliders.\n\n1. Take off so much sleep that p rises to just 5%. How much is that? Compare it with the lower end of the interval at the start.\n2. Set the shift back to 0. Move patient 9, first to 1 and then to 10 hours. The average goes up with 10. What happens to t?\n3. The Wilcoxon test looks only at the order. Does it care whether patient 9 sleeps 5 or 10 hours longer?"
   },
   {
    "type": "sliders",
    "text": "**Average difference:** {{paired.result.mean_difference | decimals 2 | thousands}} hours, with your choices **{{paired.result.mean_difference | choices | decimals 2 | thousands}} hours**\n\n**95% interval:** {{paired.result.ci_low | decimals 2 | thousands}} to {{paired.result.ci_high | decimals 2 | thousands}}, with your choices **{{paired.result.ci_low | choices | decimals 2 | thousands}} to {{paired.result.ci_high | choices | decimals 2 | thousands}}**\n\n**t:** {{paired.result.t | decimals 2 | thousands}}, with your choices **{{paired.result.t | choices | decimals 2 | thousands}}**\n\n**p, t-test:** {{paired.result.p | percent | decimals 1 | thousands}}, with your choices **{{paired.result.p | choices | percent | decimals 1 | thousands}}**\n\n**p, Wilcoxon:** {{wilcoxon.result.p | percent | decimals 1 | thousands}}, with your choices **{{wilcoxon.result.p | choices | percent | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_gap"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nYou have just built the **95% interval** by hand: it contains every difference that these measurements do not contradict. As soon as 0 is inside, 'no difference' is possible, and p is above 5%. And one patient who sleeps extremely long raises the average but the spread even more. So better news can give a weaker proof."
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
    "text": "## Work it out yourself\n\n1. **By hand:** four differences: 1, 2, 2 and 3 hours. Average 2, standard deviation 0.82. What is t? *(2 ÷ (0.82 ÷ 2) = 4.9.)*\n2. **By hand:** how many patients do you need to make the uncertainty half as large? *(Four times as many: 40.)*\n3. **Do it:** measure your reaction time ten times with your left and ten times with your right hand. What do you put in pairs?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nTen patients in one hospital, more than a century ago. The test says something about chance, not about side effects or about you."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Student (1908). [The probable error of a mean](https://york.ac.uk/depts/maths/histstat/student.pdf). *Biometrika*, 6(1), 1–25.\n- Cushny, A. R., & Peebles, A. R. (1905). The action of optical isomers II: Hyoscines. *Journal of Physiology*, 32(5–6), 501–510.\n\n**The theory**\n\n- The Physiological Society, [The strange origins of the Student's t-test](https://www.physoc.org/magazine-articles/the-strange-origins-of-the-students-t-test/).\n- Diez, D., Çetinkaya-Rundel, M., & Barr, C. [OpenIntro Statistics](https://www.openintro.org/book/os/). A free textbook.\n\n**Going further**\n\n- Senn, S., & Richardson, W. (1994). [The first t-test](https://jhanley.biostat.mcgill.ca/bios601/Mean-Quantile/First.t.test.pdf). *Statistics in Medicine*, 13(8), 785–803. What really happened, and what Student got wrong."
   }
  ],
  "questions": [
   {
    "question": "Why the same people twice?",
    "answer": "Because people differ more than drugs do. If these had been twenty different patients, t would have been only {{loose.t | decimals 2 | thousands}} and the interval would run from {{loose.low | decimals 2 | thousands}} to {{loose.high | decimals 2 | thousands}} hours. Then you could not have shown anything."
   },
   {
    "question": "Why did Guinness need this?",
    "answer": "Gosset tested barley and hops. Every test cost a field and a year, so he had only a few. The theory of his time was made for hundreds of measurements."
   },
   {
    "question": "Is it a perfect experiment?",
    "answer": "No. We do not know whether half of the patients started with drug 2. Perhaps a second night in a strange bed is better anyway. Today you let the lot decide the order."
   }
  ],
  "tour": {
   "title": "Student's sleep data: the first t-test: a short tour",
   "steps": [
    {
     "title": "Student's sleep data: the first t-test",
     "text": "Ten patients took two sleeping drugs on different nights; the extra hours of sleep were recorded. Gosset, writing as 'Student', used these numbers in 1908 to introduce the t-distribution for small samples.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With few observations the sample standard deviation is itself uncertain, so the normal distribution understates the spread of the mean. Student (1908) derived the distribution of t = (mean − μ)/(s/√n), with n − 1 degrees of freedom.",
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
     "text": "Try these:\n\n1. What is the mean difference between the drugs, and its 95 % confidence interval?\n2. Does the Wilcoxon test agree with the t-test?\n3. Why would an independent-samples t-test be wrong here?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "wilcoxon.ranks"
 }
}
