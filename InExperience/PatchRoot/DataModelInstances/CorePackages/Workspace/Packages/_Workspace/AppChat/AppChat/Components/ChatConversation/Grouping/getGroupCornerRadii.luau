local MessageGroupShapeModule = require(script.Parent.MessageGroupShape)
local FFlagAppChatAttachTextToLinkCardModule = require(script:FindFirstAncestor("AppChat").Flags.FFlagAppChatAttachTextToLinkCard)
local Direction = MessageGroupShapeModule.Direction
local Position = MessageGroupShapeModule.Position

local function getPositionCornerRadii(p1, BottomLeft)
	-- upvalues: Position (copy), Direction (copy)
	if p1.position == Position.Only then
		return {
			topLeft = BottomLeft,
			topRight = BottomLeft,
			bottomLeft = BottomLeft,
			bottomRight = BottomLeft
		}
	else
		local BottomLeft1 = if p1.position == Position.First then BottomLeft else 0
		local BottomLeft2 = if p1.position == Position.Last then BottomLeft else 0
		
		return if p1.direction == Direction.Incoming then {
			topLeft = BottomLeft1,
			topRight = BottomLeft,
			bottomLeft = BottomLeft2,
			bottomRight = BottomLeft
		} else {
			topLeft = BottomLeft,
			topRight = BottomLeft1,
			bottomLeft = BottomLeft,
			bottomRight = BottomLeft2
		}
	end
end

return function(p1, BottomLeft)
	-- upvalues: getPositionCornerRadii (copy), FFlagAppChatAttachTextToLinkCardModule (copy)
	local PositionCornerRadii = getPositionCornerRadii(p1, BottomLeft)
	
	if FFlagAppChatAttachTextToLinkCardModule then
		if p1.joinedAbove then
			PositionCornerRadii.topLeft = 0
			PositionCornerRadii.topRight = 0
		end
		if p1.joinedBelow then
			PositionCornerRadii.bottomLeft = 0
			PositionCornerRadii.bottomRight = 0
		end
	end
	return PositionCornerRadii
end