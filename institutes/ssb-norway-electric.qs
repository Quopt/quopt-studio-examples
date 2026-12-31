{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ssb-norway-electric",
 "title": "Norway: how fast can a country go electric?",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of Statistics Norway: every new car since 1995 and all cars on the road, by fuel. New petrol and diesel cars have all but disappeared, but the cars on the road follow years later. And Oslo is far ahead of the north. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "How it goes on.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "new_share",
      96
     ],
     [
      "life",
      15
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "later": {
   "title": "Years from now",
   "description": "The values of year_x along the curve. One row per value.",
   "embedded": {
    "columns": [
     "year_x"
    ],
    "rows": [
     [
      2025
     ],
     [
      2026
     ],
     [
      2027
     ],
     [
      2028
     ],
     [
      2029
     ],
     [
      2030
     ],
     [
      2031
     ],
     [
      2032
     ],
     [
      2033
     ],
     [
      2034
     ],
     [
      2035
     ],
     [
      2036
     ],
     [
      2037
     ],
     [
      2038
     ],
     [
      2039
     ],
     [
      2040
     ],
     [
      2041
     ],
     [
      2042
     ],
     [
      2043
     ],
     [
      2044
     ],
     [
      2045
     ],
     [
      2046
     ],
     [
      2047
     ],
     [
      2048
     ],
     [
      2049
     ],
     [
      2050
     ],
     [
      2051
     ],
     [
      2052
     ],
     [
      2053
     ],
     [
      2054
     ],
     [
      2055
     ],
     [
      2056
     ],
     [
      2057
     ],
     [
      2058
     ],
     [
      2059
     ],
     [
      2060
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
    "id": "c_kind",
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
     "names": [
      {
       "column": "electric_pct",
       "name": "Electric"
      },
      {
       "column": "hybrid_pct",
       "name": "Hybrid"
      },
      {
       "column": "petrol_diesel_pct",
       "name": "Petrol and diesel"
      }
     ],
     "colours": [
      {
       "name": "electric_pct",
       "colour": "green"
      },
      {
       "name": "hybrid_pct",
       "colour": "blue"
      },
      {
       "name": "petrol_diesel_pct",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "New cars by fuel, %"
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
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Electric",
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
     "names": [
      {
       "column": "new_cars_pct",
       "name": "New cars"
      },
      {
       "column": "on_the_road_pct",
       "name": "All cars"
      }
     ],
     "colours": [
      {
       "name": "new_cars_pct",
       "colour": "blue"
      },
      {
       "name": "on_the_road_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Electric cars: % of new cars and % of all cars"
    }
   },
   {
    "id": "race_l",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "race.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "race_s",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Where it starts",
    "inputs": {
     "data": "race_l.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "on_the_road_pct",
       "rename": "now_pct"
      },
      {
       "column": "year",
       "rename": "now_year"
      }
     ]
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
    "id": "own_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "From today",
    "inputs": {
     "left": "choice_row.data",
     "right": "race_s.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "When",
    "inputs": {
     "data": "own_j.data"
    },
    "params": {
     "name": "half",
     "expr": "now_year + life * log((new_share - now_pct) / (new_share - 50))"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "When",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "ten",
     "expr": "new_share - (new_share - now_pct) * exp(0 - 10 / life)"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "When",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "twenty",
     "expr": "new_share - (new_share - now_pct) * exp(0 - 20 / life)"
    }
   },
   {
    "id": "later",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Years from now",
    "params": {
     "data": "later"
    }
   },
   {
    "id": "later_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Years from now, with the constants",
    "inputs": {
     "left": "later.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "future_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "From today",
    "inputs": {
     "left": "later_k.data",
     "right": "race_s.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "future",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Electric cars on the road",
    "inputs": {
     "data": "future_j.data"
    },
    "params": {
     "name": "road",
     "expr": "new_share - (new_share - now_pct) * exp(0 - max(year_x - now_year, 0) / life)"
    }
   },
   {
    "id": "c_road",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "All cars, % electric",
    "inputs": {
     "data": "future.data"
    },
    "params": {
     "x": "year_x",
     "primary": [
      "road"
     ],
     "type": "line",
     "names": [
      {
       "column": "road",
       "name": "All cars, % electric"
      }
     ],
     "colours": [
      {
       "name": "road",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Your future: electric cars, % of all cars"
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
    "id": "finn",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Finnmark",
    "inputs": {
     "data": "counties_named.data"
    },
    "params": {
     "where": [
      {
       "column": "county",
       "op": "==",
       "value": "Finnmark"
      }
     ]
    }
   },
   {
    "id": "oslo",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Oslo",
    "inputs": {
     "data": "counties_named.data"
    },
    "params": {
     "where": [
      {
       "column": "county",
       "op": "==",
       "value": "Oslo"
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
    "id": "ct_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Shorter names",
    "inputs": {
     "data": "counties_sorted.data"
    },
    "params": {
     "column": "county",
     "mapping": [
      {
       "from": "Møre og Romsdal",
       "to": "Møre"
      }
     ],
     "into": "place_name"
    }
   },
   {
    "id": "c_where",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "%",
    "inputs": {
     "data": "ct_n.data"
    },
    "params": {
     "x": "place_name",
     "primary": [
      "electric_pct"
     ],
     "type": "bar",
     "names": [
      {
       "column": "electric_pct",
       "name": "%"
      }
     ],
     "colours": [
      {
       "name": "electric_pct",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Electric cars per county, % of all cars"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "new_share",
    "label": "Electric, of all new cars",
    "cell": {
     "data": "choices",
     "row": {
      "name": "new_share"
     },
     "column": "value"
    },
    "min": 60,
    "max": 100,
    "step": 1,
    "unit": "%",
    "note": "Start value 96: as in 2025."
   },
   {
    "id": "life",
    "label": "How long a car lasts",
    "cell": {
     "data": "choices",
     "row": {
      "name": "life"
     },
     "column": "value"
    },
    "min": 5,
    "max": 30,
    "step": 1,
    "unit": "years",
    "note": "Start value 15."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# From petrol to plug in fifteen years\n\n*This example was made with AI. It is for educational purposes only.*\n\nOf all new cars in Norway, {{race_l.new_cars_pct | decimals 0 | thousands}} in 100 are electric now. In 2010 there was hardly one. So is the air clean by now? Look at the street: of all cars that drive around, {{race_l.on_the_road_pct | decimals 0 | thousands}} in 100 are electric. Why is that so far behind?\n\n**What you learn here:** what an S-curve is, and why a change of what we **buy** takes so long to become a change of what we **have**."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "Two curves. The blue one is what people buy. It begins slowly, shoots up and levels off: an **S-curve**. The orange one is what is on the road. It follows years later."
   },
   {
    "type": "chart",
    "step": "c_kind"
   },
   {
    "type": "text",
    "text": "Petrol and diesel went from everything to almost nothing."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nNew cars are a **flow**, all cars together are a **stock**. A car lasts about 15 years. So each year about one fifteenth of all cars is replaced. Even if everybody buys electric from today, you will still see petrol cars for a long time.\n\nThe calculation: every year the gap between the two lines closes by one part in so many years:\n\n**next year = this year + (share of new cars − this year) ÷ lifetime**\n\n**Why Norway?** There was no purchase tax and no VAT on electric cars for many years, while a petrol car was taxed heavily. They paid less toll and could use the bus lane. And there is plenty of electricity from water."
   },
   {
    "type": "text",
    "text": "## How does it go on?\n\nPredict first, then move the sliders.\n\n1. When is half of all cars electric? And if a car lasts 25 years?\n2. The government pays people to hand in an old petrol car, so that a car lasts 10 years on average. How much sooner is half reached?\n3. Is it good for the environment to scrap a car early? What does the model not show?"
   },
   {
    "type": "sliders",
    "text": "**Half of all cars are electric in:** {{own.half | decimals 0}}, with your choices **{{own.half | choices | decimals 0}}**\n\n**After 10 years:** {{own.ten | decimals 0 | thousands}}%, with your choices **{{own.ten | choices | decimals 0 | thousands}}%**\n\n**After 20 years:** {{own.twenty | decimals 0 | thousands}}%, with your choices **{{own.twenty | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_road"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe time things last decides the pace. Cars: 15 years. Boilers: 15 to 20. Houses: a hundred. That is why a goal for 2050 begins with what you buy today."
   },
   {
    "type": "chart",
    "step": "c_where"
   },
   {
    "type": "text",
    "text": "Within Norway too it goes at different speeds. In Oslo it is {{oslo.electric_pct | decimals 0 | thousands}}%, in Finnmark, in the far north, {{finn.electric_pct | decimals 0 | thousands}}%. There it is colder, further, and you pay no toll."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 30% is electric, new cars are 100% electric and a car lasts 14 years. What is it next year? *(30 + 70 ÷ 14 = 35%.)*\n2. **Count:** look at 50 cars in a car park. How many are electric? What does that say about your country?\n3. **Think:** which other things are being replaced along an S-curve? Think of phones or lamps."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn the model every car has the same chance of being replaced, new or old. In reality new cars stay and old ones go. The number of cars also grows. In the table of all cars, hybrids are under 'other fuels'."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Statistics Norway (SSB), tables 14020 (new vehicles) and 07849 (registered vehicles), CC BY 4.0.\n\n**The theory**\n\n- Rogers, E. M. (2003). *Diffusion of Innovations* (5th ed.). Free Press. The book about the S-curve.\n- Norwegian government, [Norway is electric](https://www.regjeringen.no/en/topics/transport-and-communications/veg/faktaartikler-vei-og-eget-transport/zero-emission-vehicles/id2677481/).\n\n**Going further**\n\n- Norwegian EV Association, [Norwegian EV policy](https://elbil.no/?p=488). All measures since 1990.\n- The example 'Why everyone suddenly has one': the S-curve as a model."
   }
  ],
  "questions": [
   {
    "question": "Can every country do this?",
    "answer": "Norway is rich, and it earns that money partly with oil and gas. It could afford to miss the tax. But electric cars have since become much cheaper, so other countries need less support."
   },
   {
    "question": "Why does it go so slowly at first and then so fast?",
    "answer": "First only enthusiasts buy. If there are more cars, more charging points come, the price falls and your neighbour has one. Then the majority joins in. The last group waits a long time."
   },
   {
    "question": "Where do the old petrol cars go?",
    "answer": "Partly to the scrapyard, partly to other countries. There they keep on driving. For the climate that is not progress."
   }
  ],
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
