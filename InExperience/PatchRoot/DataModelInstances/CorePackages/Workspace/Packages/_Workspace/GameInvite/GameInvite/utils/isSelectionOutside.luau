return function(Ancestor, Ancestor1): boolean
	return Ancestor ~= nil and (Ancestor1 ~= nil and (Ancestor1 ~= Ancestor and not Ancestor1:IsDescendantOf(Ancestor)))
end