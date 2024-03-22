enum BmiCategory { low, healthy, high, obese }

enum FatCategory { low, healthy, high, obese }

enum MuscleMassCategory { low, healthy, high }

enum VisceralFatCategory { low, healthy, high, obese }

enum BoneMassCategory { low, healthy, high }

enum BodyWaterCategory { low, healthy, high }

enum BmrCategory { low, healthy, high }

enum ObesityCategory { normal, overweight, obese }

enum ProteinCategory { low, healthy, high }

enum VwcCategory { low, normal, high }

enum BodyAgeCategory { younger, same, older }

Map<String, String> categorizeBMI(double bmi) {
  if (bmi < 18.5) {
    return {'category': BmiCategory.low.toString(), 'color': 'orange'};
  } else if (bmi < 25) {
    return {'category': BmiCategory.healthy.toString(), 'color': 'green'};
  } else if (bmi < 30) {
    return {'category': BmiCategory.high.toString(), 'color': 'orange'};
  } else {
    return {'category': BmiCategory.obese.toString(), 'color': 'red'};
  }
}

Map<String, String> categorizeFat(double fatPercentage, int gender) {
  if (gender == 0) {
    // Female
    if (fatPercentage < 21) {
      return {'category': FatCategory.low.toString(), 'color': 'orange'};
    } else if (fatPercentage <= 31) {
      return {'category': FatCategory.healthy.toString(), 'color': 'green'};
    } else if (fatPercentage <= 39) {
      return {'category': FatCategory.high.toString(), 'color': 'orange'};
    } else {
      return {'category': FatCategory.obese.toString(), 'color': 'red'};
    }
  } else {
    // Male
    if (fatPercentage < 14) {
      return {'category': FatCategory.low.toString(), 'color': 'orange'};
    } else if (fatPercentage <= 24) {
      return {'category': FatCategory.healthy.toString(), 'color': 'green'};
    } else if (fatPercentage <= 31) {
      return {'category': FatCategory.high.toString(), 'color': 'orange'};
    } else {
      return {'category': FatCategory.obese.toString(), 'color': 'red'};
    }
  }
}

Map<String, String> categorizeMuscleMass(double muscleMass) {
  if (muscleMass < 30) {
    return {'category': MuscleMassCategory.low.toString(), 'color': 'orange'};
  } else if (muscleMass <= 40) {
    return {
      'category': MuscleMassCategory.healthy.toString(),
      'color': 'green'
    };
  } else {
    return {'category': MuscleMassCategory.high.toString(), 'color': 'red'};
  }
}

Map<String, String> categorizeVisceralFat(int visceralFat) {
  if (visceralFat < 10) {
    return {'category': VisceralFatCategory.low.toString(), 'color': 'orange'};
  } else if (visceralFat <= 14) {
    return {
      'category': VisceralFatCategory.healthy.toString(),
      'color': 'green'
    };
  } else if (visceralFat <= 30) {
    return {'category': VisceralFatCategory.high.toString(), 'color': 'orange'};
  } else {
    return {'category': VisceralFatCategory.obese.toString(), 'color': 'red'};
  }
}

Map<String, String> categorizeBMR(double bmr) {
  if (bmr < 1472) {
    return {'category': BmrCategory.low.toString(), 'color': 'orange'};
  } else if (bmr <= 1627) {
    return {'category': BmrCategory.healthy.toString(), 'color': 'green'};
  } else {
    return {'category': BmrCategory.high.toString(), 'color': 'red'};
  }
}

Map<String, String> categorizeObesity(double bmi) {
  if (bmi < 25)
    return {'category': ObesityCategory.normal.toString(), 'color': 'green'};
  if (bmi < 30)
    return {
      'category': ObesityCategory.overweight.toString(),
      'color': 'orange'
    };
  return {'category': ObesityCategory.obese.toString(), 'color': 'red'};
}

Map<String, String> categorizeProtein(double proteinPercentage) {
  if (proteinPercentage < 16) {
    return {'category': ProteinCategory.low.toString(), 'color': 'orange'};
  } else if (proteinPercentage <= 20) {
    return {'category': ProteinCategory.healthy.toString(), 'color': 'green'};
  } else {
    return {'category': ProteinCategory.high.toString(), 'color': 'red'};
  }
}

Map<String, String> categorizeVWC(double vwc) {
  if (vwc < 50)
    return {'category': VwcCategory.low.toString(), 'color': 'orange'};
  if (vwc < 70)
    return {'category': VwcCategory.normal.toString(), 'color': 'green'};
  return {'category': VwcCategory.high.toString(), 'color': 'red'};
}

Map<String, String> categorizeBodyAge(int bodyAge, int chronologicalAge) {
  if (bodyAge < chronologicalAge)
    return {'category': BodyAgeCategory.younger.toString(), 'color': 'green'};
  if (bodyAge == chronologicalAge)
    return {'category': BodyAgeCategory.same.toString(), 'color': 'green'};
  return {'category': BodyAgeCategory.older.toString(), 'color': 'orange'};
}


// Note: The categories for Bone Mass and Body Water % are not implemented
// here as their initial implementations were not provided. They can be
// implemented similarly based on the provided thresholds.
