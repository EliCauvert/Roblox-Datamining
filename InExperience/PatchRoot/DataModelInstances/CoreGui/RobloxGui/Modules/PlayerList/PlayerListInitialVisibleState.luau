-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local VRService = game:GetService("VRService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local UtilityModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.Utility)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local Parent = script.Parent
local FFlagPlayerListPersistVisibilityModule = require(Parent.Flags.FFlagPlayerListPersistVisibility)
local FStringPlayerListOverrideTypeModule = require(Parent.Flags.FStringPlayerListOverrideType)
local IsReskinConsoleMobileRouteFunction = PlayerListModule.Common.isReskinConsoleMobileRoute
local FFlagLuaSupportMicroGamepadPreferredInput = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function isTouchOrGamepad(PreferredInput): boolean --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (copy)
	return PreferredInput == Enum.PreferredInput.Touch or (PreferredInput == Enum.PreferredInput.Gamepad or FFlagLuaSupportMicroGamepadPreferredInput and PreferredInput == Enum.PreferredInput.MicroGamepad)
end

local function isCurrentReskinConsoleMobileRoute(PreferredInput)
	-- upvalues: IsReskinConsoleMobileRouteFunction (copy), GuiService (copy)
	return IsReskinConsoleMobileRouteFunction({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = PreferredInput
	})
end

local function isSmallTouchScreen(PreferredInput)
	-- upvalues: IsReskinConsoleMobileRouteFunction (copy), GuiService (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), UtilityModule (copy), FStringPlayerListOverrideTypeModule (copy), isTouchOrGamepad (copy)
	if IsReskinConsoleMobileRouteFunction({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = PreferredInput
	}) then
		return true
	else
		local IsViewportDisplaySizeMatch = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
		local IsViewportDisplaySizeMatch1 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Large
		local IsTouchOrGamepad: boolean = isTouchOrGamepad(PreferredInput)
		
		return UtilityModule:IsSmallTouchScreen() or (IsViewportDisplaySizeMatch1 and IsTouchOrGamepad or (IsViewportDisplaySizeMatch and IsTouchOrGamepad or FStringPlayerListOverrideTypeModule == "mobile"))
	end
end

return function(p1)
	-- upvalues: UserInputService (copy), isSmallTouchScreen (copy), VRService (copy), FFlagPlayerListPersistVisibilityModule (copy)
	local Inverted = not isSmallTouchScreen(if p1 == nil then UserInputService.PreferredInput else p1)
	
	if Inverted then
		Inverted = not VRService.VREnabled
		
		if Inverted then
			if FFlagPlayerListPersistVisibilityModule then
				return UserSettings().GameSettings.PlayerListVisible
			end
			Inverted = true
		end
	end
	return Inverted
end