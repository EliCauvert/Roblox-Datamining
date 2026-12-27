local MODALPOSITIONOFFSETModule = require(script.Parent.MODAL_POSITION_OFFSET)

return function(p1: number, p2)
	-- upvalues: MODALPOSITIONOFFSETModule (copy)
	return if p2 then {
		position = UDim2.new(0.5, 0, 0.5, p1 / 2),
		anchorPoint = Vector2.new(0.5, 0.5)
	} else {
		position = UDim2.new(0.5, 0, 0, p1 + MODALPOSITIONOFFSETModule),
		anchorPoint = Vector2.new(0.5, 0)
	}
end