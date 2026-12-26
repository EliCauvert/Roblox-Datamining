-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("SceneUnderstanding").wiring.types)

return function(p1)
	local List = {}
	
	for _, OutputPin in p1:GetOutputPins() do
		for _, ConnectedWire in p1:GetConnectedWires(OutputPin) do
			table.insert(List, ConnectedWire)
		end
	end
	return List
end