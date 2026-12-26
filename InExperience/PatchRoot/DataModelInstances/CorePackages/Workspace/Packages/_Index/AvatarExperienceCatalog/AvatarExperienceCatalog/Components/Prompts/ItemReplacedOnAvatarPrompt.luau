-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local BuilderIconsModule = require(Parent.BuilderIcons)
local RoactNavigationModule = require(Parent.RoactNavigation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local WithMappedNavigationParamsFunction = require(Parent.AvatarExperienceNavigation).withMappedNavigationParams
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local AXPartialPageModal = AvatarExperienceCommonModule.Components.AXPartialPageModal
local CatalogItemCard = AvatarExperienceCommonModule.Components.CatalogItemCard.CatalogItemCard
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local IconSize = FoundationModule.Enums.IconSize

local function v14(ItemId, ThumbType): string --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
	return `rbxthumb://type={ThumbType}&id={ItemId}&w=150&h=150`
end

return (WithMappedNavigationParamsFunction(function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), RoactNavigationModule (copy), View (copy), CatalogItemCard (copy), ItemCardThumbnail (copy), FoundationModule (copy), BuilderIconsModule (copy), IconSize (copy), Text (copy), AXPartialPageModal (copy), ButtonVariant (copy), InputSize (copy), v14 (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		confirmButtonText = "CommonUI.Controls.Action.OK",
		titleText = "Feature.Catalog.Title.Checkout.ItemReplacedOnAvatarTitle",
		bodyText = "Feature.Catalog.Label.Checkout.ItemReplacedOnAvatarBody"
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), RoactNavigationModule (upval)
		p1.navigation.dispatch(RoactNavigationModule.Actions.back(nil))
	end, { p1.navigation })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), p1 (copy)
		UseResult()
		p1.onConfirm()
	end, { p1.onConfirm, UseResult })
	
	return ReactModule.createElement(AXPartialPageModal, {
		onBackgroundPress = UseResult1,
		buttonStackProps = {
			rowLayout = false,
			buttons = {
				{
					props = {
						onActivated = UseResult1,
						text = UseLocalizationResult.confirmButtonText,
						variant = ButtonVariant.Standard,
						size = InputSize.Medium
					}
				}
			}
		}
	}, ((function()
		-- upvalues: ReactModule (upval), View (upval), CatalogItemCard (upval), ItemCardThumbnail (upval), p1 (copy), FoundationModule (upval), BuilderIconsModule (upval), IconSize (upval), Text (upval), UseLocalizationResult (copy), v14 (upval)
		return {
			ViewFrame = ReactModule.createElement(View, {
				tag = "auto-y size-full-0 padding-bottom-xxlarge col align-x-left align-y-top"
			}, {
				GraphicContainer = ReactModule.createElement(View, {
					tag = "row size-full-0 auto-y align-x-center padding-bottom-xxlarge",
					LayoutOrder = 1
				}, {
					BeforeItem = ReactModule.createElement(CatalogItemCard, {
						LayoutOrder = 1,
						Selectable = false,
						AutomaticSize = Enum.AutomaticSize.XY,
						presentationSlot = ReactModule.createElement(View, { Size = UDim2.fromOffset(80, 80) }, ReactModule.createElement(ItemCardThumbnail, { url = v14(p1.beforeItem.itemId, p1.beforeItem.thumbType) }))
					}),
					ReplaceIcon = ReactModule.createElement(View, {
						LayoutOrder = 2,
						tag = "row auto-x auto-y align-x-center align-y-center",
						Size = UDim2.fromOffset(60, 80)
					}, ReactModule.createElement(FoundationModule.Icon, {
						name = BuilderIconsModule.Icon.TwoArrowsSpinClockwise,
						size = IconSize.Large,
						variant = BuilderIconsModule.IconVariant.Regular
					})),
					AfterItem = ReactModule.createElement(CatalogItemCard, {
						LayoutOrder = 3,
						Selectable = false,
						AutomaticSize = Enum.AutomaticSize.XY,
						presentationSlot = ReactModule.createElement(View, { Size = UDim2.fromOffset(80, 80) }, ReactModule.createElement(ItemCardThumbnail, { url = v14(p1.afterItem.itemId, p1.afterItem.thumbType) }))
					})
				}),
				PromptBodyTitle = ReactModule.createElement(Text, {
					tag = "auto-xy padding-bottom-small padding-top-large text-align-x-left text-heading-small text-wrap",
					LayoutOrder = 2,
					Text = UseLocalizationResult.titleText
				}),
				PromptBodyText = ReactModule.createElement(Text, {
					tag = "auto-xy text-align-x-left text-truncate-end text-body-large text-wrap",
					LayoutOrder = 3,
					Text = UseLocalizationResult.bodyText
				})
			})
		}
	end)()))
end))