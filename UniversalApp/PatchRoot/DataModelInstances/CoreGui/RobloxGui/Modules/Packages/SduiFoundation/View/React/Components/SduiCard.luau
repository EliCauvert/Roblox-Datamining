local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local View = FoundationModule.View
local Button = FoundationModule.Button
local Image = FoundationModule.Image
local Text = FoundationModule.Text
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local CursorType = FoundationModule.Enums.CursorType
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance

local function OnStateChanged() end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), CursorType (copy), HeightFunction (copy), TypedReactModule (copy), View (copy), OnStateChanged (copy), StateLayerAffordance (copy), Text (copy), Button (copy), ButtonVariant (copy), InputSize (copy), Image (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor(CursorType.RoundedRect)
	local Size2500 = UseTokensResult.Size.Size_2500
	local UseTextSizeOffsetResult = TypedFoundationHooksReactModule.useTextSizeOffset()
	local HeightResult = if p1.descriptionMaxLines and p1.descriptionMaxLines > 0 then HeightFunction(UseTokensResult.Typography.BodyMedium, p1.descriptionMaxLines, UseTextSizeOffsetResult) else nil
	local ImageStyleColor3 = if p1.imageStyle and p1.imageStyle.Color3 then p1.imageStyle.Color3 else UseTokensResult.Color.Content.Emphasis.Color3
	local Transparency = if p1.imageStyle and p1.imageStyle.Transparency then p1.imageStyle.Transparency else 0
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: ImageStyleColor3 (copy), Transparency (copy)
		return { Color3 = ImageStyleColor3, Transparency = Transparency }
	end, { ImageStyleColor3, Transparency })
	
	return TypedReactModule.createElement(View, {
		tag = "size-full-0 row items-stretch auto-y stroke-default",
		backgroundStyle = p1.backgroundStyle or UseTokensResult.Color.Surface.Surface_100,
		cornerRadius = p1.cornerRadius or UDim.new(0, UseTokensResult.Radius.Medium),
		selection = TypedReactModule.useMemo(function()
			-- upvalues: UseCursorResult (copy), p1 (copy)
			return {
				Selectable = true,
				SelectionImageObject = UseCursorResult,
				SelectionOrder = p1.selectionOrder
			}
		end, { UseCursorResult, p1.selectionOrder }),
		onStateChanged = OnStateChanged,
		stateLayer = if p1.backgroundOnActivated == nil then { affordance = StateLayerAffordance.None } else nil,
		onActivated = p1.backgroundOnActivated,
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Size = p1.size,
		ZIndex = p1.zIndex,
		testId = p1.testId
	}, {
		ContentSection = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UDim2.new(UDim.new(1, -Size2500), if p1.size then p1.size.Height else UDim.new(0, 0)),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			Layout = TypedReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
				VerticalFlex = Enum.UIFlexAlignment.SpaceBetween,
				Padding = UDim.new(0, UseTokensResult.Gap.XSmall)
			}),
			Padding = TypedReactModule.createElement("UIPadding", {
				PaddingTop = UDim.new(0, UseTokensResult.Padding.Large),
				PaddingBottom = UDim.new(0, UseTokensResult.Padding.Large),
				PaddingLeft = UDim.new(0, UseTokensResult.Padding.Large),
				PaddingRight = UDim.new(0, UseTokensResult.Padding.Small)
			}),
			TopContent = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 1,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}, {
				Layout = TypedReactModule.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, UseTokensResult.Gap.XSmall)
				}),
				Title = TypedReactModule.createElement(Text, {
					TextWrapped = true,
					LayoutOrder = 1,
					fontStyle = UseTokensResult.Typography.LabelLarge,
					textStyle = UseTokensResult.Color.Content.Emphasis,
					Text = p1.titleText,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					TextXAlignment = Enum.TextXAlignment.Left
				}),
				Subtitle = if p1.descriptionText then TypedReactModule.createElement(Text, {
					TextWrapped = true,
					LayoutOrder = 2,
					fontStyle = UseTokensResult.Typography.BodyMedium,
					textStyle = UseTokensResult.Color.Content.Default,
					Text = p1.descriptionText,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = if HeightResult then Enum.TextTruncate.SplitWord else nil
				}, {
					SizeConstraint = if HeightResult then TypedReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(1e999, HeightResult) }) else nil
				}) else nil
			}),
			CTAContainer = if p1.ctaText and p1.ctaOnActivated then TypedReactModule.createElement(View, { tag = "auto-xy padding-top-medium", LayoutOrder = 2 }, {
				CTAButton = TypedReactModule.createElement(Button, {
					text = p1.ctaText,
					onActivated = p1.ctaOnActivated,
					variant = p1.ctaVariant or ButtonVariant.SoftEmphasis,
					size = p1.ctaSize or InputSize.Small,
					testId = if p1.testId then `{p1.testId}--cta` else nil
				})
			}) else nil
		}),
		ImageSection = if p1.image then TypedReactModule.createElement(Image, {
			LayoutOrder = 2,
			Image = p1.image,
			Size = UDim2.fromOffset(Size2500, 0),
			imageStyle = UseMemoResult,
			ScaleType = p1.imageScaleType or Enum.ScaleType.Crop,
			cornerRadius = p1.cornerRadius or UDim.new(0, UseTokensResult.Radius.Medium)
		}) else nil
	})
end)