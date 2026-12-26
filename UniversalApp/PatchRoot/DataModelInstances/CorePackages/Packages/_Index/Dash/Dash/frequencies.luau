-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local _ = require(Parent.Types)
local ReduceModule = require(Parent.reduce)

return function(p1, Callback)
	-- upvalues: ReduceModule (copy)
	return ReduceModule(p1, function(p2, p3, p4)
		-- upvalues: Callback (copy)
		local CallbackResult = if Callback then Callback(p3, p4) else p3
		
		if p2[CallbackResult] == nil then
			p2[CallbackResult] = 1
			
			return p2
		else
			p2[CallbackResult] += 1
			
			return p2
		end
	end, {})
end