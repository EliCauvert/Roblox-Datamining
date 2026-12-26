-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlagsModule.FFlagAppIaScrollAway
local FFlagAppIaScrollAwayGuac = SharedFlagsModule.FFlagAppIaScrollAwayGuac
local EnableFlyoutWithScrollAway2 = game:DefineFastFlag("EnableFlyoutWithScrollAway2", false)
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP

local function getScrollAwayEnabled(): boolean --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagAppIaScrollAway (copy), FFlagAppIaScrollAwayGuac (copy), UniversalAppPolicyModule (copy), EnableFlyoutWithScrollAway2 (copy), FlyoutSidePanelIXP (copy)
	return if FFlagAppIaScrollAway then (not FFlagAppIaScrollAwayGuac or UniversalAppPolicyModule.getAppFeaturePolicies().getAppIaScrollAwayEnabled()) and (if EnableFlyoutWithScrollAway2 and FlyoutSidePanelIXP.isScrollAwayEnabled() then true else false) else false
end

local v1 = nil

return function(): boolean
	-- upvalues: v1 (ref), FFlagAppIaScrollAway (copy), FFlagAppIaScrollAwayGuac (copy), UniversalAppPolicyModule (copy), EnableFlyoutWithScrollAway2 (copy), FlyoutSidePanelIXP (copy), getScrollAwayEnabled (copy)
	if v1 == nil then
		v1 = getScrollAwayEnabled()
	end
	return v1
end