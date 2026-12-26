-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetTextSizeOffsetFunction = require(script.Parent.Parent.Parent.Foundation).Utility.getTextSizeOffset

return function(_)
	-- upvalues: GetTextSizeOffsetFunction (copy)
	local TextSizeOffset = GetTextSizeOffsetFunction()
	
	return TextSizeOffset ~= nil, TextSizeOffset
end