-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CreateSduiFocusActivationStoreModule = require(script:FindFirstAncestor("SduiSharedUtilities").FocusNavigation.createSduiFocusActivationStore)
local v1 = nil

return function()
	-- upvalues: v1 (ref), CreateSduiFocusActivationStoreModule (copy)
	if v1 == nil then
		v1 = CreateSduiFocusActivationStoreModule()
	end
	return v1
end