local function _(Name): boolean
	local Success, Result = pcall(function()
		-- upvalues: Name (copy)
		return game:GetEngineFeature(Name)
	end)
	
	return Success and Result == true
end

local FlagsModule = {
	MomentScenesSnapshot3D = require(script:FindFirstAncestor("MomentScenes").Parent.SafeFlags).createGetFFlag("MomentScenesSnapshot3D")()
}
local v1 = "CaptureServiceGetScreenshotCaptureObject"
local Success, Result = pcall(function()
	-- upvalues: v1 (copy)
	return game:GetEngineFeature(v1)
end)

if Success then
	Success = Result == true
end
FlagsModule.CaptureServiceGetScreenshotCaptureObject = Success
local v2 = "CaptureServiceScene3DSnapshot"
local Success1, Result1 = pcall(function()
	-- upvalues: v2 (copy)
	return game:GetEngineFeature(v2)
end)

if Success1 then
	Success1 = Result1 == true
end
FlagsModule.CaptureServiceScene3DSnapshot = Success1

return FlagsModule