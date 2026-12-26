-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CaptureService = game:GetService("CaptureService")

return function(CaptureContent)
	-- upvalues: CaptureService (copy)
	local Success, Result = pcall(function()
		-- upvalues: CaptureService (upval), CaptureContent (copy)
		return CaptureService:GetCaptureSizeAsync(CaptureContent)
	end)
	
	return if Success and Result ~= Vector2.new(0, 0) then Result else nil
end