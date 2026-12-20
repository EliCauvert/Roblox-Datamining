return function(Object, Ancestors)
	for ancestor in Ancestors do
		if Object:IsDescendantOf(ancestor) then
			return ancestor
		end
	end
	return nil
end