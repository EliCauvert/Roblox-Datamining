-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local UserInputService = game:GetService("UserInputService")
local GameSettings = UserSettings().GameSettings
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local VisibilitySignal = SettingsServiceModule.VisibilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local ConstantsModule = require(script:FindFirstAncestor("Settings").Integrations.Constants)
local LocalPlayer = game:GetService("Players").LocalPlayer
local LayoutOrder = ConstantsModule.GAMESETTINGS.LAYOUT_ORDER
local Map = {
	[Enum.ControlMode.MouseLockSwitch] = true,
	[Enum.ControlMode.Classic] = false
}

local function ShiftLockValue()
	-- upvalues: Map (copy), GameSettings (copy), ValueChangedSignal (copy)
	local NewValueChangedSignal = ValueChangedSignal.new(Map[GameSettings.ControlMode])
	NewValueChangedSignal:connect(function(p1)
		-- upvalues: Map (upval), GameSettings (upval)
		if Map[GameSettings.ControlMode] ~= p1 then
			GameSettings.ControlMode = if p1 then Enum.ControlMode.MouseLockSwitch else Enum.ControlMode.Classic
		end
	end)
	
	return NewValueChangedSignal
end

local function ShiftLockAvailability(_, NewResult)
	-- upvalues: LocalPlayer (copy), UserInputService (copy), AvailabilitySignal (copy)
	local function available() --[[ Line: 46 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: LocalPlayer (upval), UserInputService (upval)
		local NoLocalPlayer = not LocalPlayer or LocalPlayer.DevEnableMouseLock
		
		return UserInputService.MouseEnabled and (UserInputService.KeyboardEnabled and NoLocalPlayer)
	end
	
	
	local NewAvailabilitySignal = AvailabilitySignal.new(available())
	NewAvailabilitySignal:connect(function(p1)
		-- upvalues: NewResult (copy)
		if p1 then
			NewResult:set(p1)
		end
	end, true)
	
	if LocalPlayer then
		LocalPlayer.Changed:Connect(function(p1)
			-- upvalues: NewAvailabilitySignal (copy), LocalPlayer (upval), UserInputService (upval), available (copy)
			if p1 == "DevEnableMouseLock" then
				NewAvailabilitySignal:set(available())
			end
		end)
	end
	UserInputService.Changed:Connect(function(p1)
		-- upvalues: NewAvailabilitySignal (copy), LocalPlayer (upval), UserInputService (upval), available (copy)
		if p1 == "MouseEnabled" or p1 == "KeyboardEnabled" then
			NewAvailabilitySignal:set(available())
		end
	end)
	
	return NewAvailabilitySignal
end

local NewValueChangedSignal = ValueChangedSignal.new(Map[GameSettings.ControlMode])
NewValueChangedSignal:connect(function(p1)
	-- upvalues: Map (copy), GameSettings (copy)
	if Map[GameSettings.ControlMode] ~= p1 then
		GameSettings.ControlMode = if p1 then Enum.ControlMode.MouseLockSwitch else Enum.ControlMode.Classic
	end
end)
local NewVisibilitySignal = VisibilitySignal.new(true)

return {
	id = "shift-lock",
	label = "CoreScripts.InGameMenu.GameSettings.ShiftLock",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle,
	onChanged = NewValueChangedSignal,
	availability = ShiftLockAvailability(NewValueChangedSignal, NewVisibilitySignal),
	visibility = NewVisibilitySignal,
	layoutOrder = LayoutOrder.ShiftLockFrame
}