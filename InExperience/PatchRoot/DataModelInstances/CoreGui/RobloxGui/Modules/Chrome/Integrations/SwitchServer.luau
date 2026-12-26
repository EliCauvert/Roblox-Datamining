-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ServiceModule = require(Chrome.Service)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local MappedSignal = require(Chrome.ChromeShared.Service.ChromeUtils).MappedSignal
local SwitchServerModule = require(CorePackages.Workspace.Packages.SwitchServer)
local Constants = SwitchServerModule.Constants
local SwitchServerStore = SwitchServerModule.GetSwitchServerStore(false)
local IsPioneerLaunchFunction = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagShowSwitchServerButton = require(CorePackages.Workspace.Packages.SharedFlags).FFlagShowSwitchServerButton
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local SignalsUtilsModule = require(CorePackages.Workspace.Packages.SignalsUtils)
local IsConfirmationOpen = false
local NewSignal = Signal.new()
local NewMappedSignal = MappedSignal.new(NewSignal, function()
	-- upvalues: IsConfirmationOpen (ref)
	return IsConfirmationOpen
end)
SignalsUtilsModule.createDetachedEffect(function(p1)
	-- upvalues: SwitchServerStore (copy), IsConfirmationOpen (ref), NewSignal (copy)
	local IsConfirmationOpen1 = SwitchServerStore.isConfirmationOpen(p1)
	
	if IsConfirmationOpen ~= IsConfirmationOpen1 then
		IsConfirmationOpen = IsConfirmationOpen1
		NewSignal:fire()
	end
end)
local RegisterResult = ServiceModule:register({
	initialAvailability = ServiceModule.AvailabilitySignal.Unavailable,
	id = ConstantsModule.SWITCH_SERVER_ID,
	label = Constants.BUTTON.LABEL,
	sideSheetPlacement = if IsPioneerLaunchFunction() or FFlagShowSwitchServerButton then SideSheetPlacement.SessionAction else SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = function()
		-- upvalues: SwitchServerStore (copy)
		SwitchServerStore.setConfirmationOpen(true)
	end,
	isActivated = NewMappedSignal,
	components = {
		Icon = function(_)
			-- upvalues: CommonIconModule (copy), NewMappedSignal (copy)
			return CommonIconModule("TwoLocationPinsConnectingArrow", nil, NewMappedSignal)
		end
	}
})
SignalsUtilsModule.createDetachedEffect(function(p1)
	-- upvalues: SwitchServerStore (copy), IsPioneerLaunchFunction (copy), FFlagShowSwitchServerButton (copy), RegisterResult (copy)
	if SwitchServerStore.shouldEnableSwitchServer(p1) or IsPioneerLaunchFunction() or FFlagShowSwitchServerButton then
		RegisterResult.availability:available()
	else
		RegisterResult.availability:unavailable()
	end
end)

return RegisterResult