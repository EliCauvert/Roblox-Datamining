-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)

return function(Tbl)
	if #Tbl <= 1 then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		table.sort(Copy, function(A, B): boolean
			return if A.robuxAmount == B.robuxAmount then A.id < B.id else B.robuxAmount < A.robuxAmount
		end)
		
		return Copy
	end
end