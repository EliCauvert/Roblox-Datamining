-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local Children = p1.children
	
	for i = #p1.providers, 1, -1 do
		Children = ReactModule.cloneElement(p1.providers[i], nil, Children)
	end
	return Children
end