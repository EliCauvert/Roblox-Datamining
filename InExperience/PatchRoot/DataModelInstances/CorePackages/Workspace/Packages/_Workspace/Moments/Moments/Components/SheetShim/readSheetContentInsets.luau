-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.SheetShimTypes)
local _ = require(script.Parent.getSheetStructure)

return function(p1)
	local Sheet = p1.sheet
	local Scroller = p1.scroller
	local Container = p1.container
	
	if Scroller == nil or Container == nil then
		return if p1.kind == "side" then {
			bottom = 0,
			right = math.clamp(-Sheet.Position.X.Offset, 0, Sheet.Size.X.Offset)
		} else { bottom = 0, right = 0 }
	else
		local NewOffset = Scroller.CanvasSize.Y.Offset + Container.Position.Y.Offset
		local Parent = Sheet.Parent
		local Y = if Parent == nil or not Parent:IsA("GuiBase2d") then Sheet.AbsoluteSize.Y else Parent.AbsoluteSize.Y
		
		return {
			right = 0,
			bottom = math.clamp(Scroller.CanvasPosition.Y - NewOffset, 0, Y)
		}
	end
end