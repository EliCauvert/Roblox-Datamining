-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(): boolean
	local Success, Result = pcall(function(): boolean
		local CaptureService = game:GetService("CaptureService")
		
		return CaptureService ~= nil and CaptureService.PromptCaptureGalleryPermissionAsync ~= nil
	end)
	
	return Success and Result == true
end