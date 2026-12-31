{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "reaction-order",
 "title": "Reaction kinetics: first and second order",
 "version": 1,
 "field": "chemistry",
 "description": "The same starting concentration reacts away by a first-order and a second-order rate law. The model shows half-lives, why order matters, and how to tell the order from data. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "a_first"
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
      "a_first",
      "stock",
      "a0",
      "",
      "rate_first",
      "",
      "First order",
      "mol/L",
      "[A], first order"
     ],
     [
      "rate_first",
      "flow",
      "k1 * a_first",
      "",
      "",
      "",
      "First order",
      "mol/(L·min)",
      "Rate k₁·[A]"
     ],
     [
      "ln_a_first",
      "aux",
      "LN(a_first)",
      "",
      "",
      "",
      "First order",
      "",
      "ln[A]: straight for first order"
     ],
     [
      "a_second",
      "stock",
      "a0",
      "",
      "rate_second",
      "",
      "Second order",
      "mol/L",
      "[A], second order"
     ],
     [
      "rate_second",
      "flow",
      "k2 * a_second ^ 2",
      "",
      "",
      "",
      "Second order",
      "mol/(L·min)",
      "Rate k₂·[A]²"
     ],
     [
      "inverse_a_second",
      "aux",
      "1 / a_second",
      "",
      "",
      "",
      "Second order",
      "L/mol",
      "1/[A]: straight for second order"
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
      "Starting concentration (mol/L)"
     ],
     [
      "k1",
      0.1,
      "First-order rate constant (1/min)"
     ],
     [
      "k2",
      0.1,
      "Second-order rate constant (L/(mol·min))"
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
  "dilute": {
   "of": "constants",
   "title": "Start at 0.2 mol/L",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "a0"
     },
     "column": "value",
     "value": 0.2,
     "was": 1.0
    }
   ]
  }
 },
 "scenarios": {
  "dilute": {
   "title": "Start at 0.2 mol/L",
   "variants": [
    "dilute"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "reaction-order",
  "title": "Reaction kinetics: first and second order",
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
    "id": "half_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half-lives by the formula",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "first",
     "expr": "0.693147 / k1"
    }
   },
   {
    "id": "half",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half-lives by the formula",
    "inputs": {
     "data": "half_1.data"
    },
    "params": {
     "name": "second",
     "expr": "1 / (k2 * a0)"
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
    "title": "First- and second-order decay",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a_first",
      "a_second",
      "ln_a_first",
      "inverse_a_second"
     ]
    }
   },
   {
    "id": "c_inv",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "1 divided by A",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "inverse_a_second"
     ],
     "type": "line",
     "names": [
      {
       "column": "inverse_a_second",
       "name": "1 divided by A"
      }
     ],
     "colours": [
      {
       "name": "inverse_a_second",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Second order: 1 divided by A is a straight line"
    }
   },
   {
    "id": "c_ln",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Logarithm of A",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "ln_a_first"
     ],
     "type": "line",
     "names": [
      {
       "column": "ln_a_first",
       "name": "Logarithm of A"
      }
     ],
     "colours": [
      {
       "name": "ln_a_first",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "First order: the logarithm of A is a straight line"
    }
   },
   {
    "id": "c_2",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Second order, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a_second"
     ],
     "type": "line",
     "names": [
      {
       "column": "a_second",
       "name": "Second order, mol/L"
      }
     ],
     "colours": [
      {
       "name": "a_second",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Second order: what is left, mol/L, per minute"
    }
   },
   {
    "id": "c_1",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "First order, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a_first"
     ],
     "type": "line",
     "names": [
      {
       "column": "a_first",
       "name": "First order, mol/L"
      }
     ],
     "colours": [
      {
       "name": "a_first",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "First order: what is left, mol/L, per minute"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The two reactions",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a_first",
      "a_second"
     ],
     "type": "lines",
     "names": [
      {
       "column": "a_first",
       "name": "Falls apart by itself"
      },
      {
       "column": "a_second",
       "name": "Needs a partner"
      }
     ],
     "colours": [
      {
       "name": "a_first",
       "colour": "blue"
      },
      {
       "name": "a_second",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "What is left, mol/L, per minute"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A rate law says how fast a reactant disappears. First order: rate = k₁·[A], so [A] falls exponentially and the half-life ln 2 / k₁ is the same at every concentration (radioactive decay, many decompositions). Second order: rate = k₂·[A]², so 1/[A] grows linearly and every half-life is twice as long as the one before (2 A → products, many gas reactions).\n\nIn the lab the order is found by plotting ln[A] or 1/[A] against time: the straight one wins. The model computes both transforms so you can check.\n\nReferences: Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press; Arrhenius, S. (1889). Über die Reaktionsgeschwindigkeit bei der Inversion von Rohrzucker durch Säuren. Zeitschrift für physikalische Chemie, 4, 226–248; Houston, P. L. (2001). Chemical Kinetics and Reaction Dynamics, ch. 2. McGraw-Hill\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A rate law says how fast a reactant disappears. First order: rate = k₁·[A], so [A] falls exponentially and the half-life ln 2 / k₁ is the same at every concentration (radioactive decay, many decompositions). Second order: rate = k₂·[A]², so 1/[A] grows linearly and every half-life is twice as long as the one before (2 A → products, many gas reactions).\n\nIn the lab the order is found by plotting ln[A] or 1/[A] against time: the straight one wins. The model computes both transforms so you can check.",
  "references": [
   "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
   "Arrhenius, S. (1889). Über die Reaktionsgeschwindigkeit bei der Inversion von Rohrzucker durch Säuren. Zeitschrift für physikalische Chemie, 4, 226–248",
   "Houston, P. L. (2001). Chemical Kinetics and Reaction Dynamics, ch. 2. McGraw-Hill"
  ],
  "exercises": [
   "Read the first two half-lives of each reaction. Which stays the same?",
   "Start at 0.2 mol/L. Which reaction slows down most, and why?",
   "Which of ln[A] and 1/[A] is a straight line for each order?"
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
    "id": "a0",
    "label": "Amount at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "a0"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 3,
    "step": 0.1,
    "unit": "mol/L",
    "note": "The same for both reactions."
   },
   {
    "id": "k1",
    "label": "Speed constant, first order",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k1"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.5,
    "step": 0.02,
    "unit": "per minute",
    "note": "Start value 0.1."
   },
   {
    "id": "k2",
    "label": "Speed constant, second order",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k2"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.5,
    "step": 0.02,
    "unit": "L/mol a minute",
    "note": "Start value 0.1."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Alone or in pairs\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo substances start at the same amount and react away. Both start equally fast. After an hour one is all but gone, and of the other {{sim.data.a_second | time = last | percent | decimals 0 | thousands}} is still there. The difference: one falls apart by itself, the other needs a partner.\n\n**What you learn here:** what the order of a reaction is, and how chemists read it from a straight line."
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "## How the model works\n\n**First order:** each molecule falls apart by itself. Half as many molecules, half as many that fall apart:\n\n**speed = k₁ × A**\n\n**Second order:** two molecules have to meet. Half as many molecules, and each one also meets half as many others. So the speed becomes four times as small:\n\n**speed = k₂ × A × A**\n\nThat is why the second one drags on. The fewer there are, the harder it is to find a partner."
   },
   {
    "type": "text",
    "text": "## Change the start\n\nPredict first, then move the sliders.\n\n1. Start with twice as much. Which reaction now takes just as long to lose half, and which one gets faster?\n2. Start with only 0.1. Which reaction hardly moves?\n3. Look at the two straight lines. What does the slope tell you when you change a speed constant?"
   },
   {
    "type": "sliders",
    "text": "**First order, half is gone after:** {{half.first | decimals 1 | thousands}} minutes, with your choices **{{half.first | choices | decimals 1 | thousands}} minutes**\n\n**Second order, half is gone after:** {{half.second | decimals 1 | thousands}} minutes, with your choices **{{half.second | choices | decimals 1 | thousands}} minutes**\n\n**Second order, left after an hour:** {{sim.data.a_second | time = last | decimals 2 | thousands}} mol/L, with your choices **{{sim.data.a_second | time = last | choices | decimals 2 | thousands}} mol/L**"
   },
   {
    "type": "chart",
    "step": "c_1"
   },
   {
    "type": "chart",
    "step": "c_2"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith first order the half-life is always the same, however much there is. With second order it takes longer the less there is. After each halving the next one takes twice as long."
   },
   {
    "type": "text",
    "text": "**How do you find out which one it is?** You measure how much is left, and plot it in two ways. The one that gives a straight line wins."
   },
   {
    "type": "chart",
    "step": "c_ln"
   },
   {
    "type": "chart",
    "step": "c_inv"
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
    "text": "## Work it out yourself\n\n1. **By hand:** the half-life of the first order: ln 2 ÷ 0.1. *(6.9 minutes.)*\n2. **By hand:** second order: 1 ÷ (k₂ × start). *(10 minutes with a start of 1, 5 minutes with 2.)*\n3. **By hand:** you measure 0.80, 0.67, 0.57 and 0.50 after 2.5, 5, 7.5 and 10 minutes, from 1. Which order is it? *(1 ÷ A gives 1.25, 1.5, 1.75 and 2: a straight line, second order.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal reactions often have several steps, and then the order can be a fraction or change along the way. The reverse reaction is also missing here."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Wilhelmy, L. (1850). Ueber das Gesetz, nach welchem die Einwirkung der Säuren auf den Rohrzucker stattfindet. *Annalen der Physik*, 157, 413–428. The first rate law.\n\n**The theory**\n\n- LibreTexts Chemistry, [Integrated rate laws](https://chem.libretexts.org/Bookshelves/General_Chemistry/Chemistry_2e_%28OpenStax%29/12%3A_Kinetics/12.05%3A_Integrated_Rate_Laws).\n- OpenStax Chemistry, [The equations of this chapter in a row](https://openstax.org/books/chemistry-2e/pages/12-key-equations).\n\n**Going further**\n\n- Atkins, P., de Paula, J., & Keeler, J. (2018). *Physical Chemistry* (11th ed.), chapter 17. Oxford University Press.\n- Arrhenius, S. (1889). Über die Reaktionsgeschwindigkeit bei der Inversion von Rohrzucker durch Säuren. *Zeitschrift für physikalische Chemie*, 4, 226–248. How the speed depends on the temperature."
   }
  ],
  "questions": [
   {
    "question": "Why is a half-life a good idea for radioactive waste but not for every reaction?",
    "answer": "Atoms decay by themselves: first order, one fixed half-life. For a reaction in pairs you would have to say how much there was at the start."
   },
   {
    "question": "Does the order follow from the reaction equation?",
    "answer": "No. It depends on what happens in the slowest step, and you can only find that by measuring."
   },
   {
    "question": "What does temperature do?",
    "answer": "It makes the constants larger, often two to three times for every ten degrees. The order stays the same."
   }
  ],
  "tour": {
   "title": "Reaction kinetics: first and second order: a short tour",
   "steps": [
    {
     "title": "Reaction kinetics: first and second order",
     "text": "The same starting concentration reacts away by a first-order and a second-order rate law. The model shows half-lives, why order matters, and how to tell the order from data.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A rate law says how fast a reactant disappears. First order: rate = k₁·[A], so [A] falls exponentially and the half-life ln 2 / k₁ is the same at every concentration (radioactive decay, many decompositions). Second order: rate = k₂·[A]², so 1/[A] grows linearly and every half-life is twice as long as the one before (2 A → products, many gas reactions).",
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
     "ask": "Why does [A], first order [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "a_first"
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
     "text": "Try these:\n\n1. Read the first two half-lives of each reaction. Which stays the same?\n2. Start at 0.2 mol/L. Which reaction slows down most, and why?\n3. Which of ln[A] and 1/[A] is a straight line for each order?"
    }
   ]
  }
 }
}
