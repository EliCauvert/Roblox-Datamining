local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Image = FoundationModule.Image
local UseTokensFunction = FoundationModule.Hooks.useTokens
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local GameTileThumbnailBadges = require(Parent.GameTile).GameTileThumbnailBadges
local FFlagLuaAppSponsoredTileBadgeContentPaddingModule = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local UseOneByTwoTileLayoutStyleModule = require(SponsoredTiles.useOneByTwoTileLayoutStyle)
local FIntLuaAppOneByTwoTileLogoWidthPercentSquareModule: number = require(SponsoredTiles.Flags.FIntLuaAppOneByTwoTileLogoWidthPercentSquare)
local FIntLuaAppOneByTwoTileGradientBottomTransparencyPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppOneByTwoTileGradientBottomTransparencyPercent)
local FIntLuaAppOneByTwoTileGradientTopTransparencyPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppOneByTwoTileGradientTopTransparencyPercent)
local FIntLuaAppOneByTwoTileGradientBottomHeightPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppOneByTwoTileGradientBottomHeightPercent)
local FIntLuaAppOneByTwoTileLogoWidthPercentLandscapeModuleRatio = require(SponsoredTiles.Flags.FIntLuaAppOneByTwoTileLogoWidthPercentLandscape) / 100
local FIntLuaAppOneByTwoTileLogoWidthPercentSquareModuleRatio = FIntLuaAppOneByTwoTileLogoWidthPercentSquareModule / 100
local FIntLuaAppOneByTwoTileGradientBottomTransparencyPercentModuleRatio = FIntLuaAppOneByTwoTileGradientBottomTransparencyPercentModule / 100
local FIntLuaAppOneByTwoTileGradientTopTransparencyPercentModuleRatio = FIntLuaAppOneByTwoTileGradientTopTransparencyPercentModule / 100
local FIntLuaAppOneByTwoTileGradientBottomHeightPercentModuleRatio = FIntLuaAppOneByTwoTileGradientBottomHeightPercentModule / 100

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseOneByTwoTileLayoutStyleModule (copy), FIntLuaAppOneByTwoTileLogoWidthPercentLandscapeModuleRatio (copy), FIntLuaAppOneByTwoTileLogoWidthPercentSquareModuleRatio (copy), ReactModule (copy), FIntLuaAppOneByTwoTileGradientTopTransparencyPercentModuleRatio (copy), FIntLuaAppOneByTwoTileGradientBottomHeightPercentModuleRatio (copy), FIntLuaAppOneByTwoTileGradientBottomTransparencyPercentModuleRatio (copy), GameTileThumbnailBadges (copy), FFlagLuaAppSponsoredTileBadgeContentPaddingModule (copy), Image (copy), NormalizeFontFaceFunction (copy)
	local UseTokensResult = UseTokensFunction()
	local UseOneByTwoTileLayoutStyleModuleResult = UseOneByTwoTileLayoutStyleModule()
	local Padding: number = UseOneByTwoTileLayoutStyleModuleResult.padding
	local HasFootnote = p1.footnote ~= nil
	local Number: number? = tonumber(p1.logoAspectRatio)
	local Number1: number = if Number and Number > 0 then Number else 1
	local FIntLuaAppOneByTwoTileLogoWidthPercentLandscapeModuleRatio1 = if Number1 == 3 then FIntLuaAppOneByTwoTileLogoWidthPercentLandscapeModuleRatio else FIntLuaAppOneByTwoTileLogoWidthPercentSquareModuleRatio
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = p1.rootSize,
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		ref = p1.rootRef
	}, {
		Container = ReactModule.createElement("TextButton", {
			ref = p1.tileRef,
			Size = p1.size or UDim2.fromScale(1, 1),
			BackgroundColor3 = UseTokensResult.Color.Surface.Surface_100.Color3,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Text = "",
			AutoButtonColor = false,
			SelectionOrder = p1.selectionOrder,
			[ReactModule.Event.Activated] = p1.onActivated,
			[ReactModule.Event.TouchLongPress] = p1.onTouchLongPress,
			[ReactModule.Event.SelectionGained] = p1.onSelectionGained,
			[ReactModule.Event.SelectionLost] = p1.onSelectionLost,
			[ReactModule.Change.GuiState] = p1.onGuiStateChanged
		}, {
			UICorner = ReactModule.createElement("UICorner", {
				CornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
			}),
			Video = p1.media,
			GradientOverlayBottom = ReactModule.createElement("Frame", {
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				ZIndex = 1,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = UseTokensResult.Color.Extended.Black.Black_100.Color3
			}, {
				UICorner = ReactModule.createElement("UICorner", {
					CornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
				}),
				UIGradientBottom = ReactModule.createElement("UIGradient", {
					Rotation = 90,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, FIntLuaAppOneByTwoTileGradientTopTransparencyPercentModuleRatio),
						NumberSequenceKeypoint.new(1 - FIntLuaAppOneByTwoTileGradientBottomHeightPercentModuleRatio, FIntLuaAppOneByTwoTileGradientTopTransparencyPercentModuleRatio),
						NumberSequenceKeypoint.new(1, FIntLuaAppOneByTwoTileGradientBottomTransparencyPercentModuleRatio)
					})
				})
			}),
			TileBadge = if p1.tileBadges then ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ZIndex = 2,
				Size = UDim2.fromScale(1, 1)
			}, {
				Badge = ReactModule.createElement(GameTileThumbnailBadges, {
					tileBadgesByPosition = p1.tileBadges,
					padding = if FFlagLuaAppSponsoredTileBadgeContentPaddingModule then Padding else nil
				})
			}) else nil,
			Logo = if p1.logoImageAssetId then ReactModule.createElement(Image, {
				tag = "anchor-top-right",
				ZIndex = 2,
				Image = `rbxassetid://{p1.logoImageAssetId}`,
				Position = UDim2.new(1, -UseTokensResult.Padding.Medium, 0, UseTokensResult.Padding.Medium),
				Size = UDim2.fromScale(FIntLuaAppOneByTwoTileLogoWidthPercentLandscapeModuleRatio1, 1),
				aspectRatio = Number1
			}) else nil,
			OverflowMenu = p1.overflowMenu,
			BottomStack = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 2,
				Size = UDim2.new(1, -2 * Padding, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Position = UDim2.new(0, Padding, 1, -Padding),
				AnchorPoint = Vector2.new(0, 1)
			}, {
				UIListLayout = ReactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Left,
					Padding = UDim.new(0, if HasFootnote then UseTokensResult.Gap.Medium else Padding)
				}),
				TextStack = ReactModule.createElement("Frame", {
					LayoutOrder = 1,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}, {
					UIPadding = if HasFootnote then ReactModule.createElement("UIPadding", {
						PaddingBottom = UDim.new(0, Padding - UseTokensResult.Gap.Medium)
					}) else nil,
					UIListLayout = ReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						Padding = UDim.new(0, UseOneByTwoTileLayoutStyleModuleResult.textGap)
					}),
					Headline = if p1.headline then ReactModule.createElement("TextLabel", {
						LayoutOrder = 1,
						BackgroundTransparency = 1,
						TextWrapped = true,
						Size = UDim2.new(1, 0, 0, 2 * UseOneByTwoTileLayoutStyleModuleResult.headlineLineHeight),
						Text = p1.headline,
						FontFace = NormalizeFontFaceFunction(UseOneByTwoTileLayoutStyleModuleResult.headlineTypography.Font),
						LineHeight = UseOneByTwoTileLayoutStyleModuleResult.headlineTypography.LineHeight,
						TextSize = UseOneByTwoTileLayoutStyleModuleResult.headlineTypography.FontSize,
						TextColor3 = UseTokensResult.LightMode.ActionOverMedia.Foreground.Color3,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Bottom,
						TextTruncate = Enum.TextTruncate.AtEnd
					}) else nil,
					Subtitle = if p1.subtitle then ReactModule.createElement("TextLabel", {
						LayoutOrder = 2,
						BackgroundTransparency = 1,
						TextWrapped = false,
						Size = UDim2.new(1, 0, 0, UseOneByTwoTileLayoutStyleModuleResult.subtitleLineHeight),
						Text = p1.subtitle,
						FontFace = NormalizeFontFaceFunction(UseOneByTwoTileLayoutStyleModuleResult.subtitleTypography.Font),
						LineHeight = UseOneByTwoTileLayoutStyleModuleResult.subtitleTypography.LineHeight,
						TextSize = UseOneByTwoTileLayoutStyleModuleResult.subtitleTypography.FontSize,
						TextColor3 = UseTokensResult.LightMode.ActionOverMedia.Foreground.Color3,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						TextTruncate = Enum.TextTruncate.AtEnd
					}) else nil
				}),
				CtaButton = p1.cta,
				FootnoteLabel = p1.footnote
			})
		})
	})
end