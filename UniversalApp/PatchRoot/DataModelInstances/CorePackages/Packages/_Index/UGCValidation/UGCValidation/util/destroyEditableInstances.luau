-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Parent.util.Types)

local function destroyHelper(List)
	for _, Value in List do
		for _, Value1 in Value do
			if Value1.created and Value1.instance then
				Value1.instance:Destroy()
			end
		end
	end
end

return function(p1, p2)
	-- upvalues: destroyHelper (copy)
	destroyHelper(p1)
	destroyHelper(p2)
end