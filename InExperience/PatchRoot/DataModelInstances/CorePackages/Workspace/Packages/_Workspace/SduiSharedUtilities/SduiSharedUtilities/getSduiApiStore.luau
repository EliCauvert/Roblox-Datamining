-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CreateSduiApiStoreModule = require(script:FindFirstAncestor("SduiSharedUtilities").createSduiApiStore)
local v1 = nil

return function()
	-- upvalues: v1 (ref), CreateSduiApiStoreModule (copy)
	if v1 == nil then
		v1 = CreateSduiApiStoreModule()
	end
	return v1
end