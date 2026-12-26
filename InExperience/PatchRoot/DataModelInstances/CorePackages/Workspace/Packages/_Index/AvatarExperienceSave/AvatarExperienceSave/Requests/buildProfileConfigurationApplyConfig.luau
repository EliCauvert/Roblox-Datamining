-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1)
	if p1.BackgroundAssetId == nil and p1.FrameAssetId == nil then
		error("ProfileConfiguration apply config must include BackgroundAssetId or FrameAssetId")
	end
	local T = {}
	
	if p1.BackgroundAssetId ~= nil then
		T.BackgroundAssetId = p1.BackgroundAssetId
	end
	if p1.FrameAssetId ~= nil then
		T.FrameAssetId = p1.FrameAssetId
	end
	return T
end