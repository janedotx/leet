def swap(arr, i, j)
  temp = arr[i]
  arr[i] = arr[j]
  arr[j] = temp
end

def quicksort_wrapper(arr)
  in_place_quicksort(arr, 0, arr.length() - 1)
end

def in_place_quicksort(arr, i, pivot_pos, indent)
  indent_str =''
  indent.times { |i| indent_str += ' '}
  return arr if (i >= pivot_pos) 

  pivot = arr[pivot_pos]
  original_i = i
  while (true)
    cur = arr[i]
    
    if pivot_pos - i == 1
      if arr[i] > arr[pivot_pos]
        swap(arr, i, pivot_pos)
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
  end
  in_place_quicksort(arr, original_i, pivot_pos - 1, indent + 1)
  in_place_quicksort(arr, pivot_pos + 1, arr.length - 1, indent + 1)

  arr
end

res2 = in_place_quicksort([1, 5, 2, 4, 6, 3], 0, 5, 0)
puts res2.join(', ')
# res = in_place_quicksort([4, 1, 5, 2, 3], 0, 4, 0)
# puts res.join(', ')

#res = in_place_quicksort([1, 2, 3, 4, 6, 5], 4,5)
# puts res.join(', ')
#puts in_place_quicksort([1, 2, 3, 4, 6, 5], 3, 5)
#puts in_place_quicksort([1, 2, 3, 4, 6, 5], 3, 5)
