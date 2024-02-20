# Definition for singly-linked list.
class ListNode
    attr_accessor :val, :next
    def initialize(val = 0, _next = nil)
        @val = val
        @next = _next
    end
end
# @param {ListNode} head
# @param {Integer} n
# @return {ListNode}
## OMG beats 99.35% of users in runtime and 98.7% in memory!!
def remove_nth_from_end(head, n)
  if n == 0
    return head
  end
   window = [] 
   cur = head
   while (true)
    if (window.length < n + 1)
      window.push(cur)
    else
      window.shift()
      window.push(cur)
    end
    cur = cur.next
    if !cur
      break
    end
   end
   puts "window: #{window.map { |w| w.val } }"
   # normal path
  if window.length === n + 1
    if window.length >= 3
      window[0].next = window[2]
    elsif window.length == 2
      window[0].next = nil
    end
    return head
  else
    return head.next
  end
end

one = ListNode.new(1, nil)
two = ListNode.new(2, nil)
three = ListNode.new(3, nil)
four = ListNode.new(4, nil)
five = ListNode.new(5, nil)

one.next = two
two.next = three
three.next = four
four.next = five

remove_nth_from_end(one, 3)
cur = one
while (true)
  puts cur.val
  cur = cur.next
  break if !cur
end
one.next = nil
puts remove_nth_from_end(one, 1) == nil

one.next = two
two.next = nil
puts remove_nth_from_end(one, 1).val
