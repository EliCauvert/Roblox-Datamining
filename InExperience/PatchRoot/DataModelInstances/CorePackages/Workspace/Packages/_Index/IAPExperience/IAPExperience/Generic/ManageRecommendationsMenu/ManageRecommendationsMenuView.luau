-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local BuilderIconsModule = require(Parent.BuilderIcons)
local _ = require(Parent.ReactFocusNavigation)
local FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellMenuFocusNavigation)
local FocusNavigationUtilsModule = if FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule then require(Parent.FocusNavigationUtils) else nil
local InputHandlersModule = if FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule then require(Parent.InputHandlers) else nil
local IconButton = FoundationModule.IconButton
local Menu = FoundationModule.Menu
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local Map = if FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule then {
	[Enum.KeyCode.ButtonB] = FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack
} else nil

return function(p1)
	-- upvalues: FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule (copy), ReactModule (copy), FocusNavigationUtilsModule (copy), InputHandlersModule (copy), Map (copy), BuilderIconsModule (copy), Menu (copy), PopoverAlign (copy), PopoverSide (copy), InputSize (copy), IconButton (copy), ButtonVariant (copy)
	local UseFocusRootResult = nil
	
	if FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule then
		local OnDismissFunction = p1.onDismiss
		UseFocusRootResult = FocusNavigationUtilsModule.useFocusRoot({
			isAutoFocusRoot = true,
			surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
			isFocusable = p1.isOpen,
			eventMap = Map,
			eventHandlers = ReactModule.useMemo(function()
				-- upvalues: FocusNavigationUtilsModule (upval), InputHandlersModule (upval), OnDismissFunction (copy)
				return {
					[FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack] = {
						handler = InputHandlersModule.onRelease(function(p2)
							-- upvalues: OnDismissFunction (upval)
							OnDismissFunction()
							p2:cancel()
						end)
					}
				}
			end, { OnDismissFunction })
		})
	end
	return ReactModule.createElement(Menu, {
		testId = "ManageRecommendationsMenuView",
		align = PopoverAlign.End,
		items = {
			{
				id = "manage-recommendations",
				icon = BuilderIconsModule.Icon.Gear,
				text = p1.label,
				onActivated = p1.onItemActivated
			}
		},
		isOpen = p1.isOpen,
		onPressedOutside = p1.onDismiss,
		side = PopoverSide.Bottom,
		size = InputSize.Medium,
		ref = if FFlagPurchasePromptVLOPUpsellMenuFocusNavigationModule then UseFocusRootResult else nil
	}, {
		Anchor = ReactModule.createElement(IconButton, {
			testId = "ManageRecommendationsMenuView-trigger",
			icon = BuilderIconsModule.Icon.ThreeDotsHorizontal,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			onActivated = p1.onTriggerActivated,
			ref = p1.triggerRef
		})
	})
end