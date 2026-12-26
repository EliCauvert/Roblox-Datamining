-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local EnumsModule = require(ProfilePlatform.Common.Enums)

return function(Community)
	-- upvalues: EnumsModule (copy), ConstantsModule (copy)
	return if Community == EnumsModule.ProfileTypes.Community then ConstantsModule.COMMUNITY_PEEK_VIEW_OPEN_HEIGHT else ConstantsModule.USER_PEEK_VIEW_OPEN_HEIGHT
end