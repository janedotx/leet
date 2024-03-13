# runs out of time...i'm sure it would work if i had a deque

class Deque
  def new(val, nextDeque)
    @val = val
    @nextDeque = nextDeque
  end
end

def jump(nums)
  return 0 if nums.length === 0
  return 0 if nums.length === 1
  visited = Set.new
  queue = [[0, 0]]
  while (queue.length > 0) do
    cur, jumps = queue.shift
    if cur === nums.length - 1
      return jumps
    end

    visited.add(cur)

    # get children
    cur_jumps = cur + 1 + nums[cur]
      # print "cur_jumps: ", cur_jumps
      # puts
      # puts "jumps: #{jumps}"
      (cur + 1...cur_jumps).each do |i|
      #puts "i: #{i}"
      if !visited.member?(i) 
        queue.push([i, jumps + 1])
      end
    end
    
  end

#  puts 'returning from end'
  return 0
end

puts jump([5,3,0,4]) #1
puts jump([2,3,1,1,4]) # 2
puts jump([2,3,0,4]) # 2
puts jump([1,2,1,1,1]) # 3