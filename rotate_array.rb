# @param {Integer[]} nums
# @param {Integer} k
# @return {Void} Do not return anything, modify nums in-place instead.
def rotate(nums, k)
  k = k  % nums.length
  nums_l = nums.length - 1
  k_last = nums[(nums_l - k + 1)..nums_l].clone
  nums[0...nums_l - k + 1].each_with_index do |num, i|
    new_index = (i + k)
    nums[new_index] = num
  end
  k_last.each_with_index do |num, i|
    nums[i] = num
  end
end

# [1,2,3,4,5,6,7]
#k = 3, [5,6,7,1,2,3,4]
# 0 + 3. 6 + 3 = 9. 9 % 7 = 2

nums = [1,2,3,4,5,6,7]
rotate(nums, 3)
print nums, "\n"
#puts rotate([1,2,3], 3)

nums2 = [1, 2]
rotate(nums2, 3)
print nums2, "\n"