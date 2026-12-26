-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SendEmojiExpressionModule = require(script.Parent.sendEmojiExpression)
local SendPresetExpressionModule = require(script.Parent.sendPresetExpression)

return function(p1, p2, p3)
	-- upvalues: SendPresetExpressionModule (copy), SendEmojiExpressionModule (copy)
	if p1.kind == "preset" then
		return SendPresetExpressionModule(p1.presetId, p2)
	elseif p1.kind == "emoji" then
		return SendEmojiExpressionModule(p1.unicode, p2, p3)
	else
		return false
	end
end