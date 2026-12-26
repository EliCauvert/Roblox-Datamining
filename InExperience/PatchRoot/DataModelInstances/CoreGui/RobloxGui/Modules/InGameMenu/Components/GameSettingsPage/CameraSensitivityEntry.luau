-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local InGameMenuDependenciesModule = require(game:GetService("CorePackages").Packages.InGameMenuDependencies)
local Roact = InGameMenuDependenciesModule.Roact
local T = InGameMenuDependenciesModule.t
local Events = {
	UserGameSettings:GetPropertyChangedSignal("GamepadCameraSensitivity"),
	UserGameSettings:GetPropertyChangedSignal("MouseSensitivity"),
	UserGameSettings:GetPropertyChangedSignal("MouseSensitivityFirstPerson"),
	UserGameSettings:GetPropertyChangedSignal("MouseSensitivityThirdPerson")
}
local Parent = script.Parent.Parent.Parent
local ExternalEventConnectionModule = require(Parent.Utility.ExternalEventConnection)
local SliderEntryModule = require(script.Parent.SliderEntry)
local SendAnalyticsModule = require(Parent.Utility.SendAnalytics)
local ConstantsModule = require(Parent.Resources.Constants)

local function guiToEngineSensitivity(A: number): number --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	return (math.clamp(if A <= 5 then 0.198 * A + 0.01 else 0.6 * A - 2, 0, 10))
end

local function engineToGuiSensitivity(EngineSensitivity: number): number --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	return (math.clamp(math.floor((if EngineSensitivity <= 1 then (EngineSensitivity - 0.01) / 0.198 else (EngineSensitivity + 2) / 0.6) / 0.01 + 0.5) * 0.01, 0, 10))
end

local CameraSensitivityEntry = Roact.PureComponent:extend("CameraSensitivityEntry")
CameraSensitivityEntry.validateProps = T.strictInterface({
	LayoutOrder = T.integer,
	canCaptureFocus = T.optional(T.boolean),
	isMenuOpen = T.optional(T.boolean)
})

function CameraSensitivityEntry.init(p1)
	-- upvalues: UserGameSettings (copy)
	function p1.onSensitivityChanged()
		-- upvalues: p1 (copy), UserGameSettings (upval)
		p1:setState({
			engineSensitivity = UserGameSettings.MouseSensitivityFirstPerson.X
		})
	end
	
	p1.onSensitivityChanged()
end

function CameraSensitivityEntry.render(p1)
	-- upvalues: Roact (copy), SliderEntryModule (copy), UserGameSettings (copy), SendAnalyticsModule (copy), ConstantsModule (copy), Events (copy), ExternalEventConnectionModule (copy), engineToGuiSensitivity (copy), guiToEngineSensitivity (copy)
	local EngineSensitivity: number = p1.state.engineSensitivity
	local Data = {
		CameraSensitivityMouseSlider = Roact.createElement(SliderEntryModule, {
			labelKey = "CoreScripts.InGameMenu.GameSettings.CameraSensitivity",
			min = 0,
			max = 10,
			stepInterval = 1,
			keyboardInputStepInterval = 0.01,
			LayoutOrder = p1.props.LayoutOrder,
			value = engineToGuiSensitivity(EngineSensitivity),
			valueChanged = function(A: number)
				-- upvalues: UserGameSettings (upval), SendAnalyticsModule (upval), ConstantsModule (upval), guiToEngineSensitivity (upval)
				local GuiToEngineSensitivityResult: number = guiToEngineSensitivity(A)
				local _Vector2 = Vector2.new(GuiToEngineSensitivityResult, GuiToEngineSensitivityResult)
				UserGameSettings.MouseSensitivityFirstPerson = _Vector2
				UserGameSettings.MouseSensitivityThirdPerson = _Vector2
				SendAnalyticsModule(ConstantsModule.AnalyticsSettingsChangeName, nil, {}, true)
			end,
			canCaptureFocus = p1.props.canCaptureFocus,
			isMenuOpen = p1.props.isMenuOpen
		})
	}
	
	for _, Event in ipairs(Events) do
		Data[tostring(Event) .. "CameraSensitivityControlConnection"] = Roact.createElement(ExternalEventConnectionModule, { event = Event, callback = p1.onSensitivityChanged })
	end
	return Roact.createFragment(Data)
end

return CameraSensitivityEntry