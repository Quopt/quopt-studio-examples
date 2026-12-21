{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "snow-cholera",
 "title": "John Snow's Grand Experiment: cholera and drinking water",
 "version": 1,
 "field": "medicine",
 "description": "In 1854 two water companies supplied the same London streets: one drew water from the Thames below the sewage outlets, the other upstream. Snow counted cholera deaths per 10,000 houses: 315 against 37. It was a founding study of epidemiology.",
 "data": {
  "houses": {
   "title": "Houses and cholera deaths by water supply",
   "description": "Houses supplied and cholera deaths in the first seven weeks of the 1854 epidemic, by water company (Snow 1855, table IX).",
   "attribution": "Snow (1855), On the Mode of Communication of Cholera (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "supply",
     "houses",
     "deaths"
    ],
    "rows": [
     [
      "Southwark & Vauxhall",
      40046,
      1263
     ],
     [
      "Lambeth",
      26107,
      98
     ],
     [
      "Rest of London",
      256423,
      1422
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "snow-cholera",
  "title": "John Snow's Grand Experiment: cholera and drinking water",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "houses"
    }
   },
   {
    "id": "rate",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Deaths per 10,000 houses",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "deaths_per_10000",
     "expr": "round(10000 * deaths / houses)"
    }
   },
   {
    "id": "rr",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Risk relative to Lambeth",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "name": "relative_risk",
     "expr": "round(deaths_per_10000 / 37.5, 1)"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Cholera deaths per 10,000 houses",
    "inputs": {
     "data": "rr.data"
    },
    "params": {
     "x": "supply",
     "primary": [
      "deaths_per_10000"
     ],
     "type": "bar"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Most physicians of the time believed cholera spread through bad air (miasma). Snow (1855) argued it spread through water contaminated with sewage. In south London the Southwark & Vauxhall company and the Lambeth company served houses mixed in the same streets, so the people were alike in everything but their water: a 'natural experiment'.\n\nLambeth had moved its intake upstream in 1852. In the first seven weeks of the 1854 epidemic, houses on Southwark & Vauxhall water had about 8.5 times the death rate of houses on Lambeth water. The relative risk, and the design of comparing otherwise similar groups, are still the core of epidemiology.\n\nReferences: Snow, J. (1855). On the Mode of Communication of Cholera (2nd ed.), table IX. John Churchill, London; Freedman, D. A. (1991). Statistical models and shoe leather. Sociological Methodology, 21, 291–313; Rothman, K. J. (2012). Epidemiology: An Introduction (2nd ed.), ch. 1. Oxford University Press\n\nData: Snow (1855), table IX; public domain.",
  "theory": "Most physicians of the time believed cholera spread through bad air (miasma). Snow (1855) argued it spread through water contaminated with sewage. In south London the Southwark & Vauxhall company and the Lambeth company served houses mixed in the same streets, so the people were alike in everything but their water: a 'natural experiment'.\n\nLambeth had moved its intake upstream in 1852. In the first seven weeks of the 1854 epidemic, houses on Southwark & Vauxhall water had about 8.5 times the death rate of houses on Lambeth water. The relative risk, and the design of comparing otherwise similar groups, are still the core of epidemiology.",
  "references": [
   "Snow, J. (1855). On the Mode of Communication of Cholera (2nd ed.), table IX. John Churchill, London",
   "Freedman, D. A. (1991). Statistical models and shoe leather. Sociological Methodology, 21, 291–313",
   "Rothman, K. J. (2012). Epidemiology: An Introduction (2nd ed.), ch. 1. Oxford University Press"
  ],
  "exercises": [
   "Compute the relative risk of Southwark & Vauxhall against Lambeth.",
   "Why was it important that both companies supplied houses in the same streets?",
   "What other explanation could a believer in miasma have offered, and how does the design rule it out?"
  ],
  "data": "Snow (1855), table IX; public domain."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "John Snow's Grand Experiment: cholera and drinking water: a short tour",
   "steps": [
    {
     "title": "John Snow's Grand Experiment: cholera and drinking water",
     "text": "In 1854 two water companies supplied the same London streets: one drew water from the Thames below the sewage outlets, the other upstream. Snow counted cholera deaths per 10,000 houses: 315 against 37. It was a founding study of epidemiology.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Most physicians of the time believed cholera spread through bad air (miasma). Snow (1855) argued it spread through water contaminated with sewage. In south London the Southwark & Vauxhall company and the Lambeth company served houses mixed in the same streets, so the people were alike in everything but their water: a 'natural experiment'.",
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
      "id": "rr"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Compute the relative risk of Southwark & Vauxhall against Lambeth.\n2. Why was it important that both companies supplied houses in the same streets?\n3. What other explanation could a believer in miasma have offered, and how does the design rule it out?"
    }
   ]
  }
 }
}
