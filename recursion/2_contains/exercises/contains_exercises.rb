def contains?(hash, search_value)
  # Write a method that recursively searches for a value in a nested hash.
  # It should return `true` if the object contains that value.
  #
  # Examples:
  # contains?({ foo: { bar: "baz" } }, "baz") # true
  # contains?({ foo: { bar: "baz" } }, "egg") # false
  unless hash.is_a?(Hash)
    if hash == search_value 
      return true
    else 
      return false
    end
    return
  end 
  hash.each_value.any? { |hash| contains?(hash, search_value) }
end
