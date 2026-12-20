local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.SponsoredTwoByOneTile
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local _Color3 = Color3.new(0, 0, 0)
local _Color3_1 = Color3.new(1, 1, 1)
local TextStyle = { Transparency = 0, Color3 = _Color3_1 }

local function _(p1, p2)
	return if p1 == nil or p1 == "0" then if p2 == nil then nil else `rbxthumb://type=GameThumbnail&id={p2}&w=768&h=432` else `rbxthumb://type=Asset&id={p1}&w=768&h=432`
end

local function gradient(Rotation, GradientEndOpacity, GradientEndOpacity1)
	-- upvalues: TypedReactModule (copy), _Color3 (copy)
	return TypedReactModule.createElement("UIGradient", {
		Rotation = Rotation,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, GradientEndOpacity),
			NumberSequenceKeypoint.new(1, GradientEndOpacity1)
		}),
		Color = ColorSequence.new(_Color3)
	})
end

local function renderBackdrop(p1, p2, UseTokensResult)
	-- upvalues: TypedReactModule (copy), _Color3_1 (copy), gradient (copy)
	local _UDim = UDim.new(0, UseTokensResult.Radius.Medium)
	local ImageAssetId = p1.imageAssetId
	local ThumbnailPlaceId = p1.thumbnailPlaceId
	
	return {
		BackgroundImage = TypedReactModule.createElement("ImageLabel", {
			[TypedReactModule.Tag] = "observed-image",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = if ImageAssetId == nil or ImageAssetId == "0" then if ThumbnailPlaceId == nil then nil else `rbxthumb://type=GameThumbnail&id={ThumbnailPlaceId}&w=768&h=432` else `rbxthumb://type=Asset&id={ImageAssetId}&w=768&h=432`,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 0
		}, {
			UICorner = TypedReactModule.createElement("UICorner", { CornerRadius = _UDim })
		}),
		GradientOverlayLeft = TypedReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			ZIndex = 1,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.fromScale(p2.gradientWidth, 1),
			BackgroundColor3 = _Color3_1
		}, {
			UICorner = TypedReactModule.createElement("UICorner", { CornerRadius = _UDim }),
			UIGradient = gradient(0, p2.gradientStartOpacity, p2.gradientEndOpacity)
		}),
		GradientOverlayBottom = TypedReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			ZIndex = 1,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.fromScale(1, p2.gradientWidth),
			BackgroundColor3 = _Color3_1
		}, {
			UICorner = TypedReactModule.createElement("UICorner", { CornerRadius = _UDim }),
			UIGradient = gradient(90, p2.gradientEndOpacity, p2.gradientStartOpacity)
		})
	}
end

local function renderFootnoteStack(p1, UseTokensResult)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local Size400: number = UseTokensResult.Size.Size_400
	
	return TypedReactModule.createElement(FoundationModule.View, {
		LayoutOrder = 2,
		tag = "col auto-y align-x-right",
		flexItem = { FlexMode = Enum.UIFlexMode.Fill }
	}, {
		MaturityLabel = if p1.ageRatingText == nil then nil else TypedReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 1,
			Text = p1.ageRatingText,
			fontStyle = UseTokensResult.Typography.CaptionSmall,
			textStyle = UseTokensResult.DarkMode.Content.Muted,
			Size = UDim2.fromOffset(0, Size400),
			AutomaticSize = Enum.AutomaticSize.X,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.SplitWord
		}),
		FootnoteLabel = if p1.footnoteText == nil then nil else TypedReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 2,
			TextWrapped = true,
			Text = p1.footnoteText,
			fontStyle = UseTokensResult.Typography.CaptionSmall,
			textStyle = UseTokensResult.DarkMode.Content.Muted,
			Size = UDim2.new(1, 0, 0, Size400),
			AutomaticSize = Enum.AutomaticSize.Y,
			sizeConstraint = {
				MaxSize = Vector2.new(UseTokensResult.Size.Size_2500 * 3, Size400 * 2)
			},
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.SplitWord
		})
	})
end

