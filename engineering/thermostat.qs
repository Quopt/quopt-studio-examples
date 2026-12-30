{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "thermostat",
 "title": "Thermostat: on-off and proportional control",
 "version": 1,
 "field": "engineering",
 "description": "A house loses heat to the cold outside and a heater keeps it warm. An on-off thermostat makes the temperature saw around the setpoint; a proportional controller is smooth but settles below it.",
 "assistant": {
  "main_variable": "temperature"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Åström, K. J., & Murray, R. M. (2021). Feedback Systems: An Introduction for Scientists and Engineers (2nd ed.). Princeton University Press, ch. 1 and 10 (PID control)",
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
      "temperature",
      "stock",
      "15",
      "heat_balance",
      "",
      "",
      "House",
      "°C",
      "Indoor temperature"
     ],
     [
      "outside",
      "aux",
      "outdoor(TIME)",
      "",
      "",
      "",
      "Weather",
      "°C",
      "Outdoor temperature over the day"
     ],
     [
      "error",
      "aux",
      "setpoint - temperature",
      "",
      "",
      "",
      "Control",
      "°C",
      "Setpoint minus temperature"
     ],
     [
      "switch_state",
      "stock",
      "1",
      "toggle",
      "",
      "",
      "Control",
      "",
      "Thermostat switch: 1 on, 0 off"
     ],
     [
      "wanted_state",
      "aux",
      "IF temperature < setpoint - band THEN 1 ELSE IF temperature > setpoint + band THEN 0 ELSE switch_state",
      "",
      "",
      "",
      "Control",
      "",
      "Switch on below the band, off above it, else keep"
     ],
     [
      "toggle",
      "flow",
      "(wanted_state - switch_state) / DT",
      "",
      "",
      "",
      "Control",
      "1/hour",
      "Flips the switch within one time step"
     ],
     [
      "on_off_power",
      "aux",
      "max_power * switch_state",
      "",
      "",
      "",
      "Control",
      "kW",
      "Power of an on-off thermostat"
     ],
     [
      "proportional_power",
      "aux",
      "MIN(max_power, MAX(0, gain * error))",
      "",
      "",
      "",
      "Control",
      "kW",
      "Power of a proportional controller"
     ],
     [
      "heater",
      "aux",
      "IF mode = 1 THEN on_off_power ELSE proportional_power",
      "",
      "",
      "",
      "Control",
      "kW",
      "Heater power in use"
     ],
     [
      "heat_loss",
      "aux",
      "(temperature - outside) / insulation",
      "",
      "",
      "",
      "House",
      "kW",
      "Heat lost to the outside"
     ],
     [
      "heat_balance",
      "flow",
      "(heater - heat_loss) / heat_capacity",
      "",
      "",
      "",
      "House",
      "°C/hour",
      "Change of indoor temperature"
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
      "setpoint",
      20,
      "Desired indoor temperature (°C)"
     ],
     [
      "max_power",
      10,
      "Largest heater power (kW)"
     ],
     [
      "gain",
      2,
      "Proportional gain (kW per °C)"
     ],
     [
      "band",
      0.5,
      "Dead band of the thermostat around the setpoint (°C)"
     ],
     [
      "insulation",
      4,
      "Thermal resistance (°C per kW)"
     ],
     [
      "heat_capacity",
      5,
      "Heat capacity of the house (kWh per °C)"
     ],
     [
      "mode",
      1,
      "1 = on-off thermostat, 2 = proportional controller"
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
    "rows": [
     [
      "outdoor",
      0,
      2
     ],
     [
      "outdoor",
      4,
      0
     ],
     [
      "outdoor",
      8,
      2
     ],
     [
      "outdoor",
      12,
      7
     ],
     [
      "outdoor",
      16,
      8
     ],
     [
      "outdoor",
      20,
      5
     ],
     [
      "outdoor",
      24,
      2
     ],
     [
      "outdoor",
      28,
      0
     ],
     [
      "outdoor",
      32,
      2
     ],
     [
      "outdoor",
      36,
      7
     ],
     [
      "outdoor",
      40,
      8
     ],
     [
      "outdoor",
      44,
      5
     ],
     [
      "outdoor",
      48,
      2
     ]
    ]
   }
  }
 },
 "variants": {
  "proportional": {
   "of": "constants",
   "title": "Proportional controller",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "mode"
     },
     "column": "value",
     "value": 2,
     "was": 1
    }
   ]
  },
  "strong_p": {
   "of": "constants",
   "title": "Proportional, gain 8",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "mode"
     },
     "column": "value",
     "value": 2,
     "was": 1
    },
    {
     "match": {
      "name": "gain"
     },
     "column": "value",
     "value": 8,
     "was": 2
    }
   ]
  }
 },
 "scenarios": {
  "proportional": {
   "title": "Proportional controller",
   "variants": [
    "proportional"
   ]
  },
  "strong_p": {
   "title": "Proportional, gain 8",
   "variants": [
    "strong_p"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "thermostat",
  "title": "Thermostat: on-off and proportional control",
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
     "stop": 48,
     "dt": 0.01,
     "save_every": 24
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Indoor temperature and heater power",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "temperature",
      "heater",
      "outside"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The house is a stock of heat: dT/dt = (heating − (T − T_out)/R)/C, with R the insulation and C the heat capacity. A thermostat closes the loop.\n\nOn-off (bang-bang) control switches full power on below the setpoint and off above it, with a small dead band so it does not switch every second: simple and robust, but the temperature oscillates and the heater switches often. Proportional control sets the power to K·(setpoint − T): smooth, but it leaves a steady-state error because some error is needed to keep the heater running. Integral action (see the cruise control) removes that error.\n\nReferences: Åström, K. J., & Murray, R. M. (2021). Feedback Systems: An Introduction for Scientists and Engineers (2nd ed.). Princeton University Press, ch. 1 and 10 (PID control); Franklin, G. F., Powell, J. D., & Emami-Naeini, A. (2019). Feedback Control of Dynamic Systems (8th ed.), ch. 4. Pearson\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The house is a stock of heat: dT/dt = (heating − (T − T_out)/R)/C, with R the insulation and C the heat capacity. A thermostat closes the loop.\n\nOn-off (bang-bang) control switches full power on below the setpoint and off above it, with a small dead band so it does not switch every second: simple and robust, but the temperature oscillates and the heater switches often. Proportional control sets the power to K·(setpoint − T): smooth, but it leaves a steady-state error because some error is needed to keep the heater running. Integral action (see the cruise control) removes that error.",
  "references": [
   "Åström, K. J., & Murray, R. M. (2021). Feedback Systems: An Introduction for Scientists and Engineers (2nd ed.). Princeton University Press, ch. 1 and 10 (PID control)",
   "Franklin, G. F., Powell, J. D., & Emami-Naeini, A. (2019). Feedback Control of Dynamic Systems (8th ed.), ch. 4. Pearson"
  ],
  "exercises": [
   "With on-off control, how far does the temperature move around 20 °C?",
   "With the proportional controller, how far below 20 °C does the house settle? Does a higher gain help?",
   "Halve the insulation. What happens to the heater power at night?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Thermostat: on-off and proportional control: a short tour",
   "steps": [
    {
     "title": "Thermostat: on-off and proportional control",
     "text": "A house loses heat to the cold outside and a heater keeps it warm. An on-off thermostat makes the temperature saw around the setpoint; a proportional controller is smooth but settles below it.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The house is a stock of heat: dT/dt = (heating − (T − T_out)/R)/C, with R the insulation and C the heat capacity. A thermostat closes the loop.",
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
     "ask": "Why does Indoor temperature [°C] change like this?",
     "object": {
      "type": "chart",
      "variable": "temperature"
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
     "text": "Try these:\n\n1. With on-off control, how far does the temperature move around 20 °C?\n2. With the proportional controller, how far below 20 °C does the house settle? Does a higher gain help?\n3. Halve the insulation. What happens to the heater power at night?"
    }
   ]
  }
 }
}
