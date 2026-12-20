local TypedTutilsModule = require(script:FindFirstAncestor("Components").Parent.Parent.TypedTutils.TypedTutils)
local _UDim = UDim.new(0, 60)

return function(p1, Callback, Callback1)
	-- upvalues: TypedTutilsModule (copy), _UDim (copy)
	return TypedTutilsModule.shallowMemo(function(p2)
		-- upvalues: Callback (copy), Callback1 (copy), p1 (copy), _UDim (upval)
		local CallbackResult = Callback(p2)
		local HasCallbackResult = Callback1(p2) ~= nil
		local Width = p1.inputs(p2).width
		local FillBehavior = p1.inputs(p2).fillBehavior
		local Width1 = Width or (if Width == nil and FillBehavior == nil and CallbackResult then _UDim else nil)
		local Fill = if FillBehavior == nil then if CallbackResult then nil else "Fill" else FillBehavior
		local WidthGaps = 0
		
		if p1.inputs(p2).expandWidthForSecondaryPlayButton and HasCallbackResult and Width1 ~= nil then
			Width1 = UDim.new(Width1.Scale * 2, Width1.Offset * 2)
			WidthGaps = 1
		end
		local Fill1 = if Width1 then "Fill" else Fill
		
		return {
			width = Width1,
			widthGaps = WidthGaps,
			isFill = Fill1 == "Fill",
			childFillBehavior = if HasCallbackResult or Width1 ~= nil then if Fill1 == "Fill" then "Fill" else "Fit" else Fill1,
			buttonSize = p1.inputs(p2).buttonSize or "Medium",
			position = p1.inputs(p2).position,
			layoutOrder = p1.inputs(p2).layoutOrder
		}
	end)
end