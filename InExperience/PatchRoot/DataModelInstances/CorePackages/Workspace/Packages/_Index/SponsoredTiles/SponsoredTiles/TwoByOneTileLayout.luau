local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Image = FoundationModule.Image
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local GameTileThumbnailBadges = require(Parent.GameTile).GameTileThumbnailBadges
local FFlagLuaAppHomePageFirstImageLoadObserver = require(Parent.SharedFlags).FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppSponsoredTileBadgeContentPaddingModule = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local UseTwoByOneTileLayoutStyleModule = require(SponsoredTiles.useTwoByOneTileLayoutStyle)
local FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileLogoHeightPercentLandscape)
local FIntLuaAppTwoByOneTileLogoHeightPercentSquareModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileLogoHeightPercentSquare)
local FIntLuaAppTwoByOneTileGradientStartOpacityPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileGradientStartOpacityPercent)
local FIntLuaAppTwoByOneTileGradientEndOpacityPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileGradientEndOpacityPercent)
local FIntLuaAppTwoByOneTileGradientWidthPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileGradientWidthPercent)
local _Color3 = Color3.new(1, 1, 1)
local _Color3_1 = Color3.new(0, 0, 0)
local FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio = FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModule / 100
local FIntLuaAppTwoByOneTileLogoHeightPercentSquareModuleRatio = FIntLuaAppTwoByOneTileLogoHeightPercentSquareModule / 100
local FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio = FIntLuaAppTwoByOneTileGradientStartOpacityPercentModule / 100
local FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio = FIntLuaAppTwoByOneTileGradientEndOpacityPercentModule / 100
local XScale = FIntLuaAppTwoByOneTileGradientWidthPercentModule / 100

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseTwoByOneTileLayoutStyleModule (copy), ReactModule (copy), FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio (copy), FIntLuaAppTwoByOneTileLogoHeightPercentSquareModuleRatio (copy), Image (copy), NormalizeFontFaceFunction (copy), _Color3 (copy), FFlagLuaAppHomePageFirstImageLoadObserver (copy), XScale (copy), FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio (copy), FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio (copy), _Color3_1 (copy), GameTileThumbnailBadges (copy), FFlagLuaAppSponsoredTileBadgeContentPaddingModule (copy)
	local _UDim = UDim.new(0, UseTokensFunction().Radius.Medium)
	local UseTwoByOneTileLayoutStyleModuleResult = UseTwoByOneTileLayoutStyleModule()
	
	if p1.hiddenContent then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = p1.rootSize,
			LayoutOrder = p1.layoutOrder,
			ZIndex = p1.zIndex,
			ref = p1.rootRef
		}, {
			TwoByOneTileContainer = ReactModule.createElement("TextButton", {
				BackgroundTransparency = 1,
				Selectable = false,
				Size = p1.size or UDim2.fromScale(1, 1),
				ref = p1.tileRef,
				SelectionOrder = p1.selectionOrder
			}, { HiddenTileContent = p1.hiddenContent })
		})
	else
		local Number: number? = tonumber(p1.logoAspectRatio)
		local Number1: number = if Number and Number > 0 then Number else 1
		
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = p1.rootSize,
			LayoutOrder = p1.layoutOrder,
			ZIndex = p1.zIndex,
			ref = p1.rootRef
		}, {
			TwoByOneTileContainer = ReactModule.createElement("TextButton", {
				Size = p1.size or UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ref = p1.tileRef,
				SelectionOrder = p1.selectionOrder,
				[ReactModule.Event.TouchLongPress] = p1.onTouchLongPress,
				[ReactModule.Event.Activated] = p1.onActivated,
				[ReactModule.Event.SelectionGained] = p1.onSelectionGained,
				[ReactModule.Event.SelectionLost] = p1.onSelectionLost,
				[ReactModule.Change.GuiState] = p1.onGuiStateChanged
			}, {
				BackgroundImage = ReactModule.createElement("ImageLabel", {
					[ReactModule.Tag] = if FFlagLuaAppHomePageFirstImageLoadObserver then "observed-image" else nil,
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Image = p1.backgroundImage,
					ScaleType = Enum.ScaleType.Crop,
					ZIndex = 0
				}, {
					UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim })
				}),
				GradientOverlayLeft = ReactModule.createElement("Frame", {
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					ZIndex = 1,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 0, 1, 0),
					Size = UDim2.new(XScale, 0, 1, 0),
					BackgroundColor3 = _Color3
				}, {
					UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim }),
					UIGradientLeft = ReactModule.createElement("UIGradient", {
						Rotation = 0,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio),
							NumberSequenceKeypoint.new(1, FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio)
						}),
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, _Color3_1),
							ColorSequenceKeypoint.new(1, _Color3_1)
						})
					})
				}),
				GradientOverlayBottom = ReactModule.createElement("Frame", {
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					ZIndex = 1,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 0, 1, 0),
					Size = UDim2.new(1, 0, XScale, 0),
					BackgroundColor3 = _Color3
				}, {
					UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim }),
					UIGradientBottom = ReactModule.createElement("UIGradient", {
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio),
							NumberSequenceKeypoint.new(1, FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio)
						}),
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, _Color3_1),
							ColorSequenceKeypoint.new(1, _Color3_1)
						})
					})
				}),
				TileBadge = p1.tileBadges and ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ZIndex = 2,
					Size = UDim2.fromScale(1, 1)
				}, {
					Badge = ReactModule.createElement(GameTileThumbnailBadges, {
						tileBadgesByPosition = p1.tileBadges,
						padding = if FFlagLuaAppSponsoredTileBadgeContentPaddingModule then UseTwoByOneTileLayoutStyleModuleResult.leftAndRightPadding else nil
					})
				}),
				ContentOverlay = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ZIndex = 3,
					Size = UDim2.fromScale(1, 1)
				}, {
					UIPadding = ReactModule.createElement("UIPadding", {
						PaddingLeft = UDim.new(0, UseTwoByOneTileLayoutStyleModuleResult.leftAndRightPadding),
						PaddingRight = UDim.new(0, UseTwoByOneTileLayoutStyleModuleResult.leftAndRightPadding),
						PaddingTop = UDim.new(0, UseTwoByOneTileLayoutStyleModuleResult.topAndBottomPadding),
						PaddingBottom = UDim.new(0, UseTwoByOneTileLayoutStyleModuleResult.topAndBottomPadding)
					}),
					Logo = p1.logoImageAssetId and ReactModule.createElement(Image, {
						Position = UDim2.fromScale(1, 0),
						AnchorPoint = Vector2.new(1, 0),
						Image = "rbxassetid://" .. tostring(p1.logoImageAssetId),
						Size = UDim2.fromScale(1, if Number1 == 3 then FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio else FIntLuaAppTwoByOneTileLogoHeightPercentSquareModuleRatio),
						aspectRatio = Number1
					}),
					HeaderFrame = ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						Position = UDim2.fromScale(0, 0.47),
						AnchorPoint = Vector2.new(0, 0.5)
					}, {
						UIListLayout = ReactModule.createElement("UIListLayout", {
							FillDirection = Enum.FillDirection.Vertical,
							SortOrder = Enum.SortOrder.LayoutOrder,
							Padding = UDim.new(0, UseTwoByOneTileLayoutStyleModuleResult.textGap)
						}),
						Headline = ReactModule.createElement("TextLabel", {
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							TextWrapped = true,
							Size = UDim2.fromScale(1, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							Text = p1.headline or "",
							FontFace = NormalizeFontFaceFunction(UseTwoByOneTileLayoutStyleModuleResult.headlineTypography.Font),
							TextSize = UseTwoByOneTileLayoutStyleModuleResult.headlineTypography.FontSize,
							TextColor3 = _Color3,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top
						}),
						Subtitle = ReactModule.createElement("TextLabel", {
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							TextWrapped = true,
							Size = UDim2.fromScale(1, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							Text = p1.subtitle or "",
							FontFace = NormalizeFontFaceFunction(UseTwoByOneTileLayoutStyleModuleResult.subtitleTypography.Font),
							TextSize = UseTwoByOneTileLayoutStyleModuleResult.subtitleTypography.FontSize,
							TextColor3 = _Color3,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top
						})
					}),
					Cta = p1.cta,
					Footnote = p1.footnote
				}),
				OverflowMenu = p1.overflowMenu
			})
		})
	end
end