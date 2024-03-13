# @param {Integer[]} nums
# @return {Boolean}
def can_jump(nums)
  return true if nums.length == 0
  return true if nums.length == 1

  zero_indices = []
  nums.each_index do |i|
      zero_indices.push(i) if nums[i] == 0
  end
  return true if zero_indices.length == 0

  zero_indices.each_index do |i|
      local_jumpable = false
      print "i: ", i
      puts
      print "zero indices[i]: ", zero_indices[i]
      puts
      zero_i = zero_indices[i]
        (0...zero_i).each do |x|
          print "nums[x] ", nums[x]
          puts
          print "zero_i - x ", zero_i - x
          puts
          local_jumpable = true if nums[x] > zero_i - x
          local_jumpable = true if nums[x] == zero_i - x && zero_i == nums.length - 1
           break if local_jumpable
        end
        return false if !local_jumpable
  end
  return true

end

# puts can_jump([4, 1, 0, 1])
#puts can_jump([4, 1, 0, 0, 1])
# puts can_jump([2,0,0])
puts can_jump([2,5,0,0])