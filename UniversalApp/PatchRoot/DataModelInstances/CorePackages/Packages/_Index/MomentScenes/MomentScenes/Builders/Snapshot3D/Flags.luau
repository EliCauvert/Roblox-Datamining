-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function getEngineFeature(Name): boolean
	local Success, Result = pcall(function()
		-- upvalues: Name (copy)
		return game:GetEngineFeature(Name)
	end)
	
	return Success and Result == true
end

local Module = {
	MomentScenesSnapshot3D = require(script:FindFirstAncestor("MomentScenes").Parent.SafeFlags).createGetFFlag("MomentScenesSnapshot3D")()
}
local Str = "CaptureServiceGetScreenshotCaptureObject"
local Success, Result = pcall(function()
	-- upvalues: Str (copy)
	return game:GetEngineFeature(Str)
end)

if Success then
	Success = Result == true
end
Module.CaptureServiceGetScreenshotCaptureObject = Success
local Str1 = "CaptureServiceScene3DSnapshot"
local Success1, Result1 = pcall(function()
	-- upvalues: Str1 (copy)
	return game:GetEngineFeature(Str1)
end)

if Success1 then
	Success1 = Result1 == true
end
Module.CaptureServiceScene3DSnapshot = Success1

return Module