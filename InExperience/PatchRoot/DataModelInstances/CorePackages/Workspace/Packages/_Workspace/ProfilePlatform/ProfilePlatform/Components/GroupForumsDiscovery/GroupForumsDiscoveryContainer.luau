-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ReactModule = require(ProfilePlatform.Parent.React)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local GroupPeekSduiSectionModule = require(ProfilePlatform.Components.GroupPeekSduiSection)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), GroupPeekSduiSectionModule (copy), EnumsModule (copy)
	return ReactModule.createElement(GroupPeekSduiSectionModule, {
		layoutOrder = p1.layoutOrder,
		section = EnumsModule.Components.GroupForumsDiscovery
	})
end)