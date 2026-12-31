{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "epidemic-sd",
 "title": "Epidemic with a behavioural response (system dynamics)",
 "version": 1,
 "assistant": {
  "main_variable": "infected"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model (ADR-0024).",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
      "susceptible",
      "stock",
      "population - initial_infected",
      "",
      "infection",
      "",
      "Epidemic",
      "people",
      "People who can still catch the disease"
     ],
     [
      "infected",
      "stock",
      "initial_infected",
      "infection",
      "recovery",
      "",
      "Epidemic",
      "people",
      "People who are ill and infectious"
     ],
     [
      "recovered",
      "stock",
      "0",
      "recovery",
      "",
      "",
      "Epidemic",
      "people",
      "People who recovered and are immune"
     ],
     [
      "infection",
      "flow",
      "contacts_per_day * contact_effect * infectivity * susceptible * infected / population",
      "",
      "",
      "",
      "Epidemic",
      "people/day",
      "New infections per day"
     ],
     [
      "recovery",
      "flow",
      "infected / illness_duration",
      "",
      "",
      "",
      "Epidemic",
      "people/day",
      "Recoveries per day"
     ],
     [
      "infected_fraction",
      "aux",
      "infected / population",
      "",
      "",
      "",
      "Response",
      "fraction",
      "Share of the population that is ill"
     ],
     [
      "perceived_fraction",
      "smooth",
      "SMOOTH(infected_fraction, perception_delay)",
      "",
      "",
      "",
      "Response",
      "fraction",
      "Share that people believe is ill (lags behind)"
     ],
     [
      "contact_effect",
      "table",
      "perceived_fraction",
      "",
      "",
      "contact_response",
      "Response",
      "factor",
      "Contacts compared with normal, as people respond"
     ],
     [
      "population",
      "constant",
      "10000",
      "",
      "",
      "",
      "Epidemic",
      "people",
      "Total population"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "initial_infected",
      10,
      "Infected people at the start"
     ],
     [
      "contacts_per_day",
      6,
      "Contacts per person per day without a response"
     ],
     [
      "infectivity",
      0.05,
      "Chance that a contact with an ill person infects"
     ],
     [
      "illness_duration",
      7,
      "Days a person stays ill"
     ],
     [
      "perception_delay",
      5,
      "Days before people notice how many are ill"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "description": "contact_response: contacts compared with normal, by the share people believe is ill.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": [
     [
      "contact_response",
      0,
      1
     ],
     [
      "contact_response",
      0.02,
      0.85
     ],
     [
      "contact_response",
      0.05,
      0.6
     ],
     [
      "contact_response",
      0.1,
      0.4
     ],
     [
      "contact_response",
      0.2,
      0.3
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How strongly people react.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "reaction",
      100
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "fast_perception": {
   "of": "constants",
   "title": "People notice within a day",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "perception_delay"
     },
     "column": "value",
     "value": 1,
     "was": 5
    }
   ]
  },
  "no_response": {
   "of": "tables",
   "title": "People do not change their behaviour",
   "key": [
    "table",
    "x"
   ],
   "changes": [
    {
     "match": {
      "table": "contact_response",
      "x": 0.02
     },
     "column": "y",
     "value": 1,
     "was": 0.85
    },
    {
     "match": {
      "table": "contact_response",
      "x": 0.05
     },
     "column": "y",
     "value": 1,
     "was": 0.6
    },
    {
     "match": {
      "table": "contact_response",
      "x": 0.1
     },
     "column": "y",
     "value": 1,
     "was": 0.4
    },
    {
     "match": {
      "table": "contact_response",
      "x": 0.2
     },
     "column": "y",
     "value": 1,
     "was": 0.3
    }
   ]
  }
 },
 "scenarios": {
  "fast_response": {
   "title": "fast response",
   "variants": [
    "fast_perception"
   ]
  },
  "no_response": {
   "title": "no behaviour change",
   "variants": [
    "no_response"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "epidemic",
  "title": "Epidemic, 200 days",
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
    "id": "r_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How many people one patient infects",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "r0",
     "expr": "contacts_per_day * infectivity * illness_duration"
    }
   },
   {
    "id": "r",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How many people one patient infects",
    "inputs": {
     "data": "r_1.data"
    },
    "params": {
     "name": "safe",
     "expr": "1 - 1 / r0 if r0 > 1 else 0"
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
    "id": "lk_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The reaction as you choose: the choices next to it",
    "inputs": {
     "left": "lk.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "lk_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The reaction as you choose",
    "inputs": {
     "data": "lk_ready_c.data"
    },
    "params": {
     "name": "y",
     "expr": "max(0, 1 - reaction / 100 * (1 - y))"
    }
   },
   {
    "id": "lk_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The reaction as you choose",
    "inputs": {
     "data": "lk_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "table"
      },
      {
       "column": "x"
      },
      {
       "column": "y"
      }
     ]
    }
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk_ready.data"
    },
    "params": {
     "start": 0,
     "stop": 200,
     "dt": 0.25,
     "save_every": 4,
     "dominance": "all"
    }
   },
   {
    "id": "c_ill",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Ill people",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "infected"
     ],
     "type": "line",
     "names": [
      {
       "column": "infected",
       "name": "Ill people"
      }
     ],
     "colours": [
      {
       "name": "infected",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Ill people, by the day"
    }
   },
   {
    "id": "percent_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "contacts",
     "expr": "100 * contact_effect"
    }
   },
   {
    "id": "percent",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "percent_1.data"
    },
    "params": {
     "name": "had",
     "expr": "100 * (1 - susceptible / 10000)"
    }
   },
   {
    "id": "c_had",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Had it, %",
    "inputs": {
     "data": "percent.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "had"
     ],
     "type": "line",
     "names": [
      {
       "column": "had",
       "name": "Had it, %"
      }
     ],
     "colours": [
      {
       "name": "had",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "People who have had it, %"
    }
   },
   {
    "id": "c_contacts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Contacts, % of normal",
    "inputs": {
     "data": "percent.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "contacts"
     ],
     "type": "line",
     "names": [
      {
       "column": "contacts",
       "name": "Contacts, % of normal"
      }
     ],
     "colours": [
      {
       "name": "contacts",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "How much people still go out, % of normal"
    }
   },
   {
    "id": "most",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The highest number",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "infected",
       "name": "most"
      }
     ]
    }
   },
   {
    "id": "topped",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the highest number",
    "inputs": {
     "left": "sim.data",
     "right": "most.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "peak_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The day of the peak",
    "inputs": {
     "data": "topped.data"
    },
    "params": {
     "name": "at",
     "expr": "time if infected == most else 0 / 0"
    }
   },
   {
    "id": "peak",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The day of the peak: the first moment",
    "inputs": {
     "data": "peak_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "at",
       "name": "at"
      }
     ]
    }
   },
   {
    "id": "top",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The worst day",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "infected",
       "name": "infected"
      },
      {
       "fn": "min",
       "column": "contact_effect",
       "name": "contacts"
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
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "susceptible",
      "infected",
      "recovered",
      "contact_effect"
     ],
     "title": "Epidemic over 200 days"
    }
   }
  ]
 },
 "analyses": [],
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "reaction",
    "label": "How strongly people react",
    "cell": {
     "data": "choices",
     "row": {
      "name": "reaction"
     },
     "column": "value"
    },
    "min": 0,
    "max": 130,
    "step": 5,
    "unit": "%",
    "note": "Start value 100. At 0 nobody changes anything."
   },
   {
    "id": "perception_delay",
    "label": "Days before people notice",
    "cell": {
     "data": "constants",
     "row": {
      "name": "perception_delay"
     },
     "column": "value"
    },
    "min": 1,
    "max": 40,
    "step": 1,
    "unit": "days",
    "note": "Start value 5."
   },
   {
    "id": "contacts_per_day",
    "label": "Contacts per person per day",
    "cell": {
     "data": "constants",
     "row": {
      "name": "contacts_per_day"
     },
     "column": "value"
    },
    "min": 1,
    "max": 15,
    "step": 0.5,
    "unit": "",
    "note": "Start value 6."
   },
   {
    "id": "illness_duration",
    "label": "Days ill",
    "cell": {
     "data": "constants",
     "row": {
      "name": "illness_duration"
     },
     "column": "value"
    },
    "min": 2,
    "max": 20,
    "step": 1,
    "unit": "days",
    "note": "Start value 7."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# An epidemic among people who read the news\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn the simplest model of an epidemic people do nothing. They just carry on until almost everybody has had it. Real people see that others fall ill and stay at home. In this town of 10,000 that keeps the peak at {{top.infected | decimals 0 | thousands}} ill people at the same time. Without a reaction it would be {{top.infected | scenario no_response | decimals 0 | thousands}}.\n\n**What you learn here:** how behaviour slows down an epidemic, and why a late reaction costs you twice."
   },
   {
    "type": "chart",
    "step": "c_ill"
   },
   {
    "type": "text",
    "text": "The number of ill people rises, but not to a sharp top. It goes down only slowly."
   },
   {
    "type": "chart",
    "step": "c_contacts"
   },
   {
    "type": "text",
    "text": "This is why. As soon as people notice that many are ill, they go out less. When it gets better they come out again, and the virus gets another chance."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThree groups: people who can still catch it, people who are ill, and people who have had it. One patient meets {{k_row.contacts_per_day | decimals 0 | thousands}} people a day, infects {{k_row.infectivity | percent | decimals 0 | thousands}} of them and is ill for {{k_row.illness_duration | decimals 0 | thousands}} days. In the beginning that gives 6 × 0.05 × 7 = {{r.r0 | decimals 1 | thousands}} new patients per patient.\n\nWhat is new is the **feedback**:\n\n1. More ill people\n2. After about {{k_row.perception_delay | decimals 0 | thousands}} days people notice\n3. They have fewer contacts: with 5% ill still 60%, with 20% ill still 30%\n4. Fewer new patients\n\nThat is a loop that slows itself down. But in step 2 there is a **delay**. The computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. "
   },
   {
    "type": "text",
    "text": "## Change the people\n\nPredict first, then move the sliders.\n\n1. Set the reaction to 0. How high is the peak now, and how many people have had it in the end?\n2. Set the reaction back to 100 and let people notice only after 40 days. What do you see in both charts?\n3. How far must the contacts go down to stop the epidemic without any reaction? First work it out: when does one patient infect fewer than one other?"
   },
   {
    "type": "sliders",
    "text": "**Most ill people at the same time:** {{top.infected | decimals 0 | thousands}}, with your choices **{{top.infected | choices | decimals 0 | thousands}}**\n\n**On day:** {{peak.at | decimals 0 | thousands}}, with your choices **{{peak.at | choices | decimals 0 | thousands}}**\n\n**Had it after 200 days:** {{percent.had | time = last | decimals 0 | thousands}}%, with your choices **{{percent.had | time = last | choices | decimals 0 | thousands}}%**\n\n**New patients per patient, at the start:** {{r.r0 | decimals 1 | thousands}}, with your choices **{{r.r0 | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_ill"
   },
   {
    "type": "chart",
    "step": "c_contacts"
   },
   {
    "type": "chart",
    "step": "c_had"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA reaction lowers the peak a lot. That keeps the hospital going. The number of people who have had it in the end also goes down, but less. If people notice it late, it costs them twice. The peak is about twice as high, because everybody still goes out when it is dangerous. And they stay at home when it is hardly needed any more. That is what happens to everybody who steers by old news."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 10 contacts, 3% chance, 5 days ill. How many people does one patient infect? *(1.5.)*\n2. **By hand:** with that number, what share must be immune to stop it? *(1 − 1/1.5 = 33%.)*\n3. **Together:** look for another example in which people react to old news. Think of the price of houses, or a shower that is too hot."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEverybody is the same and meets everybody. There are no families, schools, ages, vaccines or deaths. The numbers are made up and do not belong to a particular disease."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Kermack, W. O., & McKendrick, A. G. (1927). [Contributions to the mathematical theory of epidemics](https://mathshistory.st-andrews.ac.uk/Extras/Epidemic_theory/). *Proceedings of the Royal Society A*, 115, 700–721.\n\n**The theory**\n\n- Weiss, H. and others, [The SIR model of an epidemic](https://arxiv.org/pdf/2104.12029).\n\n**Going further**\n\n- [Modeling the COVID-19 pandemic: a primer and overview of mathematical epidemiology](https://arxiv.org/pdf/2104.08118).\n- The example 'Why an epidemic ends by itself' in this collection: the same without a reaction."
   }
  ],
  "questions": [
   {
    "question": "Is it over when nobody goes out?",
    "answer": "Only for as long as they stay in. Most people can then still catch it. If they come out again it can start all over. It is really over only when enough people are immune."
   },
   {
    "question": "Why does the peak come earlier or later?",
    "answer": "With more contacts it goes faster, so earlier and higher. With a strong reaction the top is cut off early, and then a long tail follows."
   },
   {
    "question": "Is this what happened with corona?",
    "answer": "Roughly. In many countries people went out less before the government asked them to. But there new variants, vaccines, seasons and rules also played a part."
   }
  ],
  "tour": {
   "title": "The epidemic in 10 steps",
   "steps": [
    {
     "title": "An epidemic that people react to",
     "text": "This model follows a contagious illness through a town of people who are susceptible, infected or recovered. What makes it interesting: people change their behaviour when they see many others fall ill.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "Equations are data",
     "text": "The model is three tables: equations, constants and lookup tables. The pipeline reads them and the system dynamics step solves them. Nothing is hidden in code.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Stocks and flows",
     "text": "Susceptible, infected and recovered are stocks: they hold people. Infection and recovery are flows between them. A stock only changes through its flows.\n\nThe ⓘ on the simulation step explains the theory from the ground up.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "sim"
     }
    },
    {
     "title": "Run it",
     "text": "Press Run: the step computes 200 days, a quarter of a day at a time. The result lands in the notebook as a cell with charts.",
     "action": "run"
    },
    {
     "title": "The curve",
     "text": "The number of infected people rises, peaks and falls. Why? The app traces the causes back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does People who are ill and infectious [people] change like this?",
     "object": {
      "type": "chart",
      "variable": "infected"
     },
     "needs_run": true
    },
    {
     "title": "Which loop is in charge",
     "text": "Early on a reinforcing loop drives growth: more infected people infect more people. Later balancing loops take over: fewer susceptible people left, and people keep their distance. Loop dominance shows when each loop drives the curve.",
     "action": "ask",
     "ask": "Which feedback loops dominate when?",
     "object": {
      "type": "dominance"
     },
     "needs_run": true
    },
    {
     "title": "How people react",
     "text": "The contact response is a lookup table: the more people are ill, the fewer contacts people make. People notice with a delay of a few days.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "lk"
     }
    },
    {
     "title": "What if",
     "text": "Two scenarios change the reaction: people notice within a day, or people do not change their behaviour at all. Each scenario is a variant of a table; the base stays as it is.",
     "action": "goto",
     "goto": "#scenarios"
    },
    {
     "title": "Compare the scenarios",
     "text": "Running the model runs the base and every scenario. Compare them: how much higher is the peak without a behavioural response, and how much earlier?",
     "action": "ask",
     "ask": "Compare the scenarios with the base",
     "object": {
      "type": "scenarios"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Change a constant on the Data page, for example the perception delay, and run again. Ask anything in the command bar; every answer is computed from this model. Close the tour with ✕; Home can start it again.",
     "action": "goto",
     "goto": "#data"
    }
   ]
  }
 },
 "provenance": {
  "notes": "A small textbook-style SIR model with a behavioural response, written for Quopt Studio as the first model on the generic system dynamics step (ROADMAP 7i). The numbers are illustrative, not calibrated to any disease."
 },
 "description": "An epidemic in a town of 10,000 people who go out less when they notice that many are ill. How much does that help, and what does it cost to react late? This example was made with AI. It is for educational purposes only."
}
