local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local MemoizeFunction = require(Parent.AppCommonLib).memoize
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local TEXTMEASUREMENTLIMIT = require(AppChat.Constants).ChatInputBar.TEXT_MEASUREMENT_LIMIT
local _Vector2 = Vector2.new(TEXTMEASUREMENTLIMIT, TEXTMEASUREMENTLIMIT)

return MemoizeFunction(function(p1, p2)
	-- upvalues: GetTextSizeFunction (copy), _Vector2 (copy)
	return p2 + GetTextSizeFunction("", p2, p1, _Vector2).Y
end)