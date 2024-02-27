def swap(arr, i, j)
  temp = arr[i]
  arr[i] = arr[j]
  arr[j] = temp
end

def quicksort_wrapper(arr)
  in_place_quicksort(arr, 0, arr.length() - 1, 0)
end

def in_place_quicksort(arr, i, pivot_pos)
  # print "new run: "
  # print " i: ", i, " pivot_pos: ", pivot_pos
  # puts
  return arr if (i >= pivot_pos) 

  pivot = arr[pivot_pos]
  original_i = i
  while (true)
    cur = arr[i]
    # print "i: ", i
    # puts
    # print "pivot_pos: ", pivot_pos
    # puts
    # print "arr: ", arr.join(', ')
    
    # puts
    
    if pivot_pos - i == 1
      if arr[i] > arr[pivot_pos]
        swap(arr, i, pivot_pos)
        pivot_pos -= 1
      end
      break
    end
    if (cur <= pivot)
      i += 1
      next
    end

    swap(arr, pivot_pos - 1, pivot_pos)
    swap(arr, i, pivot_pos)
    pivot_pos = pivot_pos - 1
    # print "new pivot pos: ", pivot_pos
    # puts
    # print "i: ", i
    # puts

  end
  # print "before left and right ", arr.join(", ")
  # puts
  in_place_quicksort(arr, original_i, pivot_pos - 1)
  in_place_quicksort(arr, pivot_pos + 1, arr.length - 1)

  arr
end

puts in_place_quicksort([1, 5, 2, 4, 6, 3], 0, 5 ).join(', ')
#puts res2.join(', ')

puts in_place_quicksort([1,2,0], 0, 2).join(', ')
puts in_place_quicksort([4, 1, 5, 2, 3], 0, 4).join(', ')
#puts in_place_quicksort([2,2,1,2,1,1,1,0,0,2,1,0,2,1,2,2,1,1,1,1,1,0,2,0,2,0,2,2,1,0,2,1,0,2,1,2,0,0,0,0,2,1,1,2,0,1,2,2,0,0,2,2,0,1,0,1,0,0,1,1,1,0,0,2,2,2,1,0,0,2,1,0,1,0,2,2,1,2,1,1,2,1,1,0,0,2,1,0,0], 0, 88)
puts in_place_quicksort([2,2,1,2,1,1,1,0,0,2,1,0,2,1,2,2,1,1,1,1,1,0,2,0,2,0,2,2,1,0,2,1,0,2,1,2,0,0,0,0,2], 0, 40)
# puts res.join(', ')

#res = in_place_quicksort([1, 2, 3, 4, 6, 5], 4,5)
# puts res.join(', ')
#puts in_place_quicksort([1, 2, 3, 4, 6, 5], 3, 5)
#puts in_place_quicksort([1, 2, 3, 4, 6, 5], 3, 5)
