-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local SignalsModule = require(Parent.Signals)
local RobloxAppNavigationModule = require(Parent.RobloxAppNavigation)
local CreateLegacyNavigationStoreModule = require(NavigationRodux.createLegacyNavigationStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateLegacyNavigationStoreModule (copy), RobloxAppNavigationModule (copy)
	return CreateLegacyNavigationStoreModule(RobloxAppNavigationModule.AppNavigationRegistry.get())
end)