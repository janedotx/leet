#https://leetcode.com/problems/maximum-depth-of-binary-tree/description/

# Definition for a binary tree node.
class TreeNode
    attr_accessor :val, :left, :right
    def initialize(val = 0, left = nil, right = nil)
        @val = val
        @left = left
        @right = right
    end
end
@param {TreeNode} root
@return {Integer}
def max_depth(root)
  return 0 if !root 
  maxLeft = root.left ? max_depth(root.left) : 0
  maxRight = root.right ? max_depth(root.right) : 0
  1 + [maxLeft, maxRight].max    
end