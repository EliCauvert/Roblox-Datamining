-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local _ = require(script.Parent.PromptQueueTypes)
local Module = {
	toQueueItem = function(NewItem, AddedAt)
		local List = nil
		
		if NewItem.images ~= nil and #NewItem.images > 0 then
			List = {}
			
			for _, Image in NewItem.images do
				table.insert(List, { uri = Image.uri })
			end
		end
		return {
			id = NewItem.id,
			text = NewItem.text or "",
			images = List,
			resourceAttachments = if NewItem.resources == nil or #NewItem.resources <= 0 then nil else table.clone(NewItem.resources),
			createdAtMs = AddedAt or 0
		}
	end
}

function Module.toQueueItems(List)
	-- upvalues: Module (copy)
	local QueueItems = {}
	
	for _, Value in List do
		table.insert(QueueItems, Module.toQueueItem(Value, Value.addedAt))
	end
	return QueueItems
end

function Module.toNewItem(Text, Images, Tbl, Id)
	local List = {}
	
	for _, Image in Images do
		table.insert(List, { uri = Image.uri })
	end
	return {
		id = Id,
		text = Text,
		resources = if #Tbl > 0 then table.clone(Tbl) else nil,
		images = if #List > 0 then List else nil,
		clientCopy = { images = Images, resourceAttachments = Tbl }
	}
end

function Module.countAttachments(NewItem): number
	return (if NewItem.images == nil then 0 else #NewItem.images) + (if NewItem.resources == nil then 0 else #NewItem.resources)
end

return Module