class StringCalculator
  def add(string_numbers)
    return 0 if string_numbers.empty?
    if string_numbers.start_with?("//")
      delimiter_line, numbers = string_numbers.split("\n", 2)
      custom_delimiter = delimiter_line[2]
      delimiters = [custom_delimiter, ",", "\n"]
    else
      numbers = string_numbers
      delimiters = [",", "\n"]
    end
    string_numbers.split(Regexp.union(delimiters)).map(&:to_i).sum
  end
end