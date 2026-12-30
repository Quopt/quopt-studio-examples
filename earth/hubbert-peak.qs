{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "hubbert-peak",
 "title": "Peak oil: Hubbert's curve",
 "version": 1,
 "field": "earth",
 "description": "Oil is discovered, then produced. Because the resource is finite, production rises, peaks and declines in a bell curve that follows the discoveries with a lag. Hubbert predicted the US peak this way in 1956.",
 "assistant": {
  "main_variable": "production"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Hubbert, M. K. (1956). Nuclear energy and the fossil fuels. Drilling and Production Practice, American Petroleum Institute, 7–25",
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
      "undiscovered",
      "stock",
      "ultimate - 1",
      "",
      "discovery",
      "",
      "Resource",
      "Gbarrel",
      "Oil not yet found"
     ],
     [
      "reserves",
      "stock",
      "1",
      "discovery",
      "production",
      "",
      "Resource",
      "Gbarrel",
      "Known reserves"
     ],
     [
      "produced",
      "stock",
      "0",
      "production",
      "",
      "",
      "Resource",
      "Gbarrel",
      "Cumulative production"
     ],
     [
      "discovery",
      "flow",
      "discovery_rate * undiscovered * (reserves + produced) / ultimate",
      "",
      "",
      "",
      "Resource",
      "Gbarrel/year",
      "Finds: more exploration as the industry grows, fewer finds as the field is searched"
     ],
     [
      "production",
      "flow",
      "production_rate * reserves",
      "",
      "",
      "",
      "Resource",
      "Gbarrel/year",
      "Production: a share of known reserves each year"
     ],
     [
      "half_produced",
      "aux",
      "IF produced >= ultimate / 2 THEN 1 ELSE 0",
      "",
      "",
      "",
      "Resource",
      "",
      "1 once half the resource is produced"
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
      "ultimate",
      200,
      "Ultimately recoverable oil (Gbarrel)"
     ],
     [
      "discovery_rate",
      0.12,
      "Discovery growth rate per year"
     ],
     [
      "production_rate",
      0.08,
      "Share of reserves produced per year"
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
  "bigger_field": {
   "of": "constants",
   "title": "Twice the resource",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "ultimate"
     },
     "column": "value",
     "value": 400,
     "was": 200
    }
   ]
  },
  "faster_pumping": {
   "of": "constants",
   "title": "Faster production",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "production_rate"
     },
     "column": "value",
     "value": 0.15,
     "was": 0.08
    }
   ]
  }
 },
 "scenarios": {
  "bigger_field": {
   "title": "Twice the resource",
   "variants": [
    "bigger_field"
   ]
  },
  "faster_pumping": {
   "title": "Faster production",
   "variants": [
    "faster_pumping"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "hubbert-peak",
  "title": "Peak oil: Hubbert's curve",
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
     "start": 1900,
     "stop": 2050,
     "dt": 0.1,
     "save_every": 8
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Discoveries and production",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "production",
      "discovery",
      "reserves",
      "produced"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Hubbert (1956) observed that the production of a finite resource follows a bell-shaped curve: easy finds come first, production grows with investment, and as the remaining resource shrinks, finding and producing more gets harder.\n\nHere discoveries depend on exploration effort and on what is still undiscovered (a logistic pattern), and production draws down the known reserves. The production peak comes years after the discovery peak, roughly when half the resource has been produced. Prices and technology move the curve in reality, but the stock-and-flow logic of depletion stays.\n\nReferences: Hubbert, M. K. (1956). Nuclear energy and the fossil fuels. Drilling and Production Practice, American Petroleum Institute, 7–25; Deffeyes, K. S. (2001). Hubbert's Peak: The Impending World Oil Shortage. Princeton University Press; Sterman, J. D., & Richardson, G. P. (1985). An experiment to evaluate methods for estimating fossil fuel resources. Journal of Forecasting, 4(2), 197–226\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Hubbert (1956) observed that the production of a finite resource follows a bell-shaped curve: easy finds come first, production grows with investment, and as the remaining resource shrinks, finding and producing more gets harder.\n\nHere discoveries depend on exploration effort and on what is still undiscovered (a logistic pattern), and production draws down the known reserves. The production peak comes years after the discovery peak, roughly when half the resource has been produced. Prices and technology move the curve in reality, but the stock-and-flow logic of depletion stays.",
  "references": [
   "Hubbert, M. K. (1956). Nuclear energy and the fossil fuels. Drilling and Production Practice, American Petroleum Institute, 7–25",
   "Deffeyes, K. S. (2001). Hubbert's Peak: The Impending World Oil Shortage. Princeton University Press",
   "Sterman, J. D., & Richardson, G. P. (1985). An experiment to evaluate methods for estimating fossil fuel resources. Journal of Forecasting, 4(2), 197–226"
  ],
  "exercises": [
   "How many years separate the discovery peak and the production peak?",
   "Is production at its peak when about half the oil is produced?",
   "Twice the resource: by how many years does the peak move?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Peak oil: Hubbert's curve: a short tour",
   "steps": [
    {
     "title": "Peak oil: Hubbert's curve",
     "text": "Oil is discovered, then produced. Because the resource is finite, production rises, peaks and declines in a bell curve that follows the discoveries with a lag. Hubbert predicted the US peak this way in 1956.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Hubbert (1956) observed that the production of a finite resource follows a bell-shaped curve: easy finds come first, production grows with investment, and as the remaining resource shrinks, finding and producing more gets harder.",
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
     "ask": "Why does Production: a share of known reserves each year [Gbarrel/year] change like this?",
     "object": {
      "type": "chart",
      "variable": "production"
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
     "text": "Try these:\n\n1. How many years separate the discovery peak and the production peak?\n2. Is production at its peak when about half the oil is produced?\n3. Twice the resource: by how many years does the peak move?"
    }
   ]
  }
 }
}
