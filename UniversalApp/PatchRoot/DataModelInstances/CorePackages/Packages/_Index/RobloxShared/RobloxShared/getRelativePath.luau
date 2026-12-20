return function(Parent, Parent1)
	local Name = Parent.Name
	local Parent2 = Parent
	while Parent2.Parent and Parent2 ~= Parent1 do
		Parent2 = Parent2.Parent
		Name = Parent2.Name .. "/" .. Name
	end
	return if Parent1 == nil then "/" .. Name else Name
end