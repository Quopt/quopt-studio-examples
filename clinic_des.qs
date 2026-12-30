{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "clinic-des",
 "title": "Walk-in clinic, one day (discrete events)",
 "version": 2,
 "assistant": {
  "main_variable": "doctor_queue"
 },
 "data": {
  "sources": {
   "title": "Arrivals",
   "description": "Where patients come from (ADR-0034): the time between two arrivals.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "interarrival",
     "first",
     "limit",
     "doc"
    ],
    "rows": [
     [
      "patient",
      "exp(4)",
      0,
      null,
      "Walk-in patients, on average one every 4 minutes"
     ]
    ]
   }
  },
  "resources": {
   "title": "Resources",
   "description": "Staff and desks with their capacity.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "capacity",
     "doc"
    ],
    "rows": [
     [
      "desk",
      1,
      "Reception desk"
     ],
     [
      "doctor",
      3,
      "Doctors on duty"
     ],
     [
      "nurse",
      1,
      "Nurse for minor complaints"
     ]
    ]
   }
  },
  "processes": {
   "title": "Patient route",
   "description": "The script every patient follows, one row per step.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "step",
     "action",
     "resource",
     "amount",
     "duration",
     "next",
     "probability",
     "doc"
    ],
    "rows": [
     [
      "patient",
      "check_in",
      "seize",
      "desk",
      1,
      null,
      null,
      null,
      "Wait for the reception desk"
     ],
     [
      "patient",
      "register",
      "hold",
      null,
      null,
      "uniform(1, 3)",
      null,
      null,
      "Registration takes 1 to 3 minutes"
     ],
     [
      "patient",
      "leave_desk",
      "release",
      "desk",
      1,
      null,
      null,
      null,
      "Free the desk"
     ],
     [
      "patient",
      "triage",
      "branch",
      null,
      null,
      null,
      "see_nurse",
      0.3,
      "3 in 10 patients only need the nurse"
     ],
     [
      "patient",
      "wait_doctor",
      "seize",
      "doctor",
      1,
      null,
      null,
      null,
      "Wait for a doctor"
     ],
     [
      "patient",
      "consult",
      "hold",
      null,
      null,
      "tri(6, 10, 20)",
      null,
      null,
      "A consultation takes 6 to 20 minutes, mostly about 10"
     ],
     [
      "patient",
      "leave_doctor",
      "release",
      "doctor",
      1,
      null,
      null,
      null,
      "Free the doctor"
     ],
     [
      "patient",
      "done",
      "leave",
      null,
      null,
      null,
      null,
      null,
      "Go home"
     ],
     [
      "patient",
      "see_nurse",
      "seize",
      "nurse",
      1,
      null,
      null,
      null,
      "Wait for the nurse"
     ],
     [
      "patient",
      "treat",
      "hold",
      null,
      null,
      "exp(8)",
      null,
      null,
      "Treatment by the nurse, on average 8 minutes"
     ],
     [
      "patient",
      "leave_nurse",
      "release",
      "nurse",
      1,
      null,
      null,
      null,
      "Free the nurse"
     ]
    ]
   }
  }
 },
 "variants": {
  "one_doctor_ill": {
   "of": "resources",
   "title": "One doctor is ill",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "doctor"
     },
     "column": "capacity",
     "value": 2,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "short_staffed": {
   "title": "one doctor ill",
   "variants": [
    "one_doctor_ill"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "clinic",
  "title": "Walk-in clinic, 8 hours",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sources"
    }
   },
   {
    "id": "res",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "resources"
    }
   },
   {
    "id": "proc",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "processes"
    }
   },
   {
    "id": "des",
    "module": "sim.discrete_event",
    "version": "1.0.0",
    "inputs": {
     "sources": "src.data",
     "resources": "res.data",
     "processes": "proc.data"
    },
    "params": {
     "stop": 480,
     "warmup": 0,
     "seed": 7,
     "save_every": 5,
     "entity": "patients",
     "time_unit": "minute"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "in_system",
      "doctor_queue",
      "nurse_queue",
      "doctor_busy"
     ],
     "title": "Patients and queues over the day"
    }
   },
   {
    "id": "days",
    "module": "sim.replications",
    "version": "1.0.0",
    "title": "20 days: waiting time with a 95 % interval",
    "inputs": {
     "model": "des.summary"
    },
    "params": {
     "replications": 20,
     "seed": 1,
     "outputs": [
      "mean_wait",
      "utilisation"
     ],
     "confidence": 0.95,
     "precision": 0.1
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A small textbook-style queueing model of a walk-in clinic, written for Quopt Studio as the first model on the discrete event step (ROADMAP 7j). The numbers are illustrative, not measured at any clinic. Time unit: minutes."
 }
}
