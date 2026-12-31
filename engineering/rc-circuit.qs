{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rc-circuit",
 "title": "RC circuit: charging a capacitor",
 "version": 1,
 "field": "engineering",
 "description": "A battery charges a capacitor through a resistor; after five seconds the switch opens and the capacitor discharges. The model shows the RC time constant that sets the pace of every such circuit. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "capacitor_voltage"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Horowitz, P., & Hill, W. (2015). The Art of Electronics (3rd ed.), ch. 1.4. Cambridge University Press",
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
      "capacitor_voltage",
      "stock",
      "0",
      "charging",
      "",
      "",
      "Circuit",
      "V",
      "Voltage over the capacitor"
     ],
     [
      "source_voltage",
      "aux",
      "IF TIME < switch_off THEN battery ELSE 0",
      "",
      "",
      "",
      "Circuit",
      "V",
      "Battery voltage, 0 once the switch opens"
     ],
     [
      "current",
      "aux",
      "(source_voltage - capacitor_voltage) / resistance",
      "",
      "",
      "",
      "Circuit",
      "A",
      "Current through the resistor"
     ],
     [
      "charging",
      "flow",
      "current / capacitance",
      "",
      "",
      "",
      "Circuit",
      "V/s",
      "Change of the capacitor voltage"
     ],
     [
      "tau",
      "aux",
      "resistance * capacitance",
      "",
      "",
      "",
      "Circuit",
      "s",
      "Time constant R·C"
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
      "battery",
      9,
      "Battery voltage (V)"
     ],
     [
      "resistance",
      1000,
      "Resistance (Ω)"
     ],
     [
      "capacitance",
      0.0005,
      "Capacitance (F): τ = 0.5 s"
     ],
     [
      "switch_off",
      5,
      "Time the switch opens (s)"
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
  "big_c": {
   "of": "constants",
   "title": "Four times the capacitance",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "capacitance"
     },
     "column": "value",
     "value": 0.002,
     "was": 0.0005
    }
   ]
  }
 },
 "scenarios": {
  "big_c": {
   "title": "Four times the capacitance",
   "variants": [
    "big_c"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "rc-circuit",
  "title": "RC circuit: charging a capacitor",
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
    "id": "clock_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Times by the formula",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "tau_s",
     "expr": "resistance * capacitance"
    }
   },
   {
    "id": "clock",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Times by the formula",
    "inputs": {
     "data": "clock_1.data"
    },
    "params": {
     "name": "full",
     "expr": "5 * tau_s"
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
     "stop": 10,
     "dt": 0.001,
     "save_every": 50
    }
   },
   {
    "id": "ma",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Current in milliamperes, energy in millijoules",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "milli",
     "expr": "current * 1000"
    }
   },
   {
    "id": "ma_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the constants",
    "inputs": {
     "left": "ma.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "mj",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Energy in the capacitor",
    "inputs": {
     "data": "ma_k.data"
    },
    "params": {
     "name": "energy",
     "expr": "0.5 * capacitance * capacitor_voltage ** 2 * 1000"
    }
   },
   {
    "id": "mj_top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The highest voltage",
    "inputs": {
     "data": "mj.data"
    },
    "params": {
     "order_by": "capacitor_voltage",
     "n": 1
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
    "title": "Capacitor voltage and current",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "capacitor_voltage",
      "current",
      "source_voltage"
     ]
    }
   },
   {
    "id": "c_v",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Voltage, V",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "capacitor_voltage"
     ],
     "type": "line",
     "names": [
      {
       "column": "capacitor_voltage",
       "name": "Voltage, V"
      }
     ],
     "colours": [
      {
       "name": "capacitor_voltage",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Voltage of the capacitor, volts, per second"
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Current, mA",
    "inputs": {
     "data": "ma.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "milli"
     ],
     "type": "line",
     "names": [
      {
       "column": "milli",
       "name": "Current, mA"
      }
     ],
     "colours": [
      {
       "name": "milli",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Current, milliamperes, per second (below zero: it flows back)"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The current through the resistor is I = (V_source − V_C)/R and it charges the capacitor: dV_C/dt = I/C. The capacitor voltage approaches the source voltage exponentially with time constant τ = R·C: 63 % after one τ, 99 % after five. Discharging follows the same curve downward.\n\nRC circuits set timing in electronics, filter noise (a low-pass filter passes slow signals and damps fast ones) and are the electrical twin of the cooling cup and the bathtub: one stock with a balancing loop.\n\nReferences: Horowitz, P., & Hill, W. (2015). The Art of Electronics (3rd ed.), ch. 1.4. Cambridge University Press; Hambley, A. R. (2018). Electrical Engineering: Principles and Applications (7th ed.), ch. 4 (transients). Pearson\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The current through the resistor is I = (V_source − V_C)/R and it charges the capacitor: dV_C/dt = I/C. The capacitor voltage approaches the source voltage exponentially with time constant τ = R·C: 63 % after one τ, 99 % after five. Discharging follows the same curve downward.\n\nRC circuits set timing in electronics, filter noise (a low-pass filter passes slow signals and damps fast ones) and are the electrical twin of the cooling cup and the bathtub: one stock with a balancing loop.",
  "references": [
   "Horowitz, P., & Hill, W. (2015). The Art of Electronics (3rd ed.), ch. 1.4. Cambridge University Press",
   "Hambley, A. R. (2018). Electrical Engineering: Principles and Applications (7th ed.), ch. 4 (transients). Pearson"
  ],
  "exercises": [
   "Read the voltage after one τ (0.5 s). Is it 63 % of 9 V?",
   "With four times the capacitance, is the capacitor full when the switch opens?",
   "How does the current change while charging, and why?"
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
    "id": "resistance",
    "label": "Resistance",
    "cell": {
     "data": "constants",
     "row": {
      "name": "resistance"
     },
     "column": "value"
    },
    "min": 100,
    "max": 5000,
    "step": 100,
    "unit": "Ω",
    "note": "A narrower pipe."
   },
   {
    "id": "capacitance",
    "label": "Capacitance",
    "cell": {
     "data": "constants",
     "row": {
      "name": "capacitance"
     },
     "column": "value"
    },
    "min": 0.0001,
    "max": 0.002,
    "step": 0.0001,
    "unit": "F",
    "note": "A larger bucket. 0.0005 farad is 500 microfarad."
   },
   {
    "id": "battery",
    "label": "Battery",
    "cell": {
     "data": "constants",
     "row": {
      "name": "battery"
     },
     "column": "value"
    },
    "min": 1.5,
    "max": 24,
    "step": 0.5,
    "unit": "V",
    "note": "Start value 9."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# A bucket for electricity\n\n*This example was made with AI. It is for educational purposes only.*\n\nA capacitor stores electric charge. Connect it to a battery of {{k_row.battery | decimals 0 | thousands}} volts through a resistor and it fills up: fast at first, then ever more slowly. After five seconds you open the switch and it runs empty again. This simple pair sets the time in blinking lights, camera flashes and pacemakers.\n\n**What you learn here:** what a time constant is, and why a bathtub, a cup of coffee and a capacitor obey the same formula."
   },
   {
    "type": "chart",
    "step": "c_v"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "text",
    "text": "Current flows mostly in the first moment. Once the capacitor is full, nothing flows any more, although the battery is still connected."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThink of water. The battery is a high tank, the capacitor a bucket, the resistor a narrow pipe between them. The larger the difference in level, the faster it flows:\n\n**current = (voltage of the battery − voltage of the capacitor) ÷ resistance**\n\nThe current fills the capacitor, the difference gets smaller, and so does the current. That is why the curve flattens.\n\nHow fast it goes depends on resistance × capacitance. That number is a time, the **time constant τ** (tau): here {{clock.tau_s | decimals 1 | thousands}} seconds. After one τ the capacitor is 63% full, after five τ over 99%."
   },
   {
    "type": "text",
    "text": "## Build your own timer\n\nPredict first, then move the sliders.\n\n1. Make the resistance twice as large. What happens to the time, and what to the final voltage?\n2. Now use a stronger battery. Does the capacitor fill up sooner?\n3. Make a timer with a τ of 2 seconds. In how many ways can you do that?"
   },
   {
    "type": "sliders",
    "text": "**Time constant τ:** {{clock.tau_s | decimals 2 | thousands}} s, with your choices **{{clock.tau_s | choices | decimals 2 | thousands}} s**\n\n**Practically full (or empty) after:** {{clock.full | decimals 1 | thousands}} s, with your choices **{{clock.full | choices | decimals 1 | thousands}} s**\n\n**Highest voltage:** {{mj_top.capacitor_voltage | decimals 1 | thousands}} V, with your choices **{{mj_top.capacitor_voltage | choices | decimals 1 | thousands}} V**\n\n**Most energy in the capacitor:** {{mj_top.energy | decimals 1 | thousands}} mJ, with your choices **{{mj_top.energy | choices | decimals 1 | thousands}} mJ**"
   },
   {
    "type": "chart",
    "step": "c_v"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nOnly resistance × capacitance decides the time. A stronger battery makes everything larger, but not faster. Twice the resistance and half the capacitance gives exactly the same curve for the voltage."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 1,000 Ω × 0.0005 F. *(0.5 s.)*\n2. **By hand:** the first current with 9 V and 1,000 Ω. *(9 mA.)*\n3. **By hand:** the energy: ½ × 0.0005 × 9². *(0.020 J, 20 mJ.)*\n4. **Do it:** make a small hole in a plastic bottle, fill it and measure the level every ten seconds. Is it the same curve? *(Almost: a leaking bottle follows a slightly different rule.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal capacitors leak a little and their value may be 20% off. The battery has a resistance of its own too. For slow circuits such as this one that hardly matters."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Kirchhoff, G. (1845). Ueber den Durchgang eines elektrischen Stromes durch eine Ebene. *Annalen der Physik*, 140, 497–514. The rules for currents and voltages in a circuit.\n\n**The theory**\n\n- OpenStax University Physics, [RC circuits](https://openstax.org/books/university-physics-volume-2/pages/10-5-rc-circuits). With the blinking light as an example.\n\n**Going further**\n\n- OpenStax College Physics, [Circuits with resistors and capacitors](https://openstax.org/books/college-physics-2e/pages/21-6-dc-circuits-containing-resistors-and-capacitors). With the pacemaker.\n- Horowitz, P., & Hill, W. (2015). *The Art of Electronics* (3rd ed.), chapter 1. Cambridge University Press."
   }
  ],
  "questions": [
   {
    "question": "Then why not simply use a battery?",
    "answer": "A battery gives its energy slowly. A capacitor can give everything at once. A camera flash fills one in seconds and empties it in a thousandth of a second."
   },
   {
    "question": "How do you hear this?",
    "answer": "In the tone control of an amplifier. Fast swings do not have time to fill the capacitor, slow ones do. So it lets low tones through and dampens the high ones: a filter."
   },
   {
    "question": "Is there danger in a capacitor?",
    "answer": "Yes, in large ones. They can still be full after the plug has been pulled out. Never open the power supply of a television or a microwave oven."
   }
  ],
  "tour": {
   "title": "RC circuit: charging a capacitor: a short tour",
   "steps": [
    {
     "title": "RC circuit: charging a capacitor",
     "text": "A battery charges a capacitor through a resistor; after five seconds the switch opens and the capacitor discharges. The model shows the RC time constant that sets the pace of every such circuit.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The current through the resistor is I = (V_source − V_C)/R and it charges the capacitor: dV_C/dt = I/C. The capacitor voltage approaches the source voltage exponentially with time constant τ = R·C: 63 % after one τ, 99 % after five. Discharging follows the same curve downward.",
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
     "ask": "Why does Voltage over the capacitor [V] change like this?",
     "object": {
      "type": "chart",
      "variable": "capacitor_voltage"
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
     "text": "Try these:\n\n1. Read the voltage after one τ (0.5 s). Is it 63 % of 9 V?\n2. With four times the capacitance, is the capacitor full when the switch opens?\n3. How does the current change while charging, and why?"
    }
   ]
  }
 }
}
