-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.AppChatNetworking)
local ReactionsModule = require(Parent.Reactions)
local _ = require(Parent.ReactionsUserList)

return function(List, p1, Callback)
	-- upvalues: ReactionsModule (copy)
	local T = {}
	
	for _, Value in List do
		local CallbackResult = Callback(Value.emote_id)
		
		if CallbackResult ~= nil then
			local Entry = T[CallbackResult] or {}
			T[CallbackResult] = Entry
			local ReactionsPage = Value.reactions_page
			
			if ReactionsPage ~= nil then
				table.move(ReactionsPage.reactors, 1, #ReactionsPage.reactors, #Entry + 1, Entry)
			end
		end
	end
	local List1 = {}
	
	for _, Reaction in ReactionsModule.Utils.getTopReactions(p1, math.huge).reactions do
		local Entry = T[Reaction] or {}
		for i = #Entry, 1, -1 do
			table.insert(List1, {
				userId = tostring(Entry[i].user_id),
				reactionType = Reaction
			})
		end
	end
	return List1
end