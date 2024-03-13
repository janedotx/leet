# @param {Integer[]} nums
# @return {Boolean}
def can_jump(nums)
  return true if nums.length == 1
  maxes = []
  nums_length = nums.length - 1
  nums.each_index do |i|
    cur = nums[i]
    if maxes.length === 0
      maxes.push(cur)
      next
    end 

    curJumpable = nil
    if cur > 0
      curJumpable = i + cur
    else 
      curJumpable = 0
    end
    # print 'curJumpable: ', curJumpable
    # puts

    prevMax = maxes[i - 1]

    if i < prevMax
      if curJumpable > maxes[i-1]
        maxes[i] = curJumpable
      else
        maxes[i] = prevMax
      end
    else
      maxes[i] = curJumpable
    end

    if maxes[i] === 0 && i < nums_length
      return false
    end
  end
  # zero_index = maxes.find_index(0)
  # if zero_index && zero_index < nums_length
  #   return false
  # end
       print maxes 
       puts
  return false if maxes[0] == 0
  return true
end

#   puts can_jump([4, 1, 0, 1]) == true
#  puts can_jump([4, 1, 0, 0, 1]) == true
#   puts can_jump([2,0,0]) == true
#   puts can_jump([2,5,0,0]) == true
#  puts can_jump([1, 3, 0, 0, 0, 0,0 ]) == false
#  puts can_jump([1, 3, 0, 0, 0, 1,1 ]) == false
#  puts can_jump([1, 3, 0, 0, 1, 1,1 ]) == true
#  puts can_jump([1, 3, 0, 0 ]) == true
#  puts can_jump([1, 3, 0, 0, 0 ]) == true
 puts can_jump([0, 1]) == false
 puts can_jump([0]) == false