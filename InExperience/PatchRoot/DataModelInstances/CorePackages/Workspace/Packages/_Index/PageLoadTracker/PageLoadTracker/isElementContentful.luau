-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Set = {
	ImageLabel = true,
	ImageButton = true,
	TextLabel = true,
	TextBox = true,
	TextButton = true,
	VideoFrame = true,
	ViewportFrame = true
}

function isElementContentful(Frame)
	-- upvalues: Set (copy)
	return if Frame.Visible and Frame.BackgroundTransparency ~= 1 then Set[Frame.ClassName] else false
end

return isElementContentful