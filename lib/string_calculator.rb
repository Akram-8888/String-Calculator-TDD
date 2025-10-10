class StringCalculator
  def add(string_numbers)
    return 0 if string_numbers.empty?

    if string_numbers.start_with?("//")
      delimiter_line, numbers = string_numbers.split("\n", 2)
      if delimiter_line.match?(/\[.*\]/)
        delimiters = delimiter_line.scan(/\[(.*?)\]/).flatten
      else
        custom_delimiter = delimiter_line[2]
        delimiters = [ custom_delimiter ]
      end
    else
      numbers = string_numbers
      delimiters = []
    end

    delimiters += [ ",", "\n" ]

    values = numbers.split(Regexp.union(delimiters)).map(&:to_i)
    negatives = values.select { |n| n < 0 }

    raise "negative numbers not allowed: #{negatives.join(',')}" if negatives.any?

    values.sum
  end
end
