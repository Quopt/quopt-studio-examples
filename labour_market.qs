{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "labour_market",
 "title": "The labour market as a Markov chain",
 "version": 1,
 "assistant": {
  "main_result": "chain.steady_state"
 },
 "data": {
  "flows": {
   "title": "Monthly transition chances (illustrative)",
   "description": "The chance per month to move between employed, unemployed and inactive (not looking for work). Illustrative values of a realistic order of magnitude, not published figures. Columns: from, to, probability; what does not move stays.",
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
      "employed",
      "unemployed",
      0.01
     ],
     [
      "employed",
      "inactive",
      0.012
     ],
     [
      "unemployed",
      "employed",
      0.2
     ],
     [
      "unemployed",
      "inactive",
      0.08
     ],
     [
      "inactive",
      "employed",
      0.015
     ],
     [
      "inactive",
      "unemployed",
      0.01
     ]
    ]
   }
  },
  "start": {
   "title": "People per state at the start, thousands (illustrative)",
   "description": "state, value: thousands of people aged 15-74.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "employed",
      9200
     ],
     [
      "unemployed",
      400
     ],
     [
      "inactive",
      3400
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Three chances per month, in percent.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "find",
      20
     ],
     [
      "lose",
      1
     ],
     [
      "stop",
      8
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "labour_market",
  "title": "Flows on the labour market",
  "steps": [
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
    "title": "Your choices, in one row",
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
    "id": "moves_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Coming and going",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "leave",
     "expr": "find + stop"
    }
   },
   {
    "id": "moves",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Coming and going",
    "inputs": {
     "data": "moves_1.data"
    },
    "params": {
     "name": "months",
     "expr": "100 / (find + stop)"
    }
   },
   {
    "id": "tr",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "flows"
    }
   },
   {
    "id": "tr_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The chances as you choose: the choices next to it",
    "inputs": {
     "left": "tr.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "tr_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The chances as you choose",
    "inputs": {
     "data": "tr_ready_c.data"
    },
    "params": {
     "name": "probability",
     "expr": "find / 100 if `from` == 'unemployed' and `to` == 'employed' else (lose / 100 if `from` == 'employed' and `to` == 'unemployed' else (stop / 100 if `from` == 'unemployed' and `to` == 'inactive' else probability))"
    }
   },
   {
    "id": "tr_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The chances as you choose",
    "inputs": {
     "data": "tr_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "from"
      },
      {
       "column": "to"
      },
      {
       "column": "probability"
      }
     ]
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
    "title": "People moving between states, month by month",
    "inputs": {
     "transitions": "tr_ready.data",
     "start": "st.data"
    },
    "params": {
     "periods": 120,
     "start_period": 0
    }
   },
   {
    "id": "rest_w",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "In the very long run",
    "inputs": {
     "data": "chain.steady_state"
    },
    "params": {
     "rows": [],
     "key": "state",
     "values": "share",
     "fn": "first"
    }
   },
   {
    "id": "rest",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Unemployment in the very long run",
    "inputs": {
     "data": "rest_w.data"
    },
    "params": {
     "name": "rate",
     "expr": "100 * unemployed / (employed + unemployed)"
    }
   },
   {
    "id": "rate_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Unemployment in percent",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "name": "rate",
     "expr": "100 * unemployed / (employed + unemployed)"
    }
   },
   {
    "id": "rate",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Unemployment in percent",
    "inputs": {
     "data": "rate_1.data"
    },
    "params": {
     "name": "working",
     "expr": "100 * employed / (employed + unemployed + inactive)"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "unemployed"
     ],
     "title": "Unemployed (thousands) over 10 years"
    }
   },
   {
    "id": "c_groups",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Three groups",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "employed",
      "inactive",
      "unemployed"
     ],
     "type": "stacked_area",
     "names": [
      {
       "column": "employed",
       "name": "Employed"
      },
      {
       "column": "inactive",
       "name": "Not looking for work"
      },
      {
       "column": "unemployed",
       "name": "Unemployed"
      }
     ],
     "colours": [
      {
       "name": "employed",
       "colour": "blue"
      },
      {
       "name": "inactive",
       "colour": "grey"
      },
      {
       "name": "unemployed",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Adults in three groups, thousands, by the month"
    }
   },
   {
    "id": "c_working",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People at work, %",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "working"
     ],
     "type": "line",
     "names": [
      {
       "column": "working",
       "name": "People at work, %"
      }
     ],
     "colours": [
      {
       "name": "working",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People at work, % of all adults, by the month"
    }
   },
   {
    "id": "c_rate",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Unemployed, % of the labour force",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "rate"
     ],
     "type": "line",
     "names": [
      {
       "column": "rate",
       "name": "Unemployed, % of the labour force"
      }
     ],
     "colours": [
      {
       "name": "rate",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Unemployed, % of those who work or look for work, by the month"
    }
   }
  ]
 },
 "provenance": {
  "notes": "Phase 1 simulation example (ROADMAP A18): a three-state Markov chain reaches its steady state; the unemployment rate in the long run follows from the flows alone, not from where the chain starts."
 },
 "description": "People find work, lose it, or stop looking. From six small chances per month follows how many are unemployed ten years later. This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "find",
    "label": "Unemployed who find a job, per month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "find"
     },
     "column": "value"
    },
    "min": 2,
    "max": 60,
    "step": 1,
    "unit": "%",
    "note": "Start value 20."
   },
   {
    "id": "lose",
    "label": "Workers who lose their job, per month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "lose"
     },
     "column": "value"
    },
    "min": 0.2,
    "max": 5,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 1."
   },
   {
    "id": "stop",
    "label": "Unemployed who stop looking, per month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "stop"
     },
     "column": "value"
    },
    "min": 0,
    "max": 30,
    "step": 1,
    "unit": "%",
    "note": "Start value 8."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Same unemployment, different people\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn this country of 13 million adults a little over 400,000 people are unemployed. Next month there are about as many. So these are the same people? No. Every month more than a quarter of them leave: they find a job or stop looking. Others take their place. A calm figure hides a coming and going.\n\n**What you learn here:** how many small moves make one steady figure, and why it matters how fast people move."
   },
   {
    "type": "chart",
    "step": "c_groups"
   },
   {
    "type": "text",
    "text": "Three groups: people with a job, people who look for one, and people who do not look, such as students, pensioners and people who are ill. The orange band is thin, but it is never the same people for long."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach month everybody can move from one box to another. The chance depends only on the box you are in now, not on how long you have been there. That is a **Markov chain**.\n\n| From | To | Chance per month |\n|---|---|---|\n| Employed | Unemployed | {{choice_row.lose | decimals 1 | thousands}}% |\n| Unemployed | Employed | {{choice_row.find | decimals 0 | thousands}}% |\n| Unemployed | Not looking | {{choice_row.stop | decimals 0 | thousands}}% |\n| Employed | Not looking | 1.2% |\n| Not looking | Employed | 1.5% |\n| Not looking | Unemployed | 1% |\n\nEvery month the model works out how many people move and puts them in their new box. If as many come as go, the figure stands still, although the people keep changing. In the very long run {{rest.rate | decimals 1 | thousands}}% are unemployed."
   },
   {
    "type": "text",
    "text": "## Run the ministry\n\nPredict first, then move the sliders.\n\n1. Make a crisis: 2% of the workers lose their job each month. How high does unemployment get?\n2. Now you may do one thing: halve the losses, or double the chance of finding a job. Which helps most?\n3. Let 30% stop looking. Unemployment goes down! Look at the share of people at work. Is this good news?"
   },
   {
    "type": "sliders",
    "text": "**Unemployment after ten years:** {{rate.rate | period = last | decimals 1 | thousands}}%, with your choices **{{rate.rate | period = last | choices | decimals 1 | thousands}}%**\n\n**At work after ten years, of all adults:** {{rate.working | period = last | decimals 0 | thousands}}%, with your choices **{{rate.working | period = last | choices | decimals 0 | thousands}}%**\n\n**Average time without work:** {{moves.months | decimals 1 | thousands}} months, with your choices **{{moves.months | choices | decimals 1 | thousands}} months**"
   },
   {
    "type": "chart",
    "step": "c_rate"
   },
   {
    "type": "chart",
    "step": "c_working"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe same unemployment can come from two very different countries: one where many people lose their job and quickly find another, and one where few lose it but whoever does stays at home for years. And unemployment also falls when people give up. So always look at two figures: who is looking, and who is at work."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 9,200 thousand workers, 1% lose their job. How many is that per month? *(92,000.)*\n2. **By hand:** 25% leave unemployment per month. How long does it last on average? *(1 ÷ 0.25 = 4 months.)*\n3. **Look it up:** how many people became unemployed in your country in the last quarter, and how many stopped being unemployed?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe chances never change. There are no booms, seasons, young and old, or new people. The chances are made up, but of the right size for a country with an active labour market."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Written for Quopt Studio, in the tradition of Blanchard, O. J., & Diamond, P. (1990). The cyclical behavior of the gross flows of U.S. workers. *Brookings Papers on Economic Activity*, 1990(2), 85–143.\n\n**The theory**\n\n- Eurostat, [Labour market flow statistics in the EU](https://ec.europa.eu/eurostat/statistics-explained/index.php/Labour_market_flow_statistics_in_the_EU). The real flows, every quarter.\n- Eurostat, [Glossary: unemployment](https://ec.europa.eu/eurostat/statistics-explained/index.php/Glossary:Unemployment). The definition that nearly all countries use.\n\n**Going further**\n\n- Shimer, R. (2007). [Reassessing the ins and outs of unemployment](https://nber.org/papers/w13421). NBER Working Paper 13421. In a crisis, do more people lose their job, or do fewer find one?"
   }
  ],
  "questions": [
   {
    "question": "When do you count as unemployed?",
    "answer": "If you have no work, have looked for it in the past four weeks and can start within two weeks. Whoever would like to work but does not look is not in the figure."
   },
   {
    "question": "Does it not matter how long you have been out of work?",
    "answer": "In reality it does: the longer, the harder it gets. In this model everybody has the same chance every month. That is the largest simplification."
   },
   {
    "question": "Why does it move so quickly to its new level?",
    "answer": "Because the flows are large compared with the group. If more than a quarter leaves every month, a change is worked out within a year. With people who do not look for work it takes many years."
   }
  ]
 }
}
