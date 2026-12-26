-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Element = require(script:FindFirstAncestor("Packages").Dev.Rhodium).Element
local FindFirstInstanceModule = require(script.Parent.findFirstInstance)

return function(p1, p2)
	-- upvalues: FindFirstInstanceModule (copy), Element (copy)
	local FirstInstanceModule = FindFirstInstanceModule(p1, p2)
	
	if FirstInstanceModule then
		return Element.new("game." .. FirstInstanceModule:GetFullName())
	else
		return nil
	end
end