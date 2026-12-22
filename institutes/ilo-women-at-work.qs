{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ilo-women-at-work",
 "title": "ILO: where are women missing from the labour market?",
 "version": 1,
 "field": "institutes",
 "description": "Two ILOSTAT tables for the whole world: the share of women and men who work or look for work, and young people who are neither in work nor in education or training. On the world map, and the countries with the largest and the smallest gap between women and men.",
 "assistant": {
  "main_result": "neet_gap.data"
 },
 "data": {
  "active": {
   "title": "Labour force participation by sex, ILO modelled estimates",
   "sdmx": {
    "provider": "ILO",
    "flow": "DF_EAP_2WAP_SEX_AGE_RT",
    "key": ".A..SEX_F+SEX_M.AGE_YTHADULT_YGE15",
    "start": "2025",
    "end": "2025",
    "keep": [
     "sex"
    ]
   },
   "source": "https://sdmx.ilo.org/rest/data/ILO,DF_EAP_2WAP_SEX_AGE_RT,1.0/.A..SEX_F+SEX_M.AGE_YTHADULT_YGE15?startPeriod=2025&endPeriod=2025#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ILOSTAT",
   "description": "Share of the population aged 15 and over in the labour force, women and men, all countries, 2025.",
   "definition": {
    "measure": "Labour force participation rate",
    "unit": "% of the population",
    "age": "15+",
    "sex": "women, men",
    "method": "ILO modelled estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "neet": {
   "title": "Youth not in employment, education or training by sex, ILO modelled estimates",
   "sdmx": {
    "provider": "ILO",
    "flow": "DF_EIP_2EET_SEX_RT",
    "key": ".A..SEX_F+SEX_M",
    "start": "2025",
    "end": "2025",
    "keep": [
     "sex"
    ]
   },
   "source": "https://sdmx.ilo.org/rest/data/ILO,DF_EIP_2EET_SEX_RT,1.0/.A..SEX_F+SEX_M?startPeriod=2025&endPeriod=2025#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ILOSTAT",
   "description": "Share of people aged 15 to 24 who are not in employment, education or training, women and men, all countries, 2025.",
   "definition": {
    "measure": "NEET rate",
    "unit": "% of the age group",
    "age": "15-24",
    "sex": "women, men",
    "method": "ILO modelled estimates",
    "frequency": "annual",
    "coverage": "world"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "ilo-women-at-work",
  "title": "ILO: where are women missing from the labour market?",
  "steps": [
   {
    "id": "active",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Participation",
    "params": {
     "data": "active",
     "value": "rate",
     "keep": [
      "sex"
     ]
    }
   },
   {
    "id": "kind",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Country or group of countries",
    "inputs": {
     "data": "active.data"
    },
    "params": {
     "name": "kind",
     "expr": "if_else(substr(ref_area, 1, 1) == \"X\", \"group\", \"country\")"
    }
   },
   {
    "id": "lands",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Countries only",
    "inputs": {
     "data": "kind.data"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "country"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "fm",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Women next to men",
    "inputs": {
     "data": "lands.data"
    },
    "params": {
     "rows": [
      "ref_area"
     ],
     "key": "sex",
     "values": "rate",
     "fn": "first"
    }
   },
   {
    "id": "clear",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "fm.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "SEX_F",
       "rename": "women"
      },
      {
       "column": "SEX_M",
       "rename": "men"
      }
     ]
    }
   },
   {
    "id": "named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Country names",
    "inputs": {
     "data": "clear.data"
    },
    "params": {
     "column": "ref_area",
     "into": "country",
     "mapping": [
      {
       "from": "ZWE",
       "to": "Zimbabwe"
      },
      {
       "from": "ZMB",
       "to": "Zambia"
      },
      {
       "from": "ZAF",
       "to": "South Africa"
      },
      {
       "from": "YEM",
       "to": "Yemen"
      },
      {
       "from": "WSM",
       "to": "Samoa"
      },
      {
       "from": "WLF",
       "to": "Wallis and Futuna Is."
      },
      {
       "from": "VUT",
       "to": "Vanuatu"
      },
      {
       "from": "VNM",
       "to": "Vietnam"
      },
      {
       "from": "VIR",
       "to": "U.S. Virgin Is."
      },
      {
       "from": "VGB",
       "to": "British Virgin Is."
      },
      {
       "from": "VEN",
       "to": "Venezuela"
      },
      {
       "from": "VCT",
       "to": "St. Vincent and the Grenadines"
      },
      {
       "from": "VAT",
       "to": "Vatican"
      },
      {
       "from": "UZB",
       "to": "Uzbekistan"
      },
      {
       "from": "USA",
       "to": "United States"
      },
      {
       "from": "URY",
       "to": "Uruguay"
      },
      {
       "from": "UKR",
       "to": "Ukraine"
      },
      {
       "from": "UGA",
       "to": "Uganda"
      },
      {
       "from": "TZA",
       "to": "Tanzania"
      },
      {
       "from": "TWN",
       "to": "Taiwan"
      },
      {
       "from": "TUV",
       "to": "Tuvalu"
      },
      {
       "from": "TUR",
       "to": "Türkiye"
      },
      {
       "from": "TUN",
       "to": "Tunisia"
      },
      {
       "from": "TTO",
       "to": "Trinidad and Tobago"
      },
      {
       "from": "TON",
       "to": "Tonga"
      },
      {
       "from": "TLS",
       "to": "Timor-Leste"
      },
      {
       "from": "TKM",
       "to": "Turkmenistan"
      },
      {
       "from": "TJK",
       "to": "Tajikistan"
      },
      {
       "from": "THA",
       "to": "Thailand"
      },
      {
       "from": "TGO",
       "to": "Togo"
      },
      {
       "from": "TCD",
       "to": "Chad"
      },
      {
       "from": "TCA",
       "to": "Turks and Caicos Is."
      },
      {
       "from": "SYR",
       "to": "Syria"
      },
      {
       "from": "SYC",
       "to": "Seychelles"
      },
      {
       "from": "SXM",
       "to": "Sint Maarten"
      },
      {
       "from": "SWZ",
       "to": "Eswatini"
      },
      {
       "from": "SWE",
       "to": "Sweden"
      },
      {
       "from": "SVN",
       "to": "Slovenia"
      },
      {
       "from": "SVK",
       "to": "Slovakia"
      },
      {
       "from": "SUR",
       "to": "Suriname"
      },
      {
       "from": "STP",
       "to": "São Tomé and Principe"
      },
      {
       "from": "SSD",
       "to": "South Sudan"
      },
      {
       "from": "SRB",
       "to": "Serbia"
      },
      {
       "from": "SPM",
       "to": "St. Pierre and Miquelon"
      },
      {
       "from": "SOM",
       "to": "Somalia"
      },
      {
       "from": "SOL",
       "to": "Somaliland"
      },
      {
       "from": "SMR",
       "to": "San Marino"
      },
      {
       "from": "SLV",
       "to": "El Salvador"
      },
      {
       "from": "SLE",
       "to": "Sierra Leone"
      },
      {
       "from": "SLB",
       "to": "Solomon Islands"
      },
      {
       "from": "SHN",
       "to": "Saint Helena"
      },
      {
       "from": "SGS",
       "to": "S. Geo. and the Is."
      },
      {
       "from": "SGP",
       "to": "Singapore"
      },
      {
       "from": "SEN",
       "to": "Senegal"
      },
      {
       "from": "SDN",
       "to": "Sudan"
      },
      {
       "from": "SAU",
       "to": "Saudi Arabia"
      },
      {
       "from": "RWA",
       "to": "Rwanda"
      },
      {
       "from": "RUS",
       "to": "Russia"
      },
      {
       "from": "ROU",
       "to": "Romania"
      },
      {
       "from": "QAT",
       "to": "Qatar"
      },
      {
       "from": "PYF",
       "to": "French Polynesia"
      },
      {
       "from": "PSE",
       "to": "Palestine"
      },
      {
       "from": "PRY",
       "to": "Paraguay"
      },
      {
       "from": "PRT",
       "to": "Portugal"
      },
      {
       "from": "PRK",
       "to": "North Korea"
      },
      {
       "from": "PRI",
       "to": "Puerto Rico"
      },
      {
       "from": "POL",
       "to": "Poland"
      },
      {
       "from": "PNG",
       "to": "Papua New Guinea"
      },
      {
       "from": "PLW",
       "to": "Palau"
      },
      {
       "from": "PHL",
       "to": "Philippines"
      },
      {
       "from": "PER",
       "to": "Peru"
      },
      {
       "from": "PCN",
       "to": "Pitcairn Is."
      },
      {
       "from": "PAN",
       "to": "Panama"
      },
      {
       "from": "PAK",
       "to": "Pakistan"
      },
      {
       "from": "OMN",
       "to": "Oman"
      },
      {
       "from": "NZL",
       "to": "New Zealand"
      },
      {
       "from": "NRU",
       "to": "Nauru"
      },
      {
       "from": "NPL",
       "to": "Nepal"
      },
      {
       "from": "NOR",
       "to": "Norway"
      },
      {
       "from": "NLD",
       "to": "Netherlands"
      },
      {
       "from": "NIU",
       "to": "Niue"
      },
      {
       "from": "NIC",
       "to": "Nicaragua"
      },
      {
       "from": "NGA",
       "to": "Nigeria"
      },
      {
       "from": "NFK",
       "to": "Norfolk Island"
      },
      {
       "from": "NER",
       "to": "Niger"
      },
      {
       "from": "NCL",
       "to": "New Caledonia"
      },
      {
       "from": "NAM",
       "to": "Namibia"
      },
      {
       "from": "MYS",
       "to": "Malaysia"
      },
      {
       "from": "MWI",
       "to": "Malawi"
      },
      {
       "from": "MUS",
       "to": "Mauritius"
      },
      {
       "from": "MSR",
       "to": "Montserrat"
      },
      {
       "from": "MRT",
       "to": "Mauritania"
      },
      {
       "from": "MOZ",
       "to": "Mozambique"
      },
      {
       "from": "MNP",
       "to": "N. Mariana Is."
      },
      {
       "from": "MNG",
       "to": "Mongolia"
      },
      {
       "from": "MNE",
       "to": "Montenegro"
      },
      {
       "from": "MMR",
       "to": "Myanmar"
      },
      {
       "from": "MLT",
       "to": "Malta"
      },
      {
       "from": "MLI",
       "to": "Mali"
      },
      {
       "from": "MKD",
       "to": "North Macedonia"
      },
      {
       "from": "MHL",
       "to": "Marshall Is."
      },
      {
       "from": "MEX",
       "to": "Mexico"
      },
      {
       "from": "MDV",
       "to": "Maldives"
      },
      {
       "from": "MDG",
       "to": "Madagascar"
      },
      {
       "from": "MDA",
       "to": "Moldova"
      },
      {
       "from": "MCO",
       "to": "Monaco"
      },
      {
       "from": "MAR",
       "to": "Morocco"
      },
      {
       "from": "MAF",
       "to": "St-Martin"
      },
      {
       "from": "MAC",
       "to": "Macao"
      },
      {
       "from": "LVA",
       "to": "Latvia"
      },
      {
       "from": "LUX",
       "to": "Luxembourg"
      },
      {
       "from": "LTU",
       "to": "Lithuania"
      },
      {
       "from": "LSO",
       "to": "Lesotho"
      },
      {
       "from": "LKA",
       "to": "Sri Lanka"
      },
      {
       "from": "LIE",
       "to": "Liechtenstein"
      },
      {
       "from": "LCA",
       "to": "Saint Lucia"
      },
      {
       "from": "LBY",
       "to": "Libya"
      },
      {
       "from": "LBR",
       "to": "Liberia"
      },
      {
       "from": "LBN",
       "to": "Lebanon"
      },
      {
       "from": "LAO",
       "to": "Laos"
      },
      {
       "from": "KWT",
       "to": "Kuwait"
      },
      {
       "from": "KOS",
       "to": "Kosovo"
      },
      {
       "from": "KOR",
       "to": "South Korea"
      },
      {
       "from": "KNA",
       "to": "St. Kitts and Nevis"
      },
      {
       "from": "KIR",
       "to": "Kiribati"
      },
      {
       "from": "KHM",
       "to": "Cambodia"
      },
      {
       "from": "KGZ",
       "to": "Kyrgyzstan"
      },
      {
       "from": "KEN",
       "to": "Kenya"
      },
      {
       "from": "KAZ",
       "to": "Kazakhstan"
      },
      {
       "from": "KAS",
       "to": "Siachen Glacier"
      },
      {
       "from": "JPN",
       "to": "Japan"
      },
      {
       "from": "JOR",
       "to": "Jordan"
      },
      {
       "from": "JEY",
       "to": "Jersey"
      },
      {
       "from": "JAM",
       "to": "Jamaica"
      },
      {
       "from": "ITA",
       "to": "Italy"
      },
      {
       "from": "ISR",
       "to": "Israel"
      },
      {
       "from": "ISL",
       "to": "Iceland"
      },
      {
       "from": "IRQ",
       "to": "Iraq"
      },
      {
       "from": "IRN",
       "to": "Iran"
      },
      {
       "from": "IRL",
       "to": "Ireland"
      },
      {
       "from": "IOT",
       "to": "Br. Indian Ocean Ter."
      },
      {
       "from": "IND",
       "to": "India"
      },
      {
       "from": "IMN",
       "to": "Isle of Man"
      },
      {
       "from": "IDN",
       "to": "Indonesia"
      },
      {
       "from": "HUN",
       "to": "Hungary"
      },
      {
       "from": "HTI",
       "to": "Haiti"
      },
      {
       "from": "HRV",
       "to": "Croatia"
      },
      {
       "from": "HND",
       "to": "Honduras"
      },
      {
       "from": "HMD",
       "to": "Heard I. and McDonald Is."
      },
      {
       "from": "HKG",
       "to": "Hong Kong"
      },
      {
       "from": "GUY",
       "to": "Guyana"
      },
      {
       "from": "GUM",
       "to": "Guam"
      },
      {
       "from": "GTM",
       "to": "Guatemala"
      },
      {
       "from": "GRL",
       "to": "Greenland"
      },
      {
       "from": "GRD",
       "to": "Grenada"
      },
      {
       "from": "GRC",
       "to": "Greece"
      },
      {
       "from": "GNQ",
       "to": "Equatorial Guinea"
      },
      {
       "from": "GNB",
       "to": "Guinea-Bissau"
      },
      {
       "from": "GMB",
       "to": "Gambia"
      },
      {
       "from": "GIN",
       "to": "Guinea"
      },
      {
       "from": "GHA",
       "to": "Ghana"
      },
      {
       "from": "GGY",
       "to": "Guernsey"
      },
      {
       "from": "GEO",
       "to": "Georgia"
      },
      {
       "from": "GBR",
       "to": "United Kingdom"
      },
      {
       "from": "GAB",
       "to": "Gabon"
      },
      {
       "from": "FSM",
       "to": "Micronesia"
      },
      {
       "from": "FRO",
       "to": "Faeroe Is."
      },
      {
       "from": "FRA",
       "to": "France"
      },
      {
       "from": "FLK",
       "to": "Falkland Is."
      },
      {
       "from": "FJI",
       "to": "Fiji"
      },
      {
       "from": "FIN",
       "to": "Finland"
      },
      {
       "from": "ETH",
       "to": "Ethiopia"
      },
      {
       "from": "EST",
       "to": "Estonia"
      },
      {
       "from": "ESP",
       "to": "Spain"
      },
      {
       "from": "ESH",
       "to": "W. Sahara"
      },
      {
       "from": "ERI",
       "to": "Eritrea"
      },
      {
       "from": "EGY",
       "to": "Egypt"
      },
      {
       "from": "ECU",
       "to": "Ecuador"
      },
      {
       "from": "DZA",
       "to": "Algeria"
      },
      {
       "from": "DOM",
       "to": "Dominican Republic"
      },
      {
       "from": "DNK",
       "to": "Denmark"
      },
      {
       "from": "DMA",
       "to": "Dominica"
      },
      {
       "from": "DJI",
       "to": "Djibouti"
      },
      {
       "from": "DEU",
       "to": "Germany"
      },
      {
       "from": "CZE",
       "to": "Czechia"
      },
      {
       "from": "CYP",
       "to": "Cyprus"
      },
      {
       "from": "CYN",
       "to": "N. Cyprus"
      },
      {
       "from": "CYM",
       "to": "Cayman Is."
      },
      {
       "from": "CUW",
       "to": "Curaçao"
      },
      {
       "from": "CUB",
       "to": "Cuba"
      },
      {
       "from": "CRI",
       "to": "Costa Rica"
      },
      {
       "from": "CPV",
       "to": "Cabo Verde"
      },
      {
       "from": "COM",
       "to": "Comoros"
      },
      {
       "from": "COL",
       "to": "Colombia"
      },
      {
       "from": "COK",
       "to": "Cook Is."
      },
      {
       "from": "COG",
       "to": "Congo"
      },
      {
       "from": "COD",
       "to": "DR Congo"
      },
      {
       "from": "CMR",
       "to": "Cameroon"
      },
      {
       "from": "CIV",
       "to": "Côte d'Ivoire"
      },
      {
       "from": "CHN",
       "to": "China"
      },
      {
       "from": "CHL",
       "to": "Chile"
      },
      {
       "from": "CHE",
       "to": "Switzerland"
      },
      {
       "from": "CAN",
       "to": "Canada"
      },
      {
       "from": "CAF",
       "to": "Central African Republic"
      },
      {
       "from": "BWA",
       "to": "Botswana"
      },
      {
       "from": "BTN",
       "to": "Bhutan"
      },
      {
       "from": "BRN",
       "to": "Brunei"
      },
      {
       "from": "BRB",
       "to": "Barbados"
      },
      {
       "from": "BRA",
       "to": "Brazil"
      },
      {
       "from": "BOL",
       "to": "Bolivia"
      },
      {
       "from": "BMU",
       "to": "Bermuda"
      },
      {
       "from": "BLZ",
       "to": "Belize"
      },
      {
       "from": "BLR",
       "to": "Belarus"
      },
      {
       "from": "BLM",
       "to": "St-Barthélemy"
      },
      {
       "from": "BIH",
       "to": "Bosnia and Herzegovina"
      },
      {
       "from": "BHS",
       "to": "Bahamas"
      },
      {
       "from": "BHR",
       "to": "Bahrain"
      },
      {
       "from": "BGR",
       "to": "Bulgaria"
      },
      {
       "from": "BGD",
       "to": "Bangladesh"
      },
      {
       "from": "BFA",
       "to": "Burkina Faso"
      },
      {
       "from": "BEN",
       "to": "Benin"
      },
      {
       "from": "BEL",
       "to": "Belgium"
      },
      {
       "from": "BDI",
       "to": "Burundi"
      },
      {
       "from": "AZE",
       "to": "Azerbaijan"
      },
      {
       "from": "AUT",
       "to": "Austria"
      },
      {
       "from": "AUS",
       "to": "Australia"
      },
      {
       "from": "ATG",
       "to": "Antigua and Barb."
      },
      {
       "from": "ATF",
       "to": "Fr. S. Antarctic Lands"
      },
      {
       "from": "ASM",
       "to": "American Samoa"
      },
      {
       "from": "ARM",
       "to": "Armenia"
      },
      {
       "from": "ARG",
       "to": "Argentina"
      },
      {
       "from": "ARE",
       "to": "United Arab Emirates"
      },
      {
       "from": "AND",
       "to": "Andorra"
      },
      {
       "from": "ALB",
       "to": "Albania"
      },
      {
       "from": "ALA",
       "to": "Åland"
      },
      {
       "from": "AIA",
       "to": "Anguilla"
      },
      {
       "from": "AGO",
       "to": "Angola"
      },
      {
       "from": "AFG",
       "to": "Afghanistan"
      },
      {
       "from": "ABW",
       "to": "Aruba"
      }
     ]
    }
   },
   {
    "id": "gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Men minus women",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "name": "gap",
     "expr": "round(men - women, 1)"
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of the world",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "region": "ref_area",
     "value": "women",
     "level": "country",
     "area": "world",
     "classes": "quantiles",
     "n_classes": 7,
     "title": "Women who work or look for work, % of women aged 15 and over, 2025"
    }
   },
   {
    "id": "wide_gap",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Largest gaps",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "order_by": "gap",
     "n": 8,
     "largest": true
    }
   },
   {
    "id": "c_wide",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Largest gaps",
    "inputs": {
     "data": "wide_gap.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "women",
      "men"
     ],
     "type": "column",
     "title": "Participation of women and men, %: the eight largest gaps, 2025"
    }
   },
   {
    "id": "small_gap",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Smallest gaps",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "order_by": "gap",
     "n": 8,
     "largest": false
    }
   },
   {
    "id": "c_small",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Smallest gaps",
    "inputs": {
     "data": "small_gap.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "women",
      "men"
     ],
     "type": "column",
     "title": "Participation of women and men, %: the eight smallest gaps, 2025"
    }
   },
   {
    "id": "neet",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Not in work or school",
    "params": {
     "data": "neet",
     "value": "rate",
     "keep": [
      "sex"
     ]
    }
   },
   {
    "id": "neet_fm",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Young women next to young men",
    "inputs": {
     "data": "neet.data"
    },
    "params": {
     "rows": [
      "ref_area"
     ],
     "key": "sex",
     "values": "rate",
     "fn": "first"
    }
   },
   {
    "id": "neet_clear",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "neet_fm.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "SEX_F",
       "rename": "neet_women"
      },
      {
       "column": "SEX_M",
       "rename": "neet_men"
      }
     ]
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Both tables",
    "inputs": {
     "left": "gap.data",
     "right": "neet_clear.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area"
     ]
    }
   },
   {
    "id": "neet_gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Young women minus young men",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "name": "neet_gap",
     "expr": "round(neet_women - neet_men, 1)"
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "It starts young",
    "inputs": {
     "data": "neet_gap.data"
    },
    "params": {
     "x": "gap",
     "primary": [
      "neet_gap"
     ],
     "type": "scatter",
     "title": "Gap in participation (points, across) and gap in NEET between young women and men (points, up), 2025"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How strong is the relation?",
    "inputs": {
     "data": "neet_gap.data"
    },
    "params": {
     "dependent": "neet_gap",
     "predictors": [
      "gap"
     ]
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
       "step": "map",
       "width": 2,
       "caption": "Women who work or look for work, % of women aged 15 and over, 2025"
      },
      {
       "step": "c_wide",
       "width": 1,
       "caption": "Participation of women and men, %: the eight largest gaps, 2025"
      },
      {
       "step": "c_small",
       "width": 1,
       "caption": "Participation of women and men, %: the eight smallest gaps, 2025"
      },
      {
       "step": "c_scatter",
       "width": 2,
       "caption": "Gap in participation (points, across) and gap in NEET between young women and men (points, up), 2025"
      }
     ],
     "columns": 2,
     "title": "Where are women missing from the labour market?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The labour force participation rate is the share of people aged 15 and over who have a job or look for one. Between countries it differs far more for women than for men: in one country in ten fewer than a third of the women take part, in another tenth more than two thirds. Both very poor and rich countries have a high rate, with a dip in between: the U-shaped curve of Claudia Goldin. In a farming economy almost everybody works, with industry women leave paid work, and with education and office work they come back.\n\nThe second table counts the young who are neither in employment nor in education or training (NEET). The gap between young women and young men shows how early the paths part, but not everywhere: in more than thirty countries, Austria and France among them, young men are more often without work or school.\n\nThe figures are the ILO's modelled estimates: where a country has no recent survey, a model fills the gap from comparable countries. They are fit to compare, less so to judge a single country in a single year. Unpaid work at home and on the family's own fields for own use does not count as participation. The companion example, ILO: where are men missing from the labour market?, asks the same question about men.\n\nReferences: ILOSTAT, Labour force participation rate by sex and age, ILO modelled estimates (EAP_2WAP_SEX_AGE_RT); ILOSTAT, Share of youth not in employment, education or training by sex, ILO modelled estimates (EIP_2EET_SEX_RT); Goldin, C. (1995). The U-shaped female labor force function in economic development and economic history. In T. P. Schultz (Ed.), Investment in women's human capital. University of Chicago Press\n\nData: Read live from ILOSTAT when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source ILOSTAT. Map: Natural Earth (public domain).",
  "theory": "The labour force participation rate is the share of people aged 15 and over who have a job or look for one. Between countries it differs far more for women than for men: in one country in ten fewer than a third of the women take part, in another tenth more than two thirds. Both very poor and rich countries have a high rate, with a dip in between: the U-shaped curve of Claudia Goldin. In a farming economy almost everybody works, with industry women leave paid work, and with education and office work they come back.\n\nThe second table counts the young who are neither in employment nor in education or training (NEET). The gap between young women and young men shows how early the paths part, but not everywhere: in more than thirty countries, Austria and France among them, young men are more often without work or school.\n\nThe figures are the ILO's modelled estimates: where a country has no recent survey, a model fills the gap from comparable countries. They are fit to compare, less so to judge a single country in a single year. Unpaid work at home and on the family's own fields for own use does not count as participation. The companion example, ILO: where are men missing from the labour market?, asks the same question about men.",
  "references": [
   "ILOSTAT, Labour force participation rate by sex and age, ILO modelled estimates (EAP_2WAP_SEX_AGE_RT)",
   "ILOSTAT, Share of youth not in employment, education or training by sex, ILO modelled estimates (EIP_2EET_SEX_RT)",
   "Goldin, C. (1995). The U-shaped female labor force function in economic development and economic history. In T. P. Schultz (Ed.), Investment in women's human capital. University of Chicago Press"
  ],
  "exercises": [
   "Map the gap instead of the rate of women: which regions stand out now?",
   "Look at the poorest countries on the map: why is the participation of women so high there?",
   "In which countries are young men more often without work or school than young women?"
  ],
  "data": "Read live from ILOSTAT when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source ILOSTAT. Map: Natural Earth (public domain)."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "ILO: where are women missing from the labour market?: a short tour",
   "steps": [
    {
     "title": "ILO: where are women missing from the labour market?",
     "text": "Two ILOSTAT tables for the whole world: the share of women and men who work or look for work, and young people who are neither in work nor in education or training. On the world map, and the countries with the largest and the smallest gap between women and men.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The labour force participation rate is the share of people aged 15 and over who have a job or look for one. Between countries it differs far more for women than for men: in one country in ten fewer than a third of the women take part, in another tenth more than two thirds. Both very poor and rich countries have a high rate, with a dip in between: the U-shaped curve of Claudia Goldin. In a farming economy almost everybody works, with industry women leave paid work, and with education and office work they come back.",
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
      "id": "relation"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Map the gap instead of the rate of women: which regions stand out now?\n2. Look at the poorest countries on the map: why is the participation of women so high there?\n3. In which countries are young men more often without work or school than young women?"
    }
   ]
  }
 }
}
