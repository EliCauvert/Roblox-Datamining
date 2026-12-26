-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ContentProvider = game:GetService("ContentProvider")

return function(ContentId, p1)
	-- upvalues: ContentProvider (copy)
	local p2 = p1 or 5
	
	if ContentProvider:GetAssetFetchStatus(ContentId) == Enum.AssetFetchStatus.Success then
		return ContentId
	end
	ContentProvider:PreloadAsync({ ContentId })
	local NewElapsed = 0
	while ContentProvider:GetAssetFetchStatus(ContentId) ~= Enum.AssetFetchStatus.Success do
		NewElapsed += task.wait()
		
		if p2 < NewElapsed then
			error(`timed out after {p2} seconds when loading {ContentId}`)
		end
	end
	return ContentId
end