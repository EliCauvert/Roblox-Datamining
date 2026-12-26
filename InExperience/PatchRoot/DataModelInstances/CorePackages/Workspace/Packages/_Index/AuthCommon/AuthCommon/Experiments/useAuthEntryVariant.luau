-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local UseBrowserTrackerExperimentFunction = require(Parent.RoactAppExperiment).useBrowserTrackerExperiment
local UseIXPServiceFunction = require(Parent.RoactAppExperiment).useIXPService
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseUiModeInfoFunction = require(Parent.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent.RobloxAppEnums).UiMode
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch
local AppBtidLayers = require(Parent.ExperimentLayers).AppBtidLayers
local FFlagGoogleAppleSsoDesktopModule = require(AuthCommon.Flags.FFlagGoogleAppleSsoDesktop)
local FFlagEnableAccountSwitchSsoLogin = require(Parent.SharedFlags).FFlagEnableAccountSwitchSsoLogin
local DebugAuthEntryVariantOverride = game:DefineFastInt("DebugAuthEntryVariantOverride", -1)
local UniversalAppAuthEntryLayer = AppBtidLayers.UniversalAppAuthEntryLayer
local AuthEntryVariant = { Control = 0, Foundation = 1, FoundationSso = 2 }

local function isPlatformInPopulation(Platform)
	-- upvalues: FFlagGoogleAppleSsoDesktopModule (copy)
	return if Platform == Enum.Platform.Windows or Platform == Enum.Platform.OSX then FFlagGoogleAppleSsoDesktopModule else Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android
end

return {
	AuthEntryVariant = AuthEntryVariant,
	resolveAuthEntryVariant = function(p1, p2, p3: number)
		-- upvalues: AuthEntryVariant (copy)
		local Foundation = if p3 == nil or not (p3 >= 0) then p1 else p3
		
		return if p2 and (Foundation == AuthEntryVariant.Foundation or Foundation == AuthEntryVariant.FoundationSso) then Foundation else AuthEntryVariant.Control
	end,
	useAuthEntryVariant = function(p1, Enabled)
		-- upvalues: UseIXPServiceFunction (copy), UseBrowserTrackerExperimentFunction (copy), UniversalAppAuthEntryLayer (copy), UseAppPolicyFunction (copy), UseUiModeInfoFunction (copy), ReactModule (copy), FFlagEnableAccountSwitchSsoLogin (copy), UserInputService (copy), FFlagGoogleAppleSsoDesktopModule (copy), UiMode (copy), IsPioneerLaunchFunction (copy), DebugAuthEntryVariantOverride (copy), AuthEntryVariant (copy)
		local UseIXPServiceResult = UseIXPServiceFunction()
		local UseBrowserTrackerExperimentResult = UseBrowserTrackerExperimentFunction({ UniversalAppAuthEntryLayer }, function(p2)
			-- upvalues: UniversalAppAuthEntryLayer (upval)
			return (p2[UniversalAppAuthEntryLayer] or {}).authEntryVariant
		end, false)
		local IsBrowserTrackerStatusForLayerMatch = UseIXPServiceResult:GetBrowserTrackerStatusForLayer(UniversalAppAuthEntryLayer) == Enum.IXPLoadingStatus.Initialized
		local UseAppPolicyResult = UseAppPolicyFunction(function(p2)
			return p2.getExcludeExternalIdentityLogin() or p2.getUseVNGUserAgreementPopup()
		end)
		local UiMode1 = UseUiModeInfoFunction().uiMode
		local UseRefResult = ReactModule.useRef(false)
		local NoFFlagEnableAccountSwitchSsoLogin: boolean = not FFlagEnableAccountSwitchSsoLogin or Enabled ~= false
		local p2 = p1 or UserInputService:GetPlatform()
		local Inverted: boolean = if p2 == Enum.Platform.Windows or p2 == Enum.Platform.OSX then FFlagGoogleAppleSsoDesktopModule and (UiMode1 ~= UiMode.TenFoot and (UiMode1 ~= UiMode.VR and (not UseAppPolicyResult and not IsPioneerLaunchFunction()))) else (p2 == Enum.Platform.IOS or p2 == Enum.Platform.Android) and (UiMode1 ~= UiMode.TenFoot and (UiMode1 ~= UiMode.VR and (not UseAppPolicyResult and not IsPioneerLaunchFunction())))
		ReactModule.useEffect(function()
			-- upvalues: NoFFlagEnableAccountSwitchSsoLogin (copy), Inverted (copy), IsBrowserTrackerStatusForLayerMatch (copy), UseRefResult (copy), UseIXPServiceResult (copy), UniversalAppAuthEntryLayer (upval)
			if NoFFlagEnableAccountSwitchSsoLogin and Inverted and IsBrowserTrackerStatusForLayerMatch and not UseRefResult.current then
				UseRefResult.current = true
				UseIXPServiceResult:LogBrowserTrackerLayerExposure(UniversalAppAuthEntryLayer)
			end
		end, {
			UseIXPServiceResult,
			Inverted,
			IsBrowserTrackerStatusForLayerMatch,
			NoFFlagEnableAccountSwitchSsoLogin
		})
		local UseBrowserTrackerExperimentResult1 = if DebugAuthEntryVariantOverride == nil or not (DebugAuthEntryVariantOverride >= 0) then UseBrowserTrackerExperimentResult else DebugAuthEntryVariantOverride
		
		return if Inverted and (UseBrowserTrackerExperimentResult1 == AuthEntryVariant.Foundation or UseBrowserTrackerExperimentResult1 == AuthEntryVariant.FoundationSso) then UseBrowserTrackerExperimentResult1 else AuthEntryVariant.Control
	end
}