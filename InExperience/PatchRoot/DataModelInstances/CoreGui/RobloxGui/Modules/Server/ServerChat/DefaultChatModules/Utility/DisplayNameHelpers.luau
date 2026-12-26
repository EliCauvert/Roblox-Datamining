-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Players = game:GetService("Players")
local ChatSettingsModule = require(game:GetService("Chat"):WaitForChild("ClientChatModules"):WaitForChild("ChatSettings"))
local CommandErrorCodes = { ChattingToSelf = 1, NoMatches = 2, MultipleMatches = 3 }

return {
	CommandErrorCodes = CommandErrorCodes,
	getUserNameFromChattedName = function(Text: string, Name, p1)
		-- upvalues: CommandErrorCodes (copy), Players (copy), ChatSettingsModule (copy)
		if Name == Text then
			return Name, CommandErrorCodes.ChattingToSelf
		end
		local Players1 = Players:GetPlayers()
		
		for _, Value in pairs(Players1) do
			if string.lower(Value.Name) == string.lower(Text) then
				return Value.Name, nil
			end
		end
		local Count = 0
		local Name1 = nil
		
		if ChatSettingsModule.PlayerDisplayNamesEnabled then
			for _, Player in pairs(Players1) do
				if Player.Name ~= Name and string.lower(Player.DisplayName) == string.lower(Text) then
					Count += 1
					Name1 = Player.Name
				end
			end
		end
		if Count == 1 then
			return Name1, nil
		elseif Count == 0 then
			if p1 == Text then
				return p1, CommandErrorCodes.ChattingToSelf
			else
				return Text, CommandErrorCodes.NoMatches
			end
		elseif Count >= 2 then
			return Text, CommandErrorCodes.MultipleMatches
		end
	end,
	getUsersWithDisplayNameString = function(Text: string, Name): string
		-- upvalues: Players (copy)
		local Names = {}
		local Text1 = ""
		
		for _, Player in pairs((Players:GetPlayers())) do
			if Player.Name ~= Name and string.lower(Player.DisplayName) == string.lower(Text) then
				table.insert(Names, Player.Name)
			end
		end
		for i, Name1 in pairs(Names) do
			if i == #Names then
				Text1 ..= "@" .. Name1
			else
				Text1 ..= "@" .. Name1 .. ", "
			end
		end
		return Text1
	end
}