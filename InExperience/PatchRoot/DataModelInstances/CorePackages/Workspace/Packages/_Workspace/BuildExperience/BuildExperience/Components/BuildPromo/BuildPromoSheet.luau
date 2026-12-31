local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local GuiService = game:GetService("GuiService")
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local BuildPromoHeroModule = require(script.Parent.BuildPromoHero)
local Badge = FoundationModule.Badge
local Button = FoundationModule.Button
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local BadgeShape = FoundationModule.Enums.BadgeShape
local BadgeSize = FoundationModule.Enums.BadgeSize
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FoundationModule (copy), GuiService (copy), ReactModule (copy), Sheet (copy), View (copy), BuildPromoHeroModule (copy), Badge (copy), BadgeVariant (copy), BadgeShape (copy), BadgeSize (copy), Text (copy), Button (copy), InputSize (copy), ButtonVariant (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		title = LocalizationStringsModule.PROMO_SHEET_TITLE,
		body = LocalizationStringsModule.PROMO_SHEET_BODY,
		cta = LocalizationStringsModule.PROMO_SHEET_CTA,
		viewBoost = LocalizationStringsModule.PROMO_SHEET_VIEW_BOOST,
		endsOn = if p1.endDateText == nil then nil else {
			LocalizationStringsModule.PROMO_SHEET_ENDS_ON,
			date = p1.endDateText
		}
	})
	local Title = UseLocalizationResult.title
	local Body = UseLocalizationResult.body
	local Cta = UseLocalizationResult.cta
	local ViewBoost = UseLocalizationResult.viewBoost
	local EndsOn = UseLocalizationResult.endsOn
	local TestId = p1.testId or "build-promo-sheet"
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsNotViewportDisplaySizeMatch = GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small
	local _UDim = UDim.new(0, UseTokensResult.Padding.XLarge - UseTokensResult.Margin.Small)
	local Padding = {
		top = UDim.new(0, UseTokensResult.Padding.Medium - UseTokensResult.Padding.Small - UseTokensResult.Margin.Small),
		bottom = _UDim,
		left = _UDim,
		right = _UDim
	}
	
	return if p1.isOpen then ReactModule.createElement(Sheet.Root, {
		isOpen = true,
		preferCenterSheet = true,
		ref = p1.focusRootRef,
		onClose = p1.onClose,
		testId = TestId
	}, {
		Header = ReactModule.createElement("Folder", nil, {
			Inset = ReactModule.createElement(View, {
				ZIndex = 3,
				tag = "size-full-0 auto-y padding-right-small padding-top-medium"
			}, {
				Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = p1.showCloseButton ~= false })
			})
		}),
		Hero = ReactModule.createElement(Sheet.FullBleed, {
			media = "",
			height = UDim.new(0, BuildPromoHeroModule.getHeight(UseTokensResult))
		}, {
			Band = ReactModule.createElement(BuildPromoHeroModule.BuildPromoHero, { testId = `{TestId}-hero` })
		}),
		Content = ReactModule.createElement(Sheet.Content, { isContentFullBleed = true }, {
			Copy = ReactModule.createElement(View, {
				tag = "col gap-small size-full-0 auto-y padding-x-xlarge"
			}, {
				Heading = ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = "col gap-xsmall size-full-0 auto-y"
				}, {
					EndsOn = if EndsOn == nil then nil else ReactModule.createElement(Badge, {
						LayoutOrder = 1,
						text = EndsOn,
						variant = BadgeVariant.Standard,
						shape = BadgeShape.Box,
						size = BadgeSize.Small,
						testId = `{TestId}-ends`
					}),
					Title = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						Text = Title,
						tag = {
							["size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis"] = IsNotViewportDisplaySizeMatch,
							["size-full-0 auto-y text-heading-large text-wrap text-align-x-left content-emphasis"] = not IsNotViewportDisplaySizeMatch
						},
						testId = `{TestId}-title`
					})
				}),
				Body = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
					Text = Body,
					testId = `{TestId}-body`
				})
			})
		}),
		Actions = ReactModule.createElement(Sheet.Actions, nil, {
			Inset = ReactModule.createElement(View, { tag = "size-full-0 auto-y", padding = Padding }, {
				Buttons = ReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, {
					Primary = ReactModule.createElement(Button, {
						LayoutOrder = 1,
						text = Cta,
						size = InputSize.Medium,
						variant = ButtonVariant.Emphasis,
						width = UDim.new(1, 0),
						onActivated = p1.onPrimaryAction,
						testId = `{TestId}-cta`
					}),
					ViewBoost = ReactModule.createElement(Button, {
						LayoutOrder = 2,
						text = ViewBoost,
						size = InputSize.Medium,
						variant = ButtonVariant.Standard,
						width = UDim.new(1, 0),
						onActivated = p1.onViewBoost,
						testId = `{TestId}-view-boost`
					})
				})
			})
		})
	}) else nil
end