-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local Parent = script.Parent.Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FlyoutTestVariantRollout12 = game:DefineFastInt("FlyoutTestVariantRollout12", -1)
local EnableFlyoutIxp11 = game:DefineFastFlag("EnableFlyoutIxp11", false)
local FlyoutIxpLayer = game:DefineFastString("FlyoutIxpLayer", "Universality.MorePage")
local FlyoutIxpVariantKey = game:DefineFastString("FlyoutIxpVariantKey", "flyout_side_panel_type")
local IxpFlyoutControl = game:DefineFastInt("IxpFlyoutControl", 0)
local IxpFlyoutVariantAlternateEntry = game:DefineFastInt("IxpFlyoutVariantAlternateEntry", 1)
local IxpFlyoutVariantHamburger = game:DefineFastInt("IxpFlyoutVariantHamburger", 2)
local IxpFlyoutVariantNoSubTabs = game:DefineFastInt("IxpFlyoutVariantNoSubTabs", 3)
local IxpFlyoutVariantRemovalRobuxIcon = game:DefineFastInt("IxpFlyoutVariantRemovalRobuxIcon", 4)
local FlyoutShowFriendsSortForCurrentVariant = game:DefineFastFlag("FlyoutShowFriendsSortForCurrentVariant", false)
local EnableFlyoutExposure = game:DefineFastFlag("EnableFlyoutExposure", false)
local FlyoutFacepileEnableProfileEntry = game:DefineFastFlag("FlyoutFacepileEnableProfileEntry", false)
local FlyoutDisallowAlternativeEntryOnProfileEntryEnabled = game:DefineFastFlag("FlyoutDisallowAlternativeEntryOnProfileEntryEnabled", false)
local FFlagSubTabRemoveFlyoutDependency = require(Parent.SharedFlags).FFlagSubTabRemoveFlyoutDependency
local HiddenFriendsSortHeaderAddSubTabDependency = game:DefineFastFlag("HiddenFriendsSortHeaderAddSubTabDependency", false)
local FFlagAppIaHomeSubTab = require(Parent.SharedFlags).FFlagAppIaHomeSubTab
local FFlagEnableSubTabOverride = require(Parent.SharedFlags).FFlagEnableSubTabOverride
local FFlagSubTabHideChartsForNonArgo = require(Parent.SharedFlags).FFlagSubTabHideChartsForNonArgo
local FFlagEnableChartsInFlyout = require(Parent.SharedFlags).FFlagEnableChartsInFlyout
local FlyoutAmpGatedVariant = game:DefineFastInt("FlyoutAmpGatedVariant", 2)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local v1 = nil
local v2 = nil

local function getIXPVariant()
	-- upvalues: FlyoutTestVariantRollout12 (copy), EnableFlyoutIxp11 (copy), IxpFlyoutControl (copy), v1 (ref), ExperimentCacheManager (copy), FlyoutIxpLayer (copy), EnableFlyoutExposure (copy), FlyoutIxpVariantKey (copy)
	if FlyoutTestVariantRollout12 ~= -1 then
		return FlyoutTestVariantRollout12
	end
	if not EnableFlyoutIxp11 then
		return IxpFlyoutControl
	end
	if v1 == nil then
		local LayerVariables = ExperimentCacheManager.default:getLayerVariables(FlyoutIxpLayer)
		
		if EnableFlyoutExposure and LayerVariables ~= nil then
			ExperimentCacheManager.default:logLayerExposure(FlyoutIxpLayer)
		end
		v1 = LayerVariables or {}
	end
	local v3 = v1[FlyoutIxpVariantKey]
	
	return if v3 == nil then IxpFlyoutControl else tonumber(v3)
end

local function getVariant() --[[ Line: 57 | Recovered 11 calls inlined by the compiler ]]
	-- upvalues: v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy)
	if v2 == nil then
		v2 = if UniversalAppPolicyModule.getAppFeaturePolicies().getFlyoutSidePanelEnabled() then FlyoutAmpGatedVariant else getIXPVariant()
		
		return v2
	else
		return v2
	end
end

