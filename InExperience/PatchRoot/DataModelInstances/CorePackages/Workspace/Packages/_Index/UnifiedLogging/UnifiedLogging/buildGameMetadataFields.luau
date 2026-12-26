-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local UnifiedLogging = script:FindFirstAncestor("UnifiedLogging")
local Parent = UnifiedLogging.Parent
local GameEntryUtilsModule = require(UnifiedLogging.gameEntryUtils)
local FlaggedMutedErrorFunction = require(Parent.Loggers).flaggedMutedError

return function(List, p1, p2)
	-- upvalues: GameEntryUtilsModule (copy), FlaggedMutedErrorFunction (copy)
	local List1 = {}
	local List2 = {}
	
	for _, Value in List do
		local v1 = p1[Value]
		
		if v1 == nil then
			FlaggedMutedErrorFunction("BuildGameMetadataFields", `Entry at index {Value} was nil when building game metadata fields for collection {p2}`)
		else
			local ExtractFieldsFromGameEntryResult = GameEntryUtilsModule.extractFieldsFromGameEntry(v1)
			table.insert(List1, ExtractFieldsFromGameEntryResult.universeId or "")
			table.insert(List2, ExtractFieldsFromGameEntryResult.placeId or "")
		end
	end
	return {
		universeId_arr = table.concat(List1, ","),
		placeId_arr = table.concat(List2, ",")
	}
end