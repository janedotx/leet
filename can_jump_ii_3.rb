# best solution: https://leetcode.com/problems/jump-game-ii/solutions/1193276/ruby-o-n
# best O(n) greedy solution
def jump(nums)
  i = 0
  jumps = 0
  while (true) do
    cur_num = nums[i]
    biggest = nums[i + 1..i +cur_num].map { |j| j + nums[j] }.max
    if biggest >= nums.length - 1
      return jumps + 1
    end
    i = biggest
  end
  return jumps
end

  puts jump([2,3,1,1,4])
   puts jump([2,3,0,4])
    puts jump([5,3,0,4])#
   puts jump([0])
   puts jump([2, 1])