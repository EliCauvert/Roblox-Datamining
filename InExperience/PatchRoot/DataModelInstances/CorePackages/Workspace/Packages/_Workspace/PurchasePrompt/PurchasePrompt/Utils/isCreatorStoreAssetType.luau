-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = script.Parent.Parent

function isCreatorStoreAssetType(p1): boolean
	if p1 == nil or type(p1) ~= "string" then
		return false
	end
	for _, Value in {
		"Model", "Plugin", "Audio", "Decal", "FontFamily", "MeshPart", "Video"
	} do
		if p1 == Value then
			return true
		end
	end
	return false
end

return isCreatorStoreAssetType