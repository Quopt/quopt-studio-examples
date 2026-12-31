{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "natural-selection",
 "title": "Natural selection: the peppered moth",
 "version": 1,
 "field": "biology",
 "description": "In industrial England the dark form of the peppered moth went from rare to common in fifty years, because birds found the light moths on sooty trees. The model follows the allele for the dark form, generation by generation. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "dark_share"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. Transactions of the Cambridge Philosophical Society, 23, 19–41",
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
      "dark_share",
      "stock",
      "start_share",
      "selection",
      "",
      "",
      "Population",
      "",
      "Share of the dark allele p"
     ],
     [
      "selection",
      "flow",
      "s * dark_share * (1 - dark_share) / (1 + s * dark_share)",
      "",
      "",
      "",
      "Population",
      "1/generation",
      "Haldane's change per generation"
     ],
     [
      "light_share",
      "aux",
      "1 - dark_share",
      "",
      "",
      "",
      "Population",
      "",
      "Share of the light allele"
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
      "start_share",
      0.01,
      "Share of the dark allele at the start"
     ],
     [
      "s",
      0.3,
      "Selective advantage of the dark form"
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
  "weak": {
   "of": "constants",
   "title": "Weak selection (s = 0.05)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "s"
     },
     "column": "value",
     "value": 0.05,
     "was": 0.3
    }
   ]
  },
  "clean_air": {
   "of": "constants",
   "title": "Clean air: dark at a disadvantage",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_share"
     },
     "column": "value",
     "value": 0.95,
     "was": 0.01
    },
    {
     "match": {
      "name": "s"
     },
     "column": "value",
     "value": -0.2,
     "was": 0.3
    }
   ]
  }
 },
 "scenarios": {
  "weak": {
   "title": "Weak selection (s = 0.05)",
   "variants": [
    "weak"
   ]
  },
  "clean_air": {
   "title": "Clean air: dark at a disadvantage",
   "variants": [
    "clean_air"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "natural-selection",
  "title": "Natural selection: the peppered moth",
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
     "stop": 80,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "pct",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share of the dark form, %",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "dark_pct",
     "expr": "100 * dark_share"
    }
   },
   {
    "id": "pct_change",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Change per generation, percentage points",
    "inputs": {
     "data": "pct.data"
    },
    "params": {
     "name": "change_pct",
     "expr": "100 * selection"
    }
   },
   {
    "id": "c_change",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Change, percentage points",
    "inputs": {
     "data": "pct_change.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "change_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "change_pct",
       "name": "Change, percentage points"
      }
     ],
     "colours": [
      {
       "name": "change_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Change per generation, percentage points"
    }
   },
   {
    "id": "c_dark",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Dark form, %",
    "inputs": {
     "data": "pct_change.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "dark_pct"
     ],
     "type": "area",
     "names": [
      {
       "column": "dark_pct",
       "name": "Dark form, %"
      }
     ],
     "colours": [
      {
       "name": "dark_pct",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Share of the gene for the dark form, %, per generation"
    }
   },
   {
    "id": "half",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The dark form has the majority",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "dark_share",
       "op": ">=",
       "value": 0.5
      }
     ]
    }
   },
   {
    "id": "half_at",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The first generation with a dark majority",
    "inputs": {
     "data": "half.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "time",
       "name": "generation"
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
    "title": "Share of the dark form",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "dark_share",
      "light_share",
      "selection"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Haldane (1924) worked out how fast selection changes an allele's frequency p. If carriers of the favoured allele leave 1 + s offspring for every one of the others, then per generation Δp = s·p·(1 − p)/(1 + s·p) for a haploid trait (dominance changes the details, not the shape). The frequency follows an S-curve: slow while the allele is rare, fastest at p = ½, slow again near fixation.\n\nWith s = 0.3 the dark form spreads from 1 % to over 90 % in about forty generations, as recorded around Manchester. When the air was cleaned after 1956 the selection reversed and the light form came back (Cook 2003).\n\nReferences: Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. Transactions of the Cambridge Philosophical Society, 23, 19–41; Kettlewell, H. B. D. (1955). Selection experiments on industrial melanism in the Lepidoptera. Heredity, 9, 323–342; Cook, L. M. (2003). The rise and fall of the carbonaria form of the peppered moth. Quarterly Review of Biology, 78(4), 399–417\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Haldane (1924) worked out how fast selection changes an allele's frequency p. If carriers of the favoured allele leave 1 + s offspring for every one of the others, then per generation Δp = s·p·(1 − p)/(1 + s·p) for a haploid trait (dominance changes the details, not the shape). The frequency follows an S-curve: slow while the allele is rare, fastest at p = ½, slow again near fixation.\n\nWith s = 0.3 the dark form spreads from 1 % to over 90 % in about forty generations, as recorded around Manchester. When the air was cleaned after 1956 the selection reversed and the light form came back (Cook 2003).",
  "references": [
   "Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. Transactions of the Cambridge Philosophical Society, 23, 19–41",
   "Kettlewell, H. B. D. (1955). Selection experiments on industrial melanism in the Lepidoptera. Heredity, 9, 323–342",
   "Cook, L. M. (2003). The rise and fall of the carbonaria form of the peppered moth. Quarterly Review of Biology, 78(4), 399–417"
  ],
  "exercises": [
   "How many generations does the dark form need to go from 1 % to 50 %? And from 50 % to 99 %?",
   "With s = 0.05, how long does the same change take?",
   "Why is the change slowest when the allele is rare?"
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
    "id": "s",
    "label": "Advantage of the dark form",
    "cell": {
     "data": "constants",
     "row": {
      "name": "s"
     },
     "column": "value"
    },
    "min": -0.5,
    "max": 1,
    "step": 0.05,
    "unit": "",
    "note": "0.1 means 10% more young. Below 0 the dark form is worse off, as in clean air.",
    "min_text": "clean air",
    "max_text": "thick soot"
   },
   {
    "id": "start_share",
    "label": "Share of the dark form at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "start_share"
     },
     "column": "value"
    },
    "min": 0.01,
    "max": 0.99,
    "step": 0.01,
    "unit": "",
    "note": "1% is a rare form, 99% is nearly all."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The moth that turned black\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1848 a black peppered moth was a rarity in Manchester. Fifty years later nearly all were black. Soot had darkened the trees, and birds found the light moths first. In this model the gene for the dark form goes from {{k_row.start_share | percent | decimals 0 | thousands}} to {{sim.data.dark_share | time = 25 | percent | decimals 0 | thousands}} in twenty-five generations.\n\n**What you learn here:** how natural selection works, why a small advantage is enough, and why the change is slow, then fast, then slow again."
   },
   {
    "type": "chart",
    "step": "c_dark"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nSay that ten light moths leave ten young, and ten dark moths leave thirteen. That is an advantage **s** of {{k_row.s | decimals 1 | thousands}}. Then the share p of the dark form changes each generation by\n\n**change = s × p × (1 − p) ÷ (1 + s × p)**\n\nThe part p × (1 − p) is the chance that two moths differ. Selection can only choose when there is something to choose. When nearly all moths are light, or nearly all are dark, it has little to work with."
   },
   {
    "type": "text",
    "text": "## Change the advantage\n\nPredict first, then move the sliders.\n\n1. Set the advantage to 0.05. That is tiny. Does the dark form still win?\n2. The air gets clean: start at 0.95 with an advantage of −0.2. What happens?\n3. Set the advantage to 0. What does the line do?"
   },
   {
    "type": "sliders",
    "text": "**After 25 generations:** {{sim.data.dark_share | time = 25 | percent | decimals 0 | thousands}}, with your choices **{{sim.data.dark_share | time = 25 | choices | percent | decimals 0 | thousands}}**\n\n**After 80 generations:** {{sim.data.dark_share | time = last | percent | decimals 0 | thousands}}, with your choices **{{sim.data.dark_share | time = last | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_dark"
   },
   {
    "type": "chart",
    "step": "c_change"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nAn advantage works like interest on interest. Even a small one wins in the end, it only takes longer: with 0.05 the eighty generations of this chart are not enough. The change is fastest when both forms are equally common."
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
    "text": "## Work it out yourself\n\n1. **By hand:** with p = 0.5 and s = 0.3, how large is the change in one generation? *(0.3 × 0.25 ÷ 1.15 = 0.065, so 6.5 percentage points.)*\n2. **In class:** lay out paper moths on newspaper and on white paper. Give everybody ten seconds to pick five. Count what is left and let those have young.\n3. **Discuss:** bacteria that survive an antibiotic. Which slider is the antibiotic?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe dark form is in reality dominant: one copy of the gene is enough to be black. That makes the start faster and the end slower. The model also leaves out chance and moths that fly in from elsewhere."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Haldane, J. B. S. (1924). A mathematical theory of natural and artificial selection, part I. *Transactions of the Cambridge Philosophical Society*, 23, 19–41.\n- Kettlewell, H. B. D. (1955). Selection experiments on industrial melanism in the Lepidoptera. *Heredity*, 9, 323–342.\n\n**The theory**\n\n- OpenStax Biology 2e, [Adaptive evolution](https://openstax.org/books/biology-2e/pages/19-3-adaptive-evolution). Fitness and the kinds of selection, in a free textbook.\n\n**Going further**\n\n- Cook, L. M., Grant, B. S., Saccheri, I. J., & Mallet, J. (2012). [Selective bird predation on the peppered moth: the last experiment of Michael Majerus](https://pmc.ncbi.nlm.nih.gov/articles/PMC3391436). *Biology Letters*, 8(4), 609–612. Short and free.\n- Cook, L. M. (2003). The rise and fall of the carbonaria form of the peppered moth. *Quarterly Review of Biology*, 78(4), 399–417."
   }
  ],
  "questions": [
   {
    "question": "Do the moths turn black because they need to?",
    "answer": "No. A moth does not change its colour. Dark moths were already there by chance, and more of them survived to have young. The population changes, not the animal."
   },
   {
    "question": "What happened when the air became clean?",
    "answer": "Britain cleaned its air from 1956 on. The light form came back, and today the dark one is rare again. Selection has no direction of its own: it follows the surroundings."
   },
   {
    "question": "Are birds really the cause?",
    "answer": "Yes. There was a long debate about the early experiments. Michael Majerus then followed nearly 5,000 moths in his own garden for six years. Birds ate more of the dark ones, enough to explain the decline."
   }
  ],
  "tour": {
   "title": "Natural selection: the peppered moth: a short tour",
   "steps": [
    {
     "title": "Natural selection: the peppered moth",
     "text": "In industrial England the dark form of the peppered moth went from rare to common in fifty years, because birds found the light moths on sooty trees. The model follows the allele for the dark form, generation by generation.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Haldane (1924) worked out how fast selection changes an allele's frequency p. If carriers of the favoured allele leave 1 + s offspring for every one of the others, then per generation Δp = s·p·(1 − p)/(1 + s·p) for a haploid trait (dominance changes the details, not the shape). The frequency follows an S-curve: slow while the allele is rare, fastest at p = ½, slow again near fixation.",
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
     "ask": "Why does Share of the dark allele p change like this?",
     "object": {
      "type": "chart",
      "variable": "dark_share"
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
     "text": "Try these:\n\n1. How many generations does the dark form need to go from 1 % to 50 %? And from 50 % to 99 %?\n2. With s = 0.05, how long does the same change take?\n3. Why is the change slowest when the allele is rare?"
    }
   ]
  }
 }
}
