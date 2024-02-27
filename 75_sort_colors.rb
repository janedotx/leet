# https://leetcode.com/problems/sort-colors/description/
require_relative 'helpers'

def sort_colors(arr)
  i = 0
  l = 0
  r = arr.length - 1
  # puts 'r: '
  # puts arr[r]
  while (true)
    break if i > r
    # puts "i: #{i}"
    # puts "r: #{r}"
    # puts "l: #{l}"
    # print "arr: ", arr
    # puts
    break if arr.find_index(nil)

    cur = arr[i]
    if (cur == 0)
      swap(arr, l, i)
      l += 1
      i += 1
      next
    end

    if (cur == 1)
      i += 1
      next
    end

    if (cur == 2)
      swap(arr, r, i)
      r -= 1
    end
  end
  arr
end

print sort_colors([1,0,2])
puts
 print sort_colors([0, 0, 2, 1,0,2, 1, 1, 0])
 print sort_colors([0, 0, 2, 1])