-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("Foundation").Enums.InputPlatform)
local KeyCodeIconMappingsModule = require(script.Parent.KeyCodeIconMappings)

return function(p1, p2)
	-- upvalues: KeyCodeIconMappingsModule (copy)
	return KeyCodeIconMappingsModule.getIconForKeyName(p1.Name, p2)
end