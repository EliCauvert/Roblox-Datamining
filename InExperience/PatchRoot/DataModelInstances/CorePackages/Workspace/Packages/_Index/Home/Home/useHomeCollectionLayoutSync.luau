-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local ReactModule = require(Parent.React)
local StartHomeCollectionLayoutSyncModule = require(Home.startHomeCollectionLayoutSync)
local FFlagEnableHomePageSduiPrefetch = require(Parent.SharedFlags).FFlagEnableHomePageSduiPrefetch

return function()
	-- upvalues: ReactModule (copy), FFlagEnableHomePageSduiPrefetch (copy), StartHomeCollectionLayoutSyncModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: FFlagEnableHomePageSduiPrefetch (upval), StartHomeCollectionLayoutSyncModule (upval)
		if not FFlagEnableHomePageSduiPrefetch then return end
		return StartHomeCollectionLayoutSyncModule()
	end, {})
end