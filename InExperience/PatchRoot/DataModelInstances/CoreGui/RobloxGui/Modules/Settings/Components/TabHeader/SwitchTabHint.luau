-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(CorePackages.Packages.React)
local ReactUtilsModule = require(CorePackages.Packages.ReactUtils)
local FoundationModule = require(CorePackages.Packages.Foundation)
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local Icon = FoundationModule.Icon
local UseTokensFunction = FoundationModule.Hooks.useTokens
local HelpPage = require(CorePackages.Workspace.Packages.HelpPage).Constants.HELP_PAGE
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagGamepadIconSupportCheck = SharedFlagsModule.FFlagGamepadIconSupportCheck
local FFlagLuaSupportMicroGamepadPreferredInput = SharedFlagsModule.FFlagLuaSupportMicroGamepadPreferredInput

local function getSupportsButton(Keycode)
	-- upvalues: FFlagGamepadIconSupportCheck (copy), UserInputService (copy)
	if FFlagGamepadIconSupportCheck then
		return UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Keycode)
	else
		return true
	end
end

local function isPreferredInputTypeGamepad(): boolean --[[ Line: 30 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy)
	return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad or FFlagLuaSupportMicroGamepadPreferredInput and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
end

local function isPlayStationGamepad(): boolean --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross"
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), getSupportsButton (copy), UserInputService (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), UseEventConnectionFunction (copy), FFlagGamepadIconSupportCheck (copy), HelpPage (copy), Icon (copy), isPlayStationGamepad (copy), isPreferredInputTypeGamepad (copy)
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(getSupportsButton(p1.keycode))
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(isPlayStationGamepad())
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(isPreferredInputTypeGamepad())
	UseEventConnectionFunction(UserInputService:GetPropertyChangedSignal("PreferredInput"), function()
		-- upvalues: UseBindingResult2 (copy), UserInputService (upval), FFlagLuaSupportMicroGamepadPreferredInput (upval), UseStateResult2_1 (copy), isPreferredInputTypeGamepad (upval), isPlayStationGamepad (upval)
		UseBindingResult2(isPreferredInputTypeGamepad())
		UseStateResult2_1(isPlayStationGamepad())
	end, {})
	
	if FFlagGamepadIconSupportCheck then
		UseEventConnectionFunction(UserInputService.LastInputTypeChanged, function()
			-- upvalues: UseStateResult2 (copy), getSupportsButton (upval), p1 (copy)
			UseStateResult2(getSupportsButton(p1.keycode))
		end, {})
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult1 (copy), HelpPage (upval), p1 (copy)
		return if UseStateResult1 then HelpPage.GAMEPAD_ICON_MAP_PLAYSTATION[p1.keycode] else HelpPage.GAMEPAD_ICON_MAP_XBOX[p1.keycode]
	end, { p1.keycode, UseStateResult1 })
	
	return if UseStateResult then ReactModule.createElement(Icon, {
		name = UseMemoResult,
		size = UseTokensResult.Size.Size_800,
		Visible = UseBindingResult,
		ref = Ref
	}) else nil
end))