-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CaptureService = game:GetService("CaptureService")
local EnableVideoCaptureApiLuaEngineFeature = game:GetEngineFeature("EnableVideoCaptureApiLua")

return function()
	-- upvalues: EnableVideoCaptureApiLuaEngineFeature (copy), CaptureService (copy)
	return function(_)
		-- upvalues: EnableVideoCaptureApiLuaEngineFeature (upval), CaptureService (upval)
		if EnableVideoCaptureApiLuaEngineFeature then
			CaptureService:StartVideoCaptureInternalAsync()
		end
	end
end