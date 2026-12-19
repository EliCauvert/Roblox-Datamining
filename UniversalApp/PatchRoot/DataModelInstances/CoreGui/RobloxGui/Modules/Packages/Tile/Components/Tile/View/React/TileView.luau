local Parent = script:FindFirstAncestor("Components").Parent.Parent
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local DefaultTileImageModule = require(script.Parent.DefaultTileImage)
local TileInsetImageModule = require(script.Parent.TileInsetImage)
local ImageSetPropsModule = require(Parent.Tile.imageSetProps)
local CursorType = FoundationModule.Enums.CursorType
local t = {}

local function maybeLayoutForButton(Tbl, RightContent, Small, Offset: number, ShouldShowHoverState)
	-- upvalues: TypedReactModule (copy)
	if RightContent == nil or ShouldShowHoverState then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.UIFlexItem = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink })
		
		return {
			Content = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}, {
				UIListLayout = TypedReactModule.createElement("UIListLayout", {
					HorizontalFlex = Enum.UIFlexAlignment.None,
					SortOrder = Enum.SortOrder.Name,
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, Small or 0),
					HorizontalAlignment = Enum.HorizontalAlignment.Left,
					VerticalAlignment = Enum.VerticalAlignment.Bottom
				}),
				UIPadding = if Offset > 0 then TypedReactModule.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, Offset),
					PaddingRight = UDim.new(0, Offset),
					PaddingBottom = UDim.new(0, Offset)
				}) else nil,
				LeftContent = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(0, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.XY
				}, Copy),
				RightContent = RightContent
			})
		}
	end
end

