-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Roact = require(script:FindFirstAncestor("SocialLibraries").dependencies).Roact
local NewModule = require(script.Parent.new)

return function(p1)
	-- upvalues: Roact (copy), NewModule (copy)
	return NewModule(Roact.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }), p1)
end