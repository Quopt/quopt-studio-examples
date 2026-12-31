{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "glucose-insulin",
 "title": "Glucose and insulin: the minimal model",
 "version": 1,
 "field": "medicine",
 "description": "After a glucose injection the blood sugar falls back as insulin acts. A person with insulin resistance clears it more slowly. The model is Bergman's minimal model, used to measure insulin sensitivity. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "glucose"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. American Journal of Physiology, 236(6), E667–E677",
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
      "glucose",
      "stock",
      "280",
      "glucose_change",
      "",
      "",
      "Glucose",
      "mg/dL",
      "Plasma glucose"
     ],
     [
      "insulin_action",
      "stock",
      "0",
      "action_change",
      "",
      "",
      "Insulin",
      "1/min",
      "Insulin action X (remote compartment)"
     ],
     [
      "insulin",
      "stock",
      "100",
      "insulin_change",
      "",
      "",
      "Insulin",
      "µU/mL",
      "Plasma insulin"
     ],
     [
      "glucose_change",
      "flow",
      "-(p1 + insulin_action) * glucose + p1 * basal_glucose",
      "",
      "",
      "",
      "Glucose",
      "mg/dL/min",
      "Clearing by glucose itself and by insulin action"
     ],
     [
      "action_change",
      "flow",
      "-p2 * insulin_action + p3 * (insulin - basal_insulin)",
      "",
      "",
      "",
      "Insulin",
      "1/min²",
      "Insulin action follows plasma insulin"
     ],
     [
      "insulin_change",
      "flow",
      "-insulin_decay * (insulin - basal_insulin) + secretion * MAX(glucose - 120, 0)",
      "",
      "",
      "",
      "Insulin",
      "µU/mL/min",
      "Insulin decays and is secreted when glucose is high"
     ],
     [
      "insulin_sensitivity",
      "aux",
      "p3 / p2",
      "",
      "",
      "",
      "Insulin",
      "per µU/mL per min",
      "S_I = p₃/p₂"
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
      "p1",
      0.03,
      "Glucose effectiveness (1/min)"
     ],
     [
      "p2",
      0.02,
      "Decay of insulin action (1/min)"
     ],
     [
      "p3",
      1e-05,
      "Insulin action gain (1/min² per µU/mL)"
     ],
     [
      "basal_glucose",
      90,
      "Basal glucose (mg/dL)"
     ],
     [
      "basal_insulin",
      7,
      "Basal insulin (µU/mL)"
     ],
     [
      "insulin_decay",
      0.3,
      "Decay of plasma insulin (1/min)"
     ],
     [
      "secretion",
      0.1,
      "Insulin secretion per mg/dL above 120"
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
  }
 },
 "variants": {
  "resistant": {
   "of": "constants",
   "title": "Insulin resistance (S_I a quarter)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "p3"
     },
     "column": "value",
     "value": 2.5e-06,
     "was": 1e-05
    }
   ]
  },
  "weak_secretion": {
   "of": "constants",
   "title": "Weak insulin secretion",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "secretion"
     },
     "column": "value",
     "value": 0.02,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "resistant": {
   "title": "Insulin resistance (S_I a quarter)",
   "variants": [
    "resistant"
   ]
  },
  "weak_secretion": {
   "title": "Weak insulin secretion",
   "variants": [
    "weak_secretion"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "glucose-insulin",
  "title": "Glucose and insulin: the minimal model",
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
     "stop": 180,
     "dt": 0.05,
     "save_every": 18
    }
   },
   {
    "id": "normal_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Glucose is 120 or less",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "minutes",
     "expr": "time if glucose <= 120 else 0 / 0"
    }
   },
   {
    "id": "normal",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Glucose is 120 or less: the first moment",
    "inputs": {
     "data": "normal_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "minutes",
       "name": "minutes"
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
    "title": "Glucose tolerance test",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "glucose",
      "insulin",
      "insulin_action"
     ]
    }
   },
   {
    "id": "c_x",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Working of insulin, per minute",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "insulin_action"
     ],
     "type": "area",
     "names": [
      {
       "column": "insulin_action",
       "name": "Working of insulin, per minute"
      }
     ],
     "colours": [
      {
       "name": "insulin_action",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "How hard the insulin works, share of glucose cleared a minute"
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Insulin, µU/mL",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "insulin"
     ],
     "type": "line",
     "names": [
      {
       "column": "insulin",
       "name": "Insulin, µU/mL"
      }
     ],
     "colours": [
      {
       "name": "insulin",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Insulin in the blood, µU/mL, per minute"
    }
   },
   {
    "id": "c_g",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Glucose, mg/dL",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "glucose"
     ],
     "type": "line",
     "names": [
      {
       "column": "glucose",
       "name": "Glucose, mg/dL"
      }
     ],
     "colours": [
      {
       "name": "glucose",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Glucose in the blood, mg/dL, per minute"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Bergman, Cobelli and colleagues (1979) described the intravenous glucose tolerance test with two equations: dG/dt = −(p₁ + X)·G + p₁·G_b, and dX/dt = −p₂·X + p₃·(I − I_b). G is glucose, X the insulin action in a remote compartment, I the plasma insulin and G_b, I_b the basal levels.\n\np₁ is glucose effectiveness: glucose clearing itself. The insulin sensitivity S_I = p₃/p₂ says how much insulin speeds that up. Type 2 diabetes starts with a low S_I. Here plasma insulin follows a simple rise and decay after the injection.\n\nReferences: Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. American Journal of Physiology, 236(6), E667–E677; Bergman, R. N. (2005). Minimal model: perspective from 2005. Hormone Research, 64(suppl. 3), 8–15; Keener, J., & Sneyd, J. (2009). Mathematical Physiology II (2nd ed.), ch. 16. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Bergman, Cobelli and colleagues (1979) described the intravenous glucose tolerance test with two equations: dG/dt = −(p₁ + X)·G + p₁·G_b, and dX/dt = −p₂·X + p₃·(I − I_b). G is glucose, X the insulin action in a remote compartment, I the plasma insulin and G_b, I_b the basal levels.\n\np₁ is glucose effectiveness: glucose clearing itself. The insulin sensitivity S_I = p₃/p₂ says how much insulin speeds that up. Type 2 diabetes starts with a low S_I. Here plasma insulin follows a simple rise and decay after the injection.",
  "references": [
   "Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. American Journal of Physiology, 236(6), E667–E677",
   "Bergman, R. N. (2005). Minimal model: perspective from 2005. Hormone Research, 64(suppl. 3), 8–15",
   "Keener, J., & Sneyd, J. (2009). Mathematical Physiology II (2nd ed.), ch. 16. Springer"
  ],
  "exercises": [
   "How long until the glucose is back below 120 mg/dL?",
   "With insulin resistance, how much longer does it take?",
   "Compare the two scenarios: is low secretion or low sensitivity worse for the glucose curve?"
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
    "id": "p3",
    "label": "How strongly insulin works",
    "cell": {
     "data": "constants",
     "row": {
      "name": "p3"
     },
     "column": "value"
    },
    "min": 1e-06,
    "max": 3e-05,
    "step": 1e-06,
    "unit": "",
    "note": "The gain p₃. Start value 0.00001.",
    "min_text": "resistant",
    "max_text": "very sensitive"
   },
   {
    "id": "secretion",
    "label": "Insulin made when the sugar is high",
    "cell": {
     "data": "constants",
     "row": {
      "name": "secretion"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.1. Zero: the pancreas makes none, as in type 1 diabetes."
   },
   {
    "id": "p1",
    "label": "Sugar that clears itself",
    "cell": {
     "data": "constants",
     "row": {
      "name": "p1"
     },
     "column": "value"
    },
    "min": 0.005,
    "max": 0.06,
    "step": 0.005,
    "unit": "a minute",
    "note": "Start value 0.03."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How your body brings sugar down\n\n*This example was made with AI. It is for educational purposes only.*\n\nSomeone gets a shot of sugar into the blood. The level jumps to {{sim.data.glucose | time = first | decimals 0 | thousands}} mg/dL, and after an hour it is {{sim.data.glucose | time = 63 | decimals 0 | thousands}} again. Insulin does part of that work. In some people it hardly helps any more. How do you measure that, when you cannot look inside?\n\n**What you learn here:** how sugar and insulin steer each other, and what it means when a body becomes less sensitive to insulin."
   },
   {
    "type": "chart",
    "step": "c_g"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "chart",
    "step": "c_x"
   },
   {
    "type": "text",
    "text": "Insulin itself is almost gone after twenty minutes. But look at the last chart: its **effect** comes later and lasts longer. It first has to get from the blood to the muscles."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nRichard Bergman wanted the simplest model that still fits the measurements. It has two causes that make the sugar fall:\n\n- **Sugar clears itself.** A fixed share of all that is above normal disappears each minute, also without insulin.\n- **Insulin helps.** It makes the body take up more sugar.\n\nThe effect of insulin follows the insulin in the blood with a delay. How strong that effect is depends on the **insulin sensitivity**. In someone with insulin resistance the same insulin does much less.\n\nThe pancreas pays attention too: as long as the sugar is above 120 mg/dL, it makes extra insulin."
   },
   {
    "type": "text",
    "text": "## Change the body\n\nPredict first, then move the sliders.\n\n1. Make the body resistant: 0.000003. How much longer does the sugar take to come down?\n2. Can the pancreas make up for that? Raise the insulin it makes and find out.\n3. Set the insulin that is made to zero. Does the sugar still come down here? Why does that not mean that you can do without insulin?"
   },
   {
    "type": "sliders",
    "text": "**Minutes until the sugar is at 120:** {{normal.minutes | decimals 0 | thousands}}, with your choices **{{normal.minutes | choices | decimals 0 | thousands}}**\n\n**Glucose after an hour:** {{sim.data.glucose | time = 63 | decimals 0 | thousands}} mg/dL, with your choices **{{sim.data.glucose | time = 63 | choices | decimals 0 | thousands}} mg/dL**\n\n**Glucose after three hours:** {{sim.data.glucose | time = last | decimals 0 | thousands}} mg/dL, with your choices **{{sim.data.glucose | time = last | choices | decimals 0 | thousands}} mg/dL**"
   },
   {
    "type": "chart",
    "step": "c_g"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA resistant body can keep its sugar normal for years, as long as the pancreas makes more insulin. From the sugar alone you do not see that anything is wrong. When the pancreas can no longer keep up, the sugar rises. That is how type 2 diabetes usually starts."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the insulin sensitivity is p₃ ÷ p₂ = 0.00001 ÷ 0.02. *(0.0005.)*\n2. **By hand:** mg/dL ÷ 18 gives mmol/L, the unit used in most of Europe. What is 90? *(5.0.)*\n3. **Draw it:** make a loop of the arrows: sugar up, insulin up, sugar down. Is it a loop that calms down or one that runs away?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe sugar comes in with one shot here, together with a shot of insulin, and not with a meal. That is why it also falls when the pancreas makes nothing. In real life a body without insulin breaks down fat too, and that is dangerous. The liver, which also makes sugar, and the hormones that raise the sugar are left out. **This model is for learning and not for treating anyone.**"
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. *American Journal of Physiology*, 236(6), E667–E677.\n\n**The theory**\n\n- Bergman, R. N. (2021). [Origins and history of the minimal model of glucose regulation](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7917251/). *Frontiers in Endocrinology*, 11. The maker tells how it came about.\n\n**Going further**\n\n- Keener, J., & Sneyd, J. (2009). *Mathematical Physiology II* (2nd ed.), chapter 16. Springer."
   }
  ],
  "questions": [
   {
    "question": "Why does sugar sometimes dip below normal?",
    "answer": "Insulin keeps working after it has left the blood. If much was made, the effect is still there when the sugar is already back. You feel shaky or hungry."
   },
   {
    "question": "What makes a body more sensitive?",
    "answer": "Moving, first of all. Muscles that work take up more sugar, and that lasts for a day or so. Losing weight helps as well."
   },
   {
    "question": "Do hospitals use this?",
    "answer": "Researchers do. They inject sugar, measure for three hours, and look for the numbers in this model that fit best. The insulin sensitivity then rolls out."
   }
  ],
  "tour": {
   "title": "Glucose and insulin: the minimal model: a short tour",
   "steps": [
    {
     "title": "Glucose and insulin: the minimal model",
     "text": "After a glucose injection the blood sugar falls back as insulin acts. A person with insulin resistance clears it more slowly. The model is Bergman's minimal model, used to measure insulin sensitivity.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Bergman, Cobelli and colleagues (1979) described the intravenous glucose tolerance test with two equations: dG/dt = −(p₁ + X)·G + p₁·G_b, and dX/dt = −p₂·X + p₃·(I − I_b). G is glucose, X the insulin action in a remote compartment, I the plasma insulin and G_b, I_b the basal levels.",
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
     "ask": "Why does Plasma glucose [mg/dL] change like this?",
     "object": {
      "type": "chart",
      "variable": "glucose"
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
     "text": "Try these:\n\n1. How long until the glucose is back below 120 mg/dL?\n2. With insulin resistance, how much longer does it take?\n3. Compare the two scenarios: is low secretion or low sensitivity worse for the glucose curve?"
    }
   ]
  }
 }
}
