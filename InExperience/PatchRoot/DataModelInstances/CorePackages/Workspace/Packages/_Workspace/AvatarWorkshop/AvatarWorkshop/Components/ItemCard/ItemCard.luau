-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local IconSize = FoundationModule.Enums.IconSize
local IconVariant = FoundationModule.Enums.IconVariant
local InputSize = FoundationModule.Enums.InputSize
local Image = FoundationModule.Image
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local CornerModule = require(AvatarWorkshop.Enums.Corner)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local FFlagAXAvatarWorkshopOutfitBackgroundsModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TileShapeModule = require(AvatarWorkshop.Constants.TileShape)
local Character = utf8.char(57344)
local SquareAspect = TileShapeModule.SQUARE_ASPECT
local TallAspect = TileShapeModule.TALL_ASPECT
local Map = {
	[CornerModule.TopLeft] = "position-top-left anchor-top-left",
	[CornerModule.TopRight] = "position-top-right anchor-top-right",
	[CornerModule.BottomLeft] = "position-bottom-left anchor-bottom-left",
	[CornerModule.BottomRight] = "position-bottom-right anchor-bottom-right"
}

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), Character (copy), TallAspect (copy), SquareAspect (copy), ReactModule (copy), FoundationModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), Map (copy), IconVariant (copy), IconSize (copy), StateLayerAffordance (copy), Image (copy), TileShapeModule (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (copy), FillBehavior (copy), InputSize (copy), ButtonVariant (copy)
	local UseLocalizationResult = UseLocalizationFunction({ detailsText = "Feature.Avatar.Label.DetailsButton" })
	local Text = if Frame.username and Frame.hasVerifiedBadge then `{Frame.username}{Character}` else Frame.username
	local TallAspect1 = if Frame.tileShape == "Tall" then TallAspect elseif Frame.vertical then 0.8 else SquareAspect
	local HasTitle: boolean = Frame.title ~= nil or Text ~= nil or Frame.price ~= nil
	local CornerIcons = Frame.cornerIcons
	local Elements = nil
	
	if CornerIcons then
		Elements = {}
		
		for _, CornerIcon in CornerIcons do
			Elements[CornerIcon.corner] = ReactModule.createElement(FoundationModule.View, {
				tag = if FFlagAvatarWorkshopCompatibilityWarningsModule then `auto-xy padding-xsmall {Map[CornerIcon.corner]}` else `auto-xy padding-xsmall radius-circle bg-over-media-200 {Map[CornerIcon.corner]}`,
				testId = CornerIcon.testId
			}, {
				Icon = ReactModule.createElement(FoundationModule.Icon, {
					tag = if FFlagAvatarWorkshopCompatibilityWarningsModule then "content-emphasis" else nil,
					name = CornerIcon.name,
					variant = CornerIcon.variant or IconVariant.Regular,
					size = IconSize.XSmall
				})
			})
		end
	end
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full", LayoutOrder = Frame.LayoutOrder }, {
		Card = ReactModule.createElement(FoundationModule.View, {
			tag = "col gap-small size-full-0 auto-y",
			onActivated = Frame.onActivated,
			stateLayer = { affordance = StateLayerAffordance.None }
		}, {
			Thumbnail = ReactModule.createElement(Image, {
				LayoutOrder = 1,
				tag = {
					["radius-medium clip bg-shift-200"] = true,
					["stroke-system-contrast"] = Frame.isSelected
				},
				aspectRatio = {
					AspectRatio = TallAspect1,
					AspectType = Enum.AspectType.FitWithinMaxSize,
					DominantAxis = Enum.DominantAxis.Width
				},
				Size = UDim2.new(1, 0, 0, TileShapeModule.MAX_THUMBNAIL_HEIGHT),
				ScaleType = Enum.ScaleType.Crop,
				Image = if FFlagAXAvatarWorkshopOutfitBackgroundsModule and Frame.backgroundImage then Frame.backgroundImage else Frame.image,
				testId = if FFlagAXAvatarWorkshopOutfitBackgroundsModule and Frame.backgroundImage then "--avatar-workshop-itemcard-background" else nil
			}, {
				Foreground = if FFlagAXAvatarWorkshopOutfitBackgroundsModule and Frame.backgroundImage then ReactModule.createElement(Image, {
					tag = "size-full",
					ZIndex = 0,
					ScaleType = Enum.ScaleType.Crop,
					Image = Frame.image
				}) else nil,
				DetailsOverlay = if Frame.showDetails then ReactModule.createElement(FoundationModule.View, { tag = "size-full padding-xxsmall" }, {
					DetailsButton = ReactModule.createElement(FoundationModule.Button, {
						AnchorPoint = Vector2.new(0.5, 1),
						Position = UDim2.fromScale(0.5, 1),
						fillBehavior = FillBehavior.Fill,
						size = InputSize.XSmall,
						text = UseLocalizationResult.detailsText,
						variant = ButtonVariant.OverMedia,
						onActivated = Frame.onDetailsActivated or function() end
					})
				}) else nil
			}),
			Content = if HasTitle then ReactModule.createElement(FoundationModule.View, {
				tag = "col gap-xsmall size-full-0 auto-y",
				LayoutOrder = 2
			}, {
				Title = if Frame.title == nil then nil else ReactModule.createElement(FoundationModule.Text, {
					tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis",
					LayoutOrder = 1,
					Text = Frame.title
				}),
				Username = if Text == nil then nil else ReactModule.createElement(FoundationModule.Text, {
					tag = "size-full-0 auto-y text-body-medium text-align-x-left text-truncate-end",
					LayoutOrder = 2,
					Text = Text
				}),
				Price = if Frame.price == nil then nil else ReactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center gap-xxsmall size-full-0 auto-y",
					LayoutOrder = 3
				}, {
					Icon = ReactModule.createElement(FoundationModule.Icon, {
						tag = "content-emphasis",
						name = "robux",
						LayoutOrder = 1,
						size = IconSize.Small
					}),
					Amount = ReactModule.createElement(FoundationModule.Text, {
						tag = "auto-xy padding-x-xsmall text-body-medium text-align-x-left content-emphasis",
						LayoutOrder = 2,
						Text = tostring(Frame.price)
					})
				})
			}) else nil
		}),
		CornerIcons = if CornerIcons and #CornerIcons > 0 then ReactModule.createElement(FoundationModule.View, { tag = "size-full padding-xsmall", ZIndex = 2 }, Elements) else nil
	})
end