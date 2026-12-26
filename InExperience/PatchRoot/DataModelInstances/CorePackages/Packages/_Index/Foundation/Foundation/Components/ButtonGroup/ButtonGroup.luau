-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ButtonModule = require(Foundation.Components.Button)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local IconButtonModule = require(Foundation.Components.IconButton)
local InputSizeModule = require(Foundation.Enums.InputSize)
local OrientationModule = require(Foundation.Enums.Orientation)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local DevAssertModule = require(Foundation.Utility.devAssert)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	maxButtonCount = 3,
	testId = "--foundation-button-group",
	orientation = OrientationModule.Horizontal,
	size = InputSizeModule.Medium
}
local Map = {
	[ButtonVariantModule.Standard] = ButtonVariantModule.Standard,
	[ButtonVariantModule.Emphasis] = ButtonVariantModule.Emphasis,
	[ButtonVariantModule.SoftEmphasis] = ButtonVariantModule.SoftEmphasis,
	[ButtonVariantModule.Utility] = ButtonVariantModule.Utility,
	[ButtonVariantModule.Alert] = ButtonVariantModule.Alert
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), DevAssertModule (copy), OrientationModule (copy), FillBehaviorModule (copy), ReactModule (copy), IconButtonModule (copy), Map (copy), ButtonModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	DevAssertModule(#WithDefaultsModuleResult.buttons <= WithDefaultsModuleResult.maxButtonCount, `ButtonGroup: a maximum of {WithDefaultsModuleResult.maxButtonCount} buttons is supported, got {#WithDefaultsModuleResult.buttons}.`)
	local IsOrientationMatch = WithDefaultsModuleResult.orientation == OrientationModule.Vertical
	local IsOrientationMatch1: boolean = IsOrientationMatch or WithDefaultsModuleResult.fillBehavior == FillBehaviorModule.Fill
	local Fill = if IsOrientationMatch or not IsOrientationMatch1 then nil else FillBehaviorModule.Fill
	local Elements = {}
	
	for LayoutOrder, Button in WithDefaultsModuleResult.buttons do
		local Kind = Button.kind or "Button"
		local Text: string = `{LayoutOrder}-{Button.text}`
		
		if Kind == "IconButton" then
			DevAssertModule(Button.icon ~= nil, `ButtonGroup: icon is required for IconButton items (index {LayoutOrder}).`)
			Elements[Text] = ReactModule.createElement(IconButtonModule, {
				icon = Button.icon,
				onActivated = Button.onActivated,
				variant = if Button.variant then Map[Button.variant] else nil,
				isDisabled = Button.isDisabled,
				isCircular = Button.isCircular,
				inputDelay = Button.inputDelay,
				ref = Button.ref,
				size = WithDefaultsModuleResult.size,
				LayoutOrder = LayoutOrder,
				testId = Button.testId or `{WithDefaultsModuleResult.testId}--button-{LayoutOrder}`
			})
		else
			Elements[Text] = ReactModule.createElement(ButtonModule, {
				text = Button.text,
				onActivated = Button.onActivated,
				variant = Button.variant,
				isDisabled = Button.isDisabled,
				isLoading = Button.isLoading,
				icon = if typeof(Button.icon) == "string" then Button.icon else nil,
				inputDelay = Button.inputDelay,
				ref = Button.ref,
				size = WithDefaultsModuleResult.size,
				fillBehavior = Fill,
				LayoutOrder = LayoutOrder,
				testId = Button.testId or `{WithDefaultsModuleResult.testId}--button-{LayoutOrder}`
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