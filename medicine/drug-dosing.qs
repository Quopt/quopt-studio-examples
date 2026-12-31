{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "drug-dosing",
 "title": "Drug dosing: half-life and steady state",
 "version": 1,
 "field": "medicine",
 "description": "A patient takes a tablet every eight hours. The drug level in the blood rises with each dose and falls between doses until it saws between a steady low and high. The model shows the one-compartment model of pharmacokinetics. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "concentration"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Rowland, M., & Tozer, T. N. (2011). Clinical Pharmacokinetics and Pharmacodynamics (4th ed.), ch. 3 and 11. Lippincott Williams & Wilkins",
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
      "gut",
      "stock",
      "0",
      "dosing",
      "absorption",
      "",
      "Body",
      "mg",
      "Drug in the gut, not yet absorbed"
     ],
     [
      "body",
      "stock",
      "0",
      "absorption",
      "elimination",
      "",
      "Body",
      "mg",
      "Drug in the body"
     ],
     [
      "since_dose",
      "stock",
      "interval",
      "tick",
      "reset",
      "",
      "Dosing",
      "hours",
      "Hours since the last dose"
     ],
     [
      "tick",
      "flow",
      "1",
      "",
      "",
      "",
      "Dosing",
      "hours/hour",
      "The clock runs"
     ],
     [
      "dose_due",
      "aux",
      "IF since_dose >= interval - DT / 2 AND TIME < course_hours THEN 1 ELSE 0",
      "",
      "",
      "",
      "Dosing",
      "",
      "1 when a dose is due"
     ],
     [
      "reset",
      "flow",
      "IF since_dose >= interval - DT / 2 THEN since_dose / DT ELSE 0",
      "",
      "",
      "",
      "Dosing",
      "hours/hour",
      "The clock restarts at a dose"
     ],
     [
      "dosing",
      "flow",
      "dose_due * dose / DT",
      "",
      "",
      "",
      "Dosing",
      "mg/hour",
      "A dose every interval, taken at once"
     ],
     [
      "absorption",
      "flow",
      "ka * gut",
      "",
      "",
      "",
      "Body",
      "mg/hour",
      "Absorption from the gut"
     ],
     [
      "elimination",
      "flow",
      "0.693147 / half_life * body",
      "",
      "",
      "",
      "Body",
      "mg/hour",
      "Elimination by liver and kidneys"
     ],
     [
      "concentration",
      "aux",
      "body / volume",
      "",
      "",
      "",
      "Body",
      "mg/L",
      "Concentration in the blood"
     ],
     [
      "steady_average",
      "aux",
      "dose / (0.693147 / half_life * volume * interval)",
      "",
      "",
      "",
      "Theory",
      "mg/L",
      "Average concentration at steady state"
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
      "dose",
      500,
      "Dose per tablet (mg)"
     ],
     [
      "interval",
      8,
      "Hours between doses"
     ],
     [
      "course_hours",
      120,
      "Length of the course (hours)"
     ],
     [
      "ka",
      1.0,
      "Absorption rate (1/hour)"
     ],
     [
      "half_life",
      12,
      "Elimination half-life (hours)"
     ],
     [
      "volume",
      50,
      "Volume of distribution (L)"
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
  "twice_daily": {
   "of": "constants",
   "title": "1000 mg twice a day",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "dose"
     },
     "column": "value",
     "value": 1000,
     "was": 500
    },
    {
     "match": {
      "name": "interval"
     },
     "column": "value",
     "value": 12,
     "was": 8
    }
   ]
  },
  "short_half_life": {
   "of": "constants",
   "title": "Half-life of 3 hours",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "half_life"
     },
     "column": "value",
     "value": 3,
     "was": 12
    }
   ]
  }
 },
 "scenarios": {
  "twice_daily": {
   "title": "1000 mg twice a day",
   "variants": [
    "twice_daily"
   ]
  },
  "short_half_life": {
   "title": "Half-life of 3 hours",
   "variants": [
    "short_half_life"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "drug-dosing",
  "title": "Drug dosing: half-life and steady state",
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
     "stop": 168,
     "dt": 0.01,
     "save_every": 20
    }
   },
   {
    "id": "fifth",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The fifth day",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 96
      },
      {
       "column": "time",
       "op": "<=",
       "value": 120
      }
     ]
    }
   },
   {
    "id": "day5",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest on the fifth day",
    "inputs": {
     "data": "fifth.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "concentration",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "concentration",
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
    "title": "Drug concentration in the blood",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "concentration",
      "steady_average"
     ]
    }
   },
   {
    "id": "c_gut",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In the gut, mg",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "gut"
     ],
     "type": "area",
     "names": [
      {
       "column": "gut",
       "name": "In the gut, mg"
      }
     ],
     "colours": [
      {
       "name": "gut",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Still in the gut, mg, per hour"
    }
   },
   {
    "id": "c_c",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In the blood, mg/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "concentration"
     ],
     "type": "line",
     "names": [
      {
       "column": "concentration",
       "name": "In the blood, mg/L"
      }
     ],
     "colours": [
      {
       "name": "concentration",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Medicine in the blood, mg/L, per hour"
    }
   },
   {
    "id": "c_level",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Level in the blood",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "concentration",
      "steady_average"
     ],
     "type": "lines",
     "names": [
      {
       "column": "concentration",
       "name": "In the blood"
      },
      {
       "column": "steady_average",
       "name": "Average in the end"
      }
     ],
     "colours": [
      {
       "name": "concentration",
       "colour": "blue"
      },
      {
       "name": "steady_average",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Medicine in the blood, mg/L, per hour"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the one-compartment model the body is one well-mixed volume V. Each dose D is absorbed from the gut with rate k_a and eliminated with rate k_e = ln 2 / t½. The concentration is the amount divided by V.\n\nWith repeated doses every τ hours the level builds up until the elimination per interval equals the dose: steady state, reached after about four to five half-lives whatever the dose. The average steady level is D/(k_e·V·τ). A loading dose reaches it at once. Keeping the level inside the therapeutic window, above the effective and below the toxic level, is the dosing problem.\n\nReferences: Rowland, M., & Tozer, T. N. (2011). Clinical Pharmacokinetics and Pharmacodynamics (4th ed.), ch. 3 and 11. Lippincott Williams & Wilkins; Gabrielsson, J., & Weiner, D. (2016). Pharmacokinetic and Pharmacodynamic Data Analysis (5th ed.), ch. 2. Swedish Pharmaceutical Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In the one-compartment model the body is one well-mixed volume V. Each dose D is absorbed from the gut with rate k_a and eliminated with rate k_e = ln 2 / t½. The concentration is the amount divided by V.\n\nWith repeated doses every τ hours the level builds up until the elimination per interval equals the dose: steady state, reached after about four to five half-lives whatever the dose. The average steady level is D/(k_e·V·τ). A loading dose reaches it at once. Keeping the level inside the therapeutic window, above the effective and below the toxic level, is the dosing problem.",
  "references": [
   "Rowland, M., & Tozer, T. N. (2011). Clinical Pharmacokinetics and Pharmacodynamics (4th ed.), ch. 3 and 11. Lippincott Williams & Wilkins",
   "Gabrielsson, J., & Weiner, D. (2016). Pharmacokinetic and Pharmacodynamic Data Analysis (5th ed.), ch. 2. Swedish Pharmaceutical Press"
  ],
  "exercises": [
   "After how many doses is the level within 10 % of steady state? Compare with four to five half-lives.",
   "Twice a day with double the dose gives the same average. What happens to the highs and lows?",
   "With a half-life of 3 hours, why does the level sink to almost zero between doses?"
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
    "id": "dose",
    "label": "Dose per tablet",
    "cell": {
     "data": "constants",
     "row": {
      "name": "dose"
     },
     "column": "value"
    },
    "min": 100,
    "max": 1500,
    "step": 50,
    "unit": "mg",
    "note": "Of an invented medicine."
   },
   {
    "id": "interval",
    "label": "Hours between two tablets",
    "cell": {
     "data": "constants",
     "row": {
      "name": "interval"
     },
     "column": "value"
    },
    "min": 2,
    "max": 24,
    "step": 2,
    "unit": "hours",
    "note": "8 hours is three times a day."
   },
   {
    "id": "half_life",
    "label": "Half-life in the body",
    "cell": {
     "data": "constants",
     "row": {
      "name": "half_life"
     },
     "column": "value"
    },
    "min": 1,
    "max": 48,
    "step": 1,
    "unit": "hours",
    "note": "Longer in someone whose kidneys work less well."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why three times a day?\n\n*This example was made with AI. It is for educational purposes only.*\n\nTake one tablet every {{k_row.interval | decimals 0 | thousands}} hours, and finish the course. Everyone has heard it from a doctor or pharmacist. But why that rhythm? The first tablet gives {{sim.data.concentration | time = 8 | decimals 0 | thousands}} mg in a litre of blood after eight hours. By the fifth day the level swings between {{day5.low | decimals 0 | thousands}} and {{day5.top | decimals 0 | thousands}}. It has built itself up.\n\n**What you learn here:** how a medicine builds up and leaves again, why it takes days before the level is steady, and how dose and rhythm work out differently."
   },
   {
    "type": "chart",
    "step": "c_level"
   },
   {
    "type": "text",
    "text": "Every tooth of the saw is a tablet. In the first days each tooth stands a little higher than the one before. After that they stay level. After {{k_row.course_hours | decimals 0 | thousands}} hours the course is over and the level sinks."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe body is one tank of {{k_row.volume | decimals 0 | thousands}} litres here. A tablet first lies in the gut and then moves to the blood. From there the liver and kidneys clear it away:\n\n**cleared an hour = amount in the body × 0.693 ÷ half-life**\n\nThe half-life here is {{k_row.half_life | decimals 0 | thousands}} hours. The more there is in the body, the more is cleared. So the level rises until the body clears just as much between two tablets as one tablet brings in. This is called the **steady state**.\n\nHow long that takes depends only on the half-life: after four to five half-lives you are nearly there. A larger dose gives a higher level, but does not get you there any sooner."
   },
   {
    "type": "text",
    "text": "## You write the prescription\n\nPredict first, then move the sliders.\n\n1. Suppose the medicine works above 15 mg/L and is harmful above 30. Give one tablet a day. Can you find a dose that stays between the two?\n2. Now give 1,000 mg every 16 hours, instead of 500 every 8. What stays the same, and what does not?\n3. The kidneys fail: half-life 36 hours. What happens to the level in five days? What would you change?"
   },
   {
    "type": "sliders",
    "text": "**Lowest on the fifth day:** {{day5.low | decimals 1 | thousands}} mg/L, with your choices **{{day5.low | choices | decimals 1 | thousands}} mg/L**\n\n**Highest on the fifth day:** {{day5.top | decimals 1 | thousands}} mg/L, with your choices **{{day5.top | choices | decimals 1 | thousands}} mg/L**\n\n**Average if you go on for ever:** {{sim.data.steady_average | time = last | decimals 1 | thousands}} mg/L, with your choices **{{sim.data.steady_average | time = last | choices | decimals 1 | thousands}} mg/L**"
   },
   {
    "type": "chart",
    "step": "c_c"
   },
   {
    "type": "chart",
    "step": "c_gut"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith one tablet a day there is no dose that stays between 15 and 30: the top is three times the lowest level.\n\nThe **average** level depends on how much you take in a day, not on how you spread it. The **swings** depend on the rhythm. A medicine that leaves quickly must therefore be taken often, or it has to be released slowly from the tablet."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the average in the end = dose ÷ (0.693 ÷ half-life × volume × hours between tablets). *(500 ÷ (0.0578 × 50 × 8) = 21.6 mg/L.)*\n2. **By hand:** which share of the medicine is left 24 hours after the last tablet, with a half-life of 12 hours? *(A quarter.)*\n3. **Do it:** put 10 cups of water in a bucket. Each turn take out half and add 10 cups. At which number does it settle, just after adding? *(20.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nA real body is not one tank: medicine also goes into fat and muscle. People differ a great deal, and some medicines are cleared at a fixed speed instead of a fixed share. **This is an invented medicine. Never use this model to decide on a real dose.**"
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Dost, F. H. (1953). *Der Blutspiegel*. Thieme. The book that gave this field its name, pharmacokinetics.\n\n**The theory**\n\n- StatPearls, [Pharmacokinetics](https://www.ncbi.nlm.nih.gov/books/NBK557744/).\n- Open nursing textbook, [Pharmacokinetics and pharmacodynamics](https://www.ncbi.nlm.nih.gov/books/NBK595006/). Written for students.\n\n**Going further**\n\n- StatPearls, [Zero- and first-order kinetics](https://www.ncbi.nlm.nih.gov/books/NBK499866/). When a medicine does not leave by a fixed share.\n- Rowland, M., & Tozer, T. N. (2011). *Clinical Pharmacokinetics and Pharmacodynamics* (4th ed.), chapters 3 and 11. Lippincott Williams & Wilkins."
   }
  ],
  "questions": [
   {
    "question": "I forgot a tablet. Should I take two at once?",
    "answer": "In this model the level then dips and jumps above the usual top. For a real medicine the leaflet and your pharmacist decide, because it differs per medicine."
   },
   {
    "question": "Why does a treatment sometimes start with a double dose?",
    "answer": "To reach the steady level at once instead of after days. This is called a **loading dose**."
   },
   {
    "question": "Why do old people often get a lower dose?",
    "answer": "Their kidneys and liver usually work more slowly. The half-life is longer, so the same dose builds up higher."
   }
  ],
  "tour": {
   "title": "Drug dosing: half-life and steady state: a short tour",
   "steps": [
    {
     "title": "Drug dosing: half-life and steady state",
     "text": "A patient takes a tablet every eight hours. The drug level in the blood rises with each dose and falls between doses until it saws between a steady low and high. The model shows the one-compartment model of pharmacokinetics.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the one-compartment model the body is one well-mixed volume V. Each dose D is absorbed from the gut with rate k_a and eliminated with rate k_e = ln 2 / t½. The concentration is the amount divided by V.",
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
     "ask": "Why does Concentration in the blood [mg/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "concentration"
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
     "text": "Try these:\n\n1. After how many doses is the level within 10 % of steady state? Compare with four to five half-lives.\n2. Twice a day with double the dose gives the same average. What happens to the highs and lows?\n3. With a half-life of 3 hours, why does the level sink to almost zero between doses?"
    }
   ]
  }
 }
}
