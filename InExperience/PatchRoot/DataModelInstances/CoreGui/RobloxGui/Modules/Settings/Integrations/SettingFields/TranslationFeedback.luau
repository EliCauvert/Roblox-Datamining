-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local RunService = game:GetService("RunService")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local SafetyService = game:GetService("SafetyService")
local ConstantsModule = require(script:FindFirstAncestor("Settings").Integrations.Constants)
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local IsEnabled = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.TenFootInterface):IsEnabled()
local LayoutOrder = ConstantsModule.GAMESETTINGS.LAYOUT_ORDER

local function TranslationFeedbackValue()
	-- upvalues: ValueChangedSignal (copy), ExperienceStateCaptureService (copy), SafetyService (copy)
	local NewValueChangedSignal = ValueChangedSignal.new()
	NewValueChangedSignal:connect(function()
		-- upvalues: ExperienceStateCaptureService (upval), SafetyService (upval)
		if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not ExperienceStateCaptureService:CanEnterCaptureMode() then return end
		local SettingsHubModule = require(script.Parent.Parent.Parent.SettingsHub)
		
		if SettingsHubModule then
			SettingsHubModule:SetVisibility(false)
		end
		if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
			SafetyService.IsCaptureModeForReport = false
		end
		if game:GetEngineFeature("CaptureModeEnabled") then
			ExperienceStateCaptureService:ToggleCaptureMode()
		end
	end)
	
	return NewValueChangedSignal
end

local function TranslationFeedbackAvailability() --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AvailabilitySignal (copy), RunService (copy), IsEnabled (copy)
	local NewAvailabilitySignal = AvailabilitySignal.new(true)
	
	if RunService:IsStudio() or game:GetEngineFeature("CaptureModeEnabled") == false or IsEnabled then
		NewAvailabilitySignal:set(false)
	end
	return NewAvailabilitySignal
end

local NewValueChangedSignal = ValueChangedSignal.new()
NewValueChangedSignal:connect(function()
	-- upvalues: ExperienceStateCaptureService (copy), SafetyService (copy)
	if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not ExperienceStateCaptureService:CanEnterCaptureMode() then return end
	local SettingsHubModule = require(script.Parent.Parent.Parent.SettingsHub)
	
	if SettingsHubModule then
		SettingsHubModule:SetVisibility(false)
	end
	if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
		SafetyService.IsCaptureModeForReport = false
	end
	if game:GetEngineFeature("CaptureModeEnabled") then
		ExperienceStateCaptureService:ToggleCaptureMode()
	end
end)
return {
	id = "translation-feedback",
	label = "CoreScripts.InGameMenu.GameSettings.GiveTranslationFeedback",
	text = "CoreScripts.InGameMenu.GameSettings.GiveFeedback",
	alreadyLocalized = false,
	field_type = SettingEnum.TextButton,
	onActivated = NewValueChangedSignal,
	layoutOrder = LayoutOrder.FeedbackModeButton,
	availability = TranslationFeedbackAvailability()
}