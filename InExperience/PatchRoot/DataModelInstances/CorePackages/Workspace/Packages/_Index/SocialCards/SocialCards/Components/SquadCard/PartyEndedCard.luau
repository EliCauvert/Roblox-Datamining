local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(Parent.Squads.PartyStatesInChat)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetEndedCardFacesModule = require(script.Parent.getEndedCardFaces)
local UseStartPartyFromEndedCardModule = require(script.Parent.useStartPartyFromEndedCard)
local AvatarGroup = FoundationModule.AvatarGroup
local AvatarGroupType = FoundationModule.Enums.AvatarGroupType
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function selectIsBlockedByMe(p1)
	local UserBlocking = if p1.Squad then p1.Squad.UserBlocking else nil
	
	return if UserBlocking then UserBlocking.isBlockedByMe else nil
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), UseStartPartyFromEndedCardModule (copy), UseSelectorFunction (copy), selectIsBlockedByMe (copy), ReactModule (copy), GetEndedCardFacesModule (copy), FoundationModule (copy), AvatarGroup (copy), InputSize (copy), AvatarGroupType (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({ party = "Feature.Squads.Label.Party" })
	local UseStartPartyFromEndedCardModuleResult = UseStartPartyFromEndedCardModule(p1.conversationId, p1.squadLocation, p1.analyticsInfo)
	local UseSelectorResult = UseSelectorFunction(selectIsBlockedByMe)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetEndedCardFacesModule (upval), p1 (copy), UseSelectorResult (copy)
		return GetEndedCardFacesModule(p1.participantUserIds, p1.startedByUserId, UseSelectorResult)
	end, {
		table.concat(p1.participantUserIds or {}, ","),
		p1.startedByUserId,
		UseSelectorResult
	})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y radius-large bg-shift-200",
		testId = "party-ended-card",
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, UseTokensResult.Gap.Small),
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		onActivated = UseStartPartyFromEndedCardModuleResult.onActivated,
		padding = {
			bottom = UDim.new(0, UseTokensResult.Padding.Medium),
			left = UDim.new(0, UseTokensResult.Padding.Large),
			right = UDim.new(0, UseTokensResult.Padding.Large),
			top = UDim.new(0, UseTokensResult.Padding.Medium)
		},
		selection = {
			Selectable = UseStartPartyFromEndedCardModuleResult.hasSquadAccess
		}
	}, {
		Title = ReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			testId = "party-ended-card-title",
			backgroundStyle = UseTokensResult.Color.None,
			fontStyle = UseTokensResult.Typography.TitleMedium,
			Text = UseLocalizationResult.party,
			TextXAlignment = Enum.TextXAlignment.Left,
			textStyle = UseTokensResult.Color.Content.Emphasis,
			TextTruncate = Enum.TextTruncate.AtEnd
		}),
		Faces = if #UseMemoResult > 0 then ReactModule.createElement(AvatarGroup, {
			LayoutOrder = 2,
			testId = "party-ended-card-faces",
			avatars = UseMemoResult,
			backplateStyle = {
				Color3 = UseTokensResult.Color.Shift.Shift_200.Color3,
				Transparency = UseTokensResult.Color.Shift.Shift_200.Transparency
			},
			size = InputSize.Small,
			type = AvatarGroupType.Stacked
		}) else nil
	})
end