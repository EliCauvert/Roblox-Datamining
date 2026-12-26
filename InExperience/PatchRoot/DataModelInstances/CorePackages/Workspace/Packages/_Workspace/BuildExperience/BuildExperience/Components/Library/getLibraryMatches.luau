-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Stores.BuildLibrary.createBuildLibraryStore)

return function(List, Kind, Text: string, FolderId, p1)
	local List1 = {}
	local Lowered = string.lower(Text)
	local FolderIds = {}
	
	if p1 and FolderId ~= nil then
		for _, Value in List do
			if Value.className == "Folder" and Value.folderId ~= nil then
				FolderIds[Value.id] = Value.folderId
			end
		end
	end
	for _, Value in List do
		local IsFolderIdMatch = Value.folderId == FolderId
		
		if p1 then
			local FolderId1 = Value.folderId
			while FolderId ~= nil and (FolderId1 ~= nil and FolderId1 ~= FolderId) do
				FolderId1 = FolderIds[FolderId1]
			end
			IsFolderIdMatch = Value.className ~= "Folder" and (FolderId == nil or FolderId1 == FolderId)
		end
		if (Kind == nil or Value.kind == Kind) and (IsFolderIdMatch and (Lowered == "" or string.find(string.lower(Value.displayName), Lowered, 1, true) ~= nil)) then
			table.insert(List1, Value)
		end
	end
	return List1
end