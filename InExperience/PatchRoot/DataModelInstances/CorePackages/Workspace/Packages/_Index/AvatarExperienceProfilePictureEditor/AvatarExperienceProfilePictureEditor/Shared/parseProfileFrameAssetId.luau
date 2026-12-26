-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	if typeof(p1) == "table" then
		local FrameAssetId = p1.FrameAssetId
		
		return if typeof(FrameAssetId) == "number" and FrameAssetId ~= 0 then tostring(FrameAssetId) else nil
	else
		return nil
	end
end