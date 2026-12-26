-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("VirtualEvents").Parent.GraphQLServer)

return function(List): string?
	for _, Value in List do
		if Value.assetType == "Image" and Value.imageId then
			return ("rbxassetid://%s"):format(Value.imageId)
		end
	end
	return nil
end