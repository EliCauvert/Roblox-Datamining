-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Roact = require(script:FindFirstAncestor("SocialLibraries").dependencies).Roact

return function(p1)
	-- upvalues: Roact (copy)
	return function(Callback)
		-- upvalues: Roact (upval), p1 (copy)
		assert(type(Callback) == "function", "Expect renderCallback to be a function.")
		
		return Roact.createElement(p1.Consumer, { render = Callback })
	end
end