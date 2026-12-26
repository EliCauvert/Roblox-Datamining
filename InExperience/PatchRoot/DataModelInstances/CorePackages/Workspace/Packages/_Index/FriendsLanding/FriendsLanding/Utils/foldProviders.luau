-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Roact = require(script:FindFirstAncestor("FriendsLanding").dependencies).Roact

return function(Element, List)
	-- upvalues: Roact (copy)
	local Element1 = Element
	
	for _, Value in List do
		Element1 = Roact.createElement(Value[1], Value[2], { Element1 })
	end
	return Element1
end