return {
	isFlyoutSidePanelEnabled = function(): boolean
		-- upvalues: v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutControl (copy), getVariant (copy)
		local Variant = getVariant()
		return Variant ~= IxpFlyoutControl
	end,
	isProfileEntryRemoved = function(): boolean
		-- upvalues: v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutVariantHamburger (copy), FlyoutFacepileEnableProfileEntry (copy), IxpFlyoutVariantAlternateEntry (copy), IxpFlyoutVariantNoSubTabs (copy), IxpFlyoutControl (copy), getVariant (copy)
		local Variant = getVariant()
		return Variant ~= IxpFlyoutVariantHamburger and ((not FlyoutFacepileEnableProfileEntry or Variant ~= IxpFlyoutVariantAlternateEntry and Variant ~= IxpFlyoutVariantNoSubTabs) and Variant ~= IxpFlyoutControl)
	end,
	isFriendsSortHeaderHiddenInFlyoutIxp = function(): boolean
		-- upvalues: FFlagEnableSubTabOverride (copy), FlyoutShowFriendsSortForCurrentVariant (copy), FFlagEnableChartsInFlyout (copy), v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutControl (copy), HiddenFriendsSortHeaderAddSubTabDependency (copy), FFlagAppIaHomeSubTab (copy), getVariant (copy)
		if FFlagEnableSubTabOverride then
			return not FlyoutShowFriendsSortForCurrentVariant
		end
		local FFlagEnableChartsInFlyout1: boolean = FFlagEnableChartsInFlyout
		
		if FFlagEnableChartsInFlyout1 then
			local Variant = getVariant()
			FFlagEnableChartsInFlyout1 = Variant ~= IxpFlyoutControl
		end
		return not FFlagEnableChartsInFlyout1 and (if HiddenFriendsSortHeaderAddSubTabDependency then FFlagAppIaHomeSubTab and not FlyoutShowFriendsSortForCurrentVariant else not FlyoutShowFriendsSortForCurrentVariant)
	end,
	isAlternateEntryPointEnabled = function(): boolean
		-- upvalues: v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), FlyoutDisallowAlternativeEntryOnProfileEntryEnabled (copy), IxpFlyoutVariantHamburger (copy), FlyoutFacepileEnableProfileEntry (copy), IxpFlyoutVariantAlternateEntry (copy), IxpFlyoutVariantNoSubTabs (copy), IxpFlyoutControl (copy), getVariant (copy)
		local Variant = getVariant()
		if not FlyoutDisallowAlternativeEntryOnProfileEntryEnabled then
			return Variant == IxpFlyoutVariantAlternateEntry or Variant == IxpFlyoutVariantNoSubTabs
		end
		local Variant1 = getVariant()
		return Variant1 ~= IxpFlyoutVariantHamburger and ((not FlyoutFacepileEnableProfileEntry or Variant1 ~= IxpFlyoutVariantAlternateEntry and Variant1 ~= IxpFlyoutVariantNoSubTabs) and Variant1 ~= IxpFlyoutControl) and (Variant == IxpFlyoutVariantAlternateEntry or Variant == IxpFlyoutVariantNoSubTabs)
	end,
	isRobuxIconRemoved = function(): boolean
		-- upvalues: v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutVariantRemovalRobuxIcon (copy), getVariant (copy)
		local Variant = getVariant()
		return Variant == IxpFlyoutVariantRemovalRobuxIcon
	end,
	isScrollAwayEnabled = function(): boolean
		-- upvalues: v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutControl (copy), getVariant (copy)
		local Variant = getVariant()
		return Variant ~= IxpFlyoutControl
	end,
	isHomeSubTabEnabled = function(): boolean
		-- upvalues: FFlagEnableSubTabOverride (copy), FFlagEnableChartsInFlyout (copy), v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutControl (copy), FFlagSubTabRemoveFlyoutDependency (copy), IxpFlyoutVariantAlternateEntry (copy), IxpFlyoutVariantHamburger (copy), getVariant (copy)
		if FFlagEnableSubTabOverride then
			return true
		end
		local FFlagEnableChartsInFlyout1: boolean = FFlagEnableChartsInFlyout
		
		if FFlagEnableChartsInFlyout1 then
			local Variant = getVariant()
			FFlagEnableChartsInFlyout1 = Variant ~= IxpFlyoutControl
		end
		if FFlagEnableChartsInFlyout1 then
			return false
		end
		if FFlagSubTabRemoveFlyoutDependency then
			return true
		end
		local Variant = getVariant()
		return Variant == IxpFlyoutVariantAlternateEntry or Variant == IxpFlyoutVariantHamburger
	end,
	isChartsInSubTab = function(): boolean
		-- upvalues: FFlagSubTabHideChartsForNonArgo (copy), FFlagEnableChartsInFlyout (copy), v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutControl (copy), getVariant (copy)
		local FFlagSubTabHideChartsForNonArgo1: boolean = FFlagSubTabHideChartsForNonArgo
		
		if not FFlagSubTabHideChartsForNonArgo1 then
			FFlagSubTabHideChartsForNonArgo1 = FFlagEnableChartsInFlyout
			
			if FFlagSubTabHideChartsForNonArgo1 then
				local Variant = getVariant()
				FFlagSubTabHideChartsForNonArgo1 = Variant ~= IxpFlyoutControl
			end
		end
		return not FFlagSubTabHideChartsForNonArgo1
	end,
	isChartsInFlyoutEnabled = function(): boolean
		-- upvalues: FFlagEnableChartsInFlyout (copy), v2 (ref), UniversalAppPolicyModule (copy), FlyoutAmpGatedVariant (copy), getIXPVariant (copy), IxpFlyoutControl (copy), getVariant (copy)
		local FFlagEnableChartsInFlyout1: boolean = FFlagEnableChartsInFlyout
		
		if FFlagEnableChartsInFlyout1 then
			local Variant = getVariant()
			FFlagEnableChartsInFlyout1 = Variant ~= IxpFlyoutControl
		end
		return FFlagEnableChartsInFlyout1
	end
}