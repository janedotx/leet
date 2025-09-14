# https://leetcode.com/problems/jump-game-ii/?envType=study-plan-v2&envId=top-interview-150

def jump_backtrack(i, nums, jumps) 
  # puts i
  if (nums[i]) === 0 && i != nums.length - 1
    # this path is a dead end
    return nil
  end
  # puts 'about to return jumps?'
  # we made it
  return jumps if i == nums.length - 1

  # puts 'about to backtrack?'

  results = (1..nums[i]).map do |x|
    res = nil
    if i + x <= nums.length - 1
      res = jump_backtrack(i + x, nums, jumps + 1)
    end
    res
  end
  # print "results: ", results
  # print "min: ", results.compact.min
  return results.compact.min
end

# @param {Integer[]} nums
# @return {Integer}
def jump(nums)
  jump_backtrack(0, nums, 0)
end

#puts jump_backtrack(0, [2,3,1,1,4], 0)
#puts jump_backtrack(0, [2,3,0,4], 0)
puts jump_backtrack(0, [5,3,0,4], 0)