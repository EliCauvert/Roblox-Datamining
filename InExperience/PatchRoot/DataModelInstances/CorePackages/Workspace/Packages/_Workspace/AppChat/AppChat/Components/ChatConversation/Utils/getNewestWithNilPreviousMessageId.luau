-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GetDeepValueModule = require(script:FindFirstAncestor("AppChat").Utils.getDeepValue)

return function(p1)
	-- upvalues: GetDeepValueModule (copy)
	local Keys = GetDeepValueModule(p1, "keys")
	local Values = GetDeepValueModule(p1, "values")
	local v1 = nil
	
	for _, Key in pairs(Keys) do
		if Values[Key] and Values[Key].previousMessageId == nil then
			v1 = Key
			
			return v1
		end
	end
	return v1
end