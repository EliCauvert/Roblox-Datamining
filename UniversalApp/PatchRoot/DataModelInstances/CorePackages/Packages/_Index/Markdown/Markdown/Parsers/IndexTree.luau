-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Types)

local function assignIndex(p1, Index) --[[ Line: 4 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: assignIndex (copy)
	p1.index = Index
	
	if p1.children then
		for i, Child in p1.children do
			assignIndex(Child, i)
		end
	end
end

return function(p2)
	-- upvalues: assignIndex (copy)
	assignIndex(p2, 1)
	return p2
end