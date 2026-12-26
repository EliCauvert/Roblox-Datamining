-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RoactRodux = require(script:FindFirstAncestor("PurchasePrompt").Parent.PurchasePromptDeps).RoactRodux

return function(p1, p2)
	-- upvalues: RoactRodux (copy)
	return function(p3)
		-- upvalues: RoactRodux (upval), p1 (copy), p2 (copy)
		local v1 = RoactRodux.UNSTABLE_connect2(p1, p2)(p3)
		
		function v1.getUnconnected()
			-- upvalues: p3 (copy)
			return p3
		end
		
		return v1
	end
end