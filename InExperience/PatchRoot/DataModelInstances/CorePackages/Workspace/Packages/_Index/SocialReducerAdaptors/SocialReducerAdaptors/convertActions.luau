-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Llama = require(script:FindFirstAncestor("SocialReducerAdaptors").dependencies).llama

return function(p1, p2, p3)
	-- upvalues: Llama (copy)
	return function(p4, p5)
		-- upvalues: p3 (copy), p2 (copy), Llama (upval), p1 (copy)
		local p6 = p4 or p3
		local List = { p5 }
		local Callback = p2[p5.type]
		
		if Callback then
			List = Callback(p5)
		end
		return Llama.List.reduce(List, p1, p6)
	end
end