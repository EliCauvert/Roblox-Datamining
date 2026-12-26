-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ConversationModule = require(AppChat.Models.Conversation)
local Immutable = require(Parent.AppCommonLib).Immutable

return function(p1, p2)
	-- upvalues: ConversationModule (copy), Immutable (copy)
	if p2.conversationType == ConversationModule.Type.ONE_TO_ONE_CONVERSATION then
		local IdForFakeOneOnOneResult = ConversationModule.IdForFakeOneOnOne(p2.participants)
		
		if p1[IdForFakeOneOnOneResult] ~= nil then
			p1 = Immutable.Set(p1, IdForFakeOneOnOneResult, nil)
		end
	end
	if p1[p2.id] then
		return p1
	else
		return Immutable.Set(p1, p2.id, p2)
	end
end