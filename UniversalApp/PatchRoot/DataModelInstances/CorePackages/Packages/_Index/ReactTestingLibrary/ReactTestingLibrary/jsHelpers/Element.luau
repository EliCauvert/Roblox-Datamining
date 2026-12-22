local function _getElementByName(Object, p1, p2)
	-- upvalues: _getElementByName (copy)
	local Children = Object:GetChildren()
	
	if #Children == 0 then
		return nil
	end
	local ElementByName = nil
	for i = 1, #Children do
		if p2 and Object.Name then
			return Object
		end
		ElementByName = _getElementByName(Children[i], p1, true)
		
		if ElementByName then
			return ElementByName
		end
	end
	return nil
end

return {
	getElementByName = function(Object, p3, _)
		-- upvalues: _getElementByName (copy)
		local Children = Object:GetChildren()
		
		if #Children == 0 then
			return nil
		end
		local ElementByName = nil
		for i = 1, #Children do
			ElementByName = _getElementByName(Children[i], p3, true)
			
			if ElementByName then
				return ElementByName
			end
		end
		return nil
	end
}