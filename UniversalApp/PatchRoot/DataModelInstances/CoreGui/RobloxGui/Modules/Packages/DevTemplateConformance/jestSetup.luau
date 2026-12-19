_G.__TESTEZ_RUNNING_TEST__ = true
_G.__OTTER_MOCK_ANIMATION_STEP_SIGNAL__ = true
UserSettings():GetService("UserGameSettings").ReducedMotion = true
local Parent = script:FindFirstAncestor("DevTemplateConformance").Parent
local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")

if PlatformFlagsAllOnProbe then
	PlatformFlagsAllOnProbe = PlatformFlagsAllOnProbe2 == true
end
local Jest = require(Parent.Dev.JestGlobals).jest
Jest.mock(Parent.UniversalAppRoot.UniversalAppRootPatches, function()
	-- upvalues: Jest (copy), Parent (copy), PlatformFlagsAllOnProbe (copy)
	local Copy = table.clone(Jest.requireActual(Parent.UniversalAppRoot.UniversalAppRootPatches))
	
	function Copy.HomeDebugSubtab()
		-- upvalues: PlatformFlagsAllOnProbe (upval)
		return PlatformFlagsAllOnProbe
	end
	
	return table.freeze(Copy)
end)

return nil