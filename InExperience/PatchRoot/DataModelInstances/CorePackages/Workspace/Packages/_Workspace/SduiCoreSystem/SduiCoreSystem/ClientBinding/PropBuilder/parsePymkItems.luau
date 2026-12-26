-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1)
	if typeof(p1) ~= "table" then
		return nil
	end
	local Items = p1.items or p1
	
	if typeof(Items) ~= "table" then
		return nil
	end
	local List = {}
	
	for Rank, Item in Items do
		if typeof(Item) == "table" then
			local ItemId = Item.item_id
			
			if ItemId ~= nil and ItemId ~= "" then
				table.insert(List, {
					id = tostring(ItemId),
					rank = Rank,
					hasPendingFriendRequest = Item.has_pending_friend_request == true
				})
			end
		end
	end
	return List
end