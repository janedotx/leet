def str_str(haystack, needle)
  for h in 0...haystack.length

      if haystack[h...needle.length + h] == needle
          return h
      end
  end
  -1
end

str_str('hello', 'll')