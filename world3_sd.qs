{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "world3-sd",
 "title": "World3 on the generic stock-and-flow step",
 "version": 1,
 "description": "World3 (Meadows et al., 1974) written as an equations table, so that you can change every equation yourself. It gives the same numbers as the example with its own solver. Here you take the measures, from 1975. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "pop"
 },
 "variants": {
  "cleaner_technology": {
   "of": "constants",
   "title": "Half the pollution per unit of output after 1975",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "ppgf2"
     },
     "column": "value",
     "value": 0.5,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "cleaner_technology": {
   "title": "cleaner technology from 1975",
   "variants": [
    "cleaner_technology"
   ]
  }
 },
 "data": {
  "equations": {
   "title": "World3 equations",
   "description": "One row per World3 variable (ADR-0024), written from world3_model.py by python/tools/world3_equations.py.",
   "licence": "LicenseRef-Facts",
   "attribution": "Meadows et al., The Limits to Growth (1972); Dynamics of Growth in a Finite World (1974)",
   "embedded": {
    "columns": [
     "name",
     "kind",
     "equation",
     "inflows",
     "outflows",
     "group",
     "doc"
    ],
    "rows": [
     [
      "p1",
      "stock",
      "p1i",
      "b",
      "d1, mat1",
      "population",
      "Population 0-14"
     ],
     [
      "p2",
      "stock",
      "p2i",
      "mat1",
      "d2, mat2",
      "population",
      "Population 15-44"
     ],
     [
      "p3",
      "stock",
      "p3i",
      "mat2",
      "d3, mat3",
      "population",
      "Population 45-64"
     ],
     [
      "p4",
      "stock",
      "p4i",
      "mat3",
      "d4",
      "population",
      "Population 65+"
     ],
     [
      "m1",
      "aux",
      "LOOKUP(m1, le)",
      "",
      "",
      "population",
      "Mortality 1"
     ],
     [
      "d1",
      "flow",
      "p1 * m1",
      "",
      "",
      "population",
      "Deaths 1"
     ],
     [
      "m2",
      "aux",
      "LOOKUP(m2, le)",
      "",
      "",
      "population",
      "Mortality 2"
     ],
     [
      "d2",
      "flow",
      "p2 * m2",
      "",
      "",
      "population",
      "Deaths 2"
     ],
     [
      "m3",
      "aux",
      "LOOKUP(m3, le)",
      "",
      "",
      "population",
      "Mortality 3"
     ],
     [
      "d3",
      "flow",
      "p3 * m3",
      "",
      "",
      "population",
      "Deaths 3"
     ],
     [
      "m4",
      "aux",
      "LOOKUP(m4, le)",
      "",
      "",
      "population",
      "Mortality 4"
     ],
     [
      "d4",
      "flow",
      "p4 * m4",
      "",
      "",
      "population",
      "Deaths 4"
     ],
     [
      "mat1",
      "flow",
      "p1 * (1 - m1) / 15",
      "",
      "",
      "population",
      "Maturation 1"
     ],
     [
      "mat2",
      "flow",
      "p2 * (1 - m2) / 30",
      "",
      "",
      "population",
      "Maturation 2"
     ],
     [
      "mat3",
      "flow",
      "p3 * (1 - m3) / 20",
      "",
      "",
      "population",
      "Maturation 3"
     ],
     [
      "pop",
      "aux",
      "p1 + p2 + p3 + p4",
      "",
      "",
      "population",
      "Population"
     ],
     [
      "d",
      "aux",
      "SMOOTH(d1 + d2 + d3 + d4, DT)",
      "",
      "",
      "population",
      "Deaths per year (last step)"
     ],
     [
      "cdr",
      "aux",
      "1000 * d / pop",
      "",
      "",
      "population",
      "Crude death rate"
     ],
     [
      "le",
      "aux",
      "len * lmf * lmhs * lmp * lmc",
      "",
      "",
      "population",
      "Life expectancy"
     ],
     [
      "lmf",
      "aux",
      "LOOKUP(lmf, fpc / sfpc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "hsapc",
      "aux",
      "LOOKUP(hsapc, sopc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "ehspc",
      "aux",
      "SMOOTH(hsapc, hsid)",
      "",
      "",
      "population",
      ""
     ],
     [
      "lmhs1",
      "aux",
      "LOOKUP(lmhs1, ehspc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "lmhs2",
      "aux",
      "LOOKUP(lmhs2, ehspc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "lmhs",
      "aux",
      "IF TIME > iphst THEN lmhs2 ELSE lmhs1",
      "",
      "",
      "population",
      ""
     ],
     [
      "fpu",
      "aux",
      "LOOKUP(fpu, pop)",
      "",
      "",
      "population",
      ""
     ],
     [
      "cmi",
      "aux",
      "LOOKUP(cmi, iopc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "lmc",
      "aux",
      "1 - cmi * fpu",
      "",
      "",
      "population",
      ""
     ],
     [
      "lmp",
      "aux",
      "LOOKUP(lmp, ppolx)",
      "",
      "",
      "population",
      ""
     ],
     [
      "b",
      "flow",
      "IF TIME > pet THEN d ELSE tf * p2 * 0.5 / rlt",
      "",
      "",
      "population",
      "Births"
     ],
     [
      "cbr",
      "aux",
      "1000 * SMOOTH(b, DT) / pop",
      "",
      "",
      "population",
      "Crude birth rate"
     ],
     [
      "tf",
      "aux",
      "MIN(mtf, mtf * (1 - fce) + dtf * fce)",
      "",
      "",
      "population",
      ""
     ],
     [
      "mtf",
      "aux",
      "mtfn * fm",
      "",
      "",
      "population",
      ""
     ],
     [
      "fm",
      "aux",
      "LOOKUP(fm, le)",
      "",
      "",
      "population",
      ""
     ],
     [
      "dtf",
      "aux",
      "dcfs * cmple",
      "",
      "",
      "population",
      ""
     ],
     [
      "cmple",
      "aux",
      "LOOKUP(cmple, ple)",
      "",
      "",
      "population",
      ""
     ],
     [
      "ple",
      "aux",
      "DLINF3(le, lpd)",
      "",
      "",
      "population",
      ""
     ],
     [
      "dcfs",
      "aux",
      "IF TIME > zpgt THEN 2 ELSE dcfsn * frsn * sfsn",
      "",
      "",
      "population",
      ""
     ],
     [
      "sfsn",
      "aux",
      "LOOKUP(sfsn, diopc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "diopc",
      "aux",
      "DLINF3(iopc, sad)",
      "",
      "",
      "population",
      ""
     ],
     [
      "frsn",
      "aux",
      "LOOKUP(frsn, fie)",
      "",
      "",
      "population",
      ""
     ],
     [
      "fie",
      "aux",
      "(iopc - aiopc) / aiopc",
      "",
      "",
      "population",
      ""
     ],
     [
      "aiopc",
      "aux",
      "SMOOTH(iopc, ieat)",
      "",
      "",
      "population",
      ""
     ],
     [
      "nfc",
      "aux",
      "mtf / dtf - 1",
      "",
      "",
      "population",
      ""
     ],
     [
      "fsafc",
      "aux",
      "LOOKUP(fsafc, nfc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "fcapc",
      "aux",
      "fsafc * sopc",
      "",
      "",
      "population",
      ""
     ],
     [
      "fcfpc",
      "aux",
      "DLINF3(fcapc, hsid)",
      "",
      "",
      "population",
      ""
     ],
     [
      "fce",
      "aux",
      "IF TIME > fcest THEN 1 ELSE LOOKUP(fce_toclip, fcfpc)",
      "",
      "",
      "population",
      ""
     ],
     [
      "ic",
      "stock",
      "ici",
      "icir",
      "icdr",
      "capital",
      "Industrial capital"
     ],
     [
      "sc",
      "stock",
      "sci",
      "scir",
      "scdr",
      "capital",
      "Service capital"
     ],
     [
      "io",
      "aux",
      "ic * (1 - fcaor) * cuf_in / icor",
      "",
      "",
      "capital",
      "Industrial output"
     ],
     [
      "iopc",
      "aux",
      "io / pop",
      "",
      "",
      "capital",
      ""
     ],
     [
      "icor",
      "aux",
      "IF TIME > pyear THEN icor2 ELSE icor1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "alic",
      "aux",
      "IF TIME > pyear THEN alic2 ELSE alic1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "icdr",
      "flow",
      "ic / alic",
      "",
      "",
      "capital",
      ""
     ],
     [
      "icir",
      "flow",
      "io * fioai",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioai",
      "aux",
      "1 - fioaa - fioas - fioac",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioacc",
      "aux",
      "IF TIME > pyear THEN fioac2 ELSE fioac1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioacv",
      "aux",
      "LOOKUP(fioacv, iopc / iopcd)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioac",
      "aux",
      "IF TIME > iet THEN fioacv ELSE fioacc",
      "",
      "",
      "capital",
      ""
     ],
     [
      "isopc1",
      "aux",
      "LOOKUP(isopc1, iopc)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "isopc2",
      "aux",
      "LOOKUP(isopc2, iopc)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "isopc",
      "aux",
      "IF TIME > pyear THEN isopc2 ELSE isopc1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioas1",
      "aux",
      "LOOKUP(fioas1, sopc / isopc)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioas2",
      "aux",
      "LOOKUP(fioas2, sopc / isopc)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "fioas",
      "aux",
      "IF TIME > pyear THEN fioas2 ELSE fioas1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "scir",
      "flow",
      "io * fioas",
      "",
      "",
      "capital",
      ""
     ],
     [
      "alsc",
      "aux",
      "IF TIME > pyear THEN alsc2 ELSE alsc1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "scdr",
      "flow",
      "sc / alsc",
      "",
      "",
      "capital",
      ""
     ],
     [
      "scor",
      "aux",
      "IF TIME > pyear THEN scor2 ELSE scor1",
      "",
      "",
      "capital",
      ""
     ],
     [
      "so",
      "aux",
      "sc * cuf_in / scor",
      "",
      "",
      "capital",
      ""
     ],
     [
      "sopc",
      "aux",
      "so / pop",
      "",
      "",
      "capital",
      ""
     ],
     [
      "jpicu",
      "aux",
      "LOOKUP(jpicu, iopc)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "pjis",
      "aux",
      "ic * jpicu",
      "",
      "",
      "capital",
      ""
     ],
     [
      "jpscu",
      "aux",
      "LOOKUP(jpscu, sopc)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "pjss",
      "aux",
      "sc * jpscu",
      "",
      "",
      "capital",
      ""
     ],
     [
      "jph",
      "aux",
      "LOOKUP(jph, aiph)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "pjas",
      "aux",
      "jph * al",
      "",
      "",
      "capital",
      ""
     ],
     [
      "j",
      "aux",
      "pjis + pjas + pjss",
      "",
      "",
      "capital",
      ""
     ],
     [
      "lf",
      "aux",
      "(p2 + p3) * lfpf",
      "",
      "",
      "capital",
      ""
     ],
     [
      "luf",
      "aux",
      "j / lf",
      "",
      "",
      "capital",
      ""
     ],
     [
      "lufd",
      "aux",
      "SMOOTH(luf, lufdt)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "lufd_in",
      "aux",
      "IF TIME = INITIAL_TIME THEN 1 ELSE SMOOTH(luf, lufdt)",
      "",
      "",
      "capital",
      "LUFD as the model sees it: 1 at the first step"
     ],
     [
      "cuf",
      "aux",
      "LOOKUP(cuf, lufd)",
      "",
      "",
      "capital",
      ""
     ],
     [
      "cuf_in",
      "aux",
      "LOOKUP(cuf, lufd_in)",
      "",
      "",
      "capital",
      "Capacity utilisation as the model sees it"
     ],
     [
      "al",
      "stock",
      "ali",
      "ldr",
      "ler, lrui",
      "agriculture",
      "Arable land"
     ],
     [
      "pal",
      "stock",
      "pali",
      "",
      "ldr",
      "agriculture",
      "Potentially arable land"
     ],
     [
      "uil",
      "stock",
      "uili",
      "lrui",
      "",
      "agriculture",
      "Urban-industrial land"
     ],
     [
      "lfert",
      "stock",
      "lferti",
      "lfr",
      "lfd",
      "agriculture",
      "Land fertility"
     ],
     [
      "lfc",
      "aux",
      "al / palt",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "f",
      "aux",
      "ly * al * lfh * (1 - pl)",
      "",
      "",
      "agriculture",
      "Food"
     ],
     [
      "fpc",
      "aux",
      "f / pop",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ifpc1",
      "aux",
      "LOOKUP(ifpc1, iopc)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ifpc2",
      "aux",
      "LOOKUP(ifpc2, iopc)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ifpc",
      "aux",
      "IF TIME > pyear THEN ifpc2 ELSE ifpc1",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "tai",
      "aux",
      "io * fioaa",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "fioaa1",
      "aux",
      "LOOKUP(fioaa1, fpc / ifpc)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "fioaa2",
      "aux",
      "LOOKUP(fioaa2, fpc / ifpc)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "fioaa",
      "aux",
      "IF TIME > pyear THEN fioaa2 ELSE fioaa1",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ldr",
      "flow",
      "tai * fiald / dcph",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "dcph",
      "aux",
      "LOOKUP(dcph, pal / palt)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "cai",
      "aux",
      "tai * (1 - fiald)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "alai",
      "aux",
      "IF TIME > pyear THEN alai2 ELSE alai1",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "alai_next",
      "aux",
      "IF TIME + DT > pyear THEN alai2 ELSE alai1",
      "",
      "",
      "agriculture",
      "ALAI of the step being computed"
     ],
     [
      "ai",
      "aux",
      "SMOOTH(cai, alai_next)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ai_in",
      "aux",
      "IF TIME = INITIAL_TIME THEN 5e9 ELSE SMOOTH(cai, alai_next)",
      "",
      "",
      "agriculture",
      "AI as the model sees it: 5e9 at the first step"
     ],
     [
      "aiph",
      "aux",
      "ai_in * (1 - falm) / al",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lymc",
      "aux",
      "LOOKUP(lymc, aiph)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ly",
      "aux",
      "lyf * lfert * lymc * lymap",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lyf",
      "aux",
      "IF TIME > pyear THEN lyf2 ELSE lyf1",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lymap1",
      "aux",
      "LOOKUP(lymap1, io / io70)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lymap2",
      "aux",
      "LOOKUP(lymap2, io / io70)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lymap",
      "aux",
      "IF TIME > pyear THEN lymap2 ELSE lymap1",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "fiald",
      "aux",
      "LOOKUP(fiald, mpld / mpai)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "mpld",
      "aux",
      "ly / (dcph * sd)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "mpai",
      "aux",
      "alai * ly * mlymc / lymc",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "mlymc",
      "aux",
      "LOOKUP(mlymc, aiph)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "llmy1",
      "aux",
      "LOOKUP(llmy1, ly / ilf)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "llmy2",
      "aux",
      "LOOKUP(llmy2, ly / ilf)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "llmy",
      "aux",
      "IF TIME > pyear THEN llmy2 ELSE llmy1",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "all",
      "aux",
      "alln * llmy",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "ler",
      "flow",
      "al / all",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "uilpc",
      "aux",
      "LOOKUP(uilpc, iopc)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "uilr",
      "aux",
      "uilpc * pop",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lrui",
      "flow",
      "MAX(0, uilr - uil) / uildt",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lfdr",
      "aux",
      "LOOKUP(lfdr, ppolx)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lfd",
      "flow",
      "lfert * lfdr",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lfrt",
      "aux",
      "LOOKUP(lfrt, falm)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "lfr",
      "flow",
      "(ilf - lfert) / lfrt",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "falm",
      "aux",
      "LOOKUP(falm, pfr_in)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "fr",
      "aux",
      "fpc / sfpc",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "pfr",
      "aux",
      "SMOOTH(fr, fspd)",
      "",
      "",
      "agriculture",
      ""
     ],
     [
      "pfr_in",
      "aux",
      "IF TIME = INITIAL_TIME THEN 1 ELSE SMOOTH(fr, fspd)",
      "",
      "",
      "agriculture",
      "PFR as the model sees it: 1 at the first step"
     ],
     [
      "ppol",
      "stock",
      "ppoli",
      "ppapr",
      "ppasr",
      "pollution",
      "Persistent pollution"
     ],
     [
      "ppgio",
      "aux",
      "pcrum * pop * frpm * imef * imti",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "ppgao",
      "aux",
      "aiph * al * fipm * amti",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "ppgf",
      "aux",
      "IF TIME > pyear THEN ppgf2 ELSE ppgf1",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "ppgr",
      "aux",
      "(ppgio + ppgao) * ppgf",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "pptd",
      "aux",
      "IF TIME > pyear THEN pptd2 ELSE pptd1",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "pptd_next",
      "aux",
      "IF TIME + DT > pyear THEN pptd2 ELSE pptd1",
      "",
      "",
      "pollution",
      "PPTD of the step being computed"
     ],
     [
      "ppapr",
      "flow",
      "DLINF3(ppgr, pptd_next, ppgr * 3 / pptd)",
      "",
      "",
      "pollution",
      "Pollution appearance rate (third-order delay of generation)"
     ],
     [
      "ppolx",
      "aux",
      "ppol / ppol70",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "ahlm",
      "aux",
      "LOOKUP(ahlm, ppolx)",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "ahl",
      "aux",
      "ahl70 * ahlm",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "ppasr",
      "flow",
      "ppol / (1.4 * ahl)",
      "",
      "",
      "pollution",
      ""
     ],
     [
      "nr",
      "stock",
      "nri",
      "",
      "nrur",
      "resource",
      "Nonrenewable resources"
     ],
     [
      "nruf",
      "aux",
      "IF TIME > pyear THEN nruf2 ELSE nruf1",
      "",
      "",
      "resource",
      ""
     ],
     [
      "pcrum",
      "aux",
      "LOOKUP(pcrum, iopc)",
      "",
      "",
      "resource",
      ""
     ],
     [
      "nrur",
      "flow",
      "pop * pcrum * nruf",
      "",
      "",
      "resource",
      ""
     ],
     [
      "nrfr",
      "aux",
      "nr / nri",
      "",
      "",
      "resource",
      ""
     ],
     [
      "fcaor1",
      "aux",
      "LOOKUP(fcaor1, nrfr)",
      "",
      "",
      "resource",
      ""
     ],
     [
      "fcaor2",
      "aux",
      "LOOKUP(fcaor2, nrfr)",
      "",
      "",
      "resource",
      ""
     ],
     [
      "fcaor",
      "aux",
      "IF TIME > pyear THEN fcaor2 ELSE fcaor1",
      "",
      "",
      "resource",
      ""
     ]
    ]
   }
  },
  "constants": {
   "title": "World3 constants",
   "description": "The 64 constants of World3 plus the policy year, the health services year and the first year.",
   "licence": "LicenseRef-Facts",
   "attribution": "Meadows et al., The Limits to Growth (1972); Dynamics of Growth in a Finite World (1974)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "p1i",
      650000000,
      "Initial population aged 0-14 (persons)"
     ],
     [
      "p2i",
      700000000,
      "Initial population aged 15-44 (persons)"
     ],
     [
      "p3i",
      190000000,
      "Initial population aged 45-64 (persons)"
     ],
     [
      "p4i",
      60000000,
      "Initial population aged 65 and over (persons)"
     ],
     [
      "dcfsn",
      4,
      "Desired completed family size, normal (children)"
     ],
     [
      "fcest",
      4000,
      "Year fertility control becomes fully effective (4000 = never)"
     ],
     [
      "hsid",
      20,
      "Health services impact delay (years)"
     ],
     [
      "ieat",
      3,
      "Income expectation averaging time (years)"
     ],
     [
      "len",
      28,
      "Life expectancy, normal (years)"
     ],
     [
      "lpd",
      20,
      "Lifetime perception delay (years)"
     ],
     [
      "mtfn",
      12,
      "Maximum total fertility, normal (children)"
     ],
     [
      "pet",
      4000,
      "Year births are set equal to deaths (4000 = never)"
     ],
     [
      "rlt",
      30,
      "Reproductive lifetime (years)"
     ],
     [
      "sad",
      20,
      "Social adjustment delay (years)"
     ],
     [
      "zpgt",
      4000,
      "Year desired family size becomes 2 children (4000 = never)"
     ],
     [
      "ici",
      210000000000,
      "Initial industrial capital (dollars)"
     ],
     [
      "sci",
      144000000000,
      "Initial service capital (dollars)"
     ],
     [
      "iet",
      4000,
      "Year consumption follows the desired output per capita (4000 = never)"
     ],
     [
      "iopcd",
      400,
      "Industrial output per capita desired (dollars per person-year)"
     ],
     [
      "lfpf",
      0.75,
      "Labour force participation fraction"
     ],
     [
      "lufdt",
      2,
      "Labour utilisation fraction delay time (years)"
     ],
     [
      "icor1",
      3,
      "Industrial capital-output ratio before the policy year (years)"
     ],
     [
      "icor2",
      3,
      "Industrial capital-output ratio after the policy year (years)"
     ],
     [
      "scor1",
      1,
      "Service capital-output ratio before the policy year (years)"
     ],
     [
      "scor2",
      1,
      "Service capital-output ratio after the policy year (years)"
     ],
     [
      "alic1",
      14,
      "Average lifetime of industrial capital before the policy year (years)"
     ],
     [
      "alic2",
      14,
      "Average lifetime of industrial capital after the policy year (years)"
     ],
     [
      "alsc1",
      20,
      "Average lifetime of service capital before the policy year (years)"
     ],
     [
      "alsc2",
      20,
      "Average lifetime of service capital after the policy year (years)"
     ],
     [
      "fioac1",
      0.43,
      "Fraction of industrial output to consumption before the policy year"
     ],
     [
      "fioac2",
      0.43,
      "Fraction of industrial output to consumption after the policy year"
     ],
     [
      "ali",
      900000000,
      "Initial arable land (hectares)"
     ],
     [
      "pali",
      2300000000,
      "Initial potentially arable land (hectares)"
     ],
     [
      "lfh",
      0.7,
      "Land fraction harvested"
     ],
     [
      "palt",
      3200000000,
      "Potentially arable land, total (hectares)"
     ],
     [
      "pl",
      0.1,
      "Processing loss"
     ],
     [
      "alai1",
      2,
      "Average lifetime of agricultural inputs before the policy year (years)"
     ],
     [
      "alai2",
      2,
      "Average lifetime of agricultural inputs after the policy year (years)"
     ],
     [
      "io70",
      790000000000,
      "Industrial output in 1970 (dollars per year)"
     ],
     [
      "lyf1",
      1,
      "Land yield factor before the policy year"
     ],
     [
      "lyf2",
      1,
      "Land yield factor after the policy year"
     ],
     [
      "sd",
      0.07,
      "Social discount (per year)"
     ],
     [
      "uili",
      8200000,
      "Initial urban-industrial land (hectares)"
     ],
     [
      "alln",
      6000,
      "Average life of land, normal (years)"
     ],
     [
      "uildt",
      10,
      "Urban-industrial land development time (years)"
     ],
     [
      "lferti",
      600,
      "Initial land fertility (vegetable-equivalent kg per hectare-year)"
     ],
     [
      "ilf",
      600,
      "Inherent land fertility (vegetable-equivalent kg per hectare-year)"
     ],
     [
      "fspd",
      2,
      "Food shortage perception delay (years)"
     ],
     [
      "sfpc",
      230,
      "Subsistence food per capita (vegetable-equivalent kg per person-year)"
     ],
     [
      "ppoli",
      25000000,
      "Initial persistent pollution (pollution units)"
     ],
     [
      "ppol70",
      136000000,
      "Persistent pollution in 1970 (pollution units)"
     ],
     [
      "ahl70",
      1.5,
      "Assimilation half-life in 1970 (years)"
     ],
     [
      "amti",
      1,
      "Agricultural materials toxicity index"
     ],
     [
      "imti",
      10,
      "Industrial materials toxicity index"
     ],
     [
      "imef",
      0.1,
      "Industrial materials emission factor"
     ],
     [
      "fipm",
      0.001,
      "Fraction of agricultural inputs that are persistent materials"
     ],
     [
      "frpm",
      0.02,
      "Fraction of resources that are persistent materials"
     ],
     [
      "ppgf1",
      1,
      "Persistent pollution generation factor before the policy year"
     ],
     [
      "ppgf2",
      1,
      "Persistent pollution generation factor after the policy year"
     ],
     [
      "pptd1",
      20,
      "Persistent pollution transmission delay before the policy year (years)"
     ],
     [
      "pptd2",
      20,
      "Persistent pollution transmission delay after the policy year (years)"
     ],
     [
      "nri",
      1000000000000,
      "Initial nonrenewable resources (resource units)"
     ],
     [
      "nruf1",
      1,
      "Nonrenewable resource usage factor before the policy year"
     ],
     [
      "nruf2",
      1,
      "Nonrenewable resource usage factor after the policy year"
     ],
     [
      "pyear",
      1975,
      "Policy year: the *2 constants act after it"
     ],
     [
      "iphst",
      1940,
      "Year health services start to act fully (lmhs2 after it)"
     ],
     [
      "initial_time",
      1900,
      "First year of the run (the start of the simulation)"
     ]
    ]
   }
  },
  "tables": {
   "title": "World3 lookup tables",
   "description": "The 46 graphical functions of World3 (DYNAMO TABHL: linear, holding the end values).",
   "licence": "LicenseRef-Facts",
   "attribution": "Meadows et al., The Limits to Growth (1972); Dynamics of Growth in a Finite World (1974)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": [
     [
      "m1",
      20,
      0.0567
     ],
     [
      "m1",
      30,
      0.0366
     ],
     [
      "m1",
      40,
      0.0243
     ],
     [
      "m1",
      50,
      0.0155
     ],
     [
      "m1",
      60,
      0.0082
     ],
     [
      "m1",
      70,
      0.0023
     ],
     [
      "m1",
      80,
      0.001
     ],
     [
      "m2",
      20,
      0.0266
     ],
     [
      "m2",
      30,
      0.0171
     ],
     [
      "m2",
      40,
      0.011
     ],
     [
      "m2",
      50,
      0.0065
     ],
     [
      "m2",
      60,
      0.004
     ],
     [
      "m2",
      70,
      0.0016
     ],
     [
      "m2",
      80,
      0.0008
     ],
     [
      "m3",
      20,
      0.0562
     ],
     [
      "m3",
      30,
      0.0373
     ],
     [
      "m3",
      40,
      0.0252
     ],
     [
      "m3",
      50,
      0.0171
     ],
     [
      "m3",
      60,
      0.0118
     ],
     [
      "m3",
      70,
      0.0083
     ],
     [
      "m3",
      80,
      0.006
     ],
     [
      "m4",
      20,
      0.13
     ],
     [
      "m4",
      30,
      0.11
     ],
     [
      "m4",
      40,
      0.09
     ],
     [
      "m4",
      50,
      0.07
     ],
     [
      "m4",
      60,
      0.06
     ],
     [
      "m4",
      70,
      0.05
     ],
     [
      "m4",
      80,
      0.04
     ],
     [
      "lmf",
      0,
      0
     ],
     [
      "lmf",
      1,
      1
     ],
     [
      "lmf",
      2,
      1.2
     ],
     [
      "lmf",
      3,
      1.3
     ],
     [
      "lmf",
      4,
      1.35
     ],
     [
      "lmf",
      5,
      1.4
     ],
     [
      "hsapc",
      0,
      0
     ],
     [
      "hsapc",
      250,
      20
     ],
     [
      "hsapc",
      500,
      50
     ],
     [
      "hsapc",
      750,
      95
     ],
     [
      "hsapc",
      1000,
      140
     ],
     [
      "hsapc",
      1250,
      175
     ],
     [
      "hsapc",
      1500,
      200
     ],
     [
      "hsapc",
      1750,
      220
     ],
     [
      "hsapc",
      2000,
      230
     ],
     [
      "lmhs1",
      0,
      1
     ],
     [
      "lmhs1",
      20,
      1.1
     ],
     [
      "lmhs1",
      40,
      1.4
     ],
     [
      "lmhs1",
      60,
      1.6
     ],
     [
      "lmhs1",
      80,
      1.7
     ],
     [
      "lmhs1",
      100,
      1.8
     ],
     [
      "lmhs2",
      0,
      1
     ],
     [
      "lmhs2",
      20,
      1.4
     ],
     [
      "lmhs2",
      40,
      1.6
     ],
     [
      "lmhs2",
      60,
      1.8
     ],
     [
      "lmhs2",
      80,
      1.95
     ],
     [
      "lmhs2",
      100,
      2
     ],
     [
      "fpu",
      0,
      0
     ],
     [
      "fpu",
      2000000000,
      0.2
     ],
     [
      "fpu",
      4000000000,
      0.4
     ],
     [
      "fpu",
      6000000000,
      0.5
     ],
     [
      "fpu",
      8000000000,
      0.58
     ],
     [
      "fpu",
      10000000000,
      0.65
     ],
     [
      "fpu",
      12000000000,
      0.72
     ],
     [
      "fpu",
      14000000000,
      0.78
     ],
     [
      "fpu",
      16000000000,
      0.8
     ],
     [
      "cmi",
      0,
      0.5
     ],
     [
      "cmi",
      200,
      0.05
     ],
     [
      "cmi",
      400,
      -0.1
     ],
     [
      "cmi",
      600,
      -0.08
     ],
     [
      "cmi",
      800,
      -0.02
     ],
     [
      "cmi",
      1000,
      0.05
     ],
     [
      "cmi",
      1200,
      0.1
     ],
     [
      "cmi",
      1400,
      0.15
     ],
     [
      "cmi",
      1600,
      0.2
     ],
     [
      "lmp",
      0,
      1
     ],
     [
      "lmp",
      10,
      0.99
     ],
     [
      "lmp",
      20,
      0.97
     ],
     [
      "lmp",
      30,
      0.95
     ],
     [
      "lmp",
      40,
      0.9
     ],
     [
      "lmp",
      50,
      0.85
     ],
     [
      "lmp",
      60,
      0.75
     ],
     [
      "lmp",
      70,
      0.65
     ],
     [
      "lmp",
      80,
      0.55
     ],
     [
      "lmp",
      90,
      0.4
     ],
     [
      "lmp",
      100,
      0.2
     ],
     [
      "fm",
      0,
      0
     ],
     [
      "fm",
      10,
      0.2
     ],
     [
      "fm",
      20,
      0.4
     ],
     [
      "fm",
      30,
      0.6
     ],
     [
      "fm",
      40,
      0.8
     ],
     [
      "fm",
      50,
      0.9
     ],
     [
      "fm",
      60,
      1
     ],
     [
      "fm",
      70,
      1.05
     ],
     [
      "fm",
      80,
      1.1
     ],
     [
      "cmple",
      0,
      3
     ],
     [
      "cmple",
      10,
      2.1
     ],
     [
      "cmple",
      20,
      1.6
     ],
     [
      "cmple",
      30,
      1.4
     ],
     [
      "cmple",
      40,
      1.3
     ],
     [
      "cmple",
      50,
      1.2
     ],
     [
      "cmple",
      60,
      1.1
     ],
     [
      "cmple",
      70,
      1.05
     ],
     [
      "cmple",
      80,
      1
     ],
     [
      "sfsn",
      0,
      1.25
     ],
     [
      "sfsn",
      200,
      1
     ],
     [
      "sfsn",
      400,
      0.9
     ],
     [
      "sfsn",
      600,
      0.8
     ],
     [
      "sfsn",
      800,
      0.75
     ],
     [
      "frsn",
      -0.2,
      0.5
     ],
     [
      "frsn",
      -0.1,
      0.6
     ],
     [
      "frsn",
      0,
      0.7
     ],
     [
      "frsn",
      0.1,
      0.85
     ],
     [
      "frsn",
      0.2,
      1
     ],
     [
      "fce_toclip",
      0,
      0.75
     ],
     [
      "fce_toclip",
      0.5,
      0.85
     ],
     [
      "fce_toclip",
      1,
      0.9
     ],
     [
      "fce_toclip",
      1.5,
      0.95
     ],
     [
      "fce_toclip",
      2,
      0.98
     ],
     [
      "fce_toclip",
      2.5,
      0.99
     ],
     [
      "fce_toclip",
      3,
      1
     ],
     [
      "fsafc",
      0,
      0
     ],
     [
      "fsafc",
      2,
      0.005
     ],
     [
      "fsafc",
      4,
      0.015
     ],
     [
      "fsafc",
      6,
      0.025
     ],
     [
      "fsafc",
      8,
      0.03
     ],
     [
      "fsafc",
      10,
      0.035
     ],
     [
      "fioacv",
      0,
      0.3
     ],
     [
      "fioacv",
      0.2,
      0.32
     ],
     [
      "fioacv",
      0.4,
      0.34
     ],
     [
      "fioacv",
      0.6,
      0.36
     ],
     [
      "fioacv",
      0.8,
      0.38
     ],
     [
      "fioacv",
      1,
      0.43
     ],
     [
      "fioacv",
      1.2,
      0.73
     ],
     [
      "fioacv",
      1.4,
      0.77
     ],
     [
      "fioacv",
      1.6,
      0.81
     ],
     [
      "fioacv",
      1.8,
      0.82
     ],
     [
      "fioacv",
      2,
      0.83
     ],
     [
      "isopc1",
      0,
      40
     ],
     [
      "isopc1",
      200,
      300
     ],
     [
      "isopc1",
      400,
      640
     ],
     [
      "isopc1",
      600,
      1000
     ],
     [
      "isopc1",
      800,
      1220
     ],
     [
      "isopc1",
      1000,
      1450
     ],
     [
      "isopc1",
      1200,
      1650
     ],
     [
      "isopc1",
      1400,
      1800
     ],
     [
      "isopc1",
      1600,
      2000
     ],
     [
      "isopc2",
      0,
      40
     ],
     [
      "isopc2",
      200,
      300
     ],
     [
      "isopc2",
      400,
      640
     ],
     [
      "isopc2",
      600,
      1000
     ],
     [
      "isopc2",
      800,
      1220
     ],
     [
      "isopc2",
      1000,
      1450
     ],
     [
      "isopc2",
      1200,
      1650
     ],
     [
      "isopc2",
      1400,
      1800
     ],
     [
      "isopc2",
      1600,
      2000
     ],
     [
      "fioas1",
      0,
      0.3
     ],
     [
      "fioas1",
      0.5,
      0.2
     ],
     [
      "fioas1",
      1,
      0.1
     ],
     [
      "fioas1",
      1.5,
      0.05
     ],
     [
      "fioas1",
      2,
      0
     ],
     [
      "fioas2",
      0,
      0.3
     ],
     [
      "fioas2",
      0.5,
      0.2
     ],
     [
      "fioas2",
      1,
      0.1
     ],
     [
      "fioas2",
      1.5,
      0.05
     ],
     [
      "fioas2",
      2,
      0
     ],
     [
      "jpicu",
      50,
      0.00037
     ],
     [
      "jpicu",
      200,
      0.00018
     ],
     [
      "jpicu",
      350,
      0.00012
     ],
     [
      "jpicu",
      500,
      9e-05
     ],
     [
      "jpicu",
      650,
      7e-05
     ],
     [
      "jpicu",
      800,
      6e-05
     ],
     [
      "jpscu",
      50,
      0.0011
     ],
     [
      "jpscu",
      200,
      0.0006
     ],
     [
      "jpscu",
      350,
      0.00035
     ],
     [
      "jpscu",
      500,
      0.0002
     ],
     [
      "jpscu",
      650,
      0.00015
     ],
     [
      "jpscu",
      800,
      0.00015
     ],
     [
      "jph",
      2,
      2
     ],
     [
      "jph",
      6,
      0.5
     ],
     [
      "jph",
      10,
      0.4
     ],
     [
      "jph",
      14,
      0.3
     ],
     [
      "jph",
      18,
      0.27
     ],
     [
      "jph",
      22,
      0.24
     ],
     [
      "jph",
      26,
      0.2
     ],
     [
      "jph",
      30,
      0.2
     ],
     [
      "cuf",
      1,
      1
     ],
     [
      "cuf",
      3,
      0.9
     ],
     [
      "cuf",
      5,
      0.7
     ],
     [
      "cuf",
      7,
      0.3
     ],
     [
      "cuf",
      9,
      0.1
     ],
     [
      "cuf",
      11,
      0.1
     ],
     [
      "ifpc1",
      0,
      230
     ],
     [
      "ifpc1",
      200,
      480
     ],
     [
      "ifpc1",
      400,
      690
     ],
     [
      "ifpc1",
      600,
      850
     ],
     [
      "ifpc1",
      800,
      970
     ],
     [
      "ifpc1",
      1000,
      1070
     ],
     [
      "ifpc1",
      1200,
      1150
     ],
     [
      "ifpc1",
      1400,
      1210
     ],
     [
      "ifpc1",
      1600,
      1250
     ],
     [
      "ifpc2",
      0,
      230
     ],
     [
      "ifpc2",
      200,
      480
     ],
     [
      "ifpc2",
      400,
      690
     ],
     [
      "ifpc2",
      600,
      850
     ],
     [
      "ifpc2",
      800,
      970
     ],
     [
      "ifpc2",
      1000,
      1070
     ],
     [
      "ifpc2",
      1200,
      1150
     ],
     [
      "ifpc2",
      1400,
      1210
     ],
     [
      "ifpc2",
      1600,
      1250
     ],
     [
      "fioaa1",
      0,
      0.4
     ],
     [
      "fioaa1",
      0.5,
      0.2
     ],
     [
      "fioaa1",
      1,
      0.1
     ],
     [
      "fioaa1",
      1.5,
      0.025
     ],
     [
      "fioaa1",
      2,
      0
     ],
     [
      "fioaa1",
      2.5,
      0
     ],
     [
      "fioaa2",
      0,
      0.4
     ],
     [
      "fioaa2",
      0.5,
      0.2
     ],
     [
      "fioaa2",
      1,
      0.1
     ],
     [
      "fioaa2",
      1.5,
      0.025
     ],
     [
      "fioaa2",
      2,
      0
     ],
     [
      "fioaa2",
      2.5,
      0
     ],
     [
      "dcph",
      0,
      100000
     ],
     [
      "dcph",
      0.1,
      7400
     ],
     [
      "dcph",
      0.2,
      5200
     ],
     [
      "dcph",
      0.3,
      3500
     ],
     [
      "dcph",
      0.4,
      2400
     ],
     [
      "dcph",
      0.5,
      1500
     ],
     [
      "dcph",
      0.6,
      750
     ],
     [
      "dcph",
      0.7,
      300
     ],
     [
      "dcph",
      0.8,
      150
     ],
     [
      "dcph",
      0.9,
      75
     ],
     [
      "dcph",
      1,
      50
     ],
     [
      "lymc",
      0,
      1
     ],
     [
      "lymc",
      40,
      3
     ],
     [
      "lymc",
      80,
      3.8
     ],
     [
      "lymc",
      120,
      4.4
     ],
     [
      "lymc",
      160,
      4.9
     ],
     [
      "lymc",
      200,
      5.4
     ],
     [
      "lymc",
      240,
      5.7
     ],
     [
      "lymc",
      280,
      6
     ],
     [
      "lymc",
      320,
      6.3
     ],
     [
      "lymc",
      360,
      6.6
     ],
     [
      "lymc",
      400,
      6.9
     ],
     [
      "lymc",
      440,
      7.2
     ],
     [
      "lymc",
      480,
      7.4
     ],
     [
      "lymc",
      520,
      7.6
     ],
     [
      "lymc",
      560,
      7.8
     ],
     [
      "lymc",
      600,
      8
     ],
     [
      "lymc",
      640,
      8.2
     ],
     [
      "lymc",
      680,
      8.4
     ],
     [
      "lymc",
      720,
      8.6
     ],
     [
      "lymc",
      760,
      8.8
     ],
     [
      "lymc",
      800,
      9
     ],
     [
      "lymc",
      840,
      9.2
     ],
     [
      "lymc",
      880,
      9.4
     ],
     [
      "lymc",
      920,
      9.6
     ],
     [
      "lymc",
      960,
      9.8
     ],
     [
      "lymc",
      1000,
      10
     ],
     [
      "lymap1",
      0,
      1
     ],
     [
      "lymap1",
      10,
      1
     ],
     [
      "lymap1",
      20,
      0.7
     ],
     [
      "lymap1",
      30,
      0.4
     ],
     [
      "lymap2",
      0,
      1
     ],
     [
      "lymap2",
      10,
      1
     ],
     [
      "lymap2",
      20,
      0.7
     ],
     [
      "lymap2",
      30,
      0.4
     ],
     [
      "fiald",
      0,
      0
     ],
     [
      "fiald",
      0.25,
      0.05
     ],
     [
      "fiald",
      0.5,
      0.15
     ],
     [
      "fiald",
      0.75,
      0.3
     ],
     [
      "fiald",
      1,
      0.5
     ],
     [
      "fiald",
      1.25,
      0.7
     ],
     [
      "fiald",
      1.5,
      0.85
     ],
     [
      "fiald",
      1.75,
      0.95
     ],
     [
      "fiald",
      2,
      1
     ],
     [
      "mlymc",
      0,
      0.075
     ],
     [
      "mlymc",
      40,
      0.03
     ],
     [
      "mlymc",
      80,
      0.015
     ],
     [
      "mlymc",
      120,
      0.011
     ],
     [
      "mlymc",
      160,
      0.009
     ],
     [
      "mlymc",
      200,
      0.008
     ],
     [
      "mlymc",
      240,
      0.007
     ],
     [
      "mlymc",
      280,
      0.006
     ],
     [
      "mlymc",
      320,
      0.005
     ],
     [
      "mlymc",
      360,
      0.005
     ],
     [
      "mlymc",
      400,
      0.005
     ],
     [
      "mlymc",
      440,
      0.005
     ],
     [
      "mlymc",
      480,
      0.005
     ],
     [
      "mlymc",
      520,
      0.005
     ],
     [
      "mlymc",
      560,
      0.005
     ],
     [
      "mlymc",
      600,
      0.005
     ],
     [
      "llmy1",
      0,
      1.2
     ],
     [
      "llmy1",
      1,
      1
     ],
     [
      "llmy1",
      2,
      0.63
     ],
     [
      "llmy1",
      3,
      0.36
     ],
     [
      "llmy1",
      4,
      0.16
     ],
     [
      "llmy1",
      5,
      0.055
     ],
     [
      "llmy1",
      6,
      0.04
     ],
     [
      "llmy1",
      7,
      0.025
     ],
     [
      "llmy1",
      8,
      0.015
     ],
     [
      "llmy1",
      9,
      0.01
     ],
     [
      "llmy2",
      0,
      1.2
     ],
     [
      "llmy2",
      1,
      1
     ],
     [
      "llmy2",
      2,
      0.63
     ],
     [
      "llmy2",
      3,
      0.36
     ],
     [
      "llmy2",
      4,
      0.16
     ],
     [
      "llmy2",
      5,
      0.055
     ],
     [
      "llmy2",
      6,
      0.04
     ],
     [
      "llmy2",
      7,
      0.025
     ],
     [
      "llmy2",
      8,
      0.015
     ],
     [
      "llmy2",
      9,
      0.01
     ],
     [
      "uilpc",
      0,
      0.005
     ],
     [
      "uilpc",
      200,
      0.008
     ],
     [
      "uilpc",
      400,
      0.015
     ],
     [
      "uilpc",
      600,
      0.025
     ],
     [
      "uilpc",
      800,
      0.04
     ],
     [
      "uilpc",
      1000,
      0.055
     ],
     [
      "uilpc",
      1200,
      0.07
     ],
     [
      "uilpc",
      1400,
      0.08
     ],
     [
      "uilpc",
      1600,
      0.09
     ],
     [
      "lfdr",
      0,
      0
     ],
     [
      "lfdr",
      10,
      0.1
     ],
     [
      "lfdr",
      20,
      0.3
     ],
     [
      "lfdr",
      30,
      0.5
     ],
     [
      "lfrt",
      0,
      20
     ],
     [
      "lfrt",
      0.02,
      13
     ],
     [
      "lfrt",
      0.04,
      8
     ],
     [
      "lfrt",
      0.06,
      4
     ],
     [
      "lfrt",
      0.08,
      2
     ],
     [
      "lfrt",
      0.1,
      2
     ],
     [
      "falm",
      0,
      0
     ],
     [
      "falm",
      1,
      0.04
     ],
     [
      "falm",
      2,
      0.07
     ],
     [
      "falm",
      3,
      0.09
     ],
     [
      "falm",
      4,
      0.1
     ],
     [
      "pcrum",
      0,
      0
     ],
     [
      "pcrum",
      200,
      0.85
     ],
     [
      "pcrum",
      400,
      2.6
     ],
     [
      "pcrum",
      600,
      4.4
     ],
     [
      "pcrum",
      800,
      5.4
     ],
     [
      "pcrum",
      1000,
      6.2
     ],
     [
      "pcrum",
      1200,
      6.8
     ],
     [
      "pcrum",
      1400,
      7
     ],
     [
      "pcrum",
      1600,
      7
     ],
     [
      "fcaor1",
      0,
      1
     ],
     [
      "fcaor1",
      0.1,
      0.9
     ],
     [
      "fcaor1",
      0.2,
      0.7
     ],
     [
      "fcaor1",
      0.3,
      0.5
     ],
     [
      "fcaor1",
      0.4,
      0.2
     ],
     [
      "fcaor1",
      0.5,
      0.1
     ],
     [
      "fcaor1",
      0.6,
      0.05
     ],
     [
      "fcaor1",
      0.7,
      0.05
     ],
     [
      "fcaor1",
      0.8,
      0.05
     ],
     [
      "fcaor1",
      0.9,
      0.05
     ],
     [
      "fcaor1",
      1,
      0.05
     ],
     [
      "fcaor2",
      0,
      1
     ],
     [
      "fcaor2",
      0.1,
      0.9
     ],
     [
      "fcaor2",
      0.2,
      0.7
     ],
     [
      "fcaor2",
      0.3,
      0.5
     ],
     [
      "fcaor2",
      0.4,
      0.2
     ],
     [
      "fcaor2",
      0.5,
      0.1
     ],
     [
      "fcaor2",
      0.6,
      0.05
     ],
     [
      "fcaor2",
      0.7,
      0.05
     ],
     [
      "fcaor2",
      0.8,
      0.05
     ],
     [
      "fcaor2",
      0.9,
      0.05
     ],
     [
      "fcaor2",
      1,
      0.05
     ],
     [
      "ahlm",
      1,
      1
     ],
     [
      "ahlm",
      251,
      11
     ],
     [
      "ahlm",
      501,
      21
     ],
     [
      "ahlm",
      751,
      31
     ],
     [
      "ahlm",
      1001,
      41
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Four measures that start in 1975.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "recycle",
      100
     ],
     [
      "clean",
      100
     ],
     [
      "harvest",
      100
     ],
     [
      "wait",
      125
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "world3-sd",
  "title": "World3, 1900-2100",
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
    "id": "k_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The constants with your measures: the choices next to it",
    "inputs": {
     "left": "k.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "k_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The constants with your measures",
    "inputs": {
     "data": "k_ready_c.data"
    },
    "params": {
     "name": "value",
     "expr": "value * recycle / 100 if name == 'nruf2' else (value * clean / 100 if name == 'ppgf2' else (value * harvest / 100 if name == 'lyf2' else ((1975 + wait if wait < 125 else 4000) if name == 'zpgt' else (value))))"
    }
   },
   {
    "id": "k_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The constants with your measures",
    "inputs": {
     "data": "k_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "name"
      },
      {
       "column": "value"
      },
      {
       "column": "doc"
      }
     ]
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
     "constants": "k_ready.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 1900,
     "stop": 2100,
     "dt": 0.5,
     "checkpoint_time": 1975,
     "late_constants": [
      "icor2",
      "scor2",
      "alic2",
      "alsc2",
      "fioac2",
      "alai2",
      "lyf2",
      "pptd2",
      "nruf2",
      "ppgf2"
     ]
    }
   },
   {
    "id": "w_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In readable units",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "pop_bn",
     "expr": "pop / 1000000000"
    }
   },
   {
    "id": "w",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In readable units",
    "inputs": {
     "data": "w_1.data"
    },
    "params": {
     "name": "left",
     "expr": "100 * nrfr"
    }
   },
   {
    "id": "c_left",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Resources left, %",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "left"
     ],
     "type": "line",
     "names": [
      {
       "column": "left",
       "name": "Resources left, %"
      }
     ],
     "colours": [
      {
       "name": "left",
       "colour": "brown"
      }
     ],
     "chart_size": "medium",
     "title": "Raw materials left, % of 1900"
    }
   },
   {
    "id": "c_ppolx",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pollution, 1970 is 1",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "ppolx"
     ],
     "type": "line",
     "names": [
      {
       "column": "ppolx",
       "name": "Pollution, 1970 is 1"
      }
     ],
     "colours": [
      {
       "name": "ppolx",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Lasting pollution, 1970 is 1"
    }
   },
   {
    "id": "c_fpc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Food per person, kg",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "fpc"
     ],
     "type": "line",
     "names": [
      {
       "column": "fpc",
       "name": "Food per person, kg"
      }
     ],
     "colours": [
      {
       "name": "fpc",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Food per person, kg of grain a year"
    }
   },
   {
    "id": "c_iopc",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Industrial output per person, dollars",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "iopc"
     ],
     "type": "line",
     "names": [
      {
       "column": "iopc",
       "name": "Industrial output per person, dollars"
      }
     ],
     "colours": [
      {
       "name": "iopc",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Industrial output per person, dollars of 1968"
    }
   },
   {
    "id": "c_pop_bn",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People, billions",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "pop_bn"
     ],
     "type": "line",
     "names": [
      {
       "column": "pop_bn",
       "name": "People, billions"
      }
     ],
     "colours": [
      {
       "name": "pop_bn",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People in the world, billions"
    }
   },
   {
    "id": "w_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The year 2100",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "w_max",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The highest values",
    "inputs": {
     "data": "w.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "pop_bn",
       "name": "max_pop_bn"
      },
      {
       "fn": "max",
       "column": "iopc",
       "name": "max_iopc"
      },
      {
       "fn": "max",
       "column": "fpc",
       "name": "max_fpc"
      },
      {
       "fn": "max",
       "column": "ppolx",
       "name": "max_ppolx"
      }
     ]
    }
   },
   {
    "id": "w_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the highest values",
    "inputs": {
     "left": "w.data",
     "right": "w_max.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "w_io_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year with most industrial output",
    "inputs": {
     "data": "w_c.data"
    },
    "params": {
     "name": "at",
     "expr": "time if iopc == max_iopc else 0 / 0"
    }
   },
   {
    "id": "w_io",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The year with most industrial output: the first moment",
    "inputs": {
     "data": "w_io_mark.data"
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
    "id": "w_pop_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year with most people",
    "inputs": {
     "data": "w_c.data"
    },
    "params": {
     "name": "at",
     "expr": "time if pop_bn == max_pop_bn else 0 / 0"
    }
   },
   {
    "id": "w_pop",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The year with most people: the first moment",
    "inputs": {
     "data": "w_pop_mark.data"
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
      "iopc",
      "sopc",
      "fpc"
     ],
     "title": "World3: output, services and food per person"
    }
   }
  ]
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "recycle",
    "label": "Raw materials per product after 1975",
    "cell": {
     "data": "choices",
     "row": {
      "name": "recycle"
     },
     "column": "value"
    },
    "min": 10,
    "max": 100,
    "step": 5,
    "unit": "%",
    "note": "Start value 100: nothing changes."
   },
   {
    "id": "clean",
    "label": "Pollution per product after 1975",
    "cell": {
     "data": "choices",
     "row": {
      "name": "clean"
     },
     "column": "value"
    },
    "min": 10,
    "max": 100,
    "step": 5,
    "unit": "%",
    "note": "Start value 100."
   },
   {
    "id": "harvest",
    "label": "Food per hectare after 1975",
    "cell": {
     "data": "choices",
     "row": {
      "name": "harvest"
     },
     "column": "value"
    },
    "min": 100,
    "max": 200,
    "step": 5,
    "unit": "%",
    "note": "Start value 100."
   },
   {
    "id": "wait",
    "label": "Years after 1975 until families want two children",
    "cell": {
     "data": "choices",
     "row": {
      "name": "wait"
     },
     "column": "value"
    },
    "min": 0,
    "max": 125,
    "step": 5,
    "unit": "years",
    "note": "Start value 125: never."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Steer the world from 1975\n\n*This example was made with AI. It is for educational purposes only.*\n\nIt is 1975 and you are in charge of the world. The standard run of *The Limits to Growth* says that growth ends early in the next century, with a fall. You may do four things: use fewer raw materials, produce more cleanly, harvest more per hectare, and have smaller families. Which do you choose, and in which order?\n\n**What you learn here:** why one measure is seldom enough, and why it matters when you begin."
   },
   {
    "type": "chart",
    "step": "c_pop_bn"
   },
   {
    "type": "text",
    "text": "Without measures: the peak comes around {{w_pop.at | decimals 0}} with {{w_max.max_pop_bn | decimals 1 | thousands}} billion people."
   },
   {
    "type": "chart",
    "step": "c_ppolx"
   },
   {
    "type": "text",
    "text": "Pollution comes later than the industry that causes it. It keeps rising when production has long been falling. That delay is what makes steering so difficult."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nIt is the same model as 'Can growth go on for ever?'. The difference is under the bonnet. There a special program calculates, here you see all 153 equations in a table. Each line is a **stock**, a **flow** or something in between, just like with the bath tub. You can read each one and change it.\n\nFour numbers get a new value in 1975:\n\n| Measure | What it does |\n|---|---|\n| Raw materials | the use per product |\n| Cleaner | the pollution per product |\n| Harvest | the food per hectare |\n| Two children | from which year people want two children |"
   },
   {
    "type": "text",
    "text": "## Your plan for the world\n\nPredict first, then move the sliders.\n\n1. Take only one measure and do it to the full. Which one helps most? What becomes the new problem?\n2. Take all four to the full. Do you get a world that is still doing well in 2100?\n3. Now begin with smaller families only after 40 years. What does waiting cost?"
   },
   {
    "type": "sliders",
    "text": "**Most people:** {{w_max.max_pop_bn | decimals 1 | thousands}} billion, with your choices **{{w_max.max_pop_bn | choices | decimals 1 | thousands}} billion**\n\n**In the year:** {{w_pop.at | decimals 0}}, with your choices **{{w_pop.at | choices | decimals 0}}**\n\n**People in 2100:** {{w_end.pop_bn | decimals 1 | thousands}} billion, with your choices **{{w_end.pop_bn | choices | decimals 1 | thousands}} billion**\n\n**Industrial output per person is highest in:** {{w_io.at | decimals 0}}, with your choices **{{w_io.at | choices | decimals 0}}**\n\n**Food per person in 2100:** {{w_end.fpc | decimals 0 | thousands}} kg, with your choices **{{w_end.fpc | choices | decimals 0 | thousands}} kg**"
   },
   {
    "type": "chart",
    "step": "c_pop_bn"
   },
   {
    "type": "chart",
    "step": "c_iopc"
   },
   {
    "type": "chart",
    "step": "c_fpc"
   },
   {
    "type": "chart",
    "step": "c_ppolx"
   },
   {
    "type": "chart",
    "step": "c_left"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA single measure moves the problem. Fewer raw materials per product gives longer growth, and with it more pollution. Only together do the measures work, and then the sooner the better. Because everything in this world reacts with a delay of twenty years or more, waiting until you see the damage is too late."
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
    "text": "## Work it out yourself\n\n1. **By hand:** use falls to 25% per product, but there are four times as many products. How much do you use then? *(Exactly as much as before.)*\n2. **Find it:** open the table of equations and look for *pop*. From which four stocks is it added up?\n3. **Together:** each group makes a plan with at most two measures. Which group has the most people with enough food in 2100?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe whole world is one country: rich and poor are thrown together. There are no wars, no prices, no oil and no wind, only 'raw materials'. The makers said it themselves: it is about the **pattern** of rise and fall, not about the year in which something happens."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Meadows, D. L., et al. (1974). *Dynamics of Growth in a Finite World*. Wright-Allen Press. All equations, with the reasons.\n- Meadows, D. H., Meadows, D. L., Randers, J., & Behrens, W. W. (1972). *The Limits to Growth*. Universe Books.\n\n**The theory**\n\n- Meadows, D. H. (2008). *Thinking in Systems: A Primer*. Chelsea Green. Written by one of the makers, for everybody.\n\n**Going further**\n\n- Herrington, G. (2021). [Update to limits to growth: comparing the World3 model with empirical data](https://dash.harvard.edu/handle/1/37364868). *Journal of Industrial Ecology*, 25(3), 614–626. How far reality has followed the model.\n- Meadows, D. H., Randers, J., & Meadows, D. L. (2004). *Limits to Growth: The 30-Year Update*. Chelsea Green."
   }
  ],
  "questions": [
   {
    "question": "Can you trust this?",
    "answer": "Not for the exact year or number. For the pattern, more so: in a system with growth, limits and delay you always see it. The bath tub and the epidemic in this collection do the same on a small scale."
   },
   {
    "question": "Is there a run in which it turns out well?",
    "answer": "Yes, the makers showed one too: smaller families, a limit on the growth of industry, and all the technology together, from 1975. If they started in 2000 it no longer worked fully."
   },
   {
    "question": "Why put it in a table?",
    "answer": "A model that nobody can read, nobody can check. In 1972 the program ran on one large computer. Now you can open every line. Look for *le* (life expectancy) in the table of equations and follow what it depends on."
   }
  ]
 }
}
