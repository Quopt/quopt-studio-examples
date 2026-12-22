{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ssb-norway-electric",
 "title": "Norway: how fast can a country go electric?",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of Statistics Norway: every new car since 1995 and all cars on the road, by fuel. New petrol and diesel cars have all but disappeared, but the cars on the road follow years later. And Oslo is far ahead of the north.",
 "assistant": {
  "main_result": "race.data"
 },
 "data": {
  "new_cars": {
   "title": "New private cars by fuel since 1995, Statistics Norway (14020)",
   "jsonstat": {
    "office": "SSB",
    "table": "14020",
    "filter": {
     "TypeRegistrering": [
      "N"
     ],
     "DrivstoffType": [
      "*"
     ],
     "ContentsCode": [
      "Personbiler"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://data.ssb.no/api/pxwebapi/v2/tables/14020/data?lang=en&outputFormat=json-stat2&valueCodes[TypeRegistrering]=N&valueCodes[DrivstoffType]=*&valueCodes[ContentsCode]=Personbiler&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Norway",
   "description": "First time registered new private cars per month by type of fuel.",
   "definition": {
    "measure": "First time registered new private cars",
    "unit": "cars",
    "method": "Vehicle register",
    "frequency": "monthly",
    "coverage": "Norway"
   }
  },
  "stock": {
   "title": "Private cars on the road by fuel since 2008, Statistics Norway (07849)",
   "jsonstat": {
    "office": "SSB",
    "table": "07849",
    "filter": {
     "Region": [
      "0"
     ],
     "DrivstoffType": [
      "*"
     ],
     "ContentsCode": [
      "Personbil1"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://data.ssb.no/api/pxwebapi/v2/tables/07849/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=0&valueCodes[DrivstoffType]=*&valueCodes[ContentsCode]=Personbil1&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Norway",
   "description": "Registered private cars at the end of the year by type of fuel.",
   "definition": {
    "measure": "Registered private cars",
    "unit": "cars",
    "method": "Vehicle register",
    "frequency": "annual, 31 December",
    "coverage": "Norway"
   }
  },
  "counties": {
   "title": "Private cars by fuel and county, Statistics Norway (07849)",
   "jsonstat": {
    "office": "SSB",
    "table": "07849",
    "filter": {
     "Region": [
      "03",
      "11",
      "15",
      "18",
      "31",
      "32",
      "33",
      "34",
      "39",
      "40",
      "42",
      "46",
      "50",
      "55",
      "56"
     ],
     "DrivstoffType": [
      "*"
     ],
     "ContentsCode": [
      "Personbil1"
     ],
     "Tid": [
      "2025"
     ]
    }
   },
   "source": "https://data.ssb.no/api/pxwebapi/v2/tables/07849/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=03,11,15,18,31,32,33,34,39,40,42,46,50,55,56&valueCodes[DrivstoffType]=*&valueCodes[ContentsCode]=Personbil1&valueCodes[Tid]=2025#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Norway",
   "description": "Registered private cars at the end of 2025 by type of fuel, 15 counties.",
   "definition": {
    "measure": "Registered private cars",
    "unit": "cars",
    "method": "Vehicle register",
    "frequency": "annual, 31 December",
    "coverage": "Norway, counties"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "ssb-norway-electric",
  "title": "Norway: how fast can a country go electric?",
  "steps": [
   {
    "id": "new_cars",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "New cars per month",
    "params": {
     "data": "new_cars",
     "columns": [
      "DrivstoffType_title",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "year",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Year",
    "inputs": {
     "data": "new_cars.data"
    },
    "params": {
     "name": "year",
     "expr": "number(substr(Tid, 1, 4))"
    }
   },
   {
    "id": "recent",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Since 2008",
    "inputs": {
     "data": "year.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": ">=",
       "value": 2008
      }
     ],
     "columns": []
    }
   },
   {
    "id": "new_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per fuel",
    "inputs": {
     "data": "recent.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "DrivstoffType_title",
     "values": "value",
     "fn": "sum"
    }
   },
   {
    "id": "new_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "new_wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "year",
       "rename": ""
      },
      {
       "column": "Electric/zero-emission",
       "rename": "electric"
      },
      {
       "column": "Hybrid",
       "rename": "hybrid"
      },
      {
       "column": "Fossil",
       "rename": "petrol_diesel"
      },
      {
       "column": "Other fuel",
       "rename": "other"
      }
     ]
    }
   },
   {
    "id": "n1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Electric, %",
    "inputs": {
     "data": "new_named.data"
    },
    "params": {
     "name": "electric_pct",
     "expr": "round(100 * electric / (electric + hybrid + petrol_diesel + other), 1)"
    }
   },
   {
    "id": "n2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Hybrid, %",
    "inputs": {
     "data": "n1.data"
    },
    "params": {
     "name": "hybrid_pct",
     "expr": "round(100 * hybrid / (electric + hybrid + petrol_diesel + other), 1)"
    }
   },
   {
    "id": "n3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Petrol and diesel, %",
    "inputs": {
     "data": "n2.data"
    },
    "params": {
     "name": "petrol_diesel_pct",
     "expr": "round(100 * petrol_diesel / (electric + hybrid + petrol_diesel + other), 1)"
    }
   },
   {
    "id": "c_new",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "New cars",
    "inputs": {
     "data": "n3.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "electric_pct",
      "hybrid_pct",
      "petrol_diesel_pct"
     ],
     "type": "stacked_bar",
     "title": "New private cars by fuel, % (2026: up to the latest month)"
    }
   },
   {
    "id": "stock",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Cars on the road",
    "params": {
     "data": "stock",
     "columns": [
      "DrivstoffType_title",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "stock_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per fuel",
    "inputs": {
     "data": "stock.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "DrivstoffType_title",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "stock_all",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "All cars",
    "inputs": {
     "data": "stock_wide.data"
    },
    "params": {
     "name": "all_cars",
     "expr": "Petrol + Diesel + Paraffin + Gas + Electricity + `Other fuel`"
    }
   },
   {
    "id": "stock_share",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Electric on the road, %",
    "inputs": {
     "data": "stock_all.data"
    },
    "params": {
     "name": "on_the_road_pct",
     "expr": "round(100 * Electricity / all_cars, 1)"
    }
   },
   {
    "id": "c_stock",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Cars on the road",
    "inputs": {
     "data": "stock_share.data"
    },
    "params": {
     "x": "Tid",
     "primary": [
      "Electricity",
      "Other fuel",
      "Diesel",
      "Petrol"
     ],
     "type": "stacked_area",
     "title": "Private cars on the road by fuel"
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "New cars and all cars",
    "inputs": {
     "left": "n3.data",
     "right": "stock_share.data"
    },
    "params": {
     "how": "inner",
     "left_on": [
      "year"
     ],
     "right_on": [
      "Tid"
     ]
    }
   },
   {
    "id": "race",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "year",
       "rename": ""
      },
      {
       "column": "electric_pct",
       "rename": "new_cars_pct"
      },
      {
       "column": "on_the_road_pct",
       "rename": ""
      }
     ]
    }
   },
   {
    "id": "c_race",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Flow and stock",
    "inputs": {
     "data": "race.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "new_cars_pct",
      "on_the_road_pct"
     ],
     "type": "lines",
     "title": "Electric cars, % of new cars and % of all cars on the road"
    }
   },
   {
    "id": "counties",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Cars per county",
    "params": {
     "data": "counties",
     "columns": [
      "Region",
      "DrivstoffType_title",
      "value"
     ]
    }
   },
   {
    "id": "counties_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A row per county",
    "inputs": {
     "data": "counties.data"
    },
    "params": {
     "rows": [
      "Region"
     ],
     "key": "DrivstoffType_title",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "counties_share",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Electric, %",
    "inputs": {
     "data": "counties_wide.data"
    },
    "params": {
     "name": "electric_pct",
     "expr": "round(100 * Electricity / (Petrol + Diesel + Paraffin + Gas + Electricity + `Other fuel`), 1)"
    }
   },
   {
    "id": "counties_named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Names of the counties",
    "inputs": {
     "data": "counties_share.data"
    },
    "params": {
     "column": "Region",
     "into": "county",
     "mapping": [
      {
       "from": "03",
       "to": "Oslo"
      },
      {
       "from": "11",
       "to": "Rogaland"
      },
      {
       "from": "15",
       "to": "Møre og Romsdal"
      },
      {
       "from": "18",
       "to": "Nordland"
      },
      {
       "from": "31",
       "to": "Østfold"
      },
      {
       "from": "32",
       "to": "Akershus"
      },
      {
       "from": "33",
       "to": "Buskerud"
      },
      {
       "from": "34",
       "to": "Innlandet"
      },
      {
       "from": "39",
       "to": "Vestfold"
      },
      {
       "from": "40",
       "to": "Telemark"
      },
      {
       "from": "42",
       "to": "Agder"
      },
      {
       "from": "46",
       "to": "Vestland"
      },
      {
       "from": "50",
       "to": "Trøndelag"
      },
      {
       "from": "55",
       "to": "Troms"
      },
      {
       "from": "56",
       "to": "Finnmark"
      }
     ]
    }
   },
   {
    "id": "counties_sorted",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "From high to low",
    "inputs": {
     "data": "counties_named.data"
    },
    "params": {
     "order_by": "electric_pct",
     "n": 15,
     "largest": true
    }
   },
   {
    "id": "c_counties",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Per county",
    "inputs": {
     "data": "counties_sorted.data"
    },
    "params": {
     "x": "county",
     "primary": [
      "electric_pct"
     ],
     "type": "bar",
     "title": "Electric cars per county, % of all private cars, end of 2025"
    }
   },
   {
    "id": "page",
    "module": "viz.dashboard",
    "version": "1.0.0",
    "title": "All on one page",
    "params": {
     "items": [
      {
       "step": "c_new",
       "width": 1,
       "caption": "New private cars by fuel, % (2026: up to the latest month)"
      },
      {
       "step": "c_race",
       "width": 1,
       "caption": "Electric cars, % of new cars and % of all cars on the road"
      },
      {
       "step": "c_stock",
       "width": 1,
       "caption": "Private cars on the road by fuel"
      },
      {
       "step": "c_counties",
       "width": 1,
       "caption": "Electric cars per county, % of all private cars, end of 2025"
      }
     ],
     "columns": 2,
     "title": "How fast can a country go electric?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Norway is the experiment the world watches. Electric cars were free of purchase tax and VAT for years, paid less toll and could use the bus lane, while petrol and diesel cars were taxed heavily. The share of electric cars in new sales went from almost nothing to nearly everything in about fifteen years: an S-curve, as with most new technology.\n\nNew cars are a flow, the cars on the road are a stock. A car lasts some fifteen to twenty years, so the stock changes slowly even when the flow has turned completely. The distance between the two lines is the time the transition still needs, and it explains why emissions fall later than sales suggest.\n\nDifferences between counties show what else matters: distances, cold, income, toll roads and the number of charging points. In the stock table hybrids are part of the other fuels.\n\nReferences: Statistics Norway, table 14020, First time registered vehicles, by type of registration and type of fuel; Statistics Norway, table 07849, Registered vehicles, by type of transport and type of fuel; Rogers, E. M. (2003). Diffusion of innovations (5th ed.). Free Press\n\nData: Read live from Statistics Norway when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Statistics Norway.",
  "theory": "Norway is the experiment the world watches. Electric cars were free of purchase tax and VAT for years, paid less toll and could use the bus lane, while petrol and diesel cars were taxed heavily. The share of electric cars in new sales went from almost nothing to nearly everything in about fifteen years: an S-curve, as with most new technology.\n\nNew cars are a flow, the cars on the road are a stock. A car lasts some fifteen to twenty years, so the stock changes slowly even when the flow has turned completely. The distance between the two lines is the time the transition still needs, and it explains why emissions fall later than sales suggest.\n\nDifferences between counties show what else matters: distances, cold, income, toll roads and the number of charging points. In the stock table hybrids are part of the other fuels.",
  "references": [
   "Statistics Norway, table 14020, First time registered vehicles, by type of registration and type of fuel",
   "Statistics Norway, table 07849, Registered vehicles, by type of transport and type of fuel",
   "Rogers, E. M. (2003). Diffusion of innovations (5th ed.). Free Press"
  ],
  "exercises": [
   "In which year did electric cars pass half of the new cars, and when will they pass half of all cars?",
   "Read the vans or lorries instead of the private cars: how far behind are they?",
   "What happened to diesel cars after 2012, and why?"
  ],
  "data": "Read live from Statistics Norway when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Statistics Norway."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Norway: how fast can a country go electric?: a short tour",
   "steps": [
    {
     "title": "Norway: how fast can a country go electric?",
     "text": "Two tables of Statistics Norway: every new car since 1995 and all cars on the road, by fuel. New petrol and diesel cars have all but disappeared, but the cars on the road follow years later. And Oslo is far ahead of the north.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Norway is the experiment the world watches. Electric cars were free of purchase tax and VAT for years, paid less toll and could use the bus lane, while petrol and diesel cars were taxed heavily. The share of electric cars in new sales went from almost nothing to nearly everything in about fifteen years: an S-curve, as with most new technology.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "All on one page",
     "text": "Open the last step of the pipeline, All on one page: the charts of this example together, with the map if it has one.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "race"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. In which year did electric cars pass half of the new cars, and when will they pass half of all cars?\n2. Read the vans or lorries instead of the private cars: how far behind are they?\n3. What happened to diesel cars after 2012, and why?"
    }
   ]
  }
 }
}
