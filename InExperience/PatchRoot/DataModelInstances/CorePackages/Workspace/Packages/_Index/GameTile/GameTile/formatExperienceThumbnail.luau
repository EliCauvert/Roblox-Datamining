-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2, p3): string
	local A = 384
	local B = 216
	
	if p3 then
		A = 768
		B = 432
	end
	return if p1 and p1 ~= "0" then `rbxthumb://type=Asset&id={p1}&w={A}&h={B}` else `rbxthumb://type=GameThumbnail&id={p2}&w={A}&h={B}`
end