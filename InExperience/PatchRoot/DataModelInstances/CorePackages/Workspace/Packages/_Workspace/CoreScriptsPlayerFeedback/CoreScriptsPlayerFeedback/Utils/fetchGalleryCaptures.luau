-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, p2)
	local p3 = p2 or { Enum.CaptureType.Screenshot }
	local CaptureService = nil
	CaptureService = if p1 == nil then game:GetService("CaptureService") else p1
	local Success, Result = pcall(function()
		-- upvalues: CaptureService (ref), p3 (copy)
		local CapturesFromGalleryAsync, CapturesFromGalleryAsync2 = CaptureService:ReadCapturesFromGalleryAsync(p3, false)
		
		return if CapturesFromGalleryAsync == Enum.ReadCapturesFromGalleryResult.Success then CapturesFromGalleryAsync2 else nil
	end)
	
	return if Success and Result ~= nil then Result else nil
end