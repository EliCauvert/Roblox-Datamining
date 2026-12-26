-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local EnumsModule = require(ProfilePlatform.Common.Enums)

return function(): boolean
	-- upvalues: UseProfileWrapperContextModule (copy), EnumsModule (copy)
	return UseProfileWrapperContextModule().headerVariant == EnumsModule.ProfileTabVariants.MeTab
end