-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local FoundationModule = require(Parent.Foundation)
local FriendsCommonModule = require(Parent.FriendsCommon)
local ReactModule = require(Parent.React)
local SocialCommonModule = require(Parent.SocialCommon)
local FFlagShareSheetDesktopReadinessModule = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)
local ShareSheetItemViewModule = require(script.Parent.ShareSheetItemView)
local UseGetPresenceByUserIdFunction = FriendsCommonModule.Hooks.useGetPresenceByUserId
local ConvertToFoundationPresenceEnumFunction = SocialCommonModule.Utils.convertToFoundationPresenceEnum

return function(Frame)
	-- upvalues: UseGetPresenceByUserIdFunction (copy), ConvertToFoundationPresenceEnumFunction (copy), FoundationModule (copy), ReactModule (copy), ShareSheetItemViewModule (copy), FFlagShareSheetDesktopReadinessModule (copy)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(Frame.primaryUserId)
	local ConvertToFoundationPresenceEnumResult = if UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.userPresenceType then ConvertToFoundationPresenceEnumFunction(UseGetPresenceByUserIdResult.userPresenceType) else FoundationModule.Enums.UserPresence.None
	
	return ReactModule.createElement(ShareSheetItemViewModule, {
		icon = Frame.icon,
		isSelected = Frame.isSelected,
		primaryUserId = Frame.primaryUserId,
		secondUserId = Frame.secondUserId,
		label = Frame.label,
		onActivated = Frame.onActivated,
		shouldAnimate = Frame.shouldAnimate,
		userPresence = ConvertToFoundationPresenceEnumResult,
		width = if FFlagShareSheetDesktopReadinessModule then Frame.width else nil,
		LayoutOrder = Frame.LayoutOrder
	})
end