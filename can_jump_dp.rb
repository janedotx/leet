# @param {Integer[]} nums
# @return {Boolean}
def can_jump(nums)
  nums_end_i = nums.length - 1
  can_reach = [true]
  
  (1..nums_end_i).each do |i|
    cur_i = nums_end_i  - i
    # puts cur_i
    cur_n = nums[cur_i]
    if cur_n >= 1
      # jury's still out
      can_reach_end_i = can_reach.length - 1
      if cur_n + cur_i >= nums_end_i
        can_reach.push(true)
      else

        # print "can_reach: ", can_reach
        # puts
        # print "cur_i: ", cur_i
        # puts
        # print "cur_n: ", cur_n
        # puts
        true_i = can_reach[can_reach_end_i - cur_n + 1..can_reach_end_i].find_index(true)
        if true_i
          can_reach.push(true)
        else
          can_reach.push(false)
        end
      end
    else
      can_reach.push(false)
    end
  end
  # print can_reach
  # puts
  can_reach[can_reach.length - 1]
end

  # puts can_jump([4, 1, 0, 1]) == true
  # puts can_jump([4, 1, 0, 0, 1]) == true
  # puts can_jump([2,0,0]) == true
  # puts can_jump([1, 3, 0, 0, 0, 0,0 ]) == false
  puts can_jump([1, 3, 0, 0, 0, 1,1 ]) == false
   puts can_jump([1, 3, 0, 0, 1, 1,1 ]) == true
   puts can_jump([1, 3, 0, 0 ]) == true
   puts can_jump([1, 3, 0, 0, 0 ]) == true
  puts can_jump([2,5,0,0]) == true
  puts can_jump([1,3,0,2,0,0]) == true
 
  puts can_jump([0, 1]) == false
  puts can_jump([0]) == true