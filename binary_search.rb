def binary_search(nums, start_i, end_i, item)
  length = end_i - start_i + 1
  if (length == 1)
    puts 'length is 1'
    return false if nums[start_i] != item
  end
  
  if length < 0
    puts 'length < 0'
    return false
  end

  middle = (length / 2).floor + start_i
  return true if item == nums[middle]
  if item < nums[middle]
    return binary_search(nums, 0, middle - 1, item)
  else
    return binary_search(nums, middle + 1, nums.length - 1, item)
  end

end

puts binary_search([1,2,3], 0, 2, 2)
puts binary_search([1,2,3], 0, 2, 3)
puts binary_search([1,2,3, 4], 0, 3, 3)
puts binary_search([1,2,3, 4], 0, 3, 7)
puts binary_search([1,2,3, 4], 0, 3, -7)