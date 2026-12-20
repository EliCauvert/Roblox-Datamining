local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseTextModule = require(Parent.Localization.View.React.useText)
local IconName = FoundationModule.Enums.IconName
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}
local config = { Selectable = true }
local Callback = MemoByIdentityModule(function(SelectionImageObject)
	return {
		Selectable = true,
		SelectionImageObject = SelectionImageObject
	}
end)

return function(p1)
	-- upvalues: UseTextModule (copy), TypedFoundationHooksReactModule (copy), TypedReactModule (copy), FoundationModule (copy), Callback (copy), config (copy), StateLayer (copy), IconName (copy)
	local FeatureHomeActionSeeAll = UseTextModule("Feature.Home.ActionSeeAll")
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local _UDim = UDim.new(0, UseTokensResult.Size.Size_200)
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor({ radius = _UDim })
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "col align-x-center align-y-center gap-xsmall",
		Size = p1.size,
		LayoutOrder = p1.layoutOrder,
		backgroundStyle = UseTokensResult.Color.Surface.Surface_300,
		cornerRadius = _UDim,
		selection = if UseCursorResult then Callback(UseCursorResult) else config,
		stateLayer = StateLayer,
		onActivated = p1.onActivated,
		testId = p1.testId
	}, {
		Icon = if p1.icon then TypedReactModule.createElement(FoundationModule.Image, {
			LayoutOrder = 1,
			testId = "SeeAllTileImage",
			Size = UDim2.fromOffset(UseTokensResult.Size.Size_900, UseTokensResult.Size.Size_900),
			Image = p1.icon.Image,
			imageRect = p1.icon.imageRect,
			imageStyle = UseTokensResult.Color.Content.Emphasis
		}) else TypedReactModule.createElement(FoundationModule.Icon, {
			LayoutOrder = 1,
			testId = "SeeAllTileArrow",
			name = IconName.ArrowLargeRight,
			size = UseTokensResult.Size.Size_900,
			style = UseTokensResult.Color.Content.Emphasis
		}),
		Title = TypedReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 2,
			fontStyle = UseTokensResult.Typography.TitleLarge,
			textStyle = UseTokensResult.Color.Content.Emphasis,
			Text = p1.title or FeatureHomeActionSeeAll,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Center
		})
	})
end