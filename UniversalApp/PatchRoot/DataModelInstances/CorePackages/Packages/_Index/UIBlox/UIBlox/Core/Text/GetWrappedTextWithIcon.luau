-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetTextSizeModule = require(script.Parent.GetTextSize)

return function(Text, p1, p2, p3, p4): string
	-- upvalues: GetTextSizeModule (copy)
	return string.rep(" ", (math.ceil((p3 + p4) / (GetTextSizeModule("  ", p1, p2, Vector2.new(0, 0)) - GetTextSizeModule(" ", p1, p2, Vector2.new(0, 0))).X))) .. Text
end