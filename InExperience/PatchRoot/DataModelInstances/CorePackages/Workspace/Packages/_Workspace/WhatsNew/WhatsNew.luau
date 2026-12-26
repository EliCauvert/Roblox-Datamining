-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LoadWhatsNewRegistryModule = require(script.registry.LoadWhatsNewRegistry)

return {
	["jest.config"] = script["jest.config"],
	Constants = require(script.Constants),
	Enums = require(script.Enums),
	scopeActions = require(script.registry.ScopeActions),
	Loader = {
		validateRegistry = require(script.registry.validateRegistry),
		loadWhatsNewRegistry = LoadWhatsNewRegistryModule.loadWhatsNewRegistry,
		loadBundledRegistry = LoadWhatsNewRegistryModule.loadBundledRegistry
	},
	GetWhatsNewStore = require(script.store.GetWhatsNewStore),
	useWhatsNewRuntimeState = require(script.hooks.useWhatsNewRuntimeState),
	WhatsNewAnchor = require(script.components.WhatsNewAnchor),
	WhatsNewScreenHost = require(script.components.WhatsNewScreenHost),
	WhatsNewTourtip = require(script.components.WhatsNewTourtip),
	EntryStorage = require(script.storage.EntryStorage),
	createInGameWhatsNewHost = require(script.createInGameWhatsNewHost).createInGameWhatsNewHost
}