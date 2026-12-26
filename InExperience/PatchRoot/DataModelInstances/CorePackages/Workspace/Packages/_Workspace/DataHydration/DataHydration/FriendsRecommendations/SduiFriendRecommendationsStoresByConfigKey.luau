-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CreateSduiFriendRecommendationsStoreModule = require(script.Parent.createSduiFriendRecommendationsStore)
local T = {}

return {
	get = function(p1)
		-- upvalues: T (copy), CreateSduiFriendRecommendationsStoreModule (copy)
		local p2 = p1 or "Home"
		local Entry = T[p2]
		
		if Entry == nil then
			Entry = CreateSduiFriendRecommendationsStoreModule()
			T[p2] = Entry
		end
		return Entry
	end,
	dispose = function(Key)
		-- upvalues: T (copy)
		local Entry = T[Key]
		
		if Entry then
			Entry.dispose()
			T[Key] = nil
		end
	end
}