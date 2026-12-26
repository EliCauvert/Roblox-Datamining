-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script:FindFirstAncestor("AppChat").Models.ConversationChannels)

return function(List, p1)
	for i, Value in List do
		if Value and Value.type == "one_to_one" and Value.participants then
			for _, Participant in Value.participants do
				if Participant == p1 then
					return i
				end
			end
		end
	end
	return nil
end