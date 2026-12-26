-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local VideoCaptureService = game:GetService("VideoCaptureService")
local CameraDevices = nil
VideoCaptureService.DevicesChanged:Connect(function()
	-- upvalues: CameraDevices (ref), VideoCaptureService (copy)
	CameraDevices = VideoCaptureService:GetCameraDevices()
end)

return {
	GetDevices = function()
		-- upvalues: CameraDevices (ref), VideoCaptureService (copy)
		if not CameraDevices then
			CameraDevices = VideoCaptureService:GetCameraDevices()
		end
		return CameraDevices
	end
}