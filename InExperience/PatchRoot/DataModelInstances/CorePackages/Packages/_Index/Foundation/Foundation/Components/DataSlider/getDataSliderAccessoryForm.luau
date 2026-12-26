-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local function getTrackWidth(p1, p2)
	if not p1.isSides then
		return p1.width
	end
	local Width = p1.width
	
	for _, Accessory in p1.accessories do
		local p3 = Accessory.hasIcon and (p2 or not Accessory.hasText)
		local IconWidth = if p3 then p1.iconWidth else Accessory.textWidth
		
		if IconWidth == nil then
			return nil
		end
		Width -= IconWidth + p1.gap
	end
	return Width
end

return function(p4): string
	-- upvalues: getTrackWidth (copy)
	local TrackWidth = getTrackWidth(p4, false)
	
	if TrackWidth == nil or p4.textMinTrackWidth <= TrackWidth then
		return "Text"
	else
		local TrackWidth1 = getTrackWidth(p4, true)
		
		return if TrackWidth1 and p4.accessoryMinTrackWidth <= TrackWidth1 then "Icon" else "Hidden"
	end
end