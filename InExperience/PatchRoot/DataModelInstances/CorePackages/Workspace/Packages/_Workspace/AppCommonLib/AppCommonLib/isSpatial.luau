-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local VRService = require(script:FindFirstAncestor("AppCommonLib").Parent.MockableProxyServices).VRService
local IsVRModeInStudioModule = require(script.Parent.isVRModeInStudio)

return function()
	-- upvalues: IsVRModeInStudioModule (copy), VRService (copy)
	return if IsVRModeInStudioModule() then true else VRService.VREnabled
end