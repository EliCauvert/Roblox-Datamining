-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text: string): string
	if Text == nil or Text == "" then
		return ""
	else
		local FoundAt: number? = string.find(Text, "http://www.roblox.com/asset/?id=", 1, true)
		
		return if FoundAt and FoundAt == 1 then `rbxthumb://type=Asset&id={string.sub(Text, 33)}&w=768&h=432` elseif tonumber(Text) then `rbxthumb://type=Asset&id={Text}&w=768&h=432` else Text
	end
end