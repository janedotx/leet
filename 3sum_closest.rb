# https://leetcode.com/problems/3sum-closest/
# beats 100% of users with ruby sometimes in memory
def three_sum_closest(nums, target)
  soFar = 100000000
  nums.sort!
  length = (nums.length) - 1

  nums.each_with_index do |num, i|
    cur = nums[i]
    left_i = i + 1
    right_i = length
    
    while (true)
      left = nums[left_i]
      right = nums[right_i]
      break if !left
      break if (right_i <= left_i) 
      curSum = cur + left + right
      if ((curSum - target).abs <= soFar.abs)
        soFar = curSum - target
        if soFar == 0
          return target
        end
      end
      if (curSum <= target)
        left_i += 1
      else 
        right_i -= 1
      end
    end
  end
  
  return soFar + target
end

#  puts three_sum_closest([-1,2,1,-4], 1)
#  puts three_sum_closest([0, 0, 0], 1)
#  puts three_sum_closest([-1, -2, -3], 0)
#  puts three_sum_closest([-1, -2, -3, -4], 0)

#puts three_sum_closest([4,0,5,-5,3,3,0,-4,-5], -2)
# puts three_sum_closest([4,0,5,3,3,0,-4,-5], -2)
#puts three_sum_closest([-1000, -1000, -1000], 10000)