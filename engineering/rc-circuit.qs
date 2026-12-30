{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rc-circuit",
 "title": "RC circuit: charging a capacitor",
 "version": 1,
 "field": "engineering",
 "description": "A battery charges a capacitor through a resistor; after five seconds the switch opens and the capacitor discharges. The model shows the RC time constant that sets the pace of every such circuit.",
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
