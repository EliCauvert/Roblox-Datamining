-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AppShortcutBar").Parent
local SignalsModule = require(Parent.Signals)
local CreateShortcutBarStatusStoreModule = require(script.createShortcutBarStatusStore)

if require(Parent.SharedFlags).FFlagEnableStickyShortcutBarOnAllPlatforms then
	return require(Parent.AppShortcutBarStore).GetShortcutBarStatusStore
else
	return SignalsModule.createComputed(CreateShortcutBarStatusStoreModule)
end