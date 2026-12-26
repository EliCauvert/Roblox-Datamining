-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UniverseActivationStoreTypesModule = require(script.UniverseActivationStoreTypes)

return {
	Audience = UniverseActivationStoreTypesModule.Audience,
	createUniverseActivationStore = require(script.createUniverseActivationStore),
	getUniverseActivationStore = require(script.getUniverseActivationStore),
	UniverseActivationStoreTypes = UniverseActivationStoreTypesModule
}