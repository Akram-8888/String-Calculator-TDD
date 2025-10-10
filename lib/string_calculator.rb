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
    values = numbers.split(Regexp.union(delimiters)).map(&:to_i)
    negatives = values.select { |n| n < 0 }

    if negatives.any?
      raise "negative numbers not allowed: #{negatives.join(',')}"
    end

    values.sum
  end
end