local SignalsModule = require(script:FindFirstAncestor("Sessionization").Parent.Signals)

local function isSameNames(p1, List): boolean
	if #p1 ~= #List then
		return false
	end
	for i, value in List do
		if p1[i] ~= value then
			return false
		end
	end
	return true
end

return function(Callback)
	-- upvalues: SignalsModule (copy), isSameNames (copy)
	return SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy)
		local List = {}
		
		for _, value in Callback(p2) do
			table.insert(List, value.identity.name)
		end
		return List
	end, isSameNames)
end