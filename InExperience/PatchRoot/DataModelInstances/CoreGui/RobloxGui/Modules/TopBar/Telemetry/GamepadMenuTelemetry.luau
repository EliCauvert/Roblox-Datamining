-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local TelemetryService = game:GetService("TelemetryService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local _ = require(script.Parent.Parent.Components.Presentation.GamepadMenu.EnumGamepadMenuOptions)
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local GamepadMenuActionThrottleHundrethsPercent = game:DefineFastInt("GamepadMenuActionThrottleHundrethsPercent", 0)

local function mapProp(IsToggleOpen, Callback) --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	return if IsToggleOpen == nil then nil else Callback(IsToggleOpen)
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:onOptionSelected()
	-- upvalues: GamepadMenuActionThrottleHundrethsPercent (copy), TelemetryServicePlaySessionInfoEnabledEngineFeature (copy), RbxAnalyticsService (copy), TelemetryService (copy), mapProp (copy)
	local Data = {
		eventName = "coreui_gamepad_menu_action",
		description = "Event fired from the client every time GamepadMenu Options are Selected",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/5803",
		backends = { "EventIngest" },
		throttlingPercentage = GamepadMenuActionThrottleHundrethsPercent,
		lastUpdated = { 25, 4, 30 }
	}
	local StandardizedFields = {
		Enum.TelemetryStandardizedField.AddPlaceId,
		Enum.TelemetryStandardizedField.AddUniverseId,
		Enum.TelemetryStandardizedField.AddSessionInfo
	}
	local UsedShortcut = self.usedShortcut
	local v1 = tostring
	local MapPropResult = mapProp(UsedShortcut, v1)
	local IsToggleOpen = self.isToggleOpen
	local v2 = tostring
	local CustomFields = {
		menu_option_name = self.menuOptionName,
		used_shortcut = MapPropResult,
		is_toggle_open = mapProp(IsToggleOpen, v2)
	}
	
	if TelemetryServicePlaySessionInfoEnabledEngineFeature then
		table.insert(StandardizedFields, Enum.TelemetryStandardizedField.AddPlaySessionId)
	else
		StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		CustomFields.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	TelemetryService:LogEvent(Data, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

Module.default = Module.new()

return Module