local function renderText(LayoutOrder, Text, FontStyle)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), TextStyle (copy)
	return TypedReactModule.createElement(FoundationModule.Text, {
		TextWrapped = true,
		LayoutOrder = LayoutOrder,
		Text = Text,
		fontStyle = FontStyle,
		textStyle = TextStyle,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top
	})
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedFoundationHooksReactModule (copy), TypedReactModule (copy), renderBackdrop (copy), FoundationModule (copy), renderText (copy), renderFootnoteStack (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	if not UseViewModelModuleResult(ViewModel.isShown) then
		return nil
	end
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.content)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.rootRef)
	
	if UseViewModelModuleResult(ViewModel.isHidden) then
		return TypedReactModule.createElement("TextButton", {
			BackgroundTransparency = 1,
			Text = "",
			Selectable = false,
			ref = UseViewModelModuleResultResult1,
			Size = UDim2.fromScale(1, 1),
			SelectionOrder = UseViewModelModuleResultResult.selectionOrder
		}, { HiddenState = p1.hiddenStateComponent })
	end
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.look)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.isCompactWidth)
	local Medium = if UseViewModelModuleResultResult3 then UseTokensResult.Padding.Medium else UseTokensResult.Padding.Large
	local RenderBackdropResult = renderBackdrop(UseViewModelModuleResultResult, UseViewModelModuleResultResult2, UseTokensResult)
	
	if UseViewModelModuleResultResult.badgeText ~= nil then
		RenderBackdropResult.TileBadge = TypedReactModule.createElement(FoundationModule.View, {
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1),
			padding = Medium
		}, {
			Badge = TypedReactModule.createElement(FoundationModule.Badge, {
				text = UseViewModelModuleResultResult.badgeText,
				variant = FoundationModule.Enums.BadgeVariant.OverMediaWhite
			})
		})
	end
	RenderBackdropResult.ContentOverlay = TypedReactModule.createElement(FoundationModule.View, {
		ZIndex = 3,
		Size = UDim2.fromScale(1, 1),
		padding = Medium
	}, {
		Logo = if UseViewModelModuleResultResult.logoAssetId == nil then nil else TypedReactModule.createElement(FoundationModule.Image, {
			Position = UDim2.fromScale(1, 0),
			AnchorPoint = Vector2.new(1, 0),
			Image = `rbxassetid://{UseViewModelModuleResultResult.logoAssetId}`,
			Size = UDim2.fromScale(1, if UseViewModelModuleResultResult.logoAspectRatio == 3 then UseViewModelModuleResultResult2.logoHeightLandscape else UseViewModelModuleResultResult2.logoHeightSquare),
			aspectRatio = UseViewModelModuleResultResult.logoAspectRatio
		}),
		HeaderFrame = TypedReactModule.createElement(FoundationModule.View, {
			tag = if UseViewModelModuleResultResult3 then "col auto-y gap-xxsmall" else "col auto-y gap-xsmall",
			Size = UDim2.fromScale(1, 0),
			Position = UDim2.fromScale(0, 0.47),
			AnchorPoint = Vector2.new(0, 0.5)
		}, {
			Headline = renderText(1, UseViewModelModuleResultResult.titleText or "", if UseViewModelModuleResultResult3 then UseTokensResult.Typography.TitleLarge else UseTokensResult.Typography.HeadingMedium),
			Subtitle = renderText(2, UseViewModelModuleResultResult.subtitle or "", if UseViewModelModuleResultResult3 then UseTokensResult.Typography.BodySmall else UseTokensResult.Typography.BodyMedium)
		}),
		BottomRow = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row auto-y align-y-bottom gap-xsmall",
			Size = UDim2.fromScale(1, 0),
			Position = UDim2.fromScale(0, 1),
			AnchorPoint = Vector2.new(0, 1)
		}, {
			ViewGameDetailsButton = if UseViewModelModuleResultResult.ctaText == nil then nil else TypedReactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 1,
				text = UseViewModelModuleResultResult.ctaText,
				size = if UseViewModelModuleResultResult3 then FoundationModule.Enums.InputSize.Small else FoundationModule.Enums.InputSize.Medium,
				onActivated = ViewModel.onCtaActivated
			}),
			BottomRightLabelStack = if UseViewModelModuleResultResult.footnoteText == nil and UseViewModelModuleResultResult.ageRatingText == nil then nil else renderFootnoteStack(UseViewModelModuleResultResult, UseTokensResult)
		})
	})
	RenderBackdropResult.OverflowMenu = p1.overflowMenuComponent
	
	return TypedReactModule.createElement("TextButton", {
		ref = UseViewModelModuleResultResult1,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		SelectionOrder = UseViewModelModuleResultResult.selectionOrder,
		[TypedReactModule.Event.Activated] = ViewModel.onActivated,
		[TypedReactModule.Event.SelectionGained] = ViewModel.onSelectionGained,
		[TypedReactModule.Event.SelectionLost] = ViewModel.onSelectionLost,
		[TypedReactModule.Event.MouseEnter] = ViewModel.onMouseEnter,
		[TypedReactModule.Event.MouseLeave] = ViewModel.onMouseLeave,
		[TypedReactModule.Change.GuiState] = ViewModel.onGuiStateChanged
	}, RenderBackdropResult)
end