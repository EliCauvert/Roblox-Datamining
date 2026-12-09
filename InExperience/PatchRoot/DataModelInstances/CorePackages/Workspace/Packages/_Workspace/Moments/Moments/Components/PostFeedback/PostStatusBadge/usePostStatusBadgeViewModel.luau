local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(script.Parent.PostStatusBadgeView)
local UsePendingMomentRecordModule = require(Moments.Components.PostFeedback.usePendingMomentRecord)
local UsePostFeedbackStringsModule = require(Moments.Components.PostFeedback.usePostFeedbackStrings)
local FFlagMomentsPostFeedbackM2 = SharedFlagsModule.FFlagMomentsPostFeedbackM2

return function(p1)
	-- upvalues: UsePendingMomentRecordModule (copy), UsePostFeedbackStringsModule (copy), FFlagMomentsPostFeedbackM2 (copy), BuilderIconsModule (copy)
	local UsePendingMomentRecordModuleResult = UsePendingMomentRecordModule(p1.momentId)
	local Status = if UsePendingMomentRecordModuleResult == nil then nil else UsePendingMomentRecordModuleResult.status or "Posting"
	local UsePostFeedbackStringsModuleResult = UsePostFeedbackStringsModule()
	
	return if Status == "Moderated" then {
		label = UsePostFeedbackStringsModuleResult.moderatedBadge,
		icon = if FFlagMomentsPostFeedbackM2 then BuilderIconsModule.Icon.TriangleExclamation else nil,
		ZIndex = p1.ZIndex
	} elseif Status == "Posting" then {
		label = UsePostFeedbackStringsModuleResult.postingBadge,
		ZIndex = p1.ZIndex
	} else nil
end