-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local InputTypesEnumModule = require(Parent.Enums.InputTypesEnum)
local ResponsiveModule = require(Parent1.Responsive)
local KeyboardHelpPageModule = require(Parent.Components.Keyboard.KeyboardHelpPage)
local GamepadHelpPageModule = require(Parent.Components.Gamepad.GamepadHelpPage)
local TouchHelpPageModule = require(Parent.Components.Touch.TouchHelpPage)
local CCLTouchHelpPageContainerModule = require(Parent.Components.Touch.CCLTouchHelpPage.CCLTouchHelpPageContainer)
local HelpPageInteractionLoggerModule = require(Parent.Components.HelpPageInteractionLogger)
local FFlagHelpPageCCLModule = require(Parent.Flags.FFlagHelpPageCCL)
local HelpPageTelemetryModule = require(Parent.Telemetry.HelpPageTelemetry)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local _ = require(Parent1.RobloxAppEnums)
local View = FoundationModule.View
local UseDeviceOrientationFunction = RobloxAppHooksModule.useDeviceOrientation

local function _(Directional, p1, p2)
	-- upvalues: InputTypesEnumModule (copy), ResponsiveModule (copy)
	if p1 then
		return InputTypesEnumModule.InputType.SPATIAL_GAMEPAD
	end
	if Directional == nil then
		Directional = p2
	end
	return if Directional == ResponsiveModule.Input.Pointer then InputTypesEnumModule.InputType.KEYBOARD elseif Directional == ResponsiveModule.Input.Directional then InputTypesEnumModule.InputType.GAMEPAD elseif Directional == ResponsiveModule.Input.Touch then InputTypesEnumModule.InputType.TOUCH else InputTypesEnumModule.InputType.KEYBOARD
end

return ReactModule.memo(function()
	-- upvalues: ResponsiveModule (copy), InputTypesEnumModule (copy), FFlagHelpPageCCLModule (copy), UseDeviceOrientationFunction (copy), ReactModule (copy), HelpPageTelemetryModule (copy), KeyboardHelpPageModule (copy), GamepadHelpPageModule (copy), CCLTouchHelpPageContainerModule (copy), TouchHelpPageModule (copy), View (copy), HelpPageInteractionLoggerModule (copy)
	local UseLastInputResult = ResponsiveModule.useLastInput()
	local UseIsSpatialResult = ResponsiveModule.useIsSpatial()
	local UsePreferredInputResult = ResponsiveModule.usePreferredInput()
	local Directional = UseLastInputResult
	local SpatialGamepad = nil
	
	if UseIsSpatialResult then
		SpatialGamepad = InputTypesEnumModule.InputType.SPATIAL_GAMEPAD
	else
		if Directional == nil then
			Directional = UsePreferredInputResult
		end
		SpatialGamepad = if Directional == ResponsiveModule.Input.Pointer then InputTypesEnumModule.InputType.KEYBOARD elseif Directional == ResponsiveModule.Input.Directional then InputTypesEnumModule.InputType.GAMEPAD elseif Directional == ResponsiveModule.Input.Touch then InputTypesEnumModule.InputType.TOUCH else InputTypesEnumModule.InputType.KEYBOARD
	end
	if not FFlagHelpPageCCLModule then
		local UseDeviceOrientationResult = UseDeviceOrientationFunction()
		ReactModule.useEffect(function()
			-- upvalues: HelpPageTelemetryModule (upval), UseDeviceOrientationResult (copy), SpatialGamepad (copy)
			HelpPageTelemetryModule.default:logHelpPageInteraction("Help_Interaction", {
				orientation = UseDeviceOrientationResult,
				last_input_type = SpatialGamepad
			})
		end, { UseDeviceOrientationResult, SpatialGamepad })
	end
	local Element = if SpatialGamepad == InputTypesEnumModule.InputType.KEYBOARD then ReactModule.createElement(KeyboardHelpPageModule) elseif SpatialGamepad == InputTypesEnumModule.InputType.GAMEPAD or SpatialGamepad == InputTypesEnumModule.InputType.SPATIAL_GAMEPAD then ReactModule.createElement(GamepadHelpPageModule, {
		isSpatial = SpatialGamepad == InputTypesEnumModule.InputType.SPATIAL_GAMEPAD
	}) elseif SpatialGamepad == InputTypesEnumModule.InputType.TOUCH then if FFlagHelpPageCCLModule then ReactModule.createElement(CCLTouchHelpPageContainerModule) else ReactModule.createElement(TouchHelpPageModule) else ReactModule.createElement(View)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Telemetry = if FFlagHelpPageCCLModule then ReactModule.createElement(HelpPageInteractionLoggerModule, { lastInputType = SpatialGamepad }) else nil,
		Page = Element
	})
end)