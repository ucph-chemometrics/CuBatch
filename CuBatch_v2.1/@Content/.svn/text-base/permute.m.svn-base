function b = permute(a,c)
if length(c) ~= ndims(a)
   error('length of ORDER is invalid.')
else
   if any(sort(c(:)) ~= [1:ndims(a)]')
      error('ORDER contains an invalid permutation index.')
   else
      a.labels = a.labels(c);
      a.dims   = a.dims(c);
      b        = a;
   end
end