return function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), CursorType (copy), HeightFunction (copy), TypedReactModule (copy), TileInsetImageModule (copy), ImageSetPropsModule (copy), FoundationModule (copy), t (copy), DefaultTileImageModule (copy), maybeLayoutForButton (copy)
	local Tile = p1.tile
	local Content = Tile.content
	local LayoutOrder = Content.layoutOrder
	local AnchorPoint = Content.anchorPoint
	local AutomaticSize = Content.automaticSize
	local ZIndex = Content.zIndex
	local Position = Content.position
	local BackgroundColor3 = Content.backgroundColor3
	local SelectionOrder = Content.selectionOrder
	local CtaButtonComponent = p1.ctaButtonComponent
	local FooterComponent = p1.footerComponent
	local ImageComponent = p1.imageComponent
	local FocusNavigationActionsComponent = p1.focusNavigationActionsComponent
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor(CursorType.RoundedRect)
	local ImageAspectRatio = if Content.imageAspectRatio and Content.imageAspectRatio == 0 then 1 else Content.imageAspectRatio or 1
	local TitleLines = Content.titleLines or 1
	local CornerRadius = Content.cornerRadius or UseTokensResult.Radius.Medium
	local TitleFont = Content.titleFont
	local Emphasis = UseTokensResult.Color.Content.Emphasis
	local HeightResult = HeightFunction(if TitleFont == nil or type(TitleFont.FontSize) ~= "number" or type(TitleFont.LineHeight) ~= "number" then UseTokensResult.Typography.TitleMedium else TitleFont, TitleLines, Tile.textSizeOffset)
	local HasCtaButtonComponent = CtaButtonComponent ~= nil
	local IsHovered = Tile.isHovered
	local IsBottomButtonHovered = Tile.isBottomButtonHovered
	local IsContained = Content.isContained
	local BackgroundStyleColor3 = nil
	local BackgroundStyle = nil
	
	if Content.backgroundStyle == nil then
		BackgroundStyle = if IsContained and not Tile.shouldShowHoverState then UseTokensResult.Color.Shift.Shift_200 else UseTokensResult.Color.Surface.Surface_100
		BackgroundStyleColor3 = BackgroundColor3 or BackgroundStyle.Color3
	else
		BackgroundStyle = Content.backgroundStyle
		BackgroundStyleColor3 = BackgroundStyle.Color3
	end
	local ContainmentPadding = Content.containmentPadding or UseTokensResult.Padding.Small
	local ShouldShowHoverState = Tile.shouldShowHoverState
	local Offset = 0
	local v1: UDim2? = nil
	local v2: UDim2? = nil
	
	if ShouldShowHoverState then
		Offset = Content.containmentPadding or UseTokensResult.Padding.Medium
		v1 = UDim2.new(1, Offset * 2, 1, Offset * 2)
		v2 = UDim2.new(0, -Offset, 0, -Offset)
	end
	local Transparency = BackgroundStyle.Transparency
	local Element = if Content.imagePadding == nil then nil else TypedReactModule.createElement(TileInsetImageModule, {
		image = Tile.insetImage,
		imageComponent = ImageComponent,
		imagePadding = Content.imagePadding,
		imageCornerRadius = Content.imageCornerRadius or 1000,
		cardCornerRadius = CornerRadius,
		isContained = IsContained,
		backgroundStyle = Content.thumbnailBackgroundStyle
	})
	local BackgroundImageComponent = p1.backgroundImageComponent
	
	if BackgroundImageComponent == nil and Content.backgroundImage then
		local ImageSetPropsModuleResult = ImageSetPropsModule(Content.backgroundImage)
		BackgroundImageComponent = TypedReactModule.createElement(FoundationModule.Image, {
			ZIndex = -3,
			Size = UDim2.new(1, 0, 1, 0),
			cornerRadius = UDim.new(0, CornerRadius),
			Image = ImageSetPropsModuleResult.Image,
			imageRect = ImageSetPropsModuleResult.imageRect
		})
	end
	local Frame = if p1.bottomButtonComponent then TypedReactModule.createElement("Frame", {
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		[TypedReactModule.Event.MouseEnter] = Tile.onBottomButtonMouseEnter,
		[TypedReactModule.Event.MouseLeave] = Tile.onBottomButtonMouseLeave
	}, {
		UIPadding = TypedReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, Content.bottomButtonGap or UseTokensResult.Gap.Small)
		}),
		Content = p1.bottomButtonComponent
	}) else nil
	local Element1 = nil
	
	if FocusNavigationActionsComponent or p1.children then
		local Copy = table.clone(p1.children or t)
		Copy.focusNavActions = FocusNavigationActionsComponent
		Element1 = TypedReactModule.createElement(TypedReactModule.Fragment, nil, Copy)
	end
	return TypedReactModule.createElement("TextButton", {
		[TypedReactModule.Tag] = if Content.testId then `data-testid={Content.testId}` else nil,
		ref = Tile.rootRef,
		Size = v1 or UDim2.new(1, 0, 1, 0),
		Position = v2 or Position,
		AnchorPoint = AnchorPoint,
		LayoutOrder = LayoutOrder,
		ZIndex = ZIndex,
		SelectionImageObject = UseCursorResult,
		Active = not Content.isDisabled,
		Selectable = Content.selectable,
		[TypedReactModule.Change.GuiState] = Tile.onGuiStateChanged,
		[TypedReactModule.Event.Activated] = Tile.onActivated,
		[TypedReactModule.Event.MouseEnter] = Tile.onMouseEnter,
		[TypedReactModule.Event.MouseLeave] = Tile.onMouseLeave,
		[TypedReactModule.Event.SelectionGained] = Tile.onSelectionGained,
		[TypedReactModule.Event.SelectionLost] = Tile.onSelectionLost,
		ClipsDescendants = false,
		Text = "",
		TextTransparency = 1,
		BackgroundTransparency = if IsContained or ShouldShowHoverState then Transparency else 1,
		AutoButtonColor = false,
		AutomaticSize = AutomaticSize or Enum.AutomaticSize.Y,
		BackgroundColor3 = BackgroundStyleColor3,
		BorderSizePixel = 0,
		SelectionOrder = SelectionOrder
	}, {
		UIPadding = if ShouldShowHoverState then TypedReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, Offset),
			PaddingRight = UDim.new(0, Offset),
			PaddingTop = UDim.new(0, Offset)
		}) else nil,
		UICorner = if IsContained or ShouldShowHoverState then TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, CornerRadius) }) else nil,
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, UseTokensResult.Gap.Medium),
			HorizontalAlignment = Enum.HorizontalAlignment.Center
		}),
		ImageFrame = TypedReactModule.createElement("Frame", {
			[TypedReactModule.Tag] = "observed-image",
			Size = if Content.thumbnailPadding == nil then UDim2.new(1, 0, 1 / ImageAspectRatio, 0) else UDim2.new(1, Content.thumbnailPadding * -2, 1 / ImageAspectRatio, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = -1,
			LayoutOrder = 1,
			ClipsDescendants = if IsContained then true else nil,
			SizeConstraint = Enum.SizeConstraint.RelativeXX
		}, {
			AspectRatio = TypedReactModule.createElement("UIAspectRatioConstraint", { AspectRatio = ImageAspectRatio or 1 }),
			BackgroundImage = BackgroundImageComponent,
			Thumbnail = if Element then Element elseif ImageComponent then ImageComponent elseif Content.image then TypedReactModule.createElement(DefaultTileImageModule, {
				image = Content.image,
				thumbnailBackgroundStyle = Content.thumbnailBackgroundStyle,
				isContained = IsContained,
				cardCornerRadius = CornerRadius
			}) else nil,
			ThumbnailOverlay = p1.thumbnailOverlayComponent,
			OverflowMenu = p1.thumbnailOverflowMenuComponent,
			HoverOverlay = if IsHovered and not IsBottomButtonHovered then TypedReactModule.createElement("Frame", {
				BorderSizePixel = 0,
				BackgroundColor3 = UseTokensResult.Color.State.Hover.Color3,
				BackgroundTransparency = UseTokensResult.Color.State.Hover.Transparency,
				Size = UDim2.new(1, 0, 1, if IsContained then CornerRadius else 0)
			}, {
				Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, CornerRadius) })
			}) else nil
		}),
		BottomContent = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			ZIndex = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0)
		}, (maybeLayoutForButton({
			UIPadding = if IsContained and not HasCtaButtonComponent then TypedReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, ContainmentPadding),
				PaddingRight = UDim.new(0, ContainmentPadding),
				PaddingBottom = UDim.new(0, ContainmentPadding)
			}) else nil,
			UIListLayout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.Name,
				HorizontalFlex = Enum.UIFlexAlignment.Fill
			}),
			["1_Title"] = if p1.titleComponent then p1.titleComponent elseif Content.titleText == nil or Content.titleText == "" then nil else TypedReactModule.createElement(FoundationModule.Text, {
				fontStyle = TitleFont or UseTokensResult.Typography.TitleMedium,
				Size = UDim2.new(1, 0, 0, HeightResult),
				Text = Content.titleText,
				textStyle = Emphasis,
				TextWrapped = TitleLines > 1,
				TextTruncate = Enum.TextTruncate.SplitWord,
				TextXAlignment = Content.titleTextXAlignment or Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				AutomaticSize = if HasCtaButtonComponent then Enum.AutomaticSize.X else nil
			}),
			["2_Footer"] = FooterComponent,
			["3_BottomButton"] = Frame,
			Z_3_ExtraOverflow = if ShouldShowHoverState and p1.renderHoverState then TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = -1,
				Size = UDim2.new(1, 0, 0, 0)
			}, {
				ExtraOverflow = p1.renderHoverState(Offset, BackgroundStyleColor3, CornerRadius)
			}) else nil
		}, CtaButtonComponent, UseTokensResult.Gap.Small, if IsContained then ContainmentPadding else 0, ShouldShowHoverState))),
		ExtraChildren = Element1
	})
end