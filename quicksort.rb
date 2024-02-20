def quicksort(arr)
  if arr.length <= 1
    return arr
  end

  pivot = arr.delete_at(rand(arr.length - 1))
  puts "pivot: #{pivot}"
  left = []
  right = []
  arr.each do |num|
    if num <= pivot
      left.push(num)
    else
      right.push(num)
    end
  end

  return quicksort(left).concat([pivot]).concat(right)
end

puts quicksort([1,3,2,5,4])