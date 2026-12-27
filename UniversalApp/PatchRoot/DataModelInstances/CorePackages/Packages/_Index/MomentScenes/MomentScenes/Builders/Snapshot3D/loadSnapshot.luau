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