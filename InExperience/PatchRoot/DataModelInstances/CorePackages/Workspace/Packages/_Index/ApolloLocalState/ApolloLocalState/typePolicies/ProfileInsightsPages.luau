-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MergeListsModule = require(script.Parent.utils.mergeLists)

return {
	fields = {
		profileInsights = {
			merge = function(_, p1, p2)
				-- upvalues: MergeListsModule (copy)
				return MergeListsModule(p1, p2)
			end
		}
	}
}