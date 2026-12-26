-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local _ = require(script:FindFirstAncestor("AppChat").Parent.AppChatNetworking)
local _ = require(script.Parent.Parent.GetMessageReactionsStore.createMessageReactionsStore)

local function removeViewer(Tbl, UserId)
	local Copy = table.clone(Tbl)
	Copy.count = Tbl.count - 1
	Copy.has_user_reacted = false
	local ReactionsPage = Tbl.reactions_page
	
	if ReactionsPage ~= nil then
		local Reactors = {}
		
		for _, Reactor in ReactionsPage.reactors do
			if Reactor.user_id ~= UserId then
				table.insert(Reactors, Reactor)
			end
		end
		local Copy1 = table.clone(ReactionsPage)
		Copy1.reactors = Reactors
		Copy.reactions_page = Copy1
	end
	return Copy
end

local function addViewer(Tbl, User_id)
	local Copy = table.clone(Tbl)
	Copy.count = Tbl.count + 1
	Copy.has_user_reacted = true
	
	if User_id ~= nil then
		local ReactionsPage = Tbl.reactions_page
		local Reactors = { { user_id = User_id } }
		
		if ReactionsPage == nil then
			Copy.reactions_page = { reactors = Reactors }
		else
			for _, Reactor in ReactionsPage.reactors do
				table.insert(Reactors, Reactor)
			end
			local Copy1 = table.clone(ReactionsPage)
			Copy1.reactors = Reactors
			Copy.reactions_page = Copy1
			
			return Copy
		end
	end
	return Copy
end

return function(p1, User_id)
	-- upvalues: removeViewer (copy), addViewer (copy)
	local Pending = p1.pending
	
	if Pending == nil then
		return p1.reactions
	end
	local EmoteId = Pending.emoteId
	local Flag = false
	local List = {}
	
	for _, Reaction in p1.reactions do
		local IsEmoteIdMatch = Reaction.emote_id == EmoteId
		
		if IsEmoteIdMatch then
			Flag = true
		end
		if Reaction.has_user_reacted and not IsEmoteIdMatch then
			if Reaction.count > 1 then
				table.insert(List, (removeViewer(Reaction, User_id)))
			end
		elseif IsEmoteIdMatch and not Reaction.has_user_reacted then
			table.insert(List, (addViewer(Reaction, User_id)))
		else
			table.insert(List, Reaction)
		end
	end
	if EmoteId ~= nil and not Flag then
		table.insert(List, (addViewer({ count = 0, emote_id = EmoteId }, User_id)))
	end
	return List
end