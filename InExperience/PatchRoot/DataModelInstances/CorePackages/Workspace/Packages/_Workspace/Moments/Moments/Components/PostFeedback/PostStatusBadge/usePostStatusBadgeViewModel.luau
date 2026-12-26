-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local BuilderIconsModule = require(Moments.Parent.BuilderIcons)
local _ = require(script.Parent.PostStatusBadgeView)
local UsePendingMomentRecordModule = require(Moments.Components.PostFeedback.usePendingMomentRecord)
local UsePostFeedbackStringsModule = require(Moments.Components.PostFeedback.usePostFeedbackStrings)

return function(p1)
	-- upvalues: UsePendingMomentRecordModule (copy), UsePostFeedbackStringsModule (copy), BuilderIconsModule (copy)
	local UsePendingMomentRecordModuleResult = UsePendingMomentRecordModule(p1.momentId)
	local Status = if UsePendingMomentRecordModuleResult == nil then nil else UsePendingMomentRecordModuleResult.status or "Posting"
	local UsePostFeedbackStringsModuleResult = UsePostFeedbackStringsModule()
	
	return if Status == "Moderated" then {
		label = UsePostFeedbackStringsModuleResult.moderatedBadge,
		icon = BuilderIconsModule.Icon.TriangleExclamation,
		ZIndex = p1.ZIndex
	} elseif Status == "Posting" then {
		label = UsePostFeedbackStringsModuleResult.postingBadge,
		ZIndex = p1.ZIndex
	} else nil
end