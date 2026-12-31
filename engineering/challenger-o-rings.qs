{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "challenger-o-rings",
 "title": "Challenger: O-ring damage and launch temperature",
 "version": 1,
 "field": "engineering",
 "description": "Before the Challenger launch of 28 January 1986, at about 31 °F, engineers debated whether cold made the O-ring seals fail. The 23 earlier flights show it: damage was far more likely on cold days. A logistic regression gives the risk at 31 °F. This example was made with AI. It is for educational purposes only.",
 "data": {
  "flights": {
   "title": "O-rings per flight by damage",
   "description": "Per flight before the accident: launch temperature (°F) and the number of the six O-rings with (damaged = 1) and without thermal distress.",
   "attribution": "Draper, D. (1993). Challenger USA Space Shuttle O-Ring [dataset]. UCI Machine Learning Repository, https://doi.org/10.24432/C5PW2T (CC BY 4.0)",
   "licence": "CC-BY-4.0",
   "embedded": {
    "columns": [
     "flight",
     "temperature_f",
     "damaged",
     "o_rings"
    ],
    "rows": [
     [
      1,
      66,
      1,
      0
     ],
     [
      1,
      66,
      0,
      6
     ],
     [
      2,
      70,
      1,
      1
     ],
     [
      2,
      70,
      0,
      5
     ],
     [
      3,
      69,
      1,
      0
     ],
     [
      3,
      69,
      0,
      6
     ],
     [
      4,
      68,
      1,
      0
     ],
     [
      4,
      68,
      0,
      6
     ],
     [
      5,
      67,
      1,
      0
     ],
     [
      5,
      67,
      0,
      6
     ],
     [
      6,
      72,
      1,
      0
     ],
     [
      6,
      72,
      0,
      6
     ],
     [
      7,
      73,
      1,
      0
     ],
     [
      7,
      73,
      0,
      6
     ],
     [
      8,
      70,
      1,
      0
     ],
     [
      8,
      70,
      0,
      6
     ],
     [
      9,
      57,
      1,
      1
     ],
     [
      9,
      57,
      0,
      5
     ],
     [
      10,
      63,
      1,
      1
     ],
     [
      10,
      63,
      0,
      5
     ],
     [
      11,
      70,
      1,
      1
     ],
     [
      11,
      70,
      0,
      5
     ],
     [
      12,
      78,
      1,
      0
     ],
     [
      12,
      78,
      0,
      6
     ],
     [
      13,
      67,
      1,
      0
     ],
     [
      13,
      67,
      0,
      6
     ],
     [
      14,
      53,
      1,
      2
     ],
     [
      14,
      53,
      0,
      4
     ],
     [
      15,
      67,
      1,
      0
     ],
     [
      15,
      67,
      0,
      6
     ],
     [
      16,
      75,
      1,
      0
     ],
     [
      16,
      75,
      0,
      6
     ],
     [
      17,
      70,
      1,
      0
     ],
     [
      17,
      70,
      0,
      6
     ],
     [
      18,
      81,
      1,
      0
     ],
     [
      18,
      81,
      0,
      6
     ],
     [
      19,
      76,
      1,
      0
     ],
     [
      19,
      76,
      0,
      6
     ],
     [
      20,
      79,
      1,
      0
     ],
     [
      20,
      79,
      0,
      6
     ],
     [
      21,
      75,
      1,
      2
     ],
     [
      21,
      75,
      0,
      4
     ],
     [
      22,
      76,
      1,
      0
     ],
     [
      22,
      76,
      0,
      6
     ],
     [
      23,
      58,
      1,
      1
     ],
     [
      23,
      58,
      0,
      5
     ]
    ]
   }
  },
  "degrees": {
   "title": "Temperatures",
   "description": "The values of temperature_f along the curve. One row per value.",
   "embedded": {
    "columns": [
     "temperature_f"
    ],
    "rows": [
     [
      25
     ],
     [
      26
     ],
     [
      27
     ],
     [
      28
     ],
     [
      29
     ],
     [
      30
     ],
     [
      31
     ],
     [
      32
     ],
     [
      33
     ],
     [
      34
     ],
     [
      35
     ],
     [
      36
     ],
     [
      37
     ],
     [
      38
     ],
     [
      39
     ],
     [
      40
     ],
     [
      41
     ],
     [
      42
     ],
     [
      43
     ],
     [
      44
     ],
     [
      45
     ],
     [
      46
     ],
     [
      47
     ],
     [
      48
     ],
     [
      49
     ],
     [
      50
     ],
     [
      51
     ],
     [
      52
     ],
     [
      53
     ],
     [
      54
     ],
     [
      55
     ],
     [
      56
     ],
     [
      57
     ],
     [
      58
     ],
     [
      59
     ],
     [
      60
     ],
     [
      61
     ],
     [
      62
     ],
     [
      63
     ],
     [
      64
     ],
     [
      65
     ],
     [
      66
     ],
     [
      67
     ],
     [
      68
     ],
     [
      69
     ],
     [
      70
     ],
     [
      71
     ],
     [
      72
     ],
     [
      73
     ],
     [
      74
     ],
     [
      75
     ],
     [
      76
     ],
     [
      77
     ],
     [
      78
     ],
     [
      79
     ],
     [
      80
     ],
     [
      81
     ],
     [
      82
     ],
     [
      83
     ],
     [
      84
     ],
     [
      85
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "choices": {
   "title": "Your choices",
   "description": "The temperature at the launch and the coldest flight that counts.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "launch_f",
      31
     ],
     [
      "coldest",
      50
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "challenger-o-rings",
  "title": "Challenger: O-ring damage and launch temperature",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "flights"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices in one row",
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
    "id": "used",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The flights with your choices",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "weights",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Rings that count",
    "inputs": {
     "data": "used.data"
    },
    "params": {
     "name": "counts",
     "expr": "o_rings if temperature_f >= coldest else 0"
    }
   },
   {
    "id": "fit",
    "module": "stats.logistic_regression",
    "version": "1.0.0",
    "title": "Chance of damage by temperature",
    "inputs": {
     "data": "weights.data"
    },
    "params": {
     "outcome": "damaged",
     "event": "1",
     "predictors": [
      "temperature_f"
     ],
     "weight": "counts"
    }
   },
   {
    "id": "coef",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The two numbers of the curve",
    "inputs": {
     "data": "fit.coefficients"
    },
    "params": {
     "rows": [],
     "key": "term",
     "values": "B",
     "fn": "first"
    }
   },
   {
    "id": "own",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The curve and your choices",
    "inputs": {
     "left": "coef.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_names",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "columns": [
      {
       "column": "(constant)",
       "rename": "b0"
      },
      {
       "column": "temperature_f",
       "rename": "b1"
      }
     ],
     "others": "keep"
    }
   },
   {
    "id": "own_row_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chance at your temperature",
    "inputs": {
     "data": "own_names.data"
    },
    "params": {
     "name": "one",
     "expr": "1 / (1 + exp(-(b0 + b1 * launch_f)))"
    }
   },
   {
    "id": "own_row_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chance at your temperature",
    "inputs": {
     "data": "own_row_1.data"
    },
    "params": {
     "name": "six",
     "expr": "6 * one"
    }
   },
   {
    "id": "own_row",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chance at your temperature",
    "inputs": {
     "data": "own_row_2.data"
    },
    "params": {
     "name": "any",
     "expr": "1 - (1 - one) ** 6"
    }
   },
   {
    "id": "degrees",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Temperatures",
    "params": {
     "data": "degrees"
    }
   },
   {
    "id": "degrees_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Temperatures, with the constants",
    "inputs": {
     "left": "degrees.data",
     "right": "own_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chance per ring at every temperature",
    "inputs": {
     "data": "degrees_k.data"
    },
    "params": {
     "name": "chance",
     "expr": "100 * 1 / (1 + exp(-(b0 + b1 * temperature_f)))"
    }
   },
   {
    "id": "logit",
    "module": "stats.logistic_regression",
    "version": "1.0.0",
    "title": "Chance of O-ring damage against temperature",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "outcome": "damaged",
     "event": "1",
     "predictors": [
      "temperature_f"
     ],
     "weight": "o_rings"
    }
   },
   {
    "id": "dmg",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The damaged O-rings",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "damaged",
       "op": "==",
       "value": 1
      }
     ]
    }
   },
   {
    "id": "bad",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Flights with damage",
    "inputs": {
     "data": "dmg.data"
    },
    "params": {
     "where": [
      {
       "column": "o_rings",
       "op": ">",
       "value": 0
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "O-rings damaged per flight against temperature",
    "inputs": {
     "data": "dmg.data"
    },
    "params": {
     "x": "temperature_f",
     "primary": [
      "o_rings"
     ],
     "type": "scatter"
    }
   },
   {
    "id": "c_curve",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance that a ring is damaged, %",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "temperature_f",
     "primary": [
      "chance"
     ],
     "type": "line",
     "names": [
      {
       "column": "chance",
       "name": "Chance that a ring is damaged, %"
      }
     ],
     "colours": [
      {
       "name": "chance",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Chance that a ring is damaged, in % (upwards), by temperature at the launch, °F (to the right)"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "All flights",
    "inputs": {
     "data": "dmg.data"
    },
    "params": {
     "x": "temperature_f",
     "primary": [
      "o_rings"
     ],
     "type": "scatter",
     "axis_start": "data",
     "names": [
      {
       "column": "o_rings",
       "name": "Damaged rings"
      }
     ],
     "colours": [
      {
       "name": "o_rings",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "All 23 flights: damaged rings (upwards) by temperature, °F"
    }
   },
   {
    "id": "c_bad",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Only the flights with damage",
    "inputs": {
     "data": "bad.data"
    },
    "params": {
     "x": "temperature_f",
     "primary": [
      "o_rings"
     ],
     "type": "scatter",
     "axis_start": "data",
     "names": [
      {
       "column": "o_rings",
       "name": "Damaged rings"
      }
     ],
     "colours": [
      {
       "name": "o_rings",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Only flights with damage: damaged rings (upwards) by temperature, °F"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Each shuttle had six O-rings in its solid rocket boosters. On the 23 flights before the accident, some O-rings showed thermal distress (erosion or blow-by). On the eve of the launch only the flights with damage were looked at, and they seemed to show no pattern with temperature; including the flights without damage shows a clear one.\n\nDalal, Fowlkes and Hoadley (1989) fitted a binomial logistic regression of the chance that an O-ring is damaged on the launch temperature. Extrapolated to 31 °F, far below any earlier launch, it predicts a high chance of damage. The case teaches logistic regression, the danger of selecting on the outcome, and extrapolation.\n\nReferences: Dalal, S. R., Fowlkes, E. B., & Hoadley, B. (1989). Risk analysis of the space shuttle: pre-Challenger prediction of failure. Journal of the American Statistical Association, 84(408), 945–957; Presidential Commission on the Space Shuttle Challenger Accident (1986). Report (the Rogers Commission report); Tufte, E. R. (1997). Visual Explanations, ch. 2. Graphics Press\n\nData: UCI Machine Learning Repository (CC BY 4.0), from Dalal, Fowlkes & Hoadley (1989).",
  "theory": "Each shuttle had six O-rings in its solid rocket boosters. On the 23 flights before the accident, some O-rings showed thermal distress (erosion or blow-by). On the eve of the launch only the flights with damage were looked at, and they seemed to show no pattern with temperature; including the flights without damage shows a clear one.\n\nDalal, Fowlkes and Hoadley (1989) fitted a binomial logistic regression of the chance that an O-ring is damaged on the launch temperature. Extrapolated to 31 °F, far below any earlier launch, it predicts a high chance of damage. The case teaches logistic regression, the danger of selecting on the outcome, and extrapolation.",
  "references": [
   "Dalal, S. R., Fowlkes, E. B., & Hoadley, B. (1989). Risk analysis of the space shuttle: pre-Challenger prediction of failure. Journal of the American Statistical Association, 84(408), 945–957",
   "Presidential Commission on the Space Shuttle Challenger Accident (1986). Report (the Rogers Commission report)",
   "Tufte, E. R. (1997). Visual Explanations, ch. 2. Graphics Press"
  ],
  "exercises": [
   "Is the temperature coefficient negative? What is the odds ratio per degree?",
   "Compute the predicted chance of damage per O-ring at 31 °F from the coefficients. Why is this an extrapolation?",
   "Plot only the flights with damage. Does the pattern with temperature disappear?"
  ],
  "data": "UCI Machine Learning Repository (CC BY 4.0), from Dalal, Fowlkes & Hoadley (1989)."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "launch_f",
    "label": "Temperature at the launch",
    "cell": {
     "data": "choices",
     "row": {
      "name": "launch_f"
     },
     "column": "value"
    },
    "min": 25,
    "max": 85,
    "step": 1,
    "unit": "°F",
    "note": "31 °F is −1 °C, 53 °F is 12 °C, 81 °F is 27 °C."
   },
   {
    "id": "coldest",
    "label": "Use only flights at or above",
    "cell": {
     "data": "choices",
     "row": {
      "name": "coldest"
     },
     "column": "value"
    },
    "min": 50,
    "max": 64,
    "step": 1,
    "unit": "°F",
    "note": "At 54 the coldest flight, with two damaged rings, no longer counts."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The question nobody plotted\n\n*This example was made with AI. It is for educational purposes only.*\n\n28 January 1986. It froze in Florida, 31 °F at the launch pad (−1 °C). The night before, engineers had argued that the rubber seals of the rocket might not hold in the cold. They showed their data, but the point did not come across. The launch went ahead. After 73 seconds the space shuttle Challenger broke apart, and seven people died. What was in those data?\n\n**What you learn here:** why you must also look at the cases where nothing went wrong, what logistic regression does, and how careful you must be outside your data."
   },
   {
    "type": "chart",
    "step": "c_bad"
   },
   {
    "type": "text",
    "text": "This is about what was on the table that evening: the flights **with** damage. Damage when it was cool, damage when it was warm. No clear pattern, it seemed."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "And these are **all** flights. Every point at zero is a flight without damage, and almost all of them were on warm days. Below 65 °F not a single flight came back unharmed."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach launch had six of these rings (O-rings) that close the joints of the two boosters. The question is how the chance of damage depends on temperature.\n\nA straight line does not work here. A chance lies between 0 and 1, and a line runs straight through those borders. **Logistic regression** bends the line into an S: it stays between 0 and 1.\n\nThe computer looks for the S that fits all rings on all flights best. From that you can read a chance for every temperature, also for 31 °F. But look at the chart below: the coldest flight was at 53 °F. Everything to the left of that is **extrapolation**: the curve goes on, the data do not."
   },
   {
    "type": "text",
    "text": "## It is the evening before the launch\n\nPredict first, then move the sliders.\n\n1. From which temperature is damage to at least one ring less likely than not?\n2. Leave out the coldest flight (choose 54). How much does the chance at 31 °F change? Go on leaving out cold flights. When is the trend gone, and why?\n3. You are the engineer and you have one slide. What do you show?"
   },
   {
    "type": "sliders",
    "text": "**Chance of damage per ring:** {{own_row.one | percent | decimals 0 | thousands}}, with your choices **{{own_row.one | choices | percent | decimals 0 | thousands}}**\n\n**Damaged rings to expect, out of six:** {{own_row.six | decimals 1 | thousands}}, with your choices **{{own_row.six | choices | decimals 1 | thousands}}**\n\n**Chance of damage to at least one ring:** {{own_row.any | percent | decimals 0 | thousands}}, with your choices **{{own_row.any | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nEven without the coldest flight the curve points the same way: colder is worse. If you leave out all the cool flights, the trend disappears. You cannot learn what cold does from warm days. The exact number at 31 °F is shaky, because no flight had ever been so cold. But for a decision you do not need the exact number. No data at such a temperature, and a trend that points the wrong way, is reason enough to wait."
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
    "text": "## Work it out yourself\n\n1. **By hand:** p = 1 ÷ (1 + e^−(5.085 − 0.1156 × T)). Work it out for 31 °F. *(82%.)*\n2. **By hand:** the chance that none of six rings is damaged at that temperature. *(0.18 to the power 6: less than one in ten thousand.)*\n3. **Think:** which data would you want to collect before you launch at 31 °F?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe model takes the six rings as six separate cases, while they were on the same rocket in the same cold. The pressure of the leak test also changed over the years. And damage is not the same as a disaster."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Dalal, S. R., Fowlkes, E. B., & Hoadley, B. (1989). Risk analysis of the space shuttle: pre-Challenger prediction of failure. *Journal of the American Statistical Association*, 84(408), 945–957.\n- Presidential Commission (1986). [Report on the Challenger accident](https://www.nasa.gov/history/rogersrep/v1p146.htm). With the chart of all flights.\n\n**The theory**\n\n- OpenStax Introductory Statistics, [Outliers](https://openstax.org/books/introductory-statistics-2e/pages/12-6-outliers). What one point can do to a line.\n- Tupper, L., [Logistic regression: why and how?](https://bookdown.org/ltupper/340f23_notes/logistic-regression-why-and-how.html).\n\n**Going further**\n\n- Tufte, E. R. (1997). *Visual Explanations*, chapter 2. Graphics Press. On the charts of that evening.\n- Vaughan, D. (1996). *The Challenger Launch Decision*. University of Chicago Press."
   }
  ],
  "questions": [
   {
    "question": "Does damage mean that the shuttle explodes?",
    "answer": "No. On the earlier flights a ring was burnt or let some gas past, and it ended well. That was exactly the problem: people got used to it. Sociologist Diane Vaughan calls it the **normalisation of deviance**."
   },
   {
    "question": "Would logistic regression have saved the crew?",
    "answer": "That is too easy to say afterwards. The engineers had made the right recommendation, without this formula. It went wrong in the meeting in which it was set aside. A clear chart might have helped."
   },
   {
    "question": "Where else are the cases without trouble forgotten?",
    "answer": "In the Second World War people wanted to armour bombers where the holes were. Abraham Wald said: armour the places without holes, because the planes hit there did not come back."
   }
  ],
  "tour": {
   "title": "Challenger: O-ring damage and launch temperature: a short tour",
   "steps": [
    {
     "title": "Challenger: O-ring damage and launch temperature",
     "text": "Before the Challenger launch of 28 January 1986, at about 31 °F, engineers debated whether cold made the O-ring seals fail. The 23 earlier flights show it: damage was far more likely on cold days. A logistic regression gives the risk at 31 °F.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Each shuttle had six O-rings in its solid rocket boosters. On the 23 flights before the accident, some O-rings showed thermal distress (erosion or blow-by). On the eve of the launch only the flights with damage were looked at, and they seemed to show no pattern with temperature; including the flights without damage shows a clear one.",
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
     "text": "Try these:\n\n1. Is the temperature coefficient negative? What is the odds ratio per degree?\n2. Compute the predicted chance of damage per O-ring at 31 °F from the coefficients. Why is this an extrapolation?\n3. Plot only the flights with damage. Does the pattern with temperature disappear?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "logit.coefficients"
 }
}
