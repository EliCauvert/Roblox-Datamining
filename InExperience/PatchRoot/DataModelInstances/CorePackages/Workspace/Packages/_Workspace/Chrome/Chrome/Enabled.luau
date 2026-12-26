-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("Chrome").Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagExperienceMenuGamepadExposureEnabled = SharedFlagsModule.FFlagExperienceMenuGamepadExposureEnabled
game:DefineFastFlag("EnableInGameMenuChrome", false)
local DebugEnableChromeOnUnsupportedDevices = game:DefineFastFlag("DebugEnableChromeOnUnsupportedDevices", false)
local VRService = game:GetService("VRService")
local IsTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface()
local IsInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled

return function()
	-- upvalues: DebugEnableChromeOnUnsupportedDevices (copy), VRService (copy), IsInExperienceUIVREnabled (copy), FFlagExperienceMenuGamepadExposureEnabled (copy), IsTenFootInterface (copy), FFlagEnableConsoleExpControls (copy)
	if DebugEnableChromeOnUnsupportedDevices then
		return true
	elseif VRService.VREnabled then
		return if IsInExperienceUIVREnabled then true else false
	elseif FFlagExperienceMenuGamepadExposureEnabled then
		return true
	elseif IsTenFootInterface and not FFlagEnableConsoleExpControls then
		return false
	else
		return game:GetFastFlag("EnableInGameMenuChrome")
	end
end