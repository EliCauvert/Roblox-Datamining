-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(Text: string)
	local Players = game:GetService("Players")
	
	if not Text then
		return {}
	end
	local Lowered = string.lower(Text)
	
	if string.sub(Lowered, 1, 1) == "@" then
		local Segment = string.sub(Lowered, 2)
		
		for _, Player in Players:GetPlayers() do
			if string.lower(Player.Name) == Segment then
				return {
					{
						userId = tostring(Player.UserId),
						username = Player.Name,
						displayName = Player.DisplayName
					}
				}
			end
		end
		return {}
	else
		local List = {}
		
		for _, Player in Players:GetPlayers() do
			if string.lower(Player.DisplayName) == Lowered then
				table.insert(List, {
					userId = tostring(Player.UserId),
					username = Player.Name,
					displayName = Player.DisplayName
				})
			end
		end
		return List
	end
end