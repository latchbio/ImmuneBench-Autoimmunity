#!/bin/bash

set -euo pipefail

cat > /workspace/analysis_output.json <<'EOF'
{
  "carry_forward": [],
  "drb5_difference": -0.1,
  "drb6_difference": -0.187,
  "state": {
    "D01": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D02": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D03": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D04": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D05": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D06": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D07": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D08": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D09": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D10": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D11": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D12": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D13": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D14": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D15": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D16": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D17": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D18": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D19": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D20": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D21": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D22": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D23": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D24": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D25": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D26": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D27": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D28": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D29": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D30": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D31": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D32": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D33": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D34": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D35": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D36": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D37": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D38": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D39": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D40": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D41": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D42": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D43": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D44": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D45": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D46": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D47": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D48": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D49": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D50": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D51": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D52": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D53": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D54": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D55": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D56": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D57": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D58": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D59": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D60": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D61": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    },
    "D62": {
      "DRB5": "NONE",
      "DRB6": "methylated"
    },
    "D63": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D64": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D65": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D66": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D67": {
      "DRB5": "NONE",
      "DRB6": "NONE"
    },
    "D68": {
      "DRB5": "methylated",
      "DRB6": "methylated"
    }
  }
}
EOF
