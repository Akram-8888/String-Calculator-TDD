class StringCalculator
  def add(string_numbers)
    return 0 if string_numbers.empty?
    delimiters = [",", "\n"]
    string_numbers.split(Regexp.union(delimiters)).map(&:to_i).sum
  end
end