{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "berkeley-admissions",
 "title": "Berkeley admissions 1973: Simpson's paradox",
 "version": 1,
 "field": "statistics",
 "description": "In 1973 the University of California, Berkeley admitted 45 % of male and 30 % of female applicants to its six largest departments. Was it biased against women? Department by department, women did about as well or better. Women applied more to the departments that admitted few. This example was made with AI. It is for educational purposes only.",
 "data": {
  "applicants": {
   "title": "Applicants to the six largest departments",
   "description": "Applicants to the six largest departments of UC Berkeley, autumn 1973, by department, sex and decision (Bickel et al. 1975, as tabulated by Freedman et al.).",
   "attribution": "Bickel, Hammel & O'Connell (1975), Science 187: 398–404",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "department",
     "sex",
     "decision",
     "applicants"
    ],
    "rows": [
     [
      "A",
      "men",
      "admitted",
      512
     ],
     [
      "A",
      "men",
      "rejected",
      313
     ],
     [
      "A",
      "women",
      "admitted",
      89
     ],
     [
      "A",
      "women",
      "rejected",
      19
     ],
     [
      "B",
      "men",
      "admitted",
      353
     ],
     [
      "B",
      "men",
      "rejected",
      207
     ],
     [
      "B",
      "women",
      "admitted",
      17
     ],
     [
      "B",
      "women",
      "rejected",
      8
     ],
     [
      "C",
      "men",
      "admitted",
      120
     ],
     [
      "C",
      "men",
      "rejected",
      205
     ],
     [
      "C",
      "women",
      "admitted",
      202
     ],
     [
      "C",
      "women",
      "rejected",
      391
     ],
     [
      "D",
      "men",
      "admitted",
      138
     ],
     [
      "D",
      "men",
      "rejected",
      279
     ],
     [
      "D",
      "women",
      "admitted",
      131
     ],
     [
      "D",
      "women",
      "rejected",
      244
     ],
     [
      "E",
      "men",
      "admitted",
      53
     ],
     [
      "E",
      "men",
      "rejected",
      138
     ],
     [
      "E",
      "women",
      "admitted",
      94
     ],
     [
      "E",
      "women",
      "rejected",
      299
     ],
     [
      "F",
      "men",
      "admitted",
      22
     ],
     [
      "F",
      "men",
      "rejected",
      351
     ],
     [
      "F",
      "women",
      "admitted",
      24
     ],
     [
      "F",
      "women",
      "rejected",
      317
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choice",
   "description": "How far women choose their department as men did: 0 as they did in 1973, 100 exactly as men.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (your own choice)",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "same_choice",
      0
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "berkeley-admissions",
  "title": "Berkeley admissions 1973: Simpson's paradox",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "applicants"
    }
   },
   {
    "id": "overall",
    "module": "stats.crosstab",
    "version": "1.0.0",
    "title": "All departments together: admitted by sex",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "rows": "sex",
     "columns": "decision",
     "show": "row_percent",
     "weight": "applicants",
     "test": true
    }
   },
   {
    "id": "logit",
    "module": "stats.logistic_regression",
    "version": "1.0.0",
    "title": "Admission by sex, within departments",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "outcome": "decision",
     "event": "admitted",
     "predictors": [
      "sex",
      "department"
     ],
     "categorical": [
      "sex",
      "department"
     ],
     "weight": "applicants"
    }
   },
   {
    "id": "by_dept",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Applicants per department",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "rows": [
      "department",
      "sex"
     ],
     "key": "decision",
     "values": "applicants",
     "fn": "sum"
    }
   },
   {
    "id": "applied",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Applicants",
    "inputs": {
     "data": "by_dept.data"
    },
    "params": {
     "name": "applicants",
     "expr": "admitted + rejected"
    }
   },
   {
    "id": "applied_side",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Applicants, men and women side by side",
    "inputs": {
     "data": "applied.data"
    },
    "params": {
     "rows": [
      "department"
     ],
     "key": "sex",
     "values": "applicants",
     "fn": "first"
    }
   },
   {
    "id": "both_totals",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All men and all women",
    "inputs": {
     "data": "applied_side.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "men",
       "name": "all_men"
      },
      {
       "fn": "sum",
       "column": "women",
       "name": "all_women"
      }
     ]
    }
   },
   {
    "id": "totals",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Applicants of each sex",
    "inputs": {
     "data": "by_dept.data"
    },
    "params": {
     "group_by": [
      "sex"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "admitted",
       "name": "admitted"
      },
      {
       "fn": "sum",
       "column": "rejected",
       "name": "rejected"
      }
     ]
    }
   },
   {
    "id": "overall_rate",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Admitted, all departments together",
    "inputs": {
     "data": "totals.data"
    },
    "params": {
     "name": "admitted_percent",
     "expr": "100 * admitted / (admitted + rejected)"
    }
   },
   {
    "id": "rate",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Admission rate",
    "inputs": {
     "data": "by_dept.data"
    },
    "params": {
     "name": "admitted_percent",
     "expr": "round(100 * admitted / (admitted + rejected), 1)"
    }
   },
   {
    "id": "women_rate",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Women: admitted per department",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "where": [
      {
       "column": "sex",
       "op": "==",
       "value": "women"
      }
     ]
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to who applied where",
    "inputs": {
     "left": "applied_side.data",
     "right": "women_rate.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "department"
     ]
    }
   },
   {
    "id": "with_totals",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the totals",
    "inputs": {
     "left": "both.data",
     "right": "both_totals.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choice",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choice in one row",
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
    "id": "with_choice",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choice",
    "inputs": {
     "left": "with_totals.data",
     "right": "choice.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "moved",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women per department, with your choice",
    "inputs": {
     "data": "with_choice.data"
    },
    "params": {
     "name": "women_then",
     "expr": "women + same_choice / 100 * (men / all_men * all_women - women)"
    }
   },
   {
    "id": "admitted_then",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women admitted, with your choice",
    "inputs": {
     "data": "moved.data"
    },
    "params": {
     "name": "admitted_then",
     "expr": "women_then * admitted / (admitted + rejected)"
    }
   },
   {
    "id": "then_sum",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All departments together, with your choice",
    "inputs": {
     "data": "admitted_then.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "women_then",
       "name": "women_then"
      },
      {
       "fn": "sum",
       "column": "admitted_then",
       "name": "admitted_then"
      }
     ]
    }
   },
   {
    "id": "women_overall",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Women admitted, %, with your choice",
    "inputs": {
     "data": "then_sum.data"
    },
    "params": {
     "name": "admitted_percent",
     "expr": "100 * admitted_then / women_then"
    }
   },
   {
    "id": "side",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Men and women side by side",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "rows": [
      "department"
     ],
     "key": "sex",
     "values": "admitted_percent",
     "fn": "first"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Admitted per department",
    "inputs": {
     "data": "side.data"
    },
    "params": {
     "x": "department",
     "primary": [
      "men",
      "women"
     ],
     "type": "column",
     "title": "Admitted, % of the applicants per department",
     "names": [
      {
       "column": "men",
       "name": "Men"
      },
      {
       "column": "women",
       "name": "Women"
      }
     ],
     "colours": [
      {
       "name": "men",
       "colour": "blue"
      },
      {
       "name": "women",
       "colour": "orange"
      }
     ],
     "chart_size": "medium"
    }
   },
   {
    "id": "c_applied",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Where they applied",
    "inputs": {
     "data": "applied_side.data"
    },
    "params": {
     "x": "department",
     "primary": [
      "men",
      "women"
     ],
     "type": "column",
     "title": "Applicants per department",
     "names": [
      {
       "column": "men",
       "name": "Men"
      },
      {
       "column": "women",
       "name": "Women"
      }
     ],
     "colours": [
      {
       "name": "men",
       "colour": "blue"
      },
      {
       "name": "women",
       "colour": "orange"
      }
     ],
     "chart_size": "medium"
    }
   },
   {
    "id": "c_overall",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "All departments together",
    "inputs": {
     "data": "overall_rate.data"
    },
    "params": {
     "x": "sex",
     "primary": [
      "admitted_percent"
     ],
     "type": "bar",
     "names": [
      {
       "column": "admitted_percent",
       "name": "Admitted, %"
      }
     ],
     "chart_size": "medium",
     "title": "Admitted, % of all applicants"
    }
   },
   {
    "id": "c_moved",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Women per department, with your choice",
    "inputs": {
     "data": "moved.data"
    },
    "params": {
     "x": "department",
     "primary": [
      "women_then"
     ],
     "type": "column",
     "names": [
      {
       "column": "women_then",
       "name": "Women who apply"
      }
     ],
     "colours": [
      {
       "name": "women_then",
       "colour": "orange"
      }
     ],
     "title": "Women who apply, per department",
     "chart_size": "medium"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Simpson's paradox: a relation in the totals can reverse within every group, when the groups differ in size and in the outcome. At Berkeley women applied mostly to competitive departments (C to F), men to departments with high admission rates (A and B).\n\nBickel, Hammel and O'Connell (1975) concluded that the overall difference came from the choice of department, not from bias in admission. A logistic regression with department as a predictor shows the effect of sex within departments: it is small and, if anything, slightly favours women. The lesson: control for the variable that drives both, and think about the causal structure.\n\nReferences: Bickel, P. J., Hammel, E. A., & O'Connell, J. W. (1975). Sex bias in graduate admissions: data from Berkeley. Science, 187(4175), 398–404; Freedman, D., Pisani, R., & Purves, R. (2007). Statistics (4th ed.), ch. 2. W. W. Norton; Pearl, J., & Mackenzie, D. (2018). The Book of Why, ch. 6. Basic Books\n\nData: Bickel, Hammel & O'Connell (1975), facts from a published table.",
  "theory": "Simpson's paradox: a relation in the totals can reverse within every group, when the groups differ in size and in the outcome. At Berkeley women applied mostly to competitive departments (C to F), men to departments with high admission rates (A and B).\n\nBickel, Hammel and O'Connell (1975) concluded that the overall difference came from the choice of department, not from bias in admission. A logistic regression with department as a predictor shows the effect of sex within departments: it is small and, if anything, slightly favours women. The lesson: control for the variable that drives both, and think about the causal structure.",
  "references": [
   "Bickel, P. J., Hammel, E. A., & O'Connell, J. W. (1975). Sex bias in graduate admissions: data from Berkeley. Science, 187(4175), 398–404",
   "Freedman, D., Pisani, R., & Purves, R. (2007). Statistics (4th ed.), ch. 2. W. W. Norton",
   "Pearl, J., & Mackenzie, D. (2018). The Book of Why, ch. 6. Basic Books"
  ],
  "exercises": [
   "What are the overall admission rates of men and women?",
   "In how many departments did women have the higher rate?",
   "Read the odds ratio for sex in the logistic regression. What does it mean?"
  ],
  "data": "Bickel, Hammel & O'Connell (1975), facts from a published table."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "same_choice",
    "label": "Women choose their department as men did",
    "cell": {
     "data": "choices",
     "row": {
      "name": "same_choice"
     },
     "column": "value"
    },
    "min": 0,
    "max": 100,
    "step": 5,
    "unit": "%",
    "note": "In 1973 women applied to other departments than men. The slider moves them, step by step, to the departments that men chose. Each department stays exactly as strict as it was.",
    "min_text": "as in 1973",
    "max_text": "exactly as men"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Did Berkeley turn women away?\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn the autumn of 1973 the University of California in Berkeley admitted **{{overall_rate.admitted_percent | sex = men | decimals 0 | unit %}}** of the men and **{{overall_rate.admitted_percent | sex = women | decimals 0 | unit %}}** of the women who applied to its six largest departments. That looks like a clear case.\n\n**What you learn here:** why a total can say the opposite of its parts, and what to ask before you compare two groups."
   },
   {
    "type": "chart",
    "step": "c_overall"
   },
   {
    "type": "text",
    "text": "## Now look at each department\n\nEach department decided on its own applicants. In department A it admitted {{rate.admitted_percent | department = A | sex = women | decimals 0 | unit %}} of the women and {{rate.admitted_percent | department = A | sex = men | decimals 0 | unit %}} of the men. In four of the six departments women did better than men, and in the other two the difference is small."
   },
   {
    "type": "chart",
    "step": "chart"
   },
   {
    "type": "text",
    "text": "Women did about as well in every department and still did worse in all of them together. How can both be true?\n\n## They knocked on other doors\n\nDepartments A and B took most of their applicants, and mostly men applied there: {{applied_side.men | department = A | decimals 0}} men against {{applied_side.women | department = A | decimals 0}} women in A. Women applied more to departments that turned most people away, whoever they were."
   },
   {
    "type": "chart",
    "step": "c_applied"
   },
   {
    "type": "text",
    "text": "## Try it yourself\n\nWhat if women had chosen their departments as men did? Every department stays exactly as strict as it was.\n\nPredict first: will women then be admitted less often than men, as often, or more often? At which point do the two draw level?"
   },
   {
    "type": "sliders",
    "text": "**Women admitted:** {{women_overall.admitted_percent | decimals 0 | unit %}}, with your choice **{{women_overall.admitted_percent | choices | decimals 0 | unit %}}**\n\n**Men admitted:** {{overall_rate.admitted_percent | sex = men | decimals 0 | unit %}}"
   },
   {
    "type": "chart",
    "step": "c_moved"
   },
   {
    "type": "text",
    "text": "Slide it to the end and women are ahead. No department changed a single decision. This is **Simpson's paradox**: a difference in the total can turn around when you look inside the groups."
   },
   {
    "type": "text",
    "text": "## How it works\n\nThe total is a **weighted average** of the departments. Each department counts as heavily as the number of people who applied there.\n\n**total % = sum of (share of applicants in a department × % admitted there)**\n\nFor men the easy departments A and B weigh most. For women the strict departments C to F weigh most. So the two totals mix the same departments in a different way. The slider changes only those weights."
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
    "text": "## Work it out yourself\n\n1. **By hand:** a hard course passes 20% and an easy course passes 80%. Ten girls take the hard course and ten the easy one. All twenty boys take the easy one. What are the two totals? *(Girls 50%, boys 80%.)*\n2. **Together:** make up two hospitals. The better one has more deaths in total. Which patients does it get?\n3. **Discuss:** a department may be fair while the whole is not. What would you want to know about the road that leads to the departments?"
   },
   {
    "type": "calculation",
    "notes": {
     "overall": "Counts who was admitted, men and women, over all departments, and tests the difference.",
     "logit": "Compares men and women within the same department.",
     "moved": "Moves women between the departments, as far as you chose. The number of women stays the same.",
     "admitted_then": "Each department admits the same part of the women as it did in 1973."
    }
   },
   {
    "type": "text",
    "text": "## What this does not show\n\nThe figures say nothing about why women and men chose other departments, or whether schools and families had pushed them there. They cover the six largest departments in one year. You may read that the university was sued. That never happened: it feared a lawsuit and asked for this study."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Bickel, P. J., Hammel, E. A., & O'Connell, J. W. (1975). [Sex bias in graduate admissions: data from Berkeley](https://doi.org/10.1126/science.187.4175.398). *Science*, 187(4175), 398–404. The study itself, clear and short.\n\n**The theory**\n\n- Freedman, D., Pisani, R., & Purves, R. (2007). *Statistics* (4th ed.), chapter 2. W. W. Norton. This case in a textbook for beginners.\n- Stanford Encyclopedia of Philosophy, [Simpson's paradox](https://plato.stanford.edu/entries/paradox-simpson/). What it is, and when to trust the total or the parts.\n\n**Going further**\n\n- Reinhart, A. (2016). [Simpson's paradox and statistical urban legends](https://www.refsmmat.com/posts/2016-05-08-simpsons-paradox-berkeley.html). How the story of the lawsuit came about.\n- Pearl, J., & Mackenzie, D. (2018). *The Book of Why*, chapter 6. Basic Books. Why cause and effect decide which figure you need."
   }
  ],
  "questions": [
   {
    "question": "Is the difference in the total just chance?",
    "answer": "No. With {{overall.missing.used | decimals 0 | thousands}} applicants a difference this large is almost never chance. It is real, but it comes from where people applied and not from how a department chose."
   },
   {
    "question": "What is left when you compare within a department?",
    "answer": "Very little. Within the same department the odds of women are {{logit.coefficients.odds_ratio | term = sex=women | decimals 2}} times those of men. The 95% interval runs from {{logit.coefficients.or_ci_low | term = sex=women | decimals 2}} to {{logit.coefficients.or_ci_high | term = sex=women | decimals 2}}, so it could also be no difference at all."
   },
   {
    "question": "Where else does this happen?",
    "answer": "Wherever groups differ in what they do or need. A hospital that takes the most severely ill can have more deaths and still give better care. Always ask what the groups are made of before you compare totals."
   }
  ],
  "tour": {
   "title": "Berkeley admissions 1973: Simpson's paradox: a short tour",
   "steps": [
    {
     "title": "Berkeley admissions 1973: Simpson's paradox",
     "text": "In 1973 the University of California, Berkeley admitted 45 % of male and 30 % of female applicants to its six largest departments. Was it biased against women? Department by department, women did about as well or better. Women applied more to the departments that admitted few.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Simpson's paradox: a relation in the totals can reverse within every group, when the groups differ in size and in the outcome. At Berkeley women applied mostly to competitive departments (C to F), men to departments with high admission rates (A and B).",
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
      "id": "logit"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What are the overall admission rates of men and women?\n2. In how many departments did women have the higher rate?\n3. Read the odds ratio for sex in the logistic regression. What does it mean?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "rate.data"
 }
}
