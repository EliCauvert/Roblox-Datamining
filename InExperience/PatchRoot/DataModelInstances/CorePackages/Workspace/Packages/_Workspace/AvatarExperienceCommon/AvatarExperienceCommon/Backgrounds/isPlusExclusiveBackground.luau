-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetTemporaryPlusBackgroundIdsModule = require(script.Parent.getTemporaryPlusBackgroundIds)

return function(p1, p2)
	-- upvalues: GetTemporaryPlusBackgroundIdsModule (copy)
	if p2 == nil then
		local TemporaryPlusBackgroundIdsModule, TemporaryPlusBackgroundIdsModule2 = GetTemporaryPlusBackgroundIdsModule()
		
		return if TemporaryPlusBackgroundIdsModule2 then p1 ~= nil else p1 ~= nil and TemporaryPlusBackgroundIdsModule[tostring(p1)] == true
	else
		return p2
	end
end