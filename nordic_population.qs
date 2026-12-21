{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "nordic-population",
 "title": "Norway and Sweden: population from two statistical offices",
 "version": 1,
 "assistant": {
  "notes": [
   "Norway counts on 1 January (Statistics Norway, table 07459); Sweden at 31 December (Statistics Sweden, table TAB638). Say so when comparing a year."
  ]
 },
 "data": {
  "population_norway": {
   "title": "Population of Norway by sex and age, Statistics Norway (07459)",
   "jsonstat": {
    "office": "SSB",
    "table": "07459",
    "filter": {
     "Region": [
      "0"
     ],
     "Kjonn": [
      "*"
     ],
     "Alder": [
      "*"
     ],
     "ContentsCode": [
      "Personer1"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://data.ssb.no/api/pxwebapi/v2/tables/07459/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=0&valueCodes[Kjonn]=*&valueCodes[Alder]=*&valueCodes[ContentsCode]=Personer1&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Norway",
   "description": "Persons living in Norway on 1 January, by sex and one-year age group, the whole country.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "age": "all ages (one-year groups)",
    "sex": "both, by sex",
    "method": "Population register",
    "frequency": "annual (1 January)",
    "coverage": "Norway"
   }
  },
  "population_sweden": {
   "title": "Population of Sweden by marital status and sex, Statistics Sweden (TAB638)",
   "jsonstat": {
    "office": "SCB",
    "table": "TAB638",
    "filter": {
     "Region": [
      "00"
     ],
     "Civilstand": [
      "*"
     ],
     "Alder": [
      "tot"
     ],
     "Kon": [
      "*"
     ],
     "ContentsCode": [
      "BE0101N1"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://statistikdatabasen.scb.se/api/v2/tables/TAB638/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=00&valueCodes[Civilstand]=*&valueCodes[Alder]=tot&valueCodes[Kon]=*&valueCodes[ContentsCode]=BE0101N1&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC0",
   "attribution": "Source: Statistics Sweden",
   "description": "Persons registered in Sweden on 31 December, all ages, by marital status and sex, the whole country.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "age": "all ages",
    "sex": "both, by sex",
    "method": "Population register",
    "frequency": "annual (31 December)",
    "coverage": "Sweden"
   }
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "nordic-population",
  "title": "Population of Norway and Sweden",
  "steps": [
   {
    "id": "norway",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "population_norway",
     "columns": [
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "norway_total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "inputs": {
     "data": "norway.data"
    },
    "params": {
     "group_by": [
      "Tid"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "value",
       "name": "persons"
      }
     ]
    }
   },
   {
    "id": "norway_m",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "norway_total.data"
    },
    "params": {
     "name": "norway",
     "expr": "persons / 1000000"
    }
   },
   {
    "id": "sweden",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "population_sweden",
     "columns": [
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "sweden_total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "inputs": {
     "data": "sweden.data"
    },
    "params": {
     "group_by": [
      "Tid"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "value",
       "name": "persons"
      }
     ]
    }
   },
   {
    "id": "sweden_m",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "sweden_total.data"
    },
    "params": {
     "name": "sweden",
     "expr": "persons / 1000000"
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "inputs": {
     "left": "norway_m.data",
     "right": "sweden_m.data"
    },
    "params": {
     "how": "full",
     "on": [
      "Tid"
     ],
     "suffix": "_se"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "Tid",
     "primary": [
      "norway",
      "sweden"
     ],
     "title": "Population, millions (Norway: 1 January; Sweden: 31 December)"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Example of A10: two offices that publish JSON-stat under open licences (Statistics Norway CC BY 4.0, Statistics Sweden CC0). Codes checked against the live tables on 2026-12-18."
 }
}
