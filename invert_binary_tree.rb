# https://leetcode.com/problems/invert-binary-tree/

# Definition for a binary tree node.
 class TreeNode
     attr_accessor :val, :left, :right
     def initialize(val = 0, left = nil, right = nil)
         @val = val
         @left = left
         @right = right
     end
 end
# @param {TreeNode} root
# @return {TreeNode}
def invert_tree(root)
    if (!root.left && !root.right) || !root
      return root
    end
    temp = root.right
    root.right = root.left
    root.left = temp
  invert_tree(root.right)
  invert_tree(root.left)
  return root
end