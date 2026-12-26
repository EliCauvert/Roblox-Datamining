-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.Parent.LibraryTypes)

local function getFolderPreview(p1, List)
	-- upvalues: getFolderPreview (copy)
	if p1.className ~= "Folder" then
		return nil
	end
	local List1 = {}
	
	for _, Value in List do
		if Value.folderId == p1.id and Value.kind == p1.kind then
			if Value.className ~= "Folder" then
				return Value
			end
			table.insert(List1, Value)
		end
	end
	local FolderPreview = nil
	for _, Value in List1 do
		FolderPreview = getFolderPreview(Value, List)
		
		if FolderPreview ~= nil then
			return FolderPreview
		end
	end
	return nil
end

return getFolderPreview