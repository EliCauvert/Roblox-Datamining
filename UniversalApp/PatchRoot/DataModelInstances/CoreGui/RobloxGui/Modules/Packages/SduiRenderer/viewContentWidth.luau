local _ = script:FindFirstAncestor("SduiRenderer").Parent
local config = { top = true, bottom = true, left = true, right = true }
table.freeze(config)

local function _(p1, p2)
	return if p1 == nil then 0 elseif typeof(p1) == "UDim" then p1.Scale * p2 + p1.Offset else nil
end

local function horizontalPadding(Padding: number, NewScale)
	-- upvalues: config (copy)
	if Padding == nil then
		return 0
	end
	if typeof(Padding) == "number" then
		return Padding * 2
	end
	if typeof(Padding) == "Vector2" then
		return 2 * Padding.X
	end
	if typeof(Padding) == "UDim" then
		return (if Padding == nil then 0 elseif typeof(Padding) == "UDim" then Padding.Scale * NewScale + Padding.Offset else nil) * 2
	end
	if typeof(Padding) == "UDim2" then
		local X = Padding.X
		
		return (if X == nil then 0 elseif typeof(X) == "UDim" then X.Scale * NewScale + X.Offset else nil) * 2
	end
	if typeof(Padding) ~= "table" then
		return nil
	end
	for i in Padding do
		if not config[i] then
			return nil
		end
	end
	local Left = Padding.left
	local NewScale1 = if Left == nil then 0 elseif typeof(Left) == "UDim" then Left.Scale * NewScale + Left.Offset else nil
	local Right = Padding.right
	local NewScale2 = if Right == nil then 0 elseif typeof(Right) == "UDim" then Right.Scale * NewScale + Right.Offset else nil
	
	return if NewScale1 == nil or NewScale2 == nil then nil else NewScale1 + NewScale2
end

return function(p1, NewScale)
	-- upvalues: horizontalPadding (copy)
	local AutomaticSize = p1.automaticSize
	
	if typeof(AutomaticSize) == "EnumItem" and (AutomaticSize == Enum.AutomaticSize.X or AutomaticSize == Enum.AutomaticSize.XY) then
		return nil
	end
	local SizeConstraint = p1.sizeConstraint
	
	if typeof(SizeConstraint) == "EnumItem" and SizeConstraint == Enum.SizeConstraint.RelativeYY then
		return nil
	end
	local Scale = p1.scale
	
	if Scale ~= nil and Scale ~= 1 or p1.aspectRatio ~= nil then
		return nil
	end
	local NewScale1 = NewScale
	local Size = p1.size
	
	if typeof(Size) == "UDim2" then
		local X = Size.X
		NewScale1 = if X == nil then 0 elseif typeof(X) == "UDim" then X.Scale * NewScale + X.Offset else nil
	elseif Size ~= nil then
		return nil
	end
	local HorizontalPaddingResult = horizontalPadding(p1.padding, NewScale1)
	
	return if HorizontalPaddingResult == nil then nil else math.max(0, NewScale1 - HorizontalPaddingResult)
end