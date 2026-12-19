return function(Ancestor, Ancestor1)
	return Ancestor ~= nil and (Ancestor1 ~= nil and (Ancestor == Ancestor1 or Ancestor:IsDescendantOf(Ancestor1)))
end