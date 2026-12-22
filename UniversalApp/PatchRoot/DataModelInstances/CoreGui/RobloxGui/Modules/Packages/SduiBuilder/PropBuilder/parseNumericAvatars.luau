local _ = script:FindFirstAncestor("SduiBuilder").Parent

return function(List)
	if typeof(List) ~= "table" then
		return nil
	end
	local List1 = {}
	
	for _, value in List do
		if typeof(value) == "table" then
			local Number: number? = tonumber(value.userId)
			
			if Number then
				table.insert(List1, { userId = Number, userPresence = value.userPresence })
			end
		else
			local Number1: number? = tonumber(value)
			
			if Number1 then
				table.insert(List1, { userId = Number1 })
			end
		end
	end
	return List1
end