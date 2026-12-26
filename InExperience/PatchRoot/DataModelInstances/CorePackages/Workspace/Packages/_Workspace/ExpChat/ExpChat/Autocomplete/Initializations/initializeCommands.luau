-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TextChatService = game:GetService("TextChatService")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local List = require(Parent.llama).List
local ExpChatSharedModule = require(Parent.ExpChatShared)
local InitialCommandsModule = require(script.Parent.initialCommands)
local TextChatCommands = {}

local function getCommandKeys()
	-- upvalues: TextChatService (copy), TextChatCommands (copy)
	local List = {}
	
	for _, TextChatCommand in ipairs((TextChatService:GetDescendants())) do
		if TextChatCommand.ClassName == "TextChatCommand" and string.sub(TextChatCommand.PrimaryAlias, 1, 1) == "/" then
			if TextChatCommand.AutocompleteVisible then
				table.insert(List, TextChatCommand.PrimaryAlias)
			end
			table.insert(TextChatCommands, TextChatCommand)
		end
	end
	return List
end

return function(p1)
	-- upvalues: getCommandKeys (copy), List (copy), ExpChatSharedModule (copy), InitialCommandsModule (copy), TextChatCommands (copy)
	List.map(getCommandKeys(), function(p2)
		-- upvalues: p1 (copy)
		p1.trie:insert(p2)
	end)
	
	for _, Value in ExpChatSharedModule.Commands.getVirtualLocalEnabledCommands() do
		for _, Alia in Value.alias do
			p1.trie:insert(Alia)
		end
	end
	InitialCommandsModule(TextChatCommands)
	
	return p1.trie
end