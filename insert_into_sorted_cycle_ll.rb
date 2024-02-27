# works
class Node
  attr_accessor :val, :child

  def initialize(val, child)
    @val = val
    @child = child
  end
end

n1 = Node.new(0, nil)
n2 = Node.new(1, nil)
n3 = Node.new(2, nil)
n4 = Node.new(3, n1)

n1.child = n2
n2.child = n3
n3.child = n4

# assume uniqueness of values
def insert_into_sorted_cycle(node, val)
  if val < node.val
    prev = node
    cur = node.child
    while (true)
      break if cur.val == node.val
      prev = cur
      cur = cur.child
    end
    prev.child = Node.new(val, node)
    return
  end
  prev = node
  cur = node
  while (true)
    # print "prev.val ", "#{prev.val}"
    # puts
    # print "cur.val ", cur.val
    # puts
    if cur.val < val
      prev = cur
      cur = cur.child
    else
      puts 'else'
      print "cur.val ", cur.val, " prev.val ", prev.val
      puts
      prev.child = Node.new(val, cur)
      prev.child.child = cur
      break
    end
    break if cur.val == node.val
  end
  prev.child = Node.new(val, cur)
end

def print_ll(node)
  cur = node
  while (true)
    puts cur.val
    cur = cur.child
    break if (cur.val == node.val)
  end
end

insert_into_sorted_cycle(n1, -16)
print_ll(n1)