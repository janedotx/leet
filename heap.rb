require_relative './helpers'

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
    print "i: ", i
    puts
    print "parent_i: ", parent_i
    puts
  end
end

def removeMax(heap)
  
end

# heap = [30, 10, 20, 40]
# bubbleUp(heap, 3)
# puts heap