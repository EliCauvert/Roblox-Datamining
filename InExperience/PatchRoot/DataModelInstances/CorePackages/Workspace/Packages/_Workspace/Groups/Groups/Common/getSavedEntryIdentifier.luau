-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local _ = require(Parent.Signals)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)

return function(p1, p2, p3)
	-- upvalues: SduiSharedUtilitiesModule (copy)
	local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
	
	return if SduiApiStore.getRootConfig(p1, p3, `{p1}_{p2}`) == nil and SduiApiStore.getRootConfig(p1, p3, p1) ~= nil then nil else p2
end