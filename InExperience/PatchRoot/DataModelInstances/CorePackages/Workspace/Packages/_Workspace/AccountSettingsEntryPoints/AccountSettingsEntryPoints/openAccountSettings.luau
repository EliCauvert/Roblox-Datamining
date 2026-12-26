-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local ArgCheckModule = require(Parent1.ArgCheck)
local AppCommonLibModule = require(Parent1.AppCommonLib)
local IsTenFootInterface = AppCommonLibModule.isTenFootInterface
local IsVRAppBuild = AppCommonLibModule.IsVRAppBuild
local GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation = require(Parent1.SharedFlags).GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation
local FFlagAccountSettingsEntryPointsOpenedCounterModule = require(Parent.Flags.FFlagAccountSettingsEntryPointsOpenedCounter)
local AccountSettingsPageModule = require(Parent.AccountSettingsPage)
local LeaveRobloxConfirmationModule = require(Parent.LeaveRobloxConfirmation)
local WebViewWindowModule = require(Parent.WebViewWindow)
local LogOpenedModule = require(Parent.logOpened)

local function supportsWebViews()
	-- upvalues: Parent1 (copy)
	return require(Parent1.UniversalAppPolicy).getAppFeaturePolicies().getWebViewSupport()
end

local function isInApp(): boolean
	return game.GameId == 0
end

local function getPresentation(p1)
	-- upvalues: IsTenFootInterface (copy), IsVRAppBuild (copy), supportsWebViews (copy)
	local Internal = p1 and p1.internal
	
	if Internal and Internal.presentation then
		return Internal.presentation
	elseif (p1 and p1.isConsole or IsTenFootInterface)() then
		return "QrCode"
	elseif (p1 and p1.isXR or IsVRAppBuild)() then
		return "ExternalBrowser"
	else
		local SupportsWebViews = p1 and p1.supportsWebViews or supportsWebViews
		
		return if SupportsWebViews() then "Webview" else "QrCode"
	end
end

local function openExternalUrl(p1)
	-- upvalues: Parent1 (copy)
	local Default = require(Parent1.LinkingProtocol).LinkingProtocol.default
	Default:openURL(p1):andThen(function(Enabled)
		-- upvalues: Default (copy), p1 (copy)
		if Enabled == false then
			Default:openURL(p1)
		end
	end)
end

return function(p1, p2, p3)
	-- upvalues: ArgCheckModule (copy), getPresentation (copy), FFlagAccountSettingsEntryPointsOpenedCounterModule (copy), LogOpenedModule (copy), Parent (copy), openExternalUrl (copy), GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation (copy), AccountSettingsPageModule (copy), LeaveRobloxConfirmationModule (copy), WebViewWindowModule (copy), isInApp (copy)
	ArgCheckModule.isType(p2, "table", "openAccountSettings options")
	local T = if type(p2) == "table" then p2 else {}
	ArgCheckModule.isNonEmptyString(T.surfaceKey, "options.surfaceKey")
	local OnClosedFunction: () -> () = T.onClosed
	local Presentation = getPresentation(p3)
	
	if FFlagAccountSettingsEntryPointsOpenedCounterModule then
		(p3 and p3.logOpened or LogOpenedModule)(p1, T.surfaceKey, Presentation)
	end
	if Presentation == "QrCode" then
		(p3 and p3.showQrCode or require(Parent.QrCodePresenter).show)(p1, OnClosedFunction)
		
		return
	end
	if Presentation ~= "ExternalBrowser" then
		local OpenFunction: (any, any, any) -> () = (p3 and p3.webViewWindow or WebViewWindowModule.getDefault()).open
		local Url = AccountSettingsPageModule.getUrl(p1)
		local Title = AccountSettingsPageModule.getTitle(p1)
		local Data = {
			windowType = if IsInApp() then "Fullscreen" else "Dialog",
			onClosed = OnClosedFunction
		}
		local IsInApp = p3 and p3.isInApp or isInApp
		OpenFunction(Url, Title, Data)
		
		return
	end
	local OpenExternalUrl: (any) -> () = p3 and p3.openExternalUrl or openExternalUrl
	
	local function close() --[[ Line: 121 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: OnClosedFunction (copy)
		if OnClosedFunction then
			OnClosedFunction()
		end
	end
	
	if (p3 and p3.isLeaveConfirmationEnabled or GetFFlagAccountSettingsEntryPointsXRLeaveConfirmation)() then
		(p3 and p3.confirmLeave or LeaveRobloxConfirmationModule.confirm)(function()
			-- upvalues: OpenExternalUrl (copy), AccountSettingsPageModule (upval), p1 (copy), OnClosedFunction (copy), close (copy)
			OpenExternalUrl(AccountSettingsPageModule.getUrl(p1))
			close()
		end, close)
		
		return
	end
	OpenExternalUrl(AccountSettingsPageModule.getUrl(p1))
	close()
end