local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

return function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), FoundationModule (copy), StateLayer (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	if p1.mode == "none" then
		return nil
	end
	local _Vector2 = Vector2.new(p1.width, 1e999)
	
	if p1.mode == "iarc" then
		local Title = p1.title
		local Description = p1.description
		
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium stroke-default radius-medium",
			onActivated = p1.onActivated,
			stateLayer = StateLayer,
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		}, {
			SizeConstraint = TypedReactModule.createElement("UISizeConstraint", { MaxSize = _Vector2 }),
			RatingIcon = p1.iconComponent,
			TextColumn = TypedReactModule.createElement(FoundationModule.View, { tag = "col fill auto-y", LayoutOrder = 2 }, {
				RatingTitle = if Title == nil or Title == "" then nil else TypedReactModule.createElement(FoundationModule.Text, {
					tag = "size-full-0 auto-y text-wrap text-align-x-left content-emphasis",
					LayoutOrder = 1,
					Text = Title,
					fontStyle = p1.titleFontStyle or UseTokensResult.Typography.TitleSmall
				}),
				RatingDescription = if Description then TypedReactModule.createElement(FoundationModule.Text, {
					tag = "size-full-0 auto-y text-wrap text-align-x-left content-muted",
					LayoutOrder = 2,
					Text = Description,
					fontStyle = p1.fontStyle or UseTokensResult.Typography.BodySmall
				}) else nil
			})
		})
	else
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = "padding-medium gap-large radius-medium row align-y-center stroke-default size-full-0 auto-y",
			onActivated = p1.onActivated,
			stateLayer = StateLayer,
			LayoutOrder = p1.layoutOrder
		}, {
			SizeConstraint = TypedReactModule.createElement("UISizeConstraint", {
				MaxSize = _Vector2,
				MinSize = Vector2.new(0, UseTokensResult.Size.Size_1700)
			}),
			RatingImage = if p1.image then TypedReactModule.createElement(FoundationModule.Image, {
				tag = "size-1700-1700",
				LayoutOrder = 1,
				Image = p1.image,
				ScaleType = Enum.ScaleType.Fit
			}) else nil,
			RatingText = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "fill auto-y text-wrap text-align-x-left",
				LayoutOrder = 2,
				Text = p1.displayText or "",
				fontStyle = p1.fontStyle
			})
		})
	end
end