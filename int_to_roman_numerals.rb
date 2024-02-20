# https://leetcode.com/problems/integer-to-roman/

# @param {Integer} num
# @return {String}

def process_thousands_group(num)
  str = ''
  if num >= 1000
    numMs = (num / 1000).floor
    numMs.times { |x| str += 'M' }
  end
  return str
end

def process_hundreds_group(num)
  hundreds = num - (1000 * (num / 1000))

  str = ''
  if hundreds >= 900
    str += 'CM'
  elsif hundreds >= 500
    str += 'D'
    numMs = ((hundreds - 500)/100).floor
    numMs.times { |x| str += 'C' }
  elsif hundreds >= 400
    str += 'CD'
  else
    numMs = ((hundreds)/100).floor
    numMs.times { |x| str += 'C' }
  end
  return str
end

def process_tens_group(num)
  str = ''
  tens = num - (100 * (num/ 100))
  if tens >= 90
    str += 'XC'
  elsif tens >= 50
    str += 'L'
    numMs = ((tens - 50)/10)
    numMs.times { |x| str += 'X' }
  elsif tens >= 40
    str += 'XL'
  else
    numMs = ((tens)/10).floor
    numMs.times { |x| str += 'X' }
  end
  return str
end

def process_ones_group(num)
  str = ''
  ones = num % 10
  if ones == 9
    str += 'IX'
  elsif ones >= 5
    str += 'V'
    numMs = ones - 5
    numMs.times { |x| str += 'I' }
  elsif ones === 4
    str += 'IV'
  else
    ones.times { |x| str += 'I' }
  end
  return str
end

def int_to_roman(num)
  "#{process_thousands_group(num)}#{process_hundreds_group(num)}#{process_tens_group(num)}#{process_ones_group(num)}"
end

# puts process_hundreds_group(1600)
# puts process_hundreds_group(1300)
# puts process_tens_group(1390)
# puts process_tens_group(1360) # LX
# puts process_tens_group(1350) # L
# puts process_tens_group(1340) # XL
# puts process_tens_group(1330)
# puts process_ones_group(1335)
# puts process_ones_group(1339)
# puts process_ones_group(1332)
# puts process_ones_group(1334)
# puts int_to_roman(1652)
# puts int_to_roman(1)
# puts int_to_roman(3999)
puts int_to_roman(58)