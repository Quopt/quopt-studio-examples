{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "chemical-equilibrium",
 "title": "Chemical equilibrium and Le Chatelier",
 "version": 1,
 "field": "chemistry",
 "description": "A reaction A ⇌ B runs both ways until the forward and backward rates are equal. Halfway, extra A is added and the equilibrium shifts back. The model shows dynamic equilibrium and Le Chatelier's principle. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "a"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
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
      "a",
      "stock",
      "a0",
      "addition",
      "forward",
      "",
      "Reaction",
      "mol/L",
      "[A]"
     ],
     [
      "b",
      "stock",
      "0",
      "forward",
      "",
      "",
      "Reaction",
      "mol/L",
      "[B]"
     ],
     [
      "forward",
      "flow",
      "kf * a - kb * b",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·min)",
      "Net reaction: forward minus backward"
     ],
     [
      "addition",
      "flow",
      "IF TIME >= add_time AND TIME < add_time + 1 THEN extra_a ELSE 0",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·min)",
      "Extra A poured in during one minute"
     ],
     [
      "ratio",
      "aux",
      "b / MAX(a, 0.000001)",
      "",
      "",
      "",
      "Reaction",
      "",
      "[B]/[A]: tends to K"
     ],
     [
      "k_equilibrium",
      "aux",
      "kf / kb",
      "",
      "",
      "",
      "Reaction",
      "",
      "Equilibrium constant K = k_f/k_b"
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
      "a0",
      1.0,
      "Starting [A] (mol/L)"
     ],
     [
      "kf",
      0.3,
      "Forward rate constant (1/min)"
     ],
     [
      "kb",
      0.1,
      "Backward rate constant (1/min)"
     ],
     [
      "add_time",
      30,
      "Minute at which A is added"
     ],
     [
      "extra_a",
      0.5,
      "A added (mol/L)"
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
  "catalyst": {
   "of": "constants",
   "title": "With a catalyst (both ways 3 times faster)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "kf"
     },
     "column": "value",
     "value": 0.9,
     "was": 0.3
    },
    {
     "match": {
      "name": "kb"
     },
     "column": "value",
     "value": 0.3,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "catalyst": {
   "title": "With a catalyst (both ways 3 times faster)",
   "variants": [
    "catalyst"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "chemical-equilibrium",
  "title": "Chemical equilibrium and Le Chatelier",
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
     "stop": 60,
     "dt": 0.05,
     "save_every": 6
    }
   },
   {
    "id": "rate_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the constants",
    "inputs": {
     "left": "sim.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "rates_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Both directions apart",
    "inputs": {
     "data": "rate_k.data"
    },
    "params": {
     "name": "there",
     "expr": "kf * a"
    }
   },
   {
    "id": "rates",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Both directions apart",
    "inputs": {
     "data": "rates_1.data"
    },
    "params": {
     "name": "back",
     "expr": "kb * b"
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
    "title": "Equilibrium, disturbed at minute 30",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a",
      "b",
      "ratio"
     ]
    }
   },
   {
    "id": "c_ratio",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "B divided by A",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "ratio"
     ],
     "type": "line",
     "names": [
      {
       "column": "ratio",
       "name": "B divided by A"
      }
     ],
     "colours": [
      {
       "name": "ratio",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "B divided by A: it returns to the same number"
    }
   },
   {
    "id": "c_b",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "B, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "b"
     ],
     "type": "line",
     "names": [
      {
       "column": "b",
       "name": "B, mol/L"
      }
     ],
     "colours": [
      {
       "name": "b",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration of B, mol/L, per minute"
    }
   },
   {
    "id": "c_a",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "A, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a"
     ],
     "type": "line",
     "names": [
      {
       "column": "a",
       "name": "A, mol/L"
      }
     ],
     "colours": [
      {
       "name": "a",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration of A, mol/L, per minute"
    }
   },
   {
    "id": "c_ab",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "A and B",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a",
      "b"
     ],
     "type": "lines",
     "names": [
      {
       "column": "a",
       "name": "A"
      },
      {
       "column": "b",
       "name": "B"
      }
     ],
     "colours": [
      {
       "name": "a",
       "colour": "blue"
      },
      {
       "name": "b",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration, mol/L, per minute"
    }
   },
   {
    "id": "c_rates",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed in both directions",
    "inputs": {
     "data": "rates.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "there",
      "back"
     ],
     "type": "lines",
     "names": [
      {
       "column": "there",
       "name": "A to B"
      },
      {
       "column": "back",
       "name": "B to A"
      }
     ],
     "colours": [
      {
       "name": "there",
       "colour": "blue"
      },
      {
       "name": "back",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Speed of the reaction, mol/L a minute"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In A ⇌ B the forward rate k_f·[A] and the backward rate k_b·[B] meet at equilibrium, where [B]/[A] = K = k_f/k_b (Guldberg and Waage's law of mass action). Equilibrium is dynamic: both reactions go on at the same speed.\n\nLe Chatelier (1884): a system at equilibrium that is disturbed shifts to undo part of the disturbance. Adding A makes the forward reaction faster until the ratio is K again; part, not all, of the added A turns into B.\n\nReferences: Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press; Guldberg, C. M., & Waage, P. (1864). Studier over Affiniteten. Forhandlinger i Videnskabs-Selskabet i Christiania; Le Chatelier, H. L. (1884). Sur un énoncé général des lois des équilibres chimiques. Comptes Rendus, 99, 786–789\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In A ⇌ B the forward rate k_f·[A] and the backward rate k_b·[B] meet at equilibrium, where [B]/[A] = K = k_f/k_b (Guldberg and Waage's law of mass action). Equilibrium is dynamic: both reactions go on at the same speed.\n\nLe Chatelier (1884): a system at equilibrium that is disturbed shifts to undo part of the disturbance. Adding A makes the forward reaction faster until the ratio is K again; part, not all, of the added A turns into B.",
  "references": [
   "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
   "Guldberg, C. M., & Waage, P. (1864). Studier over Affiniteten. Forhandlinger i Videnskabs-Selskabet i Christiania",
   "Le Chatelier, H. L. (1884). Sur un énoncé général des lois des équilibres chimiques. Comptes Rendus, 99, 786–789"
  ],
  "exercises": [
   "What is [B]/[A] just before minute 30, and long after? Compare with K.",
   "Of the 0.5 mol/L A added, how much ends up as B?",
   "Does a catalyst change the equilibrium, or only how fast it is reached?"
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
    "id": "kf",
    "label": "Speed constant from A to B",
    "cell": {
     "data": "constants",
     "row": {
      "name": "kf"
     },
     "column": "value"
    },
    "min": 0.05,
    "max": 1,
    "step": 0.05,
    "unit": "per minute",
    "note": "Start value 0.3."
   },
   {
    "id": "kb",
    "label": "Speed constant from B to A",
    "cell": {
     "data": "constants",
     "row": {
      "name": "kb"
     },
     "column": "value"
    },
    "min": 0.05,
    "max": 1,
    "step": 0.05,
    "unit": "per minute",
    "note": "Start value 0.1."
   },
   {
    "id": "extra_a",
    "label": "A that is poured in at minute 30",
    "cell": {
     "data": "constants",
     "row": {
      "name": "extra_a"
     },
     "column": "value"
    },
    "min": 0,
    "max": 2,
    "step": 0.1,
    "unit": "mol/L",
    "note": "In one minute."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Push it, and it pushes back\n\n*This example was made with AI. It is for educational purposes only.*\n\nSubstance A turns into B, but B also turns back into A. After a while nothing seems to happen any more: {{sim.data.b | time = 27 | decimals 2 | thousands}} mol/L of B and {{sim.data.a | time = 27 | decimals 2 | thousands}} of A. Then, at minute {{k_row.add_time | decimals 0 | thousands}}, someone pours in more A. What does the mixture do with it?\n\n**What you learn here:** what chemical equilibrium is, why it only looks as if nothing happens, and how you can shift it."
   },
   {
    "type": "chart",
    "step": "c_ab"
   },
   {
    "type": "chart",
    "step": "c_rates"
   },
   {
    "type": "text",
    "text": "Look at the second chart. At equilibrium the reaction has not stopped. A turns into B just as fast as B turns back into A, so you see no change."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach direction has its own speed. It depends on how much there is to react:\n\n- **A to B** = k₁ × amount of A\n- **B to A** = k₂ × amount of B\n\nAt first there is only A, so it all goes to B. The more B there is, the more turns back. At some point both speeds are equal. Then **B ÷ A = k₁ ÷ k₂**. This number is called the **equilibrium constant K**. Here it is {{sim.data.k_equilibrium | time = last | decimals 1 | thousands}}.\n\nPour in more A and the ratio is no longer right. More A reacts to B until the ratio is K again. Henry Le Chatelier wrote it down as a rule: a system in equilibrium works against the disturbance."
   },
   {
    "type": "text",
    "text": "## Disturb it yourself\n\nPredict first, then move the sliders.\n\n1. Pour in 2 mol/L of A. Does all of it turn into B? How much of it stays A?\n2. Make both speed constants twice as large. What changes, and what does not? That is what a **catalyst** does.\n3. Make the two constants equal. What is B ÷ A now?"
   },
   {
    "type": "sliders",
    "text": "**Equilibrium constant K:** {{sim.data.k_equilibrium | time = last | decimals 2 | thousands}}, with your choices **{{sim.data.k_equilibrium | time = last | choices | decimals 2 | thousands}}**\n\n**A at the end:** {{sim.data.a | time = last | decimals 2 | thousands}} mol/L, with your choices **{{sim.data.a | time = last | choices | decimals 2 | thousands}} mol/L**\n\n**B at the end:** {{sim.data.b | time = last | decimals 2 | thousands}} mol/L, with your choices **{{sim.data.b | time = last | choices | decimals 2 | thousands}} mol/L**"
   },
   {
    "type": "chart",
    "step": "c_a"
   },
   {
    "type": "chart",
    "step": "c_b"
   },
   {
    "type": "chart",
    "step": "c_ratio"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWhatever you pour in, the ratio B ÷ A returns to K. Only a part of the extra A turns into B, so the disturbance is weakened but not undone. A catalyst gets you to the equilibrium faster but does not move it."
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
    "text": "## Work it out yourself\n\n1. **By hand:** K = 3 and there is 1 mol/L in total. How much is A? *(0.25.)*\n2. **By hand:** you add 0.5 mol/L of A. How much of that becomes B? *(Three quarters: 0.375.)*\n3. **Do it:** play it with two people and forty coins. One passes on 30% of their pile each turn, the other 10%. When does the size of the piles stop changing?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe temperature stays the same here. Real reactions give off or take up heat, and that shifts K. Most reactions also have more than one substance on each side, and then the formula for K has more parts."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Guldberg, C. M., & Waage, P. (1864). Studier over Affiniteten. *Forhandlinger i Videnskabs-Selskabet i Christiania*.\n- Le Chatelier, H. L. (1884). Sur un énoncé général des lois des équilibres chimiques. *Comptes Rendus*, 99, 786–789.\n\n**The theory**\n\n- OpenStax Chemistry, [Shifting equilibria: Le Châtelier's principle](https://openstax.org/books/chemistry-2e/pages/13-3-shifting-equilibria-le-chateliers-principle).\n\n**Going further**\n\n- Atkins, P., de Paula, J., & Keeler, J. (2018). *Physical Chemistry* (11th ed.), chapter 17. Oxford University Press. How the speeds of both directions fix the equilibrium."
   }
  ],
  "questions": [
   {
    "question": "If a catalyst does not shift the equilibrium, what use is it?",
    "answer": "Time. A factory that waits a year for its product goes broke. For ammonia a catalyst makes the reaction fast enough at a temperature where the equilibrium is still good."
   },
   {
    "question": "How do you get more B then?",
    "answer": "Take B away as soon as it is made. The reaction keeps trying to restore the ratio and so keeps making B. Or change the temperature: that changes K itself."
   },
   {
    "question": "Does your body do this too?",
    "answer": "All the time. Oxygen binds to the haemoglobin in your blood in the lungs, where there is much of it, and lets go in your muscles, where there is little. The same reaction, shifted."
   }
  ],
  "tour": {
   "title": "Chemical equilibrium and Le Chatelier: a short tour",
   "steps": [
    {
     "title": "Chemical equilibrium and Le Chatelier",
     "text": "A reaction A ⇌ B runs both ways until the forward and backward rates are equal. Halfway, extra A is added and the equilibrium shifts back. The model shows dynamic equilibrium and Le Chatelier's principle.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In A ⇌ B the forward rate k_f·[A] and the backward rate k_b·[B] meet at equilibrium, where [B]/[A] = K = k_f/k_b (Guldberg and Waage's law of mass action). Equilibrium is dynamic: both reactions go on at the same speed.",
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
     "ask": "Why does [A] [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "a"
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
     "text": "Try these:\n\n1. What is [B]/[A] just before minute 30, and long after? Compare with K.\n2. Of the 0.5 mol/L A added, how much ends up as B?\n3. Does a catalyst change the equilibrium, or only how fast it is reached?"
    }
   ]
  }
 }
}
