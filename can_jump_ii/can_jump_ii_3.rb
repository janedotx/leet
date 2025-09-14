# best O(n) greedy solution
# https://leetcode.com/problems/jump-game-ii/solutions/1098179/fully-commented-and-explained-greedy-approach-in-6-liner-code/

# https://leetcode.com/problems/jump-game-ii/solutions/1522839/o-n-single-pass-well-explained-ladder-steps-technique/

# what the fuck
# https://leetcode.com/problems/jump-game-ii/solutions/1899951/ruby-o-n-time-and-o-1-space/
def jump(nums)
  return 0 if nums.length === 0
  return 0 if nums.length === 1
  jumps = 1
  nums_sums = nums.map.with_index { |n, i| i + n }
  ladderEnd = nums_sums[0]
  curMax = ladderEnd
  nums_sums[0...((nums_sums.length) - 1)].each_with_index do |sum, i|
    if ladderEnd >= nums.length - 1
      return jumps
    end
    if sum > curMax && i <= ladderEnd
      puts 'bigger check passed'
      curMax = sum
    end
    if i === ladderEnd
      ladderEnd = curMax
      jumps += 1
    end
  end
  jumps
end

#  puts jump([2,3,1,1,4])
#    puts jump([2,3,0,4])
#    puts jump([5,3,0,4])#
#    puts jump([0])
#    puts jump([2, 1])
#    puts "jumped: " + jump([3, 2, 1]).to_s

# puts jump([1,2,3])
# puts jump([2,3, 1])
puts jump([7,0,9,6,9,6,1,7,9,0,1,2,9,0,3]) #2