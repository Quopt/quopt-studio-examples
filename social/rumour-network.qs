{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rumour-network",
 "title": "Rumours on a small-world network",
 "version": 1,
 "field": "social",
 "description": "A rumour starts with one person in a network of 1,000 people who each know a few others. People pass it on, and lose interest when they meet others who already know. Rewiring a few links (a small world) speeds the spread enormously. This example was made with AI. It is for educational purposes only.",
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
      "ignorant",
      999
     ],
     [
      "spreader",
      1
     ],
     [
      "stifler",
      0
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
      "ignorant",
      "spreader",
      0.3,
      "spreader"
     ],
     [
      "spreader",
      "stifler",
      0.05,
      "spreader"
     ],
     [
      "spreader",
      "stifler",
      0.05,
      "stifler"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How the rumour spreads.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "tell",
      0.3
     ],
     [
      "bored",
      0.05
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
  "id": "rumour-network",
  "title": "Rumours on a small-world network",
  "steps": [
   {
    "id": "ag",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "agents"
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
     "expr": "tell if `from` == 'ignorant' else bored"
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
    "id": "random",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Everything mixed up",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru_ready.data"
    },
    "params": {
     "space": "network",
     "steps": 120,
     "neighbours": 6,
     "rewire": 1,
     "replications": 5,
     "seed": 1
    }
   },
   {
    "id": "random_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Everything mixed up: who heard it",
    "inputs": {
     "data": "random.data"
    },
    "params": {
     "name": "heard",
     "expr": "(1000 - ignorant) / 10"
    }
   },
   {
    "id": "random_half_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half, with everything mixed up",
    "inputs": {
     "data": "random_h.data"
    },
    "params": {
     "name": "at",
     "expr": "time if heard >= 50 else 0 / 0"
    }
   },
   {
    "id": "random_half",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Half, with everything mixed up: the first moment",
    "inputs": {
     "data": "random_half_mark.data"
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
    "id": "one_pct",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "1 in 100 links goes far",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru_ready.data"
    },
    "params": {
     "space": "network",
     "steps": 120,
     "neighbours": 6,
     "rewire": 0.01,
     "replications": 5,
     "seed": 1
    }
   },
   {
    "id": "one_pct_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "1 in 100 links goes far: who heard it",
    "inputs": {
     "data": "one_pct.data"
    },
    "params": {
     "name": "heard",
     "expr": "(1000 - ignorant) / 10"
    }
   },
   {
    "id": "one_half_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half, with one in a hundred links far away",
    "inputs": {
     "data": "one_pct_h.data"
    },
    "params": {
     "name": "at",
     "expr": "time if heard >= 50 else 0 / 0"
    }
   },
   {
    "id": "one_half",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Half, with one in a hundred links far away: the first moment",
    "inputs": {
     "data": "one_half_mark.data"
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
    "id": "ring",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Only neighbours",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru_ready.data"
    },
    "params": {
     "space": "network",
     "steps": 120,
     "neighbours": 6,
     "rewire": 0,
     "replications": 5,
     "seed": 1
    }
   },
   {
    "id": "ring_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Only neighbours: who heard it",
    "inputs": {
     "data": "ring.data"
    },
    "params": {
     "name": "heard",
     "expr": "(1000 - ignorant) / 10"
    }
   },
   {
    "id": "ring_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The end, with only neighbours",
    "inputs": {
     "data": "ring_h.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "abm",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Rumours on a small-world network",
    "inputs": {
     "agents": "ag.data",
     "rules": "ru_ready.data"
    },
    "params": {
     "space": "network",
     "steps": 120,
     "neighbours": 6,
     "rewire": 0.1,
     "replications": 5,
     "seed": 1
    }
   },
   {
    "id": "base_h",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Who heard it",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "name": "heard",
     "expr": "(1000 - ignorant) / 10"
    }
   },
   {
    "id": "two",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Neighbours and small world",
    "inputs": {
     "left": "ring_h.data",
     "right": "base_h.data"
    },
    "params": {
     "on": [
      "time"
     ],
     "how": "inner",
     "suffix": "_small"
    }
   },
   {
    "id": "end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The end",
    "inputs": {
     "data": "base_h.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "half_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half have heard it",
    "inputs": {
     "data": "base_h.data"
    },
    "params": {
     "name": "at",
     "expr": "time if heard >= 50 else 0 / 0"
    }
   },
   {
    "id": "half",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Half have heard it: the first moment",
    "inputs": {
     "data": "half_mark.data"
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
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Who knows the rumour",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "spreader",
      "ignorant",
      "stifler"
     ]
    }
   },
   {
    "id": "c_ring",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Heard it, only neighbours, %",
    "inputs": {
     "data": "ring_h.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "heard"
     ],
     "type": "line",
     "names": [
      {
       "column": "heard",
       "name": "Heard it, only neighbours, %"
      }
     ],
     "colours": [
      {
       "name": "heard",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Heard it, %, when everyone knows only neighbours"
    }
   },
   {
    "id": "c_who",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Who knows it",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "ignorant",
      "spreader",
      "stifler"
     ],
     "type": "lines",
     "names": [
      {
       "column": "ignorant",
       "name": "Has not heard it"
      },
      {
       "column": "spreader",
       "name": "Passes it on"
      },
      {
       "column": "stifler",
       "name": "Knows it, tells nobody"
      }
     ],
     "colours": [
      {
       "name": "ignorant",
       "colour": "grey"
      },
      {
       "name": "spreader",
       "colour": "orange"
      },
      {
       "name": "stifler",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People per round, out of 1,000"
    }
   },
   {
    "id": "c_small",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Heard it, small world, %",
    "inputs": {
     "data": "base_h.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "heard"
     ],
     "type": "line",
     "names": [
      {
       "column": "heard",
       "name": "Heard it, small world, %"
      }
     ],
     "colours": [
      {
       "name": "heard",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Heard it, %, when 1 in 10 links goes far away"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Daley and Kendall (1964) modelled rumours like epidemics with three groups: ignorants, spreaders and stiflers. A spreader passes the rumour to ignorant contacts and turns stifler on meeting people who already know.\n\nWatts and Strogatz (1998) showed that in a ring where each person knows only neighbours, news travels slowly, but rewiring a small share of links to random people creates shortcuts: path lengths drop while friends of friends still know each other (a small world). That is why rumours, innovations and diseases spread so fast in real social networks.\n\nReferences: Daley, D. J., & Kendall, D. G. (1964). Epidemics and rumours. Nature, 204, 1118; Watts, D. J., & Strogatz, S. H. (1998). Collective dynamics of 'small-world' networks. Nature, 393, 440–442; Easley, D., & Kleinberg, J. (2010). Networks, Crowds, and Markets, ch. 20–21. Cambridge University Press\n\nData: The model makes its own agents and draws; no observed data.",
  "theory": "Daley and Kendall (1964) modelled rumours like epidemics with three groups: ignorants, spreaders and stiflers. A spreader passes the rumour to ignorant contacts and turns stifler on meeting people who already know.\n\nWatts and Strogatz (1998) showed that in a ring where each person knows only neighbours, news travels slowly, but rewiring a small share of links to random people creates shortcuts: path lengths drop while friends of friends still know each other (a small world). That is why rumours, innovations and diseases spread so fast in real social networks.",
  "references": [
   "Daley, D. J., & Kendall, D. G. (1964). Epidemics and rumours. Nature, 204, 1118",
   "Watts, D. J., & Strogatz, S. H. (1998). Collective dynamics of 'small-world' networks. Nature, 393, 440–442",
   "Easley, D., & Kleinberg, J. (2010). Networks, Crowds, and Markets, ch. 20–21. Cambridge University Press"
  ],
  "exercises": [
   "How long does it take until half the network has heard the rumour?",
   "Set rewire to 0 (a plain ring). How much slower is the spread? And with rewire 1 (random)?",
   "Does everyone hear the rumour in the end? Why not?"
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
    "id": "tell",
    "label": "Chance that you pass it on",
    "cell": {
     "data": "choices",
     "row": {
      "name": "tell"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 1,
    "step": 0.02,
    "unit": "per round",
    "note": "Start value 0.3. A juicy rumour 0.8, a dull one 0.05."
   },
   {
    "id": "bored",
    "label": "Chance that you stop when someone already knows",
    "cell": {
     "data": "choices",
     "row": {
      "name": "bored"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1,
    "step": 0.05,
    "unit": "per round",
    "note": "Start value 0.05."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How did you hear that already?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA thousand people. Each of them knows six others, mostly neighbours. One of them starts a rumour. After {{half.at | decimals 0 | thousands}} rounds half of them know it. If everyone really knew only neighbours, after 120 rounds only {{ring_end.heard | decimals 0 | thousands}}% would have heard it. The difference is a handful of friendships with someone far away.\n\n**What you learn here:** why news travels so fast, what a small world is, and why a rumour dies out by itself."
   },
   {
    "type": "chart",
    "step": "c_who"
   },
   {
    "type": "text",
    "text": "First hardly anything happens, then it goes very fast, and then almost everyone is tired of it. That hill of people passing it on also belongs to epidemics, fashions and hits."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEveryone is in one of three groups:\n\n- **Has not heard it.** Per round and per acquaintance who passes it on, there is a chance of {{choice_row.tell | percent | decimals 0 | thousands}} of hearing it.\n- **Passes it on.** Until you tell someone who already knew. Then you feel silly and stop, with a chance of {{choice_row.bored | percent | decimals 0 | thousands}} per acquaintance per round.\n- **Knows it, but tells nobody.**\n\nThe network is a circle: everyone knows the three to the left and the three to the right. Then one in ten of those links is moved to someone at random. Duncan Watts and Steven Strogatz discovered in 1998 what that does: your friends still know each other, but the whole world is only a few steps away. They called it a **small world**.\n\nThe model repeats everything five times and takes the average."
   },
   {
    "type": "text",
    "text": "## Start the rumour\n\nPredict first, then move the sliders.\n\n1. Compare the four networks in the result. Which step makes the biggest difference: from 1 in 100 to 1 in 10, or from 1 in 10 to everything?\n2. Make the rumour dull: 0.04. Does everyone still hear it?\n3. Let people be embarrassed at once: 1. What share never hears it?"
   },
   {
    "type": "sliders",
    "text": "**Only neighbours: heard it after 120 rounds:** {{ring_end.heard | decimals 0 | thousands}}%, with your choices **{{ring_end.heard | choices | decimals 0 | thousands}}%**\n\n**1 in 100 links far away: half know it after (… means: never):** {{one_half.at | decimals 0 | thousands}} rounds, with your choices **{{one_half.at | choices | decimals 0 | thousands}} rounds**\n\n**1 in 10 links far away: half know it after:** {{half.at | decimals 0 | thousands}} rounds, with your choices **{{half.at | choices | decimals 0 | thousands}} rounds**\n\n**Everything mixed up: half know it after:** {{random_half.at | decimals 0 | thousands}} rounds, with your choices **{{random_half.at | choices | decimals 0 | thousands}} rounds**\n\n**1 in 10 links far away: heard it in the end:** {{end.heard | decimals 0 | thousands}}%, with your choices **{{end.heard | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_small"
   },
   {
    "type": "chart",
    "step": "c_ring"
   },
   {
    "type": "chart",
    "step": "c_who"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA few far links do almost all the work. One in a hundred already makes it much faster, and after one in ten there is little left to gain. That is why a disease crosses the world with a handful of travellers, and why an acquaintance from another circle often tells you more news than your best friend."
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
    "text": "## Work it out yourself\n\n1. **By hand:** only neighbours, and everyone tells the three to the left and right at once. How many know it after 10 rounds? *(1 + 10 × 6 = 61.)*\n2. **By hand:** everyone knows six **new** people. How many know it after 4 rounds, roughly? *(1 + 6 + 30 + 150 + 750 = 937, if each tells five others.)*\n3. **Do it:** ask in class who knows someone in another country. How many steps to the king or the president?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEveryone has about the same number of acquaintances. In reality some have hundreds, and they matter enormously. The rumour does not change on its way either."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Daley, D. J., & Kendall, D. G. (1964). Epidemics and rumours. *Nature*, 204, 1118.\n- Watts, D. J., & Strogatz, S. H. (1998). Collective dynamics of 'small-world' networks. *Nature*, 393, 440–442.\n\n**The theory**\n\n- Easley, D., & Kleinberg, J. (2010). [Networks, Crowds, and Markets](https://cs.cornell.edu/home/kleinber/networks-book), chapters 20–21. Free to read.\n\n**Going further**\n\n- Vosoughi, S., Roy, D., & Aral, S. (2018). The spread of true and false news online. *Science*, 359(6380), 1146–1151."
   }
  ],
  "questions": [
   {
    "question": "Is it true that everyone in the world is six steps apart?",
    "answer": "Roughly. Stanley Milgram tried it in 1967 with parcels: those that arrived took about six steps, but most never arrived. On Facebook in 2016 the average was 3.6 steps between."
   },
   {
    "question": "Does a rumour go exactly like a disease?",
    "answer": "Almost. The difference is the end. You recover from a disease by yourself. You stop with a rumour **because** others already know it."
   },
   {
    "question": "Does false news go faster than true news?",
    "answer": "On Twitter it did: in research from 2018 false news reached people about six times as fast. Not because of robots, but because it was more surprising."
   }
  ],
  "tour": {
   "title": "Rumours on a small-world network: a short tour",
   "steps": [
    {
     "title": "Rumours on a small-world network",
     "text": "A rumour starts with one person in a network of 1,000 people who each know a few others. People pass it on, and lose interest when they meet others who already know. Rewiring a few links (a small world) speeds the spread enormously.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Daley and Kendall (1964) modelled rumours like epidemics with three groups: ignorants, spreaders and stiflers. A spreader passes the rumour to ignorant contacts and turns stifler on meeting people who already know.",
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
     "title": "Your turn",
     "text": "Try these:\n\n1. How long does it take until half the network has heard the rumour?\n2. Set rewire to 0 (a plain ring). How much slower is the spread? And with rewire 1 (random)?\n3. Does everyone hear the rumour in the end? Why not?"
    }
   ]
  }
 }
}
