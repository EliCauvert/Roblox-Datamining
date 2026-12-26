-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RobloxAppHooks = script:FindFirstAncestor("RobloxAppHooks")
local AppSystemInfo = require(RobloxAppHooks.Parent.RoactServiceTags).AppSystemInfo
local UseRoactServiceModule = require(RobloxAppHooks.useRoactService)

return function()
	-- upvalues: UseRoactServiceModule (copy), AppSystemInfo (copy)
	return UseRoactServiceModule(AppSystemInfo)
end