# BFS
def jump(nums)
  return 1 if nums.length <= 1

  to_search = [0]
  paths = [[0]]
  while (true) do
    i = to_search.shift()
    # print "i: ", i
    # puts

     if i == nums.length - 1 || i == nil
      break
     end
    to_update = paths.find_index { |x| x[x.length - 1] == i }
    next if !to_update
    path_to_update = paths[to_update]
    paths.delete_at(to_update)
    # puts 'path to update'
    # print path_to_update
    # puts

    # get next nodes
    k = i + nums[i] > nums.length - 1 ? nums.length - 1 : i + nums[i]
    (i + 1..k).each do |j|
      # print 'j: ', j
      # puts
      to_search.push(j)
      new_path = path_to_update.clone
      new_path.push(j)
      # print "new_path: ", new_path
      # puts
      paths.push(new_path)
    end
    prev = i

  end
  minSeen = nil
     print "paths after loop: ", paths
     puts
  paths.each do |p|
    minSeen = p.length if !minSeen && p[p.length - 1] ==  nums.length - 1
    if p.length < minSeen && p[p.length - 1] ==  nums.length - 1
      minSeen = p.length
    end
  end
  return minSeen - 1
end

 puts jump([2,3,1,1,4])
 puts jump([2,3,0,4])
 puts jump([5,3,0,4])#
 puts jump([0])
puts jump([2, 1])


# this bfs times out
# best solution i've seen: https://leetcode.com/problems/jump-game-ii/solutions/2208416/python-intuitive-bfs-solution-with-a-deque-explained