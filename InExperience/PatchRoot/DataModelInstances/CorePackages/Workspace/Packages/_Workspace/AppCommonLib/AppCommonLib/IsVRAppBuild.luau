-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local VRService = game:GetService("VRService")
local IsVRModeInStudioModule = require(script.Parent.isVRModeInStudio)

return function()
	-- upvalues: IsVRModeInStudioModule (copy), VRService (copy)
	if IsVRModeInStudioModule() then
		return true
	else
		return VRService:IsVRAppBuild()
	end
end