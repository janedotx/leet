require_relative './heap'

def find_kth_largest(nums, k)
  heap = []

  nums.each do |num|
    # if (heap.length < k)
    #   heap.push(num)
    #   bubbleUp(heap, heap.length - 1)
    # else
    #   if (num > heap[k - 1] )
    #     heap[k - 1] = num
    #     bubbleUp(heap, k - 1)
    #   end
    # end
    heap.push(num)
    bubbleUp(heap, heap.length - 1)
  end
  print "heap: ", heap.join(', ')
  puts
  return heap[k - 1]
end

# heap215 = [4, 6, 1, 5, 2, 3]
# heapRes = find_kth_largest(heap215, 2)
# puts heapRes

#find_kth_largest([3,2,3,1,2,4,5,5,6], 4)

find_kth_largest([0, 1, 6], 3)