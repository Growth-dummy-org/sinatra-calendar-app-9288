# Auto-generated module 240 for Calendar
class Module240
  TAG = "calendar-240"

  def total(values)
    values.reduce(0) { |s, v| s + v }
  end

  def classify(weight)
    return "empty" if weight == 0
    weight > 100 ? "heavy" : "light"
  end
end
