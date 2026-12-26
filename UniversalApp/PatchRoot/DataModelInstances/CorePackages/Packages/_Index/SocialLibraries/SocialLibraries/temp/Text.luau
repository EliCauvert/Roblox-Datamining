-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TextService = game:GetService("TextService")
local Module = { _TEMP_PATCHED_PADDING = Vector2.new(0, 0) }

if not game:GetEngineFeature("TextBoundsRoundUp") then
	Module._TEMP_PATCHED_PADDING = Vector2.new(2, 2)
end
function Module.GetTextBounds(String, p1, FontSize, Vector)
	-- upvalues: TextService (copy), Module (copy)
	return TextService:GetTextSize(String, FontSize, p1, Vector) + Module._TEMP_PATCHED_PADDING
end

function Module.GetTextWidth(p1, p2, p3)
	-- upvalues: Module (copy)
	return Module.GetTextBounds(p1, p2, p3, Vector2.new(10000, 10000)).X
end

function Module.GetTextHeight(p1, p2, p3, X)
	-- upvalues: Module (copy)
	return Module.GetTextBounds(p1, p2, p3, Vector2.new(X, 10000)).Y
end

return Module