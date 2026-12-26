-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local RoactModule = require(script:FindFirstAncestor("RoactUtils").Parent.Roact)

return function(p1)
	-- upvalues: RoactModule (copy)
	p1.forwardRef = p1[RoactModule.Ref]
	p1[RoactModule.Ref] = nil
	
	return p1
end