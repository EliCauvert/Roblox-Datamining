-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ChatBubbleEnumModule = require(script.Parent.ChatBubbleEnum)
local MessageGroupShapeModule = require(script.Parent.Parent.Grouping.MessageGroupShape)
local GetGroupCornerRadiiModule = require(script.Parent.Parent.Grouping.getGroupCornerRadii)
local Map = {
	[ChatBubbleEnumModule.BUBBLE_VARIANTS.SINGLE] = MessageGroupShapeModule.Position.Only,
	[ChatBubbleEnumModule.BUBBLE_VARIANTS.TOP] = MessageGroupShapeModule.Position.First,
	[ChatBubbleEnumModule.BUBBLE_VARIANTS.MIDDLE] = MessageGroupShapeModule.Position.Middle,
	[ChatBubbleEnumModule.BUBBLE_VARIANTS.BOTTOM] = MessageGroupShapeModule.Position.Last
}

return function(p1, p2, p3)
	-- upvalues: GetGroupCornerRadiiModule (copy), MessageGroupShapeModule (copy), Map (copy)
	return GetGroupCornerRadiiModule({
		direction = if p2 then MessageGroupShapeModule.Direction.Incoming else MessageGroupShapeModule.Direction.Outgoing,
		position = Map[p1]
	}, p3)
end