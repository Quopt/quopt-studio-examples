{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "thermostat",
 "title": "Thermostat: on-off and proportional control",
 "version": 1,
 "field": "engineering",
 "description": "A house loses heat to the cold outside and a heater keeps it warm. An on-off thermostat makes the temperature saw around the setpoint; a proportional controller is smooth but settles below it. This example was made with AI. It is for educational purposes only.",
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
     "stop": 48,
     "dt": 0.01,
     "save_every": 24
    }
   },
   {
    "id": "c_o",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Outside, °C",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "outside"
     ],
     "type": "line",
     "names": [
      {
       "column": "outside",
       "name": "Outside, °C"
      }
     ],
     "colours": [
      {
       "name": "outside",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Temperature outside, °C, per hour"
    }
   },
   {
    "id": "c_h",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Heating, kW",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "heater"
     ],
     "type": "area",
     "names": [
      {
       "column": "heater",
       "name": "Heating, kW"
      }
     ],
     "colours": [
      {
       "name": "heater",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Power of the heating, kW, per hour"
    }
   },
   {
    "id": "off",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Degrees above or below 20",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "off",
     "expr": "temperature - 20"
    }
   },
   {
    "id": "c_t",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Warmer or colder than 20 °C",
    "inputs": {
     "data": "off.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "off"
     ],
     "type": "line",
     "names": [
      {
       "column": "off",
       "name": "Warmer or colder than 20 °C"
      }
     ],
     "colours": [
      {
       "name": "off",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Indoors: how many degrees warmer or colder than 20 °C, per hour"
    }
   },
   {
    "id": "mean",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Averages over two days",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "heater",
       "name": "kw"
      }
     ]
    }
   },
   {
    "id": "used",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Energy in two days",
    "inputs": {
     "data": "mean.data"
    },
    "params": {
     "name": "kwh",
     "expr": "kw * 48"
    }
   },
   {
    "id": "late",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After the warming up",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 12
      },
      {
       "column": "time",
       "op": "<=",
       "value": 48
      }
     ]
    }
   },
   {
    "id": "steady",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest after the warming up",
    "inputs": {
     "data": "late.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "temperature",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "temperature",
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "mode",
    "label": "1 = switching, 2 = regulating",
    "cell": {
     "data": "constants",
     "row": {
      "name": "mode"
     },
     "column": "value"
    },
    "min": 1,
    "max": 2,
    "step": 1,
    "unit": "",
    "note": "An old thermostat switches. A modern boiler regulates.",
    "min_text": "switching",
    "max_text": "regulating"
   },
   {
    "id": "setpoint",
    "label": "Temperature you want",
    "cell": {
     "data": "constants",
     "row": {
      "name": "setpoint"
     },
     "column": "value"
    },
    "min": 15,
    "max": 24,
    "step": 0.5,
    "unit": "°C",
    "note": "Start value 20."
   },
   {
    "id": "band",
    "label": "Gap for switching",
    "cell": {
     "data": "constants",
     "row": {
      "name": "band"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 3,
    "step": 0.1,
    "unit": "°C",
    "note": "Only counts for switching."
   },
   {
    "id": "gain",
    "label": "Power per degree for regulating",
    "cell": {
     "data": "constants",
     "row": {
      "name": "gain"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 10,
    "step": 0.5,
    "unit": "kW per °C",
    "note": "Only counts for regulating."
   },
   {
    "id": "insulation",
    "label": "Insulation",
    "cell": {
     "data": "constants",
     "row": {
      "name": "insulation"
     },
     "column": "value"
    },
    "min": 1.5,
    "max": 12,
    "step": 0.5,
    "unit": "°C per kW",
    "note": "4 is a draughty house, 12 a well-insulated one."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# On, off, on, off\n\n*This example was made with AI. It is for educational purposes only.*\n\nIt is 15 °C in the house and you want 20. The heating comes on, the house warms up, the heating goes off. A little later it comes on again. All day the temperature goes up and down between {{steady.low | decimals 1 | thousands}} and {{steady.top | decimals 1 | thousands}} °C. Can that be done better?\n\n**What you learn here:** how a thermostat steers itself, the difference between switching and regulating, and what insulation does to your bill."
   },
   {
    "type": "chart",
    "step": "c_t"
   },
   {
    "type": "chart",
    "step": "c_h"
   },
   {
    "type": "chart",
    "step": "c_o"
   },
   {
    "type": "text",
    "text": "Look at the night. It is colder outside, the house loses more heat, and the heating stays on for longer each time."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nA house is a tank full of heat. The heating fills it and it leaks through the walls. The colder it is outside, the faster it leaks:\n\n**heat lost = (inside − outside) ÷ insulation**\n\nThere are two ways to steer:\n\n- **1. Switching.** Below {{k_row.setpoint | decimals 0 | thousands}} − {{k_row.band | decimals 1 | thousands}} °C full on, above {{k_row.setpoint | decimals 0 | thousands}} + {{k_row.band | decimals 1 | thousands}} °C off. In between nothing changes. That gap keeps the boiler from starting every minute.\n- **2. Regulating.** The further from the setting, the more power: {{k_row.gain | decimals 0 | thousands}} kW for every degree. No sawing, but the temperature settles below the setting. Without an error there would be no heat."
   },
   {
    "type": "text",
    "text": "## Set the heating\n\nPredict first, then move the sliders.\n\n1. Make the gap larger. What do you gain, and what do you lose?\n2. Choose 2, regulating. How far below 20 °C does it settle? Raise the power per degree. Does the error go away?\n3. Insulate the house, from 4 to 8. How much energy do you save? And how much with one degree less?"
   },
   {
    "type": "sliders",
    "text": "**Lowest after the first twelve hours:** {{steady.low | decimals 1 | thousands}} °C, with your choices **{{steady.low | choices | decimals 1 | thousands}} °C**\n\n**Highest after the first twelve hours:** {{steady.top | decimals 1 | thousands}} °C, with your choices **{{steady.top | choices | decimals 1 | thousands}} °C**\n\n**Energy used in two days:** {{used.kwh | decimals 0 | thousands}} kWh, with your choices **{{used.kwh | choices | decimals 0 | thousands}} kWh**"
   },
   {
    "type": "chart",
    "step": "c_t"
   },
   {
    "type": "chart",
    "step": "c_h"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nSwitching is simple and always gets there, but it goes up and down. Regulating is calm, but leaves an error. The example on cruise control shows how a memory of the error does away with that.\n\nFor your bill the way of steering hardly matters. What matters is how warm you want it and how well the house holds its heat."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 20 °C inside, 4 °C outside, insulation 4. How much power is needed? *(4 kW.)*\n2. **By hand:** with regulating at 2 kW per degree: how far below the setting do you then end up? *(2 × error = (16 − error) ÷ 4, so the error is 1.8 °C.)*\n3. **Measure it:** write down for an hour when your fridge starts and stops. Then put in a bottle of warm water. What changes?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe sun, the people and the cooking also heat a house, and the radiators react slowly. A heat pump works better on a mild day than on a cold one. None of that is in the model."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Maxwell, J. C. (1868). On governors. *Proceedings of the Royal Society of London*, 16, 270–283. The first theory of machines that steer themselves.\n\n**The theory**\n\n- Åström, K. J., & Murray, R. M. *Feedback Systems* (2nd ed.), chapter 1. Princeton University Press. [Free to read online](https://www.cds.caltech.edu/~murray/amwiki/Second_Edition.html).\n\n**Going further**\n\n- Franklin, G. F., Powell, J. D., & Emami-Naeini, A. (2019). *Feedback Control of Dynamic Systems* (8th ed.), chapter 4. Pearson."
   }
  ],
  "questions": [
   {
    "question": "Does turning the thermostat to 25 warm the house faster?",
    "answer": "No. The heating is already fully on. You only forget to turn it down and it gets too warm. With a regulating boiler it does make some difference."
   },
   {
    "question": "Is it cheaper to keep the heating on at night?",
    "answer": "Almost never. The heat lost depends on the difference with outside. A cooler house loses less. Only with a slow heat pump and underfloor heating it can be different."
   },
   {
    "question": "Where else do you find switching with a gap?",
    "answer": "In a fridge, an iron, a water pump with a float, and in your own body: you start to sweat at another temperature than the one at which you start to shiver."
   }
  ],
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
