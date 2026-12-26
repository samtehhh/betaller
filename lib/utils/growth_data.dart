// Height-for-age percentiles live in height_reference.dart (US CDC growth
// charts, LMS method). Typical growth speed is read off the same charts by
// Calculations.expectedGrowthVelocity; this file keeps the growth plate ages.

/// Growth plate closure timeline by gender
const Map<String, Map<String, int>> growthPlateInfo = {
  'male': {
    'typicalClosureAge': 16,
    'completeClosureAge': 21,
    'peakGrowthAge': 14,
  },
  'female': {
    'typicalClosureAge': 14,
    'completeClosureAge': 18,
    'peakGrowthAge': 12,
  },
};
