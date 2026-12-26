-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.ArgCheck)
local Map = {
	[Enum.SwipeDirection.Up] = "up",
	[Enum.SwipeDirection.Right] = "right",
	[Enum.SwipeDirection.Down] = "down",
	[Enum.SwipeDirection.Left] = "left"
}

return function(p1, p2, Elt, p3, Cstm)
	-- upvalues: ArgCheckModule (copy), Map (copy)
	ArgCheckModule.isType(p2, "string", "eventContext")
	ArgCheckModule.isType(Elt, "string", "elementName")
	local Data = { elt = Elt, dir = Map[p3] }
	
	if Cstm ~= nil then
		ArgCheckModule.isType(Cstm, "string", "extraData")
		Data.cstm = Cstm
	end
	p1:setRBXEventStream(p2, "touchSwipe", Data)
end