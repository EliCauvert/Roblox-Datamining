local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(Parent.Squads.PartyStatesInChat)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseStartPartyFromEndedCardModule = require(script.Parent.useStartPartyFromEndedCard)
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), UseTokensFunction (copy), UseStartPartyFromEndedCardModule (copy), ReactModule (copy), FoundationModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		partyEnded = "Feature.Squads.Label.PartyEndedText",
		tapToStartNewParty = "Feature.Squads.Action.TapToStartNewParty"
	})
	local UseTokensResult = UseTokensFunction()
	local UseStartPartyFromEndedCardModuleResult = UseStartPartyFromEndedCardModule(p1.conversationId, p1.squadLocation, p1.analyticsInfo)
	
	return ReactModule.createElement(FoundationModule.View, {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		backgroundStyle = UseTokensResult.Color.Shift.Shift_200,
		cornerRadius = UDim.new(0, UseTokensResult.Radius.Large),
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, UseTokensResult.Gap.XSmall),
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		selection = { Selectable = true },
		onActivated = UseStartPartyFromEndedCardModuleResult.onActivated,
		padding = {
			bottom = UDim.new(0, UseTokensResult.Padding.Medium),
			left = UDim.new(0, UseTokensResult.Padding.Large),
			right = UDim.new(0, UseTokensResult.Padding.Large),
			top = UDim.new(0, UseTokensResult.Padding.Medium)
		}
	}, {
		Title = ReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			backgroundStyle = UseTokensResult.Color.None,
			fontStyle = UseTokensResult.Typography.TitleMedium,
			Text = UseLocalizationResult.partyEnded,
			textStyle = UseTokensResult.Color.Content.Emphasis,
			TextTruncate = Enum.TextTruncate.AtEnd
		}),
		Status = if UseStartPartyFromEndedCardModuleResult.hasSquadAccess then ReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 2,
			AutomaticSize = Enum.AutomaticSize.XY,
			backgroundStyle = UseTokensResult.Color.None,
			fontStyle = UseTokensResult.Typography.LabelSmall,
			Text = UseLocalizationResult.tapToStartNewParty,
			textStyle = UseTokensResult.Color.Content.Muted,
			TextTruncate = Enum.TextTruncate.AtEnd
		}) else nil
	})
end