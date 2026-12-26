-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Frame: Frame)
	local ValueType = typeof(Frame)
	
	if ValueType == "Rect" then
		return Frame
	elseif ValueType ~= "Instance" then
		return
	end
	return Rect.new(Frame.AbsolutePosition, Frame.AbsolutePosition + Frame.AbsoluteSize)
end