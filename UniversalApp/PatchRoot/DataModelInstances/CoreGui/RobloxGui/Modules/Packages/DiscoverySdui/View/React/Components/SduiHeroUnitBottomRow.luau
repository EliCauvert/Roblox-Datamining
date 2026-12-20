local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), HeightFunction (copy), TypedReactModule (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UseTextSizeOffsetResult = TypedFoundationHooksReactModule.useTextSizeOffset()
	local CaptionSmall = UseTokensResult.Typography.CaptionSmall
	local HeightResult = HeightFunction(CaptionSmall, 1, UseTextSizeOffsetResult)
	local MutedColor3 = UseTokensResult.DarkMode.Content.Muted.Color3
	local Size400: number = UseTokensResult.Size.Size_400
	local LabelText = p1.labelText
	local SecondaryLabelText = p1.secondaryLabelText
	local IsNotLabelTextMatch: boolean = LabelText ~= nil and LabelText ~= ""
	local IsNotSecondaryLabelTextMatch: boolean = SecondaryLabelText ~= nil and SecondaryLabelText ~= ""
	local Frame = nil
	
	if p1.rightLabelContent then
		Frame = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.XY,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 0, 1, 0)
		}, { Content = p1.rightLabelContent })
	elseif IsNotLabelTextMatch or IsNotSecondaryLabelTextMatch then
		local CaptionSmallFont = CaptionSmall.Font
		Frame = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0),
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 0, 1, 0)
		}, {
			UIListLayout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			MaturityLabel = if IsNotLabelTextMatch then TypedReactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, HeightResult),
				Text = LabelText,
				TextSize = CaptionSmall.FontSize,
				FontFace = Font.new(CaptionSmallFont.Family, Enum.FontWeight.SemiBold, CaptionSmallFont.Style),
				TextColor3 = MutedColor3,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.SplitWord
			}) else nil,
			SecondaryLabel = if IsNotSecondaryLabelTextMatch then TypedReactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				TextWrapped = true,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, Size400),
				Text = SecondaryLabelText,
				TextSize = CaptionSmall.FontSize,
				LineHeight = CaptionSmall.LineHeight,
				FontFace = CaptionSmallFont,
				TextColor3 = MutedColor3,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.SplitWord
			}, {
				UISizeConstraint = TypedReactModule.createElement("UISizeConstraint", {
					MaxSize = Vector2.new(UseTokensResult.Size.Size_2500 * 3, (math.max(Size400, HeightFunction(CaptionSmall, 2, UseTextSizeOffsetResult))))
				})
			}) else nil
		})
	end
	return TypedReactModule.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_1000),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		Position = p1.position,
		[TypedReactModule.Tag] = if p1.testId then `data-testid={p1.testId}` else nil
	}, {
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder,
			ItemLineAlignment = Enum.ItemLineAlignment.Center
		}),
		CTAButtonContainer = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			AutomaticSize = Enum.AutomaticSize.XY
		}, { ButtonContent = p1.ctaButton }),
		LabelContainer = TypedReactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0)
		}, {
			UIFlexItem = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
			Label = Frame
		})
	})
end)