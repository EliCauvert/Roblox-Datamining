local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ButtonModule = require(Foundation.Components.Button)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local IconButtonModule = require(Foundation.Components.IconButton)
local OrientationModule = require(Foundation.Enums.Orientation)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local DevAssertModule = require(Foundation.Utility.devAssert)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	maxButtonCount = 3,
	testId = "--foundation-button-group",
	orientation = OrientationModule.Horizontal,
	size = require(Foundation.Enums.InputSize).Medium
}
local config1 = {
	[ButtonVariantModule.Standard] = ButtonVariantModule.Standard,
	[ButtonVariantModule.Emphasis] = ButtonVariantModule.Emphasis,
	[ButtonVariantModule.SoftEmphasis] = ButtonVariantModule.SoftEmphasis,
	[ButtonVariantModule.Utility] = ButtonVariantModule.Utility,
	[ButtonVariantModule.Alert] = ButtonVariantModule.Alert
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), DevAssertModule (copy), OrientationModule (copy), FillBehaviorModule (copy), ReactModule (copy), IconButtonModule (copy), config1 (copy), ButtonModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	DevAssertModule(#WithDefaultsModuleResult.buttons <= WithDefaultsModuleResult.maxButtonCount, `ButtonGroup: a maximum of {WithDefaultsModuleResult.maxButtonCount} buttons is supported, got {#WithDefaultsModuleResult.buttons}.`)
	local IsOrientationMatch = WithDefaultsModuleResult.orientation == OrientationModule.Vertical
	local IsOrientationMatch1: boolean = IsOrientationMatch or WithDefaultsModuleResult.fillBehavior == FillBehaviorModule.Fill
	local Fill = if IsOrientationMatch or not IsOrientationMatch1 then nil else FillBehaviorModule.Fill
	local Elements = {}
	
	for LayoutOrder, button in WithDefaultsModuleResult.buttons do
		local Text: string = `{LayoutOrder}-{button.text}`
		
		if (button.kind or "Button") == "IconButton" then
			DevAssertModule(button.icon ~= nil, `ButtonGroup: icon is required for IconButton items (index {LayoutOrder}).`)
			Elements[Text] = ReactModule.createElement(IconButtonModule, {
				icon = button.icon,
				onActivated = button.onActivated,
				variant = if button.variant then config1[button.variant] else nil,
				isDisabled = button.isDisabled,
				isCircular = button.isCircular,
				inputDelay = button.inputDelay,
				ref = button.ref,
				size = WithDefaultsModuleResult.size,
				LayoutOrder = LayoutOrder,
				testId = button.testId or `{WithDefaultsModuleResult.testId}--button-{LayoutOrder}`
			})
		else
			Elements[Text] = ReactModule.createElement(ButtonModule, {
				text = button.text,
				onActivated = button.onActivated,
				variant = button.variant,
				isDisabled = button.isDisabled,
				isLoading = button.isLoading,
				icon = if typeof(button.icon) == "string" then button.icon else nil,
				inputDelay = button.inputDelay,
				ref = button.ref,
				size = WithDefaultsModuleResult.size,
				fillBehavior = Fill,
				LayoutOrder = LayoutOrder,
				testId = button.testId or `{WithDefaultsModuleResult.testId}--button-{LayoutOrder}`
			})
		end
	end
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = {
			["gap-small"] = true,
			["col flex-x-fill"] = IsOrientationMatch,
			row = not IsOrientationMatch and IsOrientationMatch1,
			["row wrap"] = not IsOrientationMatch and not IsOrientationMatch1,
			["size-full-0 auto-y"] = IsOrientationMatch1,
			["auto-xy"] = not IsOrientationMatch1
		},
		ref = Ref
	}), Elements)
end))