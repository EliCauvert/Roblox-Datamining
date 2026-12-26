-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local WidgetPaddingSizing = game:DefineFastInt("WidgetPaddingSizing", 32)

return function(p1)
	-- upvalues: WidgetPaddingSizing (copy)
	local XXLarge = p1.Padding.XXLarge
	
	return ({
		[32] = XXLarge,
		[24] = p1.Padding.XXLarge,
		[20] = p1.Padding.XLarge,
		[16] = p1.Padding.Large
	})[WidgetPaddingSizing] or XXLarge
end