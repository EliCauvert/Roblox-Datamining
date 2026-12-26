-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local UserInputService = game:GetService("UserInputService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ConstantsModule = require(script.Parent.Parent.Resources.Constants)
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local InputTypeMap = ConstantsModule.InputTypeMap

return function(EventContext, EventName, AdditionalArgs, Enabled, RbxAnalyticsService1)
	-- upvalues: RbxAnalyticsService (copy), UserInputService (copy), ConstantsModule (copy), InputTypeMap (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy)
	if RbxAnalyticsService1 == nil then
		RbxAnalyticsService1 = RbxAnalyticsService
	end
	local function reportSettingsForAnalytics()
		-- upvalues: UserInputService (upval)
		local GameSettings = UserSettings().GameSettings
		local T = {}
		
		if UserInputService.TouchEnabled then
			T.camera_mode_touch = tostring(GameSettings.TouchCameraMovementMode)
		else
			T.camera_mode_desktop = tostring(GameSettings.ComputerCameraMovementMode)
		end
		if UserInputService.TouchEnabled then
			T.movement_mode_touch = tostring(GameSettings.TouchMovementMode)
		else
			T.movement_mode_desktop = tostring(GameSettings.ComputerMovementMode)
		end
		if UserInputService.MouseEnabled then
			T.shift_lock_enabled = tostring(GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
		end
		if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
			T.camera_sensitivity_gamepad = string.format("%.2f", GameSettings.GamepadCameraSensitivity)
		end
		if UserInputService.MouseEnabled then
			T.camera_sensitivity_mouse = string.format("%.2f", GameSettings.MouseSensitivityFirstPerson.X)
		end
		T.camera_y_inverted = tostring(GameSettings.CameraYInverted)
		T.show_performance_stats = tostring(GameSettings.PerformanceStatsVisible)
		T.volume = tostring((math.floor(GameSettings.MasterVolume * 10 + 0.5)))
		T.gfx_quality_level = tostring(settings().Rendering.QualityLevel)
		T.fullscreen_enabled = tostring(GameSettings:InFullScreen())
		T.microprofiler_enabled = tostring(GameSettings.OnScreenProfilerEnabled)
		T.microprofiler_webserver_enabled = tostring(GameSettings.MicroProfilerWebServerEnabled)
		
		return T
	end
	
	if Enabled == true then
		AdditionalArgs = reportSettingsForAnalytics()
		EventName = ConstantsModule.AnalyticsSettingsChangeName
		EventContext = ConstantsModule.AnalyticsInGameMenuName
	end
	if not AdditionalArgs then
		AdditionalArgs = {}
	end
	AdditionalArgs.universeid = tostring(game.GameId)
	AdditionalArgs.inputDevice = tostring(InputTypeMap[UserInputService:GetLastInputType()] or UserInputService:GetLastInputType())
	
	if AdditionalArgs.playsessionid == nil and RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		AdditionalArgs.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	RbxAnalyticsService1:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, EventContext, EventName, AdditionalArgs)
end