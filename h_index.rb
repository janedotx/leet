# https://leetcode.com/problems/h-index/description/?envType=study-plan-v2&envId=top-interview-150
# def is_h_index(citations, i)
#   return citations.length >= citations[i]
# end

# def binary_search_h_index(nums, start_i, end_i)
#   length = end_i - start_i + 1
#   if (length == 1)
#     return false if nums[start_i] != item
#   end
  
#   if length < 0
#     return false
#   end

#   middle = (length / 2).floor + start_i
#   return true if item == nums[middle]
#   if item < nums[middle]
#     return binary_search(nums, 0, middle - 1, item)
#   else
#     return binary_search(nums, middle + 1, nums.length - 1, item)
#   end
# end

def h_index(citations)
 # puts 'h indexing'
  citations.sort! 
  citations.length.times do |l|
    i = citations.length - l
    # puts "i: #{i}"
    # puts "count: #{citations.count { |x|  x >= i }}"
    return i if citations.count { |x|  x >= i }  >= i
  end

  return 0
end

 puts h_index([3, 0, 6, 1, 5])
  puts h_index([1, 3, 1])
  puts h_index([2, 0, 2, 0])
 puts h_index([100])
 puts h_index([11, 15])