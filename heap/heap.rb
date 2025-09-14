require_relative '../helpers'

def getLeftChildIndex(n)
  2 * n + 1
end

def getRightChildIndex(n)
  2 * n + 2
end

def bubbleUp(heap, i)
  parent_i = (i - 1) / 2
  while (i >= 0 && parent_i >= 0 && heap[i] > heap[parent_i])
    swap(heap, i, parent_i)
    i = parent_i
    parent_i = (parent_i - 1) / 2
=begin
    print "i: ", i
    puts
    print "parent_i: ", parent_i
    puts
=end
  end
end

def bubbleDown(heap)
  i = 0
  left_i = getLeftChildIndex(i)
  right_i = getRightChildIndex(i)
  while (i < heap.length && (heap[i] < heap[left_i] && heap[i] < heap[right_i]))
    puts 'i before'
    puts i
    if heap[i] < heap[left_i]
      swap(heap, i, left_i)
      i = left_i
      puts 'i after'
      puts i
      next
    elsif heap[i] < heap[right_i]
      swap(heap, i, right_i)
      i = right_i
    else
      'idk what to do here'
    end
    puts 'i after'
    puts i
  end
end

def removeMax(heap)
  return unless heap.length > 1
  heap[0] = heap[heap.length - 1]

end

def insert(heap, item)
  heap.push(item)
  bubbleUp(heap, heap.length - 1)
end

 heap = [30, 10, 20, 40]
 bubbleUp(heap, 3)
 puts heap

 insert(heap, 100)
 puts heap

 insert(heap, 10)
 puts heap.join(", ")

 heap2 = [10, 30, 50, 20, 10, 40]
 bubbleDown(heap2)
puts heap2.join(', ')