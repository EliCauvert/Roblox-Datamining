local _ = script:FindFirstAncestor("AppChrome").Parent

local function screenBoxOf(Vector, Vector1, Beyond)
	local Rounded = math.round(Vector.x)
	local Rounded1 = math.round(Vector.y)
	local Rounded2 = math.round(Vector.x + Vector.width)
	local Rounded3 = math.round(Vector.y + Vector.height)
	local Rounded4 = math.round(Vector1.width)
	local Rounded5 = math.round(Vector1.height)
	
	return {
		left = if Rounded <= 0 then Vector1.x - Beyond.left else Vector1.x + Rounded,
		top = if Rounded1 <= 0 then Vector1.y - Beyond.top else Vector1.y + Rounded1,
		right = if Rounded4 <= Rounded2 then Vector1.x + Rounded4 + Beyond.right else Vector1.x + Rounded2,
		bottom = if Rounded5 <= Rounded3 then Vector1.y + Rounded5 + Beyond.bottom else Vector1.y + Rounded3
	}
end

return {
	screenBoxOf = screenBoxOf,
	deriveHeaderArt = function(p1)
		-- upvalues: screenBoxOf (copy)
		local Pane = p1.pane
		local Area = p1.area
		local Header = p1.header
		
		if math.round(Pane.x + Pane.width) - math.round(Pane.x) <= 0 or Header.barHeight <= 0 then
			return nil
		else
			local ScreenBoxOfResult = screenBoxOf(Pane, Area, p1.beyond)
			local NewY = Area.y + math.round(Pane.y) + Header.top
			
			return {
				x = ScreenBoxOfResult.left - (Area.x + math.round(Pane.x)),
				y = ScreenBoxOfResult.top - NewY,
				width = ScreenBoxOfResult.right - ScreenBoxOfResult.left,
				height = NewY + Header.statusBar + Header.barHeight - ScreenBoxOfResult.top
			}
		end
	end,
	artAtTravel = function(Vector, p1)
		return {
			x = Vector.x,
			y = Vector.y + p1,
			width = Vector.width,
			height = math.max(0, Vector.height - p1)
		}
	end,
	themeBackgroundBox = function(Vector, p1, Value: number)
		local Rounded = math.round(Vector.width)
		
		return {
			left = Vector.x - p1.left,
			top = Vector.y - p1.top,
			right = if Value == nil or math.round(Value) >= Rounded then Vector.x + Rounded + p1.right else Vector.x + math.round(Value),
			bottom = Vector.y + math.round(Vector.height) + p1.bottom
		}
	end
}