-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SuggestionType = require(script.Parent.Types).SuggestionType

return {
	createSmartSuggestionActionHandler = function(p1)
		-- upvalues: SuggestionType (copy)
		local Methods = {
			[SuggestionType.Message] = function(p2, p3)
				-- upvalues: p1 (copy)
				return p1.sendMessage(p3, p2.message.text)
			end,
			[SuggestionType.GameCard] = function(p2, p3)
				-- upvalues: p1 (copy)
				return p1.sendGameLinkChatMessage(p3, p2.game_card.universe_id)
			end,
			[SuggestionType.StartParty] = function(_, p2)
				-- upvalues: p1 (copy)
				return p1.startParty(p2)
			end
		}
		
		return function(p2, p3)
			-- upvalues: Methods (copy)
			local Method = Methods[p2.type]
			
			if not Method then
				error(`SmartSuggestionActionHandler: unknown suggestion type "{tostring(p7.type)}"`)
			end
			return Method(p2, p3)
		end
	end
}