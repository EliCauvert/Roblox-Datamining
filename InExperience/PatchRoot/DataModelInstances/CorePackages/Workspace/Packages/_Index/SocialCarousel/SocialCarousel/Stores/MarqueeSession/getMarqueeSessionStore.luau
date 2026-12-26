-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CreateMarqueeSessionStoreModule = require(script.Parent.createMarqueeSessionStore)
local Tbl = {}

return {
	getMarqueeSessionStore = function(Key)
		-- upvalues: Tbl (copy), CreateMarqueeSessionStoreModule (copy)
		local Entry = Tbl[Key]
		
		if Entry == nil then
			local MarqueeSessionStoreModule = CreateMarqueeSessionStoreModule()
			Tbl[Key] = MarqueeSessionStoreModule
			
			return MarqueeSessionStoreModule
		else
			return Entry
		end
	end,
	resetMarqueeSessionStores = function()
		-- upvalues: Tbl (copy)
		table.clear(Tbl)
	end
}