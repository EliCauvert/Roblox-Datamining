-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ModalPositionOffsetModule = require(script.Parent.MODAL_POSITION_OFFSET)

return function(p1: number, p2)
	-- upvalues: ModalPositionOffsetModule (copy)
	return if p2 then {
		position = UDim2.new(0.5, 0, 0.5, p1 / 2),
		anchorPoint = Vector2.new(0.5, 0.5)
	} else {
		position = UDim2.new(0.5, 0, 0, p1 + ModalPositionOffsetModule),
		anchorPoint = Vector2.new(0.5, 0)
	}
end