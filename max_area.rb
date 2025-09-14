#https://leetcode.com/problems/container-with-most-water/?envType=study-plan-v2&envId=leetcode-75

def max_area(heights)
  left = 0
  right = heights.length - 1

  max = [heights[left], heights[right]].min * (right - left)

  while (left != right) do
    if (heights[right] < heights[left])
      right -= 1
    else
      left += 1
    end
    curMax =[heights[right], heights[left]].min * (right - left) 
    if  curMax > max
      max = curMax
    end
  end

  max
end