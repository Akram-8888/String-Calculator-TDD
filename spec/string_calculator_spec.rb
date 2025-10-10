require_relative '../lib/string_calculator'
RSpec.describe StringCalculator do
  describe "#add" do
    it "returns 0 for an empty string" do
      calc = StringCalculator.new
      expect(calc.add("")).to eq(0)
    end

    it "returns the number itself for a single number input" do
      calc = StringCalculator.new
      expect(calc.add("1")).to eq(1)
    end

    it "returns the sum of two comma-separated numbers" do
      calc = StringCalculator.new
      expect(calc.add("1,2")).to eq(3)
    end

    it "returns the sum when numbers are separated by newlines as well as commas" do
      calc = StringCalculator.new
      expect(calc.add("1\n2,3")).to eq(6)
    end

    it "supports custom delimiters defined at the beginning of the string" do
      calc = StringCalculator.new
      expect(calc.add("//;\n1;2")).to eq(3)
    end

    it "raises an exception for negative numbers with the message listing all negatives" do
      calc = StringCalculator.new
      expect {
        calc.add("1,-2,3,-4")
      }.to raise_error("negative numbers not allowed: -2,-4")
    end

    it "supports multi-character custom delimiters like [***]" do
      calc = StringCalculator.new
      expect(calc.add("//[***]\n1***2***3")).to eq(6)
    end
  end
end
