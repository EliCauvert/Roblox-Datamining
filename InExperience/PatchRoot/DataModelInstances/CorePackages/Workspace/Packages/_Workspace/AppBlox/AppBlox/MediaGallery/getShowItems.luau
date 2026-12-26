-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CryoModule = require(script:FindFirstAncestor("AppBlox").Parent.Cryo)

return function(p1)
	-- upvalues: CryoModule (copy)
	local JoinResults = {}
	local JoinResults1 = {}
	
	for OriginalIndex, Item in ipairs(p1.items) do
		if Item.isYouTubeVideo then
			table.insert(JoinResults, CryoModule.Dictionary.join(Item, { originalIndex = OriginalIndex }))
		else
			table.insert(JoinResults1, CryoModule.Dictionary.join(Item, { originalIndex = OriginalIndex }))
		end
	end
	local JoinResult = CryoModule.List.join(JoinResults, JoinResults1)
	local NumberOfThumbnails = p1.numberOfThumbnails
	
	if NumberOfThumbnails then
		for i = #JoinResult + 1, NumberOfThumbnails do
			JoinResult[i] = {}
		end
	end
	return JoinResult, #JoinResults, #JoinResults1
end