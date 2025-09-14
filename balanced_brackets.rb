def isValid(brackets)
  stack = []
  dict = { :'(' =>  ')', :'{' => '}', :'[' => ']'}
  (0..brackets.length).each do |i|
    bracket = brackets[i]
    if ['(', '{', '['].include? bracket
      stack.push(dict[bracket.to_sym])
    else
      if stack[stack.length - 1] === bracket
        stack.pop() 
      else
        return false
      end
    end
  end
  return true
end

puts isValid('()')
puts isValid('(())')
puts isValid('([))')
puts isValid('([()()]()[])')
puts isValid('([()()]()[])}')
puts isValid('([()()]()[])}{}')