-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CaptureService = game:GetService("CaptureService")

return function(CapturePath)
	-- upvalues: CaptureService (copy)
	local ScreenshotCaptureObject = CaptureService:GetScreenshotCaptureObject(CapturePath)
	
	if ScreenshotCaptureObject == nil then
		error("Snapshot3D: args.capturePath is not a screenshot the gallery has listed")
	end
	local SnapshotAsync = CaptureService:LoadSnapshotAsync(ScreenshotCaptureObject)
	
	if SnapshotAsync == nil then
		error("Snapshot3D: the screenshot at args.capturePath has no snapshot")
	end
	return SnapshotAsync
end