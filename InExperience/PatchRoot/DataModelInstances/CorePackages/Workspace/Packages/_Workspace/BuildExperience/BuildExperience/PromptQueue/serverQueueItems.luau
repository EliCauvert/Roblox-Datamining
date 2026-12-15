local _ = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local _ = require(script.Parent.PromptQueueTypes)
local ServerQueueItemsModule = {
	toQueueItem = function(NewItem, AddedAt)
		local List = nil
		
		if NewItem.images ~= nil and #NewItem.images > 0 then
			List = {}
			
			for _, image in NewItem.images do
				table.insert(List, { uri = image.uri })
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

function ServerQueueItemsModule.toQueueItems(List)
	-- upvalues: ServerQueueItemsModule (copy)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, ServerQueueItemsModule.toQueueItem(value, value.addedAt))
	end
	return List1
end

function ServerQueueItemsModule.toNewItem(Text, Images, Tbl, Id)
	local List = {}
	
	for _, image in Images do
		table.insert(List, { uri = image.uri })
	end
	return {
		id = Id,
		text = Text,
		resources = if #Tbl > 0 then table.clone(Tbl) else nil,
		images = if #List > 0 then List else nil,
		clientCopy = { images = Images, resourceAttachments = Tbl }
	}
end

function ServerQueueItemsModule.countAttachments(NewItem): number
	return (if NewItem.images == nil then 0 else #NewItem.images) + (if NewItem.resources == nil then 0 else #NewItem.resources)
end

return ServerQueueItemsModule