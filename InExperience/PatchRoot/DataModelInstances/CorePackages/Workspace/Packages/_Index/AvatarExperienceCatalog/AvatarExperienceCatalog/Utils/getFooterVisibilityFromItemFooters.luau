-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceCatalog").Models.WidgetListInfo)

return function(List)
	local Flags = {
		isCreatorNameVisible = false,
		isTitleVisible = false,
		isPriceVisible = false
	}
	
	if not List then
		return Flags
	end
	for _, Value in List do
		if Value.contentType == "AgentName" then
			Flags.isCreatorNameVisible = true
		elseif Value.contentType == "Price" then
			Flags.isPriceVisible = true
		elseif Value.contentType == "ItemName" then
			Flags.isTitleVisible = true
		end
	end
	return Flags
end