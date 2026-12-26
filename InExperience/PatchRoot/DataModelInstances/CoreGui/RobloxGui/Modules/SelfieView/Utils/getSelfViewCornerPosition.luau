-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(SelfViewPosition, p1): UDim2?
	local ScreenSize = p1.screenSize
	local WindowSize = p1.windowSize
	local ScreenSideOffset = p1.screenSideOffset
	
	if SelfViewPosition == Enum.SelfViewPosition.TopLeft then
		return UDim2.fromOffset(ScreenSideOffset, p1.windowPadding)
	elseif SelfViewPosition == Enum.SelfViewPosition.TopRight then
		return UDim2.fromOffset(ScreenSize.X - (WindowSize.X.Offset + ScreenSideOffset), p1.windowPadding)
	elseif SelfViewPosition == Enum.SelfViewPosition.BottomLeft then
		return UDim2.fromOffset(ScreenSideOffset, ScreenSize.Y - (p1.topBarHeight + WindowSize.Y.Offset + p1.windowPadding))
	elseif SelfViewPosition == Enum.SelfViewPosition.BottomRight then
		return UDim2.fromOffset(ScreenSize.X - (WindowSize.X.Offset + ScreenSideOffset), ScreenSize.Y - (p1.topBarHeight + WindowSize.Y.Offset + p1.windowPadding))
	else
		return nil
	end
end