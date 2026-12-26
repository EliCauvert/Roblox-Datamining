-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local SuggestedContentRatingCardViewModule = require(script.Parent.SuggestedContentRatingCardView)
local UseSuggestedContentRatingCardViewModelModule = require(script.Parent.useSuggestedContentRatingCardViewModel)

return function(p1)
	-- upvalues: UseSuggestedContentRatingCardViewModelModule (copy), ReactModule (copy), SuggestedContentRatingCardViewModule (copy)
	local UseSuggestedContentRatingCardViewModelModuleResult = UseSuggestedContentRatingCardViewModelModule(p1.universeId)
	
	if UseSuggestedContentRatingCardViewModelModuleResult.displayName == nil then
		return nil
	else
		return ReactModule.createElement(SuggestedContentRatingCardViewModule, {
			displayName = UseSuggestedContentRatingCardViewModelModuleResult.displayName,
			isAccepting = UseSuggestedContentRatingCardViewModelModuleResult.isAccepting,
			onAccept = UseSuggestedContentRatingCardViewModelModuleResult.onAccept,
			layoutOrder = p1.layoutOrder
		})
	end
end