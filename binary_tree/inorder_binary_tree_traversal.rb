=begin
https://stackoverflow.com/questions/486039/inorder-tree-traversal-which-definition-is-correct

Forget the definitions, it's so much easier to just apply the algorithm:

void inOrderPrint(Node root)
{
  if (root.left != null) inOrderPrint(root.left);
  print(root.name);
  if (root.right != null) inOrderPrint(root.right);
}

=end


def inorder_traversal(root)
  result = []
  dfs(0, root, result)
  result
end

#puts inorder_traversal([1,5,6,3,4,9,8])
#puts inorder_traversal([1,nil,2,3])
# Definition for a binary tree node.
# class TreeNode
#     attr_accessor :val, :left, :right
#     def initialize(val = 0, left = nil, right = nil)
#         @val = val
#         @left = left
#         @right = right
#     end
# end
# @param {TreeNode} root
# @return {Integer[]}
def inorder_traversal(root)
  result = []
  def inorder_traversal_recurse(node, res)
      return unless node
      inorder_traversal_recurse(node.left, res) if node.left
      res.push(node.val) if node.val
      inorder_traversal_recurse(node.right, res) if node.right
  end
  inorder_traversal_recurse(root, result)
  result
end