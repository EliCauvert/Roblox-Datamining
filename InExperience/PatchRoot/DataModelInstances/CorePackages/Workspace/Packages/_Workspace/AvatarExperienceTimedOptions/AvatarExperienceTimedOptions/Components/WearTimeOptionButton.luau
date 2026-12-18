local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local _ = require(Parent.AvatarExperienceCommon)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Text = FoundationModule.Text
local Enums = FoundationModule.Enums

return (ReactModule.forwardRef(function(p1, _)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), FoundationModule (copy), Enums (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		infinite = "Feature.Durables.ItemDetails.WearTimeOptions.Button.Infinite",
		xDay = {
			"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDay",
			num = p1.option.days
		},
		xDays = {
			"Feature.Durables.ItemDetails.WearTimeOptions.Button.XDays",
			num = p1.option.days
		}
	})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = {
			["row align-y-center gap-small padding-medium radius-medium stroke-standard"] = true,
			["stroke-thick"] = p1.option.selected,
			["stroke-system-contrast"] = p1.option.selected,
			["stroke-emphasis"] = not p1.option.selected
		},
		onActivated = p1.onActivated,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, UseTokensResult.Size.Size_1000),
		stateLayer = { affordance = Enums.StateLayerAffordance.None },
		selection = { Selectable = true }
	}, {
		DaysLabel = ReactModule.createElement(Text, {
			tag = "auto-xy text-title-small content-emphasis",
			LayoutOrder = 1,
			Text = if p1.option.days == 0 then UseLocalizationResult.infinite elseif p1.option.days == 1 then UseLocalizationResult.xDay else UseLocalizationResult.xDays,
			selection = { Selectable = false }
		}),
		PriceTag = ReactModule.createElement(FoundationModule.View, {
			tag = "row align-y-center gap-xsmall auto-xy",
			LayoutOrder = 2
		}, {
			RobuxIcon = ReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 1,
				name = Enums.IconName.Robux,
				variant = Enums.IconVariant.Filled,
				size = Enums.IconSize.XSmall
			}),
			PriceLabel = ReactModule.createElement(Text, {
				tag = "auto-xy text-body-small",
				LayoutOrder = 2,
				Text = tostring(p1.option.price),
				selection = { Selectable = false }
			})
		})
	})
end))