-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local Axis = require(ViewRecyclerRoblox.Parent.ViewRecycler).Axis
local AxisMapModule = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)
local Module = {}

function Module.get(p1, p2, p3, p4)
	-- upvalues: Module (copy), AxisMapModule (copy)
	if p1 ~= nil then
		return AxisMapModule.positionFor(p1, p2, p4), AxisMapModule.sizeFor(p1, p2, p3)
	elseif p3 then
		return UDim2.new(), Module.getHostSize(Module.getAutomaticSize(p2, true))
	else
		return UDim2.new(), UDim2.new()
	end
end

function Module.getAutomaticSize(Y, p1)
	-- upvalues: Axis (copy)
	return if p1 then if Y == Axis.Y then Enum.AutomaticSize.Y else Enum.AutomaticSize.X else Enum.AutomaticSize.None
end

function Module.getHostSize(AutomaticSize): UDim2
	if AutomaticSize == Enum.AutomaticSize.None then
		return UDim2.fromScale(1, 1)
	elseif AutomaticSize == Enum.AutomaticSize.X then
		return UDim2.fromScale(0, 1)
	elseif AutomaticSize == Enum.AutomaticSize.Y then
		return UDim2.fromScale(1, 0)
	else
		return UDim2.new()
	end
end

return Module