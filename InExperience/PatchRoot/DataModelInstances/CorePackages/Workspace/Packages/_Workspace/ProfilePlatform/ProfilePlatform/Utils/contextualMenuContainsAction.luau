-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local _ = require(ProfilePlatform.Components.CTARow.Types)
local _ = require(ProfilePlatform.Common.Enums)

return function(List, Id): boolean
	if not List then
		return false
	end
	for _, Value in List do
		for _, Item in Value.items do
			if Item.id == Id then
				return true
			end
		end
	end
	return false
end