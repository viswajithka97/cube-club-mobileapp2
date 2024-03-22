enum BmiCategory { underweight, normal, overweight, obese }

enum FatCategory { low, normal, high }

enum VwcCategory { low, normal, high }

enum BodyAgeCategory { younger, same, older }

enum MuscleMassCategory { low, normal, high }

enum ObesityCategory { normal, overweight, obese }

enum VisceralFatCategory { healthy, elevated }

enum ProteinCategory { low, normal, high }

enum BmrCategory { low, normal, high }

Map<String, String> categorizeBMI(double bmi) {
  if (bmi < 18.5)
    return {'category': BmiCategory.underweight.toString(), 'color': 'orange'};
  if (bmi < 25)
    return {'category': BmiCategory.normal.toString(), 'color': 'green'};
  if (bmi < 30)
    return {'category': BmiCategory.overweight.toString(), 'color': 'orange'};
  return {'category': BmiCategory.obese.toString(), 'color': 'red'};
}

Map<String, String> categorizeFat(double fatPercentage, int gender) {
  if (gender == 0) {
    // Female
    if (fatPercentage < 20)
      return {'category': FatCategory.low.toString(), 'color': 'orange'};
    if (fatPercentage <= 30)
      return {'category': FatCategory.normal.toString(), 'color': 'green'};
    return {'category': FatCategory.high.toString(), 'color': 'red'};
  } else {
    // Male
    if (fatPercentage < 13)
      return {'category': FatCategory.low.toString(), 'color': 'orange'};
    if (fatPercentage <= 20)
      return {'category': FatCategory.normal.toString(), 'color': 'green'};
    return {'category': FatCategory.high.toString(), 'color': 'red'};
  }
}

Map<String, String> categorizeBMR(double bmr) {
  if (bmr < 1200) {
    // Assuming 1200 as a low threshold for BMR, typically for women.
    return {'category': BmrCategory.low.toString(), 'color': 'orange'};
  } else if (bmr <= 1800) {
    // Assuming 1800 as a high threshold for BMR, typically for women, and a normal threshold for men.
    return {'category': BmrCategory.normal.toString(), 'color': 'green'};
  } else {
    // Above 1800 considered high, typically for men or highly active individuals.
    return {'category': BmrCategory.high.toString(), 'color': 'red'};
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

Map<String, String> categorizeMuscleMass(double muscleMass) {
  if (muscleMass < 75)
    return {'category': MuscleMassCategory.low.toString(), 'color': 'orange'};
  if (muscleMass <= 90)
    return {'category': MuscleMassCategory.normal.toString(), 'color': 'green'};
  return {'category': MuscleMassCategory.high.toString(), 'color': 'red'};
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

Map<String, String> categorizeVisceralFat(int visceralFat) {
  if (visceralFat <= 12)
    return {
      'category': VisceralFatCategory.healthy.toString(),
      'color': 'green'
    };
  return {
    'category': VisceralFatCategory.elevated.toString(),
    'color': 'orange'
  };
}

Map<String, String> categorizeProtein(double proteinPercentage) {
  if (proteinPercentage < 12)
    return {'category': ProteinCategory.low.toString(), 'color': 'orange'};
  if (proteinPercentage <= 20)
    return {'category': ProteinCategory.normal.toString(), 'color': 'green'};
  return {'category': ProteinCategory.high.toString(), 'color': 'red'};
}
