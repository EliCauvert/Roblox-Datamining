local AppChat = script:FindFirstAncestor("AppChat")
local AddMessageModule = require(script.Parent.Parent.Parent.Utils.addMessage)
local GetRobloxUrlMatchesModule = require(script.Parent.getRobloxUrlMatches)
local FFlagAppChatFullPlaintextBeforeGameCardsModule = require(AppChat.Flags.FFlagAppChatFullPlaintextBeforeGameCards)
local Text = require(AppChat.Parent.AppCommonLib).Text

return function(Text1: string)
	-- upvalues: GetRobloxUrlMatchesModule (copy), FFlagAppChatFullPlaintextBeforeGameCardsModule (copy), AddMessageModule (copy), Text (copy)
	local List = {}
	local RobloxUrlMatchesModule = GetRobloxUrlMatchesModule(Text1)
	
	if FFlagAppChatFullPlaintextBeforeGameCardsModule then
		List = AddMessageModule(List, Text1)
		
		for _, value in RobloxUrlMatchesModule do
			table.insert(List, value.result)
		end
		return List
	else
		if RobloxUrlMatchesModule == nil or #RobloxUrlMatchesModule == 0 then
			return AddMessageModule(List, Text1)
		end
		local NewEndIndex = 1
		
		for _, value1 in RobloxUrlMatchesModule do
			List = AddMessageModule(List, Text.Trim(Text1:sub(NewEndIndex, value1.startIndex - 1)))
			table.insert(List, value1.result)
			NewEndIndex = value1.endIndex + 1
		end
		return AddMessageModule(List, Text.Trim(Text1:sub(NewEndIndex)))
	end
end