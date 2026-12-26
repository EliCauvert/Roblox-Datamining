-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local Menu = FoundationModule.Menu
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local SelectionBehaviorInfo = {
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop
}

return {
	Menu = function(Frame)
		-- upvalues: UseLocalizationFunction (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy), Menu (copy), SelectionBehaviorInfo (copy), InputSize (copy)
		local UseLocalizationResult = UseLocalizationFunction({
			WhyThisAd = "CoreScripts.Ads.Label.WhyThisAd",
			ReportAd = "CoreScripts.Ads.Label.ReportAd"
		})
		local UseFocusRootResult = UseFocusRootFunction({
			isAutoFocusRoot = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
			isFocusable = Frame.isOpen
		})
		local Copy = table.clone(Frame.leadingItems or {})
		table.insert(Copy, {
			id = "WhyThisAd",
			icon = "circle-i",
			text = UseLocalizationResult.WhyThisAd
		})
		table.insert(Copy, {
			id = "ReportAd",
			icon = "flag",
			text = UseLocalizationResult.ReportAd
		})
		
		return ReactModule.createElement(Menu, {
			LayoutOrder = Frame.LayoutOrder,
			ref = UseFocusRootResult,
			selectionGroup = SelectionBehaviorInfo,
			isOpen = Frame.isOpen,
			items = Copy,
			size = InputSize.Large,
			side = Frame.side,
			align = Frame.align,
			onPressedOutside = Frame.onClose,
			onActivated = function(p1)
				-- upvalues: Frame (copy)
				if p1 == "WhyThisAd" or p1 == "ReportAd" then
					Frame.onOpenOverlay(p1)
					
					return
				end
				if typeof(p1) == "string" and Frame.onLeadingItemActivated then
					Frame.onLeadingItemActivated(p1)
				end
			end
		}, Frame.children)
	end,
	Backdrop = function(p1)
		-- upvalues: ReactModule (copy), View (copy), StateLayerAffordance (copy)
		return ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = 4,
			testId = p1.testId,
			onActivated = p1.onClose,
			stateLayer = { affordance = StateLayerAffordance.None },
			selection = { Selectable = false }
		})
	end
}