# @param {String[]} strs
# @return {String}
def longest_common_prefix(strs)
  cur = ''
  i = 0
  while (true) 
    curLetter = strs[0][i]
    strs.each do |str|
      if str[i] != curLetter
        return cur
      end
      if !str[i]
        return cur
      end
    end

    cur += curLetter
    i += 1
  end
end

puts longest_common_prefix(['flow', 'flight', 'flame', 'flounder'])
puts longest_common_prefix(['abraca', 'ab', 'absol'])
puts longest_common_prefix(['abraca', 'zb', 'wbsol'])