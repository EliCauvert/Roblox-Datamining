-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

return {
	hasPlatformFields = function(List): boolean
		return table.find(List, "names.platformName") ~= nil or table.find(List, "platformProfileId") ~= nil
	end,
	normalizeProfiles = function(List1, List)
		local HasFoundIndex = table.find(List, "names.platformName") ~= nil
		local HasFoundIndex1 = table.find(List, "platformProfileId") ~= nil
		
		if not HasFoundIndex and not HasFoundIndex1 then
			return List1
		end
		local List2 = {}
		
		for _, Value in List1 do
			local Copy = table.clone(Value)
			
			if HasFoundIndex then
				local Copy1 = if type(Value.names) == "table" then table.clone(Value.names) else {}
				
				if type(Copy1.platformName) ~= "string" then
					Copy1.platformName = ""
				end
				Copy.names = Copy1
			end
			if HasFoundIndex1 and type(Copy.platformProfileId) ~= "string" then
				Copy.platformProfileId = ""
			end
			table.insert(List2, Copy)
		end
		return List2
	end
}