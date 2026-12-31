{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "screening-test",
 "title": "Screening test: why a positive result is often wrong",
 "version": 1,
 "field": "medicine",
 "description": "A good test (95 % sensitive, 95 % specific) screens 100,000 people for a disease that 1 in 100 has. The model counts true and false positives and shows why most positives are false. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "ppv"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. Philosophical Transactions of the Royal Society, 53, 370–418",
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
      "screened",
      "stock",
      "0",
      "screening",
      "",
      "",
      "Screening",
      "people",
      "People screened"
     ],
     [
      "screening",
      "flow",
      "people",
      "",
      "",
      "",
      "Screening",
      "people/round",
      "People screened in one round"
     ],
     [
      "sick",
      "aux",
      "screened * prevalence",
      "",
      "",
      "",
      "Counts",
      "people",
      "Screened people who have the disease"
     ],
     [
      "true_positives",
      "aux",
      "sick * sensitivity",
      "",
      "",
      "",
      "Counts",
      "people",
      "Sick and positive"
     ],
     [
      "false_positives",
      "aux",
      "(screened - sick) * (1 - specificity)",
      "",
      "",
      "",
      "Counts",
      "people",
      "Healthy but positive"
     ],
     [
      "false_negatives",
      "aux",
      "sick * (1 - sensitivity)",
      "",
      "",
      "",
      "Counts",
      "people",
      "Sick but negative"
     ],
     [
      "ppv",
      "aux",
      "true_positives / MAX(true_positives + false_positives, 1)",
      "",
      "",
      "",
      "Predictive values",
      "",
      "Chance of being ill after a positive test"
     ],
     [
      "npv",
      "aux",
      "(screened - sick) * specificity / MAX((screened - sick) * specificity + false_negatives, 1)",
      "",
      "",
      "",
      "Predictive values",
      "",
      "Chance of being healthy after a negative test"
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
      "people",
      100000,
      "People screened"
     ],
     [
      "prevalence",
      0.01,
      "Share who have the disease"
     ],
     [
      "sensitivity",
      0.95,
      "Chance a sick person tests positive"
     ],
     [
      "specificity",
      0.95,
      "Chance a healthy person tests negative"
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
  "how_common": {
   "title": "How common the disease is",
   "description": "The values of in_1000 along the curve. One row per value.",
   "embedded": {
    "columns": [
     "in_1000"
    ],
    "rows": [
     [
      1
     ],
     [
      2
     ],
     [
      3
     ],
     [
      5
     ],
     [
      7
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
      30
     ],
     [
      40
     ],
     [
      50
     ],
     [
      75
     ],
     [
      100
     ],
     [
      125
     ],
     [
      150
     ],
     [
      175
     ],
     [
      200
     ],
     [
      250
     ],
     [
      300
     ],
     [
      350
     ],
     [
      400
     ],
     [
      450
     ],
     [
      500
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "groups": {
   "title": "Groups",
   "description": "The groups of the bar chart. One row per group.",
   "embedded": {
    "columns": [
     "who"
    ],
    "rows": [
     [
      "Ill, positive"
     ],
     [
      "Healthy, positive"
     ],
     [
      "Ill, negative"
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "common": {
   "of": "constants",
   "title": "Prevalence 20 % (a clinic)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "prevalence"
     },
     "column": "value",
     "value": 0.2,
     "was": 0.01
    }
   ]
  },
  "better_test": {
   "of": "constants",
   "title": "Specificity 99.5 %",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "specificity"
     },
     "column": "value",
     "value": 0.995,
     "was": 0.95
    }
   ]
  }
 },
 "scenarios": {
  "common": {
   "title": "Prevalence 20 % (a clinic)",
   "variants": [
    "common"
   ]
  },
  "better_test": {
   "title": "Specificity 99.5 %",
   "variants": [
    "better_test"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "screening-test",
  "title": "Screening test: why a positive result is often wrong",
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
    "id": "twice_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Positive twice",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "once",
     "expr": "sensitivity * prevalence / (sensitivity * prevalence + (1 - specificity) * (1 - prevalence))"
    }
   },
   {
    "id": "twice",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Positive twice",
    "inputs": {
     "data": "twice_1.data"
    },
    "params": {
     "name": "two",
     "expr": "sensitivity * once / (sensitivity * once + (1 - specificity) * (1 - once))"
    }
   },
   {
    "id": "how_common",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "How common the disease is",
    "params": {
     "data": "how_common"
    }
   },
   {
    "id": "how_common_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "How common the disease is, with the constants",
    "inputs": {
     "left": "how_common.data",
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
    "title": "Chance to be ill, by how common the disease is",
    "inputs": {
     "data": "how_common_k.data"
    },
    "params": {
     "name": "chance",
     "expr": "100 * sensitivity * in_1000 / (sensitivity * in_1000 + (1 - specificity) * (1000 - in_1000))"
    }
   },
   {
    "id": "c_curve",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance to be ill after a positive test, %",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "in_1000",
     "primary": [
      "chance"
     ],
     "type": "line",
     "names": [
      {
       "column": "chance",
       "name": "Chance to be ill after a positive test, %"
      }
     ],
     "colours": [
      {
       "name": "chance",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Chance to be ill after a positive test, in % (upwards), when so many in 1,000 have the disease (to the right)"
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
    "id": "groups",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Groups",
    "params": {
     "data": "groups"
    }
   },
   {
    "id": "groups_all",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every group with the counts",
    "inputs": {
     "left": "groups.data",
     "right": "at_end.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "bars",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "People per group",
    "inputs": {
     "data": "groups_all.data"
    },
    "params": {
     "name": "people",
     "expr": "true_positives if who == 'Ill, positive' else (false_positives if who == 'Healthy, positive' else false_negatives)"
    }
   },
   {
    "id": "c_bars",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People per group",
    "inputs": {
     "data": "bars.data"
    },
    "params": {
     "x": "who",
     "primary": [
      "people"
     ],
     "type": "bar",
     "names": [
      {
       "column": "people",
       "name": "People"
      }
     ],
     "colours": [
      {
       "name": "people",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Who gets which result, people out of everyone screened"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Positives after one screening round",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "ppv",
      "true_positives",
      "false_positives",
      "npv"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Sensitivity is the chance a sick person tests positive, specificity the chance a healthy person tests negative. What a patient wants to know is the positive predictive value: the chance of being ill after a positive test. Bayes' theorem gives PPV = sens·prev / (sens·prev + (1 − spec)·(1 − prev)).\n\nWith a rare disease the many healthy people produce more false positives than the few sick people produce true ones: at 1 % prevalence the PPV is only 16 %. Gigerenzer showed that natural frequencies (counts out of 100,000) make this far easier to understand than percentages; the model computes both.\n\nReferences: Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. Philosophical Transactions of the Royal Society, 53, 370–418; Gigerenzer, G., & Hoffrage, U. (1995). How to improve Bayesian reasoning without instruction: frequency formats. Psychological Review, 102(4), 684–704; Altman, D. G., & Bland, J. M. (1994). Diagnostic tests 2: predictive values. BMJ, 309, 102\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Sensitivity is the chance a sick person tests positive, specificity the chance a healthy person tests negative. What a patient wants to know is the positive predictive value: the chance of being ill after a positive test. Bayes' theorem gives PPV = sens·prev / (sens·prev + (1 − spec)·(1 − prev)).\n\nWith a rare disease the many healthy people produce more false positives than the few sick people produce true ones: at 1 % prevalence the PPV is only 16 %. Gigerenzer showed that natural frequencies (counts out of 100,000) make this far easier to understand than percentages; the model computes both.",
  "references": [
   "Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. Philosophical Transactions of the Royal Society, 53, 370–418",
   "Gigerenzer, G., & Hoffrage, U. (1995). How to improve Bayesian reasoning without instruction: frequency formats. Psychological Review, 102(4), 684–704",
   "Altman, D. G., & Bland, J. M. (1994). Diagnostic tests 2: predictive values. BMJ, 309, 102"
  ],
  "exercises": [
   "Out of 100,000 people, how many test positive, and how many of them are ill?",
   "In a clinic where 20 % have the disease, what is the PPV of the same test?",
   "Which helps the PPV more here: a more sensitive or a more specific test?"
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
    "id": "prevalence",
    "label": "Share who have the disease",
    "cell": {
     "data": "constants",
     "row": {
      "name": "prevalence"
     },
     "column": "value"
    },
    "min": 0.001,
    "max": 0.5,
    "step": 0.001,
    "unit": "",
    "note": "0.01 is 1 in 100. In a waiting room full of people with complaints it is much higher."
   },
   {
    "id": "sensitivity",
    "label": "The ill who test positive",
    "cell": {
     "data": "constants",
     "row": {
      "name": "sensitivity"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 0.995,
    "step": 0.005,
    "unit": "",
    "note": "Called the **sensitivity**. Start value 0.95."
   },
   {
    "id": "specificity",
    "label": "The healthy who test negative",
    "cell": {
     "data": "constants",
     "row": {
      "name": "specificity"
     },
     "column": "value"
    },
    "min": 0.8,
    "max": 0.999,
    "step": 0.001,
    "unit": "",
    "note": "Called the **specificity**. Start value 0.95."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Your test is positive. Are you ill?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA good test: it finds {{k_row.sensitivity | percent | decimals 0 | thousands}} of the sick, and {{k_row.specificity | percent | decimals 0 | thousands}} of the healthy get a clean result. You take part in a screening and your result is positive. How likely is it that you have the disease? Most people say 95%. Many doctors do too. In this model it is {{sim.data.ppv | time = last | percent | decimals 0 | thousands}}.\n\n**What you learn here:** why a good test can still be wrong most of the time, and why counting people works better than percentages."
   },
   {
    "type": "chart",
    "step": "c_bars"
   },
   {
    "type": "text",
    "text": "Compare the first two bars. The healthy people with a positive result outnumber the ill ones by five to one."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nDo not think in percentages. Count people. Of {{k_row.people | decimals 0 | thousands}} people {{sim.data.sick | time = last | decimals 0 | thousands}} are ill.\n\n- Of the **ill**, 95% test positive: {{sim.data.true_positives | time = last | decimals 0 | thousands}} people.\n- Of the **healthy**, 5% also test positive. That is a small share, but of a very large group: {{sim.data.false_positives | time = last | decimals 0 | thousands}} people.\n\nSo the chance that a positive result is right is the first number divided by both together: {{sim.data.true_positives | time = last | decimals 0 | thousands}} ÷ ({{sim.data.true_positives | time = last | decimals 0 | thousands}} + {{sim.data.false_positives | time = last | decimals 0 | thousands}}) = {{sim.data.ppv | time = last | percent | decimals 0 | thousands}}.\n\nThis is **Bayes' theorem**, named after an English minister of the eighteenth century. The chance after the test depends on the chance before the test."
   },
   {
    "type": "text",
    "text": "## Make a better test\n\nPredict first, then move the sliders.\n\n1. Improve the sensitivity to 0.99. How much does it help? Now put it back and set the specificity to 0.99.\n2. Test only people with complaints: a share of 0.3. What is a positive result worth now?\n3. How common must the disease be for a positive result to be right more often than wrong?"
   },
   {
    "type": "sliders",
    "text": "**Chance to be ill after a positive result:** {{sim.data.ppv | time = last | percent | decimals 0 | thousands}}, with your choices **{{sim.data.ppv | time = last | choices | percent | decimals 0 | thousands}}**\n\n**After two positive results:** {{twice.two | percent | decimals 0 | thousands}}, with your choices **{{twice.two | choices | percent | decimals 0 | thousands}}**\n\n**Chance to be healthy after a negative result:** {{sim.data.npv | time = last | percent | decimals 2 | thousands}}, with your choices **{{sim.data.npv | time = last | choices | percent | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_bars"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith a rare disease the healthy decide the outcome, because there are so many of them. So a better specificity helps most. It is also why doctors do a second, different test before they say anything, and why screening is aimed at groups in which the disease is more common."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 10,000 people, 1 in 200 is ill, 90% sensitivity, 95% specificity. How many false alarms? *(9,950 × 0.05 = 498, against 45 true ones.)*\n2. **Do it:** put 5 red beans (healthy) and 1 blue one (ill) in a bag. These are the people with a positive result. Draw one without looking. How often is it blue?\n3. **Think:** a spam filter also has false alarms. Which mistake is worse there, and would you set it the same way as a medical test?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal tests often have a grey area, and where you draw the line decides how many people you miss and how many you frighten. A test usually works better in people who are very ill than at an early stage."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Bayes, T. (1763). An essay towards solving a problem in the doctrine of chances. *Philosophical Transactions of the Royal Society*, 53, 370–418.\n- Gigerenzer, G., & Hoffrage, U. (1995). How to improve Bayesian reasoning without instruction: frequency formats. *Psychological Review*, 102(4), 684–704.\n\n**The theory**\n\n- Altman, D. G., & Bland, J. M. (1994). [Diagnostic tests 2: predictive values](https://pmc.ncbi.nlm.nih.gov/articles/PMC2540558). *BMJ*, 309, 102. One page.\n\n**Going further**\n\n- Hoffrage, U., & Gigerenzer, G. (1998). [Using natural frequencies to improve diagnostic inferences](https://pubmed.ncbi.nlm.nih.gov/9609869/). *Academic Medicine*, 73(5), 538–540. Doctors who learned to count."
   }
  ],
  "questions": [
   {
    "question": "Is a negative result any good?",
    "answer": "Yes, a very good one here. Of the people with a negative result fewer than one in a thousand is ill after all."
   },
   {
    "question": "May I multiply the results of two tests like that?",
    "answer": "Only if they do not make the same mistakes. If something in your blood fools the first test, it will fool the same test a second time. That is why a different test is used."
   },
   {
    "question": "So is screening useless?",
    "answer": "No. It depends on what early treatment gains, and what false alarms cost: fear, needles, sometimes an operation. That is weighed for every screening programme."
   }
  ],
  "tour": {
   "title": "Screening test: why a positive result is often wrong: a short tour",
   "steps": [
    {
     "title": "Screening test: why a positive result is often wrong",
     "text": "A good test (95 % sensitive, 95 % specific) screens 100,000 people for a disease that 1 in 100 has. The model counts true and false positives and shows why most positives are false.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Sensitivity is the chance a sick person tests positive, specificity the chance a healthy person tests negative. What a patient wants to know is the positive predictive value: the chance of being ill after a positive test. Bayes' theorem gives PPV = sens·prev / (sens·prev + (1 − spec)·(1 − prev)).",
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
     "ask": "Why does Chance of being ill after a positive test change like this?",
     "object": {
      "type": "chart",
      "variable": "ppv"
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
     "text": "Try these:\n\n1. Out of 100,000 people, how many test positive, and how many of them are ill?\n2. In a clinic where 20 % have the disease, what is the PPV of the same test?\n3. Which helps the PPV more here: a more sensitive or a more specific test?"
    }
   ]
  }
 }
}
