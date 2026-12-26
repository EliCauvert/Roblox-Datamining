-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.StyleTypes)

return function(p1)
	-- upvalues: ConstantsModule (copy)
	local _Font = p1.font
	
	return (p1 and p1.nameTopPadding or ConstantsModule.NAME_TOP_PADDING) + _Font.BaseSize * _Font.CaptionHeader.RelativeSize + (p1 and p1.contextualTopPadding or ConstantsModule.CONTEXTUAL_TOP_PADDING) + _Font.BaseSize * _Font.CaptionBody.RelativeSize * (p1 and p1.maxLinesNumber or ConstantsModule.LINES_MAX)
end