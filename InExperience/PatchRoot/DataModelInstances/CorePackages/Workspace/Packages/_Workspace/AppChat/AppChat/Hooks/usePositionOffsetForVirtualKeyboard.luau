-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ChatPlacementContextModule = require(script:FindFirstAncestor("AppChat").Contexts.ChatPlacementContext)
local UseChatPlacementContextFunction = ChatPlacementContextModule.useChatPlacementContext
local IsPlacementInExperienceFunction = ChatPlacementContextModule.isPlacementInExperience

return function(_)
	-- upvalues: UseChatPlacementContextFunction (copy), IsPlacementInExperienceFunction (copy)
	return if not IsPlacementInExperienceFunction(UseChatPlacementContextFunction().chatPlacement) then nil else 0
end