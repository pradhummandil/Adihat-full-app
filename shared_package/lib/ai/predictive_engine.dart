class PredictiveEngine {
  /// Predicts patient medication adherence risk percentage
  static double predictAdherenceRisk(int missedDosesLast14Days) {
    if (missedDosesLast14Days == 0) return 0.05; // Low risk
    if (missedDosesLast14Days <= 2) return 0.25; // Moderate risk
    return 0.68; // High risk of uncontrolled BP
  }

  /// Forecasts hospital emergency inflow
  static int forecastEmergencyInflowToday() {
    return 18; // Expected 18 emergency cases today
  }

  /// Predicts low stock reorder timing for pharmacy
  static int predictStockoutDays(int currentStock, int dailyUsage) {
    if (dailyUsage == 0) return 99;
    return (currentStock / dailyUsage).floor();
  }
}
