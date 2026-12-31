{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "voter-model",
 "title": "Voter model: how opinions take over",
 "version": 1,
 "field": "social",
 "description": "People on a grid hold one of two opinions and now and then copy a random neighbour. Without any reason to prefer either opinion, clusters form and grow, and given time one opinion may win everywhere. This example was made with AI. It is for educational purposes only.",
 "data": {
  "agents": {
   "title": "Agents",
   "description": "How many agents start in each state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "count"
    ],
    "rows": [
     [
      "yes",
      1250
     ],
     [
      "no",
      1250
     ]
    ]
   }
  },
  "rules": {
   "title": "Rules",
   "description": "The chance per step to change state; with a contact state, per neighbour in that state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability",
     "contact"
    ],
    "rows": [
     [
      "yes",
      "no",
      0.03,
      "no"
     ],
     [
      "no",
      "yes",
      0.03,
      "yes"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The start and how easily people give way.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "yes",
      50
     ],
     [
      "to_no",
      0.03
     ],
     [
      "to_yes",
      0.03
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "minority": {
   "of": "agents",
   "title": "Yes starts as a minority (30 %)",
   "key": [
    "state"
   ],
   "changes": [
    {
     "match": {
      "state": "yes"
     },
     "column": "count",
     "value": 750,
     "was": 1250
    },
    {
     "match": {
      "state": "no"
     },
     "column": "count",
     "value": 1750,
     "was": 1250
    }
   ]
  }
 },
 "scenarios": {
  "minority": {
   "title": "Yes starts as a minority (30 %)",
   "variants": [
    "minority"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "voter-model",
  "title": "Voter model: how opinions take over",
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
    "id": "ag",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "agents"
    }
   },
   {
    "id": "ag_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The start with your choices: the choices next to it",
    "inputs": {
     "left": "ag.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "ag_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The start with your choices",
    "inputs": {
     "data": "ag_ready_c.data"
    },
    "params": {
     "name": "count",
     "expr": "round(25 * yes) if state == 'yes' else 2500 - round(25 * yes)"
    }
   },
   {
    "id": "ag_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The start with your choices",
    "inputs": {
     "data": "ag_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "state"
      },
      {
       "column": "count"
      }
     ]
    }
   },
   {
    "id": "ru",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "rules"
    }
   },
   {
    "id": "ru_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Rules with your choices: the choices next to it",
    "inputs": {
     "left": "ru.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "ru_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Rules with your choices",
    "inputs": {
     "data": "ru_ready_c.data"
    },
    "params": {
     "name": "probability",
     "expr": "to_no if `from` == 'yes' else to_yes"
    }
   },
   {
    "id": "ru_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Rules with your choices",
    "inputs": {
     "data": "ru_ready_n.data"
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
      },
      {
       "column": "contact"
      }
     ]
    }
   },
   {
    "id": "abm",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Voter model: how opinions take over",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru_ready.data"
    },
    "params": {
     "space": "grid",
     "steps": 300,
     "width": 50,
     "replications": 3,
     "seed": 2
    }
   },
   {
    "id": "c_map_part",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "A corner of the board",
    "inputs": {
     "data": "abm.final"
    },
    "params": {
     "where": [
      {
       "column": "x",
       "op": "<",
       "value": 25
      },
      {
       "column": "y",
       "op": "<",
       "value": 25
      }
     ]
    }
   },
   {
    "id": "c_map_v_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_part.data"
    },
    "params": {
     "name": "colour",
     "expr": "1 if state == 'yes' else (-1 if state == 'no' else 0)"
    }
   },
   {
    "id": "c_map_v_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_v_1.data"
    },
    "params": {
     "name": "column",
     "expr": "concat('c', '0' if x < 10 else '', x)"
    }
   },
   {
    "id": "c_map_v_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_v_2.data"
    },
    "params": {
     "name": "street",
     "expr": "concat('row ', y + 1)"
    }
   },
   {
    "id": "c_map_v",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_v_3.data"
    },
    "params": {
     "name": "row_no",
     "expr": "y"
    }
   },
   {
    "id": "c_map_w",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The board as a table",
    "inputs": {
     "data": "c_map_v.data"
    },
    "params": {
     "rows": [
      "street",
      "row_no"
     ],
     "key": "column",
     "values": "colour",
     "fn": "first"
    }
   },
   {
    "id": "c_map_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "From top to bottom",
    "inputs": {
     "data": "c_map_w.data"
    },
    "params": {
     "by": [
      {
       "column": "row_no"
      }
     ]
    }
   },
   {
    "id": "c_map",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "A quarter of the board after 300 rounds, first time. Blue says yes, red says no",
    "inputs": {
     "data": "c_map_s.data"
    },
    "params": {
     "x": "street",
     "type": "heatmap",
     "primary": [
      "c00",
      "c01",
      "c02",
      "c03",
      "c04",
      "c05",
      "c06",
      "c07",
      "c08",
      "c09",
      "c10",
      "c11",
      "c12",
      "c13",
      "c14",
      "c15",
      "c16",
      "c17",
      "c18",
      "c19",
      "c20",
      "c21",
      "c22",
      "c23",
      "c24"
     ],
     "names": [
      {
       "column": "c00",
       "name": "·"
      },
      {
       "column": "c01",
       "name": "·"
      },
      {
       "column": "c02",
       "name": "·"
      },
      {
       "column": "c03",
       "name": "·"
      },
      {
       "column": "c04",
       "name": "·"
      },
      {
       "column": "c05",
       "name": "·"
      },
      {
       "column": "c06",
       "name": "·"
      },
      {
       "column": "c07",
       "name": "·"
      },
      {
       "column": "c08",
       "name": "·"
      },
      {
       "column": "c09",
       "name": "·"
      },
      {
       "column": "c10",
       "name": "·"
      },
      {
       "column": "c11",
       "name": "·"
      },
      {
       "column": "c12",
       "name": "·"
      },
      {
       "column": "c13",
       "name": "·"
      },
      {
       "column": "c14",
       "name": "·"
      },
      {
       "column": "c15",
       "name": "·"
      },
      {
       "column": "c16",
       "name": "·"
      },
      {
       "column": "c17",
       "name": "·"
      },
      {
       "column": "c18",
       "name": "·"
      },
      {
       "column": "c19",
       "name": "·"
      },
      {
       "column": "c20",
       "name": "·"
      },
      {
       "column": "c21",
       "name": "·"
      },
      {
       "column": "c22",
       "name": "·"
      },
      {
       "column": "c23",
       "name": "·"
      },
      {
       "column": "c24",
       "name": "·"
      }
     ],
     "chart_size": "medium",
     "title": "A quarter of the board after 300 rounds, first time. Blue says yes, red says no"
    }
   },
   {
    "id": "of_runs",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The three runs side by side",
    "inputs": {
     "data": "abm.runs"
    },
    "params": {
     "rows": [
      "time"
     ],
     "key": "replication",
     "values": "yes",
     "fn": "sum"
    }
   },
   {
    "id": "runs",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The three runs, named",
    "inputs": {
     "data": "of_runs.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "time"
      },
      {
       "column": "1",
       "rename": "run_1"
      },
      {
       "column": "2",
       "rename": "run_2"
      },
      {
       "column": "3",
       "rename": "run_3"
      }
     ]
    }
   },
   {
    "id": "runs_p_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In per cent",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "name": "one",
     "expr": "run_1 / 25"
    }
   },
   {
    "id": "runs_p_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In per cent",
    "inputs": {
     "data": "runs_p_1.data"
    },
    "params": {
     "name": "two",
     "expr": "run_2 / 25"
    }
   },
   {
    "id": "runs_p",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In per cent",
    "inputs": {
     "data": "runs_p_2.data"
    },
    "params": {
     "name": "three",
     "expr": "run_3 / 25"
    }
   },
   {
    "id": "c_runs",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Three times the same start",
    "inputs": {
     "data": "runs_p.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "one",
      "two",
      "three"
     ],
     "type": "lines",
     "names": [
      {
       "column": "one",
       "name": "First time"
      },
      {
       "column": "two",
       "name": "Second time"
      },
      {
       "column": "three",
       "name": "Third time"
      }
     ],
     "colours": [
      {
       "name": "one",
       "colour": "blue"
      },
      {
       "name": "two",
       "colour": "orange"
      },
      {
       "name": "three",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Says yes, %, three times with the same start"
    }
   },
   {
    "id": "last",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "After 300 rounds",
    "inputs": {
     "data": "runs_p.data"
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
    "title": "Opinions over time",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "yes",
      "no"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the voter model (Clifford & Sudbury 1973, Holley & Liggett 1975) each agent adopts the opinion of a randomly chosen neighbour. There is no persuasion and no preference, only imitation.\n\nStill, local agreement grows: clusters of the same opinion form and their boundaries move like random walks. On a finite grid one opinion eventually takes over, and the chance that an opinion wins equals its starting share. It is the simplest model of opinion dynamics and of how consensus can arise without coordination. Here an agent switches with a small chance per neighbour of the other opinion.\n\nReferences: Clifford, P., & Sudbury, A. (1973). A model for spatial conflict. Biometrika, 60(3), 581–588; Holley, R. A., & Liggett, T. M. (1975). Ergodic theorems for weakly interacting infinite systems and the voter model. Annals of Probability, 3(4), 643–663; Castellano, C., Fortunato, S., & Loreto, V. (2009). Statistical physics of social dynamics. Reviews of Modern Physics, 81(2), 591–646\n\nData: The model makes its own agents and draws; no observed data.",
  "theory": "In the voter model (Clifford & Sudbury 1973, Holley & Liggett 1975) each agent adopts the opinion of a randomly chosen neighbour. There is no persuasion and no preference, only imitation.\n\nStill, local agreement grows: clusters of the same opinion form and their boundaries move like random walks. On a finite grid one opinion eventually takes over, and the chance that an opinion wins equals its starting share. It is the simplest model of opinion dynamics and of how consensus can arise without coordination. Here an agent switches with a small chance per neighbour of the other opinion.",
  "references": [
   "Clifford, P., & Sudbury, A. (1973). A model for spatial conflict. Biometrika, 60(3), 581–588",
   "Holley, R. A., & Liggett, T. M. (1975). Ergodic theorems for weakly interacting infinite systems and the voter model. Annals of Probability, 3(4), 643–663",
   "Castellano, C., Fortunato, S., & Loreto, V. (2009). Statistical physics of social dynamics. Reviews of Modern Physics, 81(2), 591–646"
  ],
  "exercises": [
   "Does the number of yes-voters drift, or stay near half?",
   "Look at the final grid of the first run: do you see clusters?",
   "With yes at 30 %, how often does yes win over the replications?"
  ],
  "data": "The model makes its own agents and draws; no observed data."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "yes",
    "label": "Says yes at the start",
    "cell": {
     "data": "choices",
     "row": {
      "name": "yes"
     },
     "column": "value"
    },
    "min": 5,
    "max": 95,
    "step": 5,
    "unit": "%",
    "note": "Start value 50."
   },
   {
    "id": "to_no",
    "label": "From yes to no",
    "cell": {
     "data": "choices",
     "row": {
      "name": "to_no"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.1,
    "step": 0.005,
    "unit": "per neighbour",
    "note": "Start value 0.03."
   },
   {
    "id": "to_yes",
    "label": "From no to yes",
    "cell": {
     "data": "choices",
     "row": {
      "name": "to_yes"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.1,
    "step": 0.005,
    "unit": "per neighbour",
    "note": "Start value 0.03."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why we all start to think the same\n\n*This example was made with AI. It is for educational purposes only.*\n\nOn a board of 50 by 50 live 2,500 people. Half say yes, half say no, mixed at random. Nobody has arguments. Now and then someone simply takes over the opinion of a neighbour. After 300 rounds the numbers have hardly changed: {{abm.summary.end_mean | state = yes | decimals 0 | thousands}} times yes. But look at the map, and you see that everything has changed.\n\n**What you learn here:** how imitation alone makes groups, and how a small push decides everything."
   },
   {
    "type": "chart",
    "step": "c_map"
   },
   {
    "type": "text",
    "text": "At the start yes and no were mixed at random. Now there are large patches in which everyone thinks the same. From inside such a patch it seems as if the whole world agrees with you."
   },
   {
    "type": "chart",
    "step": "c_runs"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach round everyone looks at the eight neighbours. For every neighbour with the other opinion there is a chance of {{choice_row.to_no | percent | decimals 0 | thousands}} that you take it over. So if everyone around you disagrees, you change sooner than if one does.\n\nInside a patch nothing happens: there everyone agrees. Changes take place only at the edges, and those wander to and fro at random. Small patches disappear, large ones grow. If you wait long enough, one opinion is left over. The chance that it is yes is then exactly the share of yes at the beginning.\n\nThe model does it three times with the same start."
   },
   {
    "type": "text",
    "text": "## Push a little\n\nPredict first, then move the sliders.\n\n1. Make 'yes' only a tiny bit more convincing: from no to yes 0.035. What happens in 300 rounds?\n2. Now give 'yes' only 10% at the start, with that same advantage. Does the minority still win?\n3. Make both equal again, but 0.1: people give way easily. Do the lines move more?"
   },
   {
    "type": "sliders",
    "text": "**Says yes in the end, first time:** {{last.one | decimals 0 | thousands}}%, with your choices **{{last.one | choices | decimals 0 | thousands}}%**\n\n**Second time:** {{last.two | decimals 0 | thousands}}%, with your choices **{{last.two | choices | decimals 0 | thousands}}%**\n\n**Third time:** {{last.three | decimals 0 | thousands}}%, with your choices **{{last.three | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_runs"
   },
   {
    "type": "chart",
    "step": "c_map"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWithout any reason groups arise that agree with each other. So agreement around you is not proof that you are right. And without a preference chance decides, but the slightest advantage beats chance: then nearly always the same side wins, even from a small minority."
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
    "text": "## Work it out yourself\n\n1. **By hand:** four of your eight neighbours disagree, 3% per neighbour. What is the chance that you change? *(1 − 0.97⁴ = 11.5%.)*\n2. **By hand:** 30% say yes at the start and nobody has an advantage. In how many of 100 worlds does yes win in the end? *(30.)*\n3. **Do it:** stand in a square with the class, everyone with a red or blue card. Each round, take over the colour of one neighbour at random."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo arguments, no news, no leaders, and nobody is stubborn. Everyone has exactly eight neighbours who never move."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Clifford, P., & Sudbury, A. (1973). A model for spatial conflict. *Biometrika*, 60(3), 581–588.\n- Holley, R. A., & Liggett, T. M. (1975). Ergodic theorems for weakly interacting infinite systems and the voter model. *Annals of Probability*, 3(4), 643–663.\n\n**The theory**\n\n- Castellano, C., Fortunato, S., & Loreto, V. (2009). [Statistical physics of social dynamics](https://arxiv.org/pdf/0710.3256). *Reviews of Modern Physics*, 81(2), 591–646. An overview of models of opinions.\n\n**Going further**\n\n- Asch, S. E. (1956). Studies of independence and conformity: a minority of one against a unanimous majority. *Psychological Monographs*, 70(9), 1–70."
   }
  ],
  "questions": [
   {
    "question": "Do people really work like this?",
    "answer": "Partly. In experiments people often take over an answer that they know to be wrong if everyone around them gives it; Solomon Asch showed that in 1951. But people also have arguments, and some never change."
   },
   {
    "question": "Why does not everyone end up the same in reality?",
    "answer": "One stubborn person is enough. If some people never change their minds, the others go on doubting for ever."
   },
   {
    "question": "What about social media?",
    "answer": "There you choose your neighbours. If you drop people who think differently, the patches arise even faster. That is a combination with the example of the red and blue houses."
   }
  ],
  "tour": {
   "title": "Voter model: how opinions take over: a short tour",
   "steps": [
    {
     "title": "Voter model: how opinions take over",
     "text": "People on a grid hold one of two opinions and now and then copy a random neighbour. Without any reason to prefer either opinion, clusters form and grow, and given time one opinion may win everywhere.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the voter model (Clifford & Sudbury 1973, Holley & Liggett 1975) each agent adopts the opinion of a randomly chosen neighbour. There is no persuasion and no preference, only imitation.",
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
      "id": "abm"
     }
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
     "text": "Try these:\n\n1. Does the number of yes-voters drift, or stay near half?\n2. Look at the final grid of the first run: do you see clusters?\n3. With yes at 30 %, how often does yes win over the replications?"
    }
   ]
  }
 }
}
