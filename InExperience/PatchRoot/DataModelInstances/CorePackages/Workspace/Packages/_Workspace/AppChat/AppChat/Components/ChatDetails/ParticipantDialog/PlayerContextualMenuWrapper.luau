-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Component = require(Parent.PlayerContextualMenu).Component
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local UIBloxModule = require(Parent.UIBlox)
local ResponsiveModule = require(Parent.Responsive)
local MemoFunction = ReactModule.memo
local Images = UIBloxModule.App.ImageSet.Images
local Interactable = UIBloxModule.Core.Control.Interactable
local UseIsInExperienceModule = require(AppChat.Hooks.useIsInExperience)
local NewResult = require(AppChat.Logger):new(script.Name)
local _ = require(AppChat.types)
local UseGetFriendshipStatusFunction = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local FFlagSkipBlockModal = SharedFlagsModule.FFlagSkipBlockModal
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId

function PlayerContextualMenuWrapper(p1)
	-- upvalues: ResponsiveModule (copy), UseGetPresenceByUserIdFunction (copy), UseGetFriendshipStatusFunction (copy), UseIsInExperienceModule (copy), ReactModule (copy), Interactable (copy), Component (copy), NewResult (copy), FFlagSkipBlockModal (copy), Images (copy)
	local UseBreakpointXOrSmallerResult = ResponsiveModule.useBreakpointXOrSmaller(ResponsiveModule.Keys.Small)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(p1.participantId)
	local LocationInfo = if UseGetPresenceByUserIdResult then {
		locationString = UseGetPresenceByUserIdResult.lastLocation,
		locationPlaceId = if UseGetPresenceByUserIdResult.placeId == "" then nil else UseGetPresenceByUserIdResult.placeId,
		locationRootPlaceId = if UseGetPresenceByUserIdResult.rootPlaceId == "" then nil else UseGetPresenceByUserIdResult.rootPlaceId,
		locationUniverseId = if UseGetPresenceByUserIdResult.universeId == "" then nil else UseGetPresenceByUserIdResult.universeId,
		status = UseGetPresenceByUserIdResult.userPresenceType
	} else nil
	local UseGetFriendshipStatusResult = UseGetFriendshipStatusFunction(p1.participantId)
	
	return ReactModule.createElement(Interactable, {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		onStateChanged = function() end,
		Selectable = false,
		[ReactModule.Event.Activated] = p1.onDismiss
	}, {
		PCM = ReactModule.createElement(Component, {
			enableExperienceCTAs = not UseIsInExperienceModule(),
			subjectPresence = LocationInfo,
			subjectUserId = p1.participantId,
			robloxFriendshipStatus = UseGetFriendshipStatusResult,
			closeCentralOverlayThunk = function() end,
			onReportActivated = p1.openReportUser and function()
				-- upvalues: NewResult (upval), p1 (copy)
				NewResult:info("User activated reportUser | userId: {}, conversationId: {}", p1.participantId, p1.conversationId)
				p1.openReportUser(p1.participantId, p1.conversationId)
			end,
			onBlockActivated = p1.openBlockingModal and function()
				-- upvalues: p1 (copy)
				p1.openBlockingModal(p1.participantId, p1.conversationId)
			end,
			skipBlockModal = FFlagSkipBlockModal,
			additionalButtons = if p1.showRemoveUserButton then {
				{
					icon = Images["icons/actions/leave"],
					text = p1.removeFromGroupText,
					onActivated = function()
						-- upvalues: p1 (copy)
						p1.openRemoveUserDialog(p1.participantId, p1.conversationId)
					end
				}
			} else nil,
			width = UDim.new(0, if UseBreakpointXOrSmallerResult then 300 else 400)
		})
	})
end

return MemoFunction(PlayerContextualMenuWrapper)