-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("PurchasePrompt").types)
local Map = {
	[Enum.InfoType.GamePass] = "GamePass",
	[Enum.InfoType.Product] = "DeveloperProduct"
}

return function(p1, p2)
	-- upvalues: Map (copy)
	local Entry = Map[p1]
	
	if Entry == nil then
		return nil
	elseif p2 == nil then
		return nil
	else
		local Text = tostring(p2)
		
		return if Text == "" then nil else { namespace = Entry, targetIdentifier = Text }
	end
end