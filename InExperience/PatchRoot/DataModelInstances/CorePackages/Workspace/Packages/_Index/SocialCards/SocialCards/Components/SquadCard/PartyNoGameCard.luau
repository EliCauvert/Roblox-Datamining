local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapperModule = require(Parent.Squads.SquadComponentAccessWrapper)
local SquadJoinButtonModule = require(Parent.Squads.SquadJoinButton)
local PartyMembersSheetModule = require(script.Parent.PartyMembersSheet)
local AvatarGroup = FoundationModule.AvatarGroup
local AvatarGroupType = FoundationModule.Enums.AvatarGroupType
local InputSize = FoundationModule.Enums.InputSize
local Strings = PartyStatesInChatModule.Strings
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function capFaces(ParticipantUserIds)
	return if #ParticipantUserIds <= 4 then ParticipantUserIds else table.move(ParticipantUserIds, 1, 4, 1, {})
end

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseTokensFunction (copy), UseLocalizationFunction (copy), Strings (copy), ReactModule (copy), capFaces (copy), FoundationModule (copy), AvatarGroup (copy), InputSize (copy), AvatarGroupType (copy), SquadComponentAccessWrapperModule (copy), SquadJoinButtonModule (copy), SquadButtonSourceEnum (copy), PartyMembersSheetModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({ partyStarted = Strings.PartyStarted.key })
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local v1 = #p1.participantUserIds > 4
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: capFaces (upval), p1 (copy)
		return capFaces(p1.participantUserIds)
	end, { table.concat(p1.participantUserIds, ",") })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col gap-small size-full-0 auto-y padding-x-large padding-y-medium radius-large bg-shift-200",
		testId = "party-no-game-card",
		selection = { Selectable = true }
	}, {
		Title = ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-align-x-left text-truncate-end content-emphasis",
			LayoutOrder = 1,
			testId = "party-no-game-card-title",
			fontStyle = UseTokensResult.Typography.TitleMedium,
			Text = UseLocalizationResult.partyStarted
		}),
		Members = if #UseMemoResult > 0 then ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			tag = "row align-y-center gap-xsmall auto-xy"
		}, {
			Faces = ReactModule.createElement(AvatarGroup, {
				LayoutOrder = 1,
				testId = "party-no-game-card-faces",
				avatars = UseMemoResult,
				backplateStyle = {
					Color3 = UseTokensResult.Color.Shift.Shift_200.Color3,
					Transparency = UseTokensResult.Color.Shift.Shift_200.Transparency
				},
				size = InputSize.Small,
				type = AvatarGroupType.Stacked
			}),
			ShowAll = if v1 then ReactModule.createElement(FoundationModule.IconButton, {
				icon = "three-dots-horizontal",
				isCircular = true,
				LayoutOrder = 2,
				testId = "party-no-game-card-show-all",
				onActivated = UseResult,
				size = InputSize.Small
			}) else nil
		}) else nil,
		ActionButton = ReactModule.createElement(SquadComponentAccessWrapperModule, { parentChannelId = p1.conversationId }, {
			ReactModule.createElement(SquadJoinButtonModule, {
				isFullWidth = true,
				isInCard = true,
				layoutOrder = 3,
				shouldAnimate = false,
				conversationId = p1.conversationId,
				onActivated = function()
					-- upvalues: UseNavigationResult (copy), p1 (copy)
					UseNavigationResult.navigate("SquadLobby", { conversationId = p1.conversationId })
				end,
				squadButtonSource = SquadButtonSourceEnum.PartyStartedCard,
				squadLocation = p1.squadLocation,
				analyticsInfo = p1.analyticsInfo,
				logPendingImpression = p1.logPendingImpression
			})
		}),
		MembersSheet = if v1 or UseStateResult then ReactModule.createElement(PartyMembersSheetModule, {
			isOpen = UseStateResult,
			onClose = UseResult1,
			userIds = p1.participantUserIds
		}) else nil
	})
end