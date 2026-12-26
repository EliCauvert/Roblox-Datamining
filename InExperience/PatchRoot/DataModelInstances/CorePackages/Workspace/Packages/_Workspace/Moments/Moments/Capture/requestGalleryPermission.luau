-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1): boolean
	local p2 = p1 or game:GetService("CaptureService")
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy)
		return p2:PromptCaptureGalleryPermissionAsync(Enum.CaptureGalleryPermission.ReadAndUpload)
	end)
	
	return Success and Result == true
end