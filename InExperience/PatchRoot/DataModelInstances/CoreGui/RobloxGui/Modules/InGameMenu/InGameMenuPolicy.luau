-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CorePackages = game:GetService("CorePackages")
local PolicyProvider = require(CorePackages.Packages.InGameMenuDependencies).PolicyProvider
local GetFFlagGateEducationalPopupVisibilityViaGUACFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagGateEducationalPopupVisibilityViaGUAC
local WithGetPolicyImplementationResult = PolicyProvider.withGetPolicyImplementation((PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")))
local GetFIntEducationalPopupDisplayMaxCountModule = require(script.Parent.Parent.Flags.GetFIntEducationalPopupDisplayMaxCount)
local IsSubjectToDesktopPoliciesFunction = require(CorePackages.Workspace.Packages.SharedFlags).isSubjectToDesktopPolicies

function WithGetPolicyImplementationResult.Mapper(p1)
	-- upvalues: IsSubjectToDesktopPoliciesFunction (copy), GetFFlagGateEducationalPopupVisibilityViaGUACFunction (copy), GetFIntEducationalPopupDisplayMaxCountModule (copy)
	return {
		enableInGameHomeIcon = function()
			-- upvalues: IsSubjectToDesktopPoliciesFunction (upval)
			return IsSubjectToDesktopPoliciesFunction()
		end,
		enableEducationalPopup = function()
			-- upvalues: IsSubjectToDesktopPoliciesFunction (upval), GetFFlagGateEducationalPopupVisibilityViaGUACFunction (upval), p1 (copy)
			local NativeCloseInterceptEngineFeature = game:GetEngineFeature("NativeCloseIntercept")
			
			return if IsSubjectToDesktopPoliciesFunction() and NativeCloseInterceptEngineFeature then not GetFFlagGateEducationalPopupVisibilityViaGUACFunction() or (p1.InExperienceCanViewEducationalPopup == nil or p1.InExperienceCanViewEducationalPopup) else false
		end,
		educationalPopupMaxDisplayCount = function()
			-- upvalues: IsSubjectToDesktopPoliciesFunction (upval), GetFIntEducationalPopupDisplayMaxCountModule (upval)
			return IsSubjectToDesktopPoliciesFunction() and GetFIntEducationalPopupDisplayMaxCountModule() or 0
		end,
		getGameInfoShowChatFeatures = function(): boolean
			return false
		end,
		enableFullscreenTitleBar = function()
			-- upvalues: p1 (copy)
			return p1.FullscreenTitleBarEnabled or false
		end,
		getDisplayCheckboxInVoiceConsent = function()
			-- upvalues: p1 (copy)
			return p1.DisplayCheckboxInVoiceConsent == nil or p1.DisplayCheckboxInVoiceConsent
		end
	}
end

return WithGetPolicyImplementationResult