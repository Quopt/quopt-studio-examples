{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "student-flow",
 "title": "Student flow through secondary school",
 "version": 1,
 "field": "psychology",
 "description": "1,000 pupils enter year 1 of a five-year school. Each year some move up, some repeat the year and some leave. The Markov chain shows how many graduate, how long it takes, and where pupils drop out. This example was made with AI. It is for educational purposes only.",
 "data": {
  "transitions": {
   "title": "Yearly flows",
   "description": "Promotion and dropout per year; the rest repeats the year. Illustrative rates.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability"
    ],
    "rows": [
     [
      "year_1",
      "year_2",
      0.85
     ],
     [
      "year_1",
      "left",
      0.03
     ],
     [
      "year_2",
      "year_3",
      0.82
     ],
     [
      "year_2",
      "left",
      0.04
     ],
     [
      "year_3",
      "year_4",
      0.8
     ],
     [
      "year_3",
      "left",
      0.06
     ],
     [
      "year_4",
      "year_5",
      0.84
     ],
     [
      "year_4",
      "left",
      0.05
     ],
     [
      "year_5",
      "graduated",
      0.88
     ],
     [
      "year_5",
      "left",
      0.03
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "1,000 pupils enter year 1.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "year_1",
      1000
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "student-flow",
  "title": "Student flow through secondary school",
  "steps": [
   {
    "id": "tr",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "transitions"
    }
   },
   {
    "id": "st",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "start"
    }
   },
   {
    "id": "chain",
    "module": "sim.markov",
    "version": "1.0.0",
    "title": "The cohort year by year",
    "inputs": {
     "transitions": "tr.data",
     "start": "st.data"
    },
    "params": {
     "periods": 12
    }
   },
   {
    "id": "year",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "chain.steady_state"
    },
    "params": {
     "column": "state",
     "into": "class",
     "mapping": [
      {
       "from": "year_1",
       "to": "Year 1"
      },
      {
       "from": "year_2",
       "to": "Year 2"
      },
      {
       "from": "year_3",
       "to": "Year 3"
      },
      {
       "from": "year_4",
       "to": "Year 4"
      },
      {
       "from": "year_5",
       "to": "Year 5"
      }
     ]
    }
   },
   {
    "id": "classes",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The five years",
    "inputs": {
     "data": "year.data"
    },
    "params": {
     "where": [
      {
       "column": "type",
       "op": "==",
       "value": "transient"
      }
     ]
    }
   },
   {
    "id": "repeat",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Repeating in per cent",
    "inputs": {
     "data": "classes.data"
    },
    "params": {
     "name": "pct",
     "expr": "100 * stay_probability"
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Pupils per year",
    "inputs": {
     "data": "chain.states"
    },
    "params": {
     "rows": [
      "period"
     ],
     "key": "state",
     "values": "value",
     "fn": "sum"
    }
   },
   {
    "id": "at_five",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Diplomas out of 100",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "name": "pct",
     "expr": "graduated / 10"
    }
   },
   {
    "id": "on_time",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After five years",
    "inputs": {
     "data": "at_five.data"
    },
    "params": {
     "where": [
      {
       "column": "period",
       "op": "==",
       "value": 5
      }
     ]
    }
   },
   {
    "id": "one",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Pupils who begin in year 1",
    "inputs": {
     "data": "chain.absorption"
    },
    "params": {
     "where": [
      {
       "column": "from",
       "op": "==",
       "value": "year_1"
      }
     ]
    }
   },
   {
    "id": "done_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Of those who begin in year 1",
    "inputs": {
     "data": "one.data"
    },
    "params": {
     "name": "pct",
     "expr": "100 * ends_in_graduated"
    }
   },
   {
    "id": "done_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Of those who begin in year 1",
    "inputs": {
     "data": "done_1.data"
    },
    "params": {
     "name": "gone",
     "expr": "100 * ends_in_left"
    }
   },
   {
    "id": "done",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Of those who begin in year 1",
    "inputs": {
     "data": "done_2.data"
    },
    "params": {
     "name": "per_diploma",
     "expr": "expected_periods / ends_in_graduated"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pupils by state",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "graduated",
      "left",
      "year_1",
      "year_5"
     ]
    }
   },
   {
    "id": "c_repeat",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Repeats the year, %",
    "inputs": {
     "data": "repeat.data"
    },
    "params": {
     "x": "class",
     "primary": [
      "pct"
     ],
     "type": "bar",
     "names": [
      {
       "column": "pct",
       "name": "Repeats the year, %"
      }
     ],
     "colours": [
      {
       "name": "pct",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Pupils who repeat the year, %, per year"
    }
   },
   {
    "id": "c_left",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Left without a diploma",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "left"
     ],
     "type": "line",
     "names": [
      {
       "column": "left",
       "name": "Left without a diploma"
      }
     ],
     "colours": [
      {
       "name": "left",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Pupils who left without a diploma, out of 1,000"
    }
   },
   {
    "id": "c_done",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Diploma",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "graduated"
     ],
     "type": "line",
     "names": [
      {
       "column": "graduated",
       "name": "Diploma"
      }
     ],
     "colours": [
      {
       "name": "graduated",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Pupils with a diploma, out of 1,000, by the number of years since the start"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Education planners follow cohorts with flow rates: promotion, repetition and dropout per grade (UNESCO's reconstructed cohort method). Written as a Markov chain, graduation and dropout are absorbing states.\n\nThe absorption analysis gives the share that graduates, the expected years until leaving, and so the efficiency of the system: the pupil-years spent per graduate against the minimum of five. Lowering repetition in one grade has effects all along the chain.\n\nReferences: UNESCO Institute for Statistics (2009). Education Indicators: Technical Guidelines (promotion, repetition and dropout rates; reconstructed cohort). UNESCO; Bartholomew, D. J. (1982). Stochastic Models for Social Processes (3rd ed.), ch. 2–3. Wiley\n\nData: Illustrative flow rates of a realistic order.",
  "theory": "Education planners follow cohorts with flow rates: promotion, repetition and dropout per grade (UNESCO's reconstructed cohort method). Written as a Markov chain, graduation and dropout are absorbing states.\n\nThe absorption analysis gives the share that graduates, the expected years until leaving, and so the efficiency of the system: the pupil-years spent per graduate against the minimum of five. Lowering repetition in one grade has effects all along the chain.",
  "references": [
   "UNESCO Institute for Statistics (2009). Education Indicators: Technical Guidelines (promotion, repetition and dropout rates; reconstructed cohort). UNESCO",
   "Bartholomew, D. J. (1982). Stochastic Models for Social Processes (3rd ed.), ch. 2–3. Wiley"
  ],
  "exercises": [
   "What share of the cohort graduates (absorption output)?",
   "How many pupil-years does the school spend per graduate? Compare with 5.",
   "Halve the repetition in year 3 (raise promotion to 0.87). How many more pupils graduate?"
  ],
  "data": "Illustrative flow rates of a realistic order."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "up_1",
    "label": "Moves up from year 1",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "year_1",
      "to": "year_2"
     },
     "column": "probability"
    },
    "min": 0.5,
    "max": 0.97,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.85."
   },
   {
    "id": "up_3",
    "label": "Moves up from year 3",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "year_3",
      "to": "year_4"
     },
     "column": "probability"
    },
    "min": 0.5,
    "max": 0.9,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.80, the lowest of all."
   },
   {
    "id": "out_3",
    "label": "Leaves in year 3",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "year_3",
      "to": "left"
     },
     "column": "probability"
    },
    "min": 0,
    "max": 0.1,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.06, the highest of all."
   },
   {
    "id": "up_5",
    "label": "Passes the exam",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "year_5",
      "to": "graduated"
     },
     "column": "probability"
    },
    "min": 0.5,
    "max": 0.97,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.88."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Where do we lose our pupils?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA thousand pupils start in year 1 of a five-year school. Each year most of them move up, some repeat the year and some leave. Each year only a few per cent disappear, so that sounds fine. But in the end only {{done.pct | decimals 0 | thousands}} out of 100 get a diploma, and only {{on_time.pct | decimals 0 | thousands}} of them in five years.\n\n**What you learn here:** how small losses add up, what repeating a year costs, and where help yields most."
   },
   {
    "type": "chart",
    "step": "c_done"
   },
   {
    "type": "chart",
    "step": "c_left"
   },
   {
    "type": "text",
    "text": "After five years the first diplomas come. After that the line goes on rising for years: those are the pupils who repeated a year once or more."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nIn every year there are three possibilities, each with a chance: **moving up**, **leaving**, or neither, and then you **repeat** the year. Repeating is what is left: 100% minus the other two.\n\nMultiply the chances along the route and you know how many get there. Someone who can repeat gets another chance every time, so in the end you count only moving up against leaving:\n\n**chance of getting through a year = up ÷ (up + leaving)**\n\nUNESCO calculates like this for all countries. In mathematics it is a **Markov chain**."
   },
   {
    "type": "text",
    "text": "## You are the minister\n\nPredict first, then move the sliders.\n\n1. Halve the number who leave in year 3: 0.03. How many more diplomas is that out of 100?\n2. Make repeating in year 3 rare by letting almost everyone move up: 0.90. What changes most: the number of diplomas or the time?\n3. Make the exam harder: 0.60 pass. How many diplomas does that cost in the end? Less than you thought? Why?"
   },
   {
    "type": "sliders",
    "text": "**Diplomas out of 100 pupils:** {{done.pct | decimals 1 | thousands}}, with your choices **{{done.pct | choices | decimals 1 | thousands}}**\n\n**of which in five years:** {{on_time.pct | decimals 0 | thousands}}, with your choices **{{on_time.pct | choices | decimals 0 | thousands}}**\n\n**School years paid for per diploma:** {{done.per_diploma | decimals 2 | thousands}}, with your choices **{{done.per_diploma | choices | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_done"
   },
   {
    "type": "chart",
    "step": "c_left"
   },
   {
    "type": "chart",
    "step": "c_repeat"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nFive small losses in a row make one large one. Fewer pupils who leave gives more diplomas, less repeating mostly saves time and money. With five years needed, the school now pays {{done.per_diploma | decimals 1 | thousands}} years per diploma."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 80% move up, 5% leave. What share repeats? And how many get through in the end? *(15%, and 80 ÷ 85 = 94%.)*\n2. **By hand:** five years with a chance of 94% each. What share gets a diploma? *(0.94⁵ = 73%.)*\n3. **Look it up:** how many pupils repeat a year at your school? In which year most?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEach pupil has the same chances, and it does not matter whether you have repeated before. Nobody changes school. In real figures that makes a great difference. The numbers are invented."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Bartholomew, D. J. (1982). *Stochastic Models for Social Processes* (3rd ed.), chapters 2–3. Wiley.\n\n**The theory**\n\n- UNESCO Institute for Statistics, [Survival rate by grade](https://www.uis.unesco.org/sites/default/files/medias/fichiers/2025/07/Survival_rate_by_grade_final.pdf). The official way to calculate it.\n\n**Going further**\n\n- OECD (2014). [Are disadvantaged students more likely to repeat grades?](https://www.oecd.org/en/publications/are-disadvantaged-students-more-likely-to-repeat-grades_5jxwwfp1ngr7-en.html) *PISA in Focus*, 43."
   }
  ],
  "questions": [
   {
    "question": "Is repeating a year useful?",
    "answer": "Research is not very positive. Pupils catch up a little at first, but that wears off, and the chance of leaving goes up. Countries differ enormously: in Norway it does not exist, in Belgium many pupils do it."
   },
   {
    "question": "Why does a harder exam cost few diplomas here?",
    "answer": "Because in this model you can try again and again, with the same chance each time. In reality many pupils give up after one time."
   },
   {
    "question": "Do the chances add up?",
    "answer": "In each year moving up plus leaving must be at most 1. What is left is repeating."
   }
  ],
  "tour": {
   "title": "Student flow through secondary school: a short tour",
   "steps": [
    {
     "title": "Student flow through secondary school",
     "text": "1,000 pupils enter year 1 of a five-year school. Each year some move up, some repeat the year and some leave. The Markov chain shows how many graduate, how long it takes, and where pupils drop out.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Education planners follow cohorts with flow rates: promotion, repetition and dropout per grade (UNESCO's reconstructed cohort method). Written as a Markov chain, graduation and dropout are absorbing states.",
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
      "id": "chain"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What share of the cohort graduates (absorption output)?\n2. How many pupil-years does the school spend per graduate? Compare with 5.\n3. Halve the repetition in year 3 (raise promotion to 0.87). How many more pupils graduate?"
    }
   ]
  }
 }
}
