-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	Color3FromString = function(Text: string): Color3
		local Unpacked, Unpacked2, Unpacked3 = unpack(Text:split("/"))
		
		return (Color3.fromRGB(tonumber(Unpacked), tonumber(Unpacked2), (tonumber(Unpacked3))))
	end
}