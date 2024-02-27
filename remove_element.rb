def remove_element(nums, val)
  return if nums.length == 0
  i = 0
  end_i = nums.length - 1
  count = 0
  while(i < end_i) do
      if nums[i] == val
          nums[i] = nums[end_i]
          nums[end_i] = nil
          end_i -= 1
      else
        count += 1
          i += 1
      end
  end
  if nums[end_i] == val
    nums[end_i] = nil
  else
    count += 1
  end
  return count
end

# nums = [3, 2, 2, 3]
# remove_element(nums, 3)
# print nums 
# puts

nums2 = [1, 2, 2, 3]
puts remove_element(nums2, 3)

# nums3 = [0,1,2,2,3,0,4,2]
# puts remove_element(nums3, 2)

nums4 = [3,3]
puts remove_element(nums4, 3)
print nums4