def getRightChildIndex(index)
  return 2 * index + 1
end

def getLeftChildIndex(index)
  return 2 * index
end

def getParentIndex(index)
  return (index / 2).floor
end

def swap(heap, i, j)
  tmp = heap[i]
  heap[i] = heap[j]
  heap[j] = tmp
end

# given that we're at a specific index, bubble it up
def bubbleUp(heap, i)
  parentIndex = getParentIndex(i)
  parent = heap[parentIndex]
  if (heap[i] < parent)
    swap(heap, i, parentIndex)
    bubbleUp(heap, parentIndex)
  end
end

def insertHeap(heap, item)
  heap.push(item)
  if (heap.size === 1) 
    return heap
  end
  bubbleUp(heap, heap.size - 1)
end

heap = insertHeap([], 10)

puts heap.join(', ')
insertHeap(heap, 20)
insertHeap(heap, 3)
insertHeap(heap, 50)
insertHeap(heap, 2)
insertHeap(heap, 5)
puts heap.join(', ')