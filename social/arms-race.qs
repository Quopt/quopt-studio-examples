{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "arms-race",
 "title": "Richardson's arms race",
 "version": 1,
 "field": "social",
 "description": "Two countries arm because the other arms, and disarm because arms are costly. Whether the race settles or escalates depends on how strongly each reacts to the other. Richardson's model was one of the first mathematical models in political science. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "arms_x"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Richardson, L. F. (1960). Arms and Insecurity: A Mathematical Study of the Causes and Origins of War. Boxwood Press",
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
      "arms_x",
      "stock",
      "10",
      "change_x",
      "",
      "",
      "Country X",
      "€ bn",
      "Arms of country X"
     ],
     [
      "arms_y",
      "stock",
      "20",
      "change_y",
      "",
      "",
      "Country Y",
      "€ bn",
      "Arms of country Y"
     ],
     [
      "change_x",
      "flow",
      "a * arms_y - m * arms_x + g",
      "",
      "",
      "",
      "Country X",
      "€ bn/year",
      "X reacts to Y, tires of its own arms, has grievances"
     ],
     [
      "change_y",
      "flow",
      "b * arms_x - n * arms_y + h",
      "",
      "",
      "",
      "Country Y",
      "€ bn/year",
      "Y reacts to X, tires of its own arms, has grievances"
     ],
     [
      "stability",
      "aux",
      "m * n - a * b",
      "",
      "",
      "",
      "Theory",
      "",
      "Positive: the race settles; negative: it escalates"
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
      "a",
      0.4,
      "Reaction of X to Y's arms"
     ],
     [
      "b",
      0.3,
      "Reaction of Y to X's arms"
     ],
     [
      "m",
      0.6,
      "Restraint of X (cost of its arms)"
     ],
     [
      "n",
      0.5,
      "Restraint of Y"
     ],
     [
      "g",
      2,
      "Grievance of X (€ bn/year)"
     ],
     [
      "h",
      3,
      "Grievance of Y (€ bn/year)"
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
  "escalation": {
   "of": "constants",
   "title": "Fearful rivals",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "a"
     },
     "column": "value",
     "value": 0.8,
     "was": 0.4
    },
    {
     "match": {
      "name": "b"
     },
     "column": "value",
     "value": 0.6,
     "was": 0.3
    }
   ]
  },
  "goodwill": {
   "of": "constants",
   "title": "Goodwill (negative grievances)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "g"
     },
     "column": "value",
     "value": -1,
     "was": 2
    },
    {
     "match": {
      "name": "h"
     },
     "column": "value",
     "value": -1,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "escalation": {
   "title": "Fearful rivals",
   "variants": [
    "escalation"
   ]
  },
  "goodwill": {
   "title": "Goodwill (negative grievances)",
   "variants": [
    "goodwill"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "arms-race",
  "title": "Richardson's arms race",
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
     "stop": 40,
     "dt": 0.05,
     "save_every": 4
    }
   },
   {
    "id": "sum",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Together",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "both",
     "expr": "arms_x + arms_y"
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
    "id": "last_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The end and the constants",
    "inputs": {
     "left": "at_end.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "balance_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it settles",
    "inputs": {
     "data": "last_k.data"
    },
    "params": {
     "name": "brake",
     "expr": "m * n"
    }
   },
   {
    "id": "balance_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it settles",
    "inputs": {
     "data": "balance_1.data"
    },
    "params": {
     "name": "fear",
     "expr": "a * b"
    }
   },
   {
    "id": "balance_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it settles",
    "inputs": {
     "data": "balance_2.data"
    },
    "params": {
     "name": "x",
     "expr": "(n * g + a * h) / (m * n - a * b) if stability > 0.0001 else 0 / 0"
    }
   },
   {
    "id": "balance",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it settles",
    "inputs": {
     "data": "balance_3.data"
    },
    "params": {
     "name": "y",
     "expr": "(b * g + m * h) / (m * n - a * b) if stability > 0.0001 else 0 / 0"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Arms of the two countries",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "arms_x",
      "arms_y",
      "stability"
     ]
    }
   },
   {
    "id": "c_arms",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Weapons of X and Y",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "arms_x",
      "arms_y"
     ],
     "type": "lines",
     "names": [
      {
       "column": "arms_x",
       "name": "Country X"
      },
      {
       "column": "arms_y",
       "name": "Country Y"
      }
     ],
     "colours": [
      {
       "name": "arms_x",
       "colour": "blue"
      },
      {
       "name": "arms_y",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Spending on weapons, billion euros a year"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Together",
    "inputs": {
     "data": "sum.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "both"
     ],
     "type": "line",
     "names": [
      {
       "column": "both",
       "name": "Together"
      }
     ],
     "colours": [
      {
       "name": "both",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "The two countries together, billion euros a year"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Richardson (1960) wrote the arms levels x and y of two rivals as dx/dt = a·y − m·x + g and dy/dt = b·x − n·y + h. a and b measure fear of the other, m and n the fatigue or cost of arms, g and h grievances that drive arming regardless.\n\nThe race settles at a stable balance when the restraints outweigh the reactions (m·n > a·b); otherwise it escalates without limit. Richardson fitted it to the arms spending before the First World War. The model is still used to teach stability analysis of a two-variable linear system.\n\nReferences: Richardson, L. F. (1960). Arms and Insecurity: A Mathematical Study of the Causes and Origins of War. Boxwood Press; Intriligator, M. D. (1975). Strategic considerations in the Richardson model of arms races. Journal of Political Economy, 83(2), 339–353; Gillespie, J. V., & Zinnes, D. A. (Eds.) (1977). Mathematical Systems in International Relations Research. Praeger\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Richardson (1960) wrote the arms levels x and y of two rivals as dx/dt = a·y − m·x + g and dy/dt = b·x − n·y + h. a and b measure fear of the other, m and n the fatigue or cost of arms, g and h grievances that drive arming regardless.\n\nThe race settles at a stable balance when the restraints outweigh the reactions (m·n > a·b); otherwise it escalates without limit. Richardson fitted it to the arms spending before the First World War. The model is still used to teach stability analysis of a two-variable linear system.",
  "references": [
   "Richardson, L. F. (1960). Arms and Insecurity: A Mathematical Study of the Causes and Origins of War. Boxwood Press",
   "Intriligator, M. D. (1975). Strategic considerations in the Richardson model of arms races. Journal of Political Economy, 83(2), 339–353",
   "Gillespie, J. V., & Zinnes, D. A. (Eds.) (1977). Mathematical Systems in International Relations Research. Praeger"
  ],
  "exercises": [
   "Where does the race settle in the base run? Solve the two equilibrium equations to check.",
   "With fearful rivals, is m·n larger or smaller than a·b? What happens?",
   "With negative grievances, do the arms go to zero?"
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
    "id": "a",
    "label": "Fear of X",
    "cell": {
     "data": "constants",
     "row": {
      "name": "a"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.65,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.4."
   },
   {
    "id": "b",
    "label": "Fear of Y",
    "cell": {
     "data": "constants",
     "row": {
      "name": "b"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.65,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.3."
   },
   {
    "id": "m",
    "label": "Restraint of X",
    "cell": {
     "data": "constants",
     "row": {
      "name": "m"
     },
     "column": "value"
    },
    "min": 0.4,
    "max": 1.2,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.6."
   },
   {
    "id": "n",
    "label": "Restraint of Y",
    "cell": {
     "data": "constants",
     "row": {
      "name": "n"
     },
     "column": "value"
    },
    "min": 0.4,
    "max": 1.2,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.5."
   },
   {
    "id": "g",
    "label": "Grievance of X",
    "cell": {
     "data": "constants",
     "row": {
      "name": "g"
     },
     "column": "value"
    },
    "min": -3,
    "max": 8,
    "step": 0.5,
    "unit": "billion a year",
    "note": "Start value 2. Below zero is goodwill."
   },
   {
    "id": "h",
    "label": "Grievance of Y",
    "cell": {
     "data": "constants",
     "row": {
      "name": "h"
     },
     "column": "value"
    },
    "min": -3,
    "max": 8,
    "step": 0.5,
    "unit": "billion a year",
    "note": "Start value 3."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# They are arming, so we have to as well\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo countries, X and Y. Neither of them wants war. But each one looks at the other and spends a bit more on weapons, just to be safe. The other sees that. In this model it ends well: after some years both stay where they are, at {{sim.data.arms_x | time = last | decimals 0 | thousands}} and {{sim.data.arms_y | time = last | decimals 0 | thousands}} billion euros. But a little more fear, and it never stops again.\n\n**What you learn here:** when a spiral calms down and when it runs away, and why good intentions do not decide that."
   },
   {
    "type": "chart",
    "step": "c_arms"
   },
   {
    "type": "text",
    "text": "Y begins with twice as many weapons as X. Yet they end up close together, and there it stays: fear and cost balance each other."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nLewis Fry Richardson was a Quaker. In the First World War he drove an ambulance at the front and wondered whether you could calculate wars, as you calculate the weather. Each country does three things:\n\n- **Fear:** the more the other has, the more you add. X with strength {{k_row.a | decimals 1 | thousands}}, Y with {{k_row.b | decimals 1 | thousands}}.\n- **Restraint:** weapons cost money, so the more you have, the more you cut. X with {{k_row.m | decimals 1 | thousands}}, Y with {{k_row.n | decimals 1 | thousands}}.\n- **Grievance:** what you add anyway, out of old anger. {{k_row.g | decimals 0 | thousands}} and {{k_row.h | decimals 0 | thousands}} billion a year.\n\nSo for X: **change = fear × weapons of Y − restraint × own weapons + grievance**. The question is only which is larger:\n\n- restraint × restraint = {{balance.brake | decimals 2 | thousands}}\n- fear × fear = {{balance.fear | decimals 2 | thousands}}\n\nIf restraint wins, it calms down. If fear wins, it explodes."
   },
   {
    "type": "text",
    "text": "## Prevent the race\n\nPredict first, then move the sliders.\n\n1. Raise the fear of both to 0.6. What happens? Compare the two products from the explanation.\n2. Go back. Double the grievances instead: 4 and 6. Does it explode now?\n3. Only X becomes less afraid: 0.2. Does Y then spend less as well?\n4. Give both goodwill: −2. Then set the fear of both to 0.6 again. Where does it go now?"
   },
   {
    "type": "sliders",
    "text": "**Country X after 40 years:** {{sim.data.arms_x | time = last | decimals 0 | thousands}} billion, with your choices **{{sim.data.arms_x | time = last | choices | decimals 0 | thousands}} billion**\n\n**Country Y after 40 years:** {{sim.data.arms_y | time = last | decimals 0 | thousands}} billion, with your choices **{{sim.data.arms_y | time = last | choices | decimals 0 | thousands}} billion**\n\n**It settles at (… means: never):** {{balance.x | decimals 0 | thousands}} and {{balance.y | decimals 0 | thousands}} billion, with your choices **{{balance.x | choices | decimals 0 | thousands}} and {{balance.y | choices | decimals 0 | thousands}} billion**\n\n**Restraint minus fear (above zero: it calms down):** {{sim.data.stability | time = last | decimals 2 | thousands}}, with your choices **{{sim.data.stability | time = last | choices | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_arms"
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nGrievances decide **how high** it goes, but not **whether** it runs away. That depends only on how strongly they react to each other. So agreements that take away fear, such as inspections and a direct telephone line, do more than friendly words. And one country that reacts less is enough to help both."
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
    "text": "## Work it out yourself\n\n1. **By hand:** at the start X has 10 and Y 20. Work out the change of X. *(0.4 × 20 − 0.6 × 10 + 2 = 4 billion a year.)*\n2. **By hand:** restraint 0.5 and 0.8, fear 0.7 and 0.6. Does it calm down? *(0.40 against 0.42: no, just not.)*\n3. **Think:** in what way does a treaty change fear, restraint and grievance?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nCountries here react only to numbers, not to who governs, to technology or to allies. And that the weapons are used at some point is not in the model."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Richardson, L. F. (1960). *Arms and Insecurity: A Mathematical Study of the Causes and Origins of War*. Boxwood Press. Published after his death.\n\n**The theory**\n\n- Gleditsch, N. P. (Ed.) (2020). [Lewis Fry Richardson: His Intellectual Legacy and Influence in the Social Sciences](https://link.springer.com/chapter/10.1007/978-3-030-31589-4_3). Springer. Open access.\n\n**Going further**\n\n- Intriligator, M. D. (1975). Strategic considerations in the Richardson model of arms races. *Journal of Political Economy*, 83(2), 339–353."
   }
  ],
  "questions": [
   {
    "question": "Did it fit reality?",
    "answer": "For 1909 to 1913 surprisingly well: the spending of the two blocs before the First World War follows the model almost exactly. For the thirties and the Cold War less so. A good fit in four years is not proof."
   },
   {
    "question": "Can weapons go below zero?",
    "answer": "In the mathematics yes. Richardson read that as cooperation: trade and friendship. You see it when both have goodwill."
   },
   {
    "question": "Where do you see this pattern elsewhere?",
    "answer": "In advertising by competitors, in the volume at a party, in a price war, in an argument. Someone has to react less strongly."
   }
  ],
  "tour": {
   "title": "Richardson's arms race: a short tour",
   "steps": [
    {
     "title": "Richardson's arms race",
     "text": "Two countries arm because the other arms, and disarm because arms are costly. Whether the race settles or escalates depends on how strongly each reacts to the other. Richardson's model was one of the first mathematical models in political science.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Richardson (1960) wrote the arms levels x and y of two rivals as dx/dt = a·y − m·x + g and dy/dt = b·x − n·y + h. a and b measure fear of the other, m and n the fatigue or cost of arms, g and h grievances that drive arming regardless.",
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
     "ask": "Why does Arms of country X [€ bn] change like this?",
     "object": {
      "type": "chart",
      "variable": "arms_x"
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
     "text": "Try these:\n\n1. Where does the race settle in the base run? Solve the two equilibrium equations to check.\n2. With fearful rivals, is m·n larger or smaller than a·b? What happens?\n3. With negative grievances, do the arms go to zero?"
    }
   ]
  }
 }
}
