-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local _ = require(WhatsNew.Types)
local GetWhatsNewStoreModule = require(WhatsNew.store.GetWhatsNewStore)
local LoadWhatsNewRegistryModule = require(WhatsNew.registry.LoadWhatsNewRegistry)
local _ = require(WhatsNew.registry.ScopeActions)
local CreateResolveDepsModule = require(WhatsNew.storage.createResolveDeps)
local Flag = false

return {
	ensureWhatsNewStoreInitialized = function(p1)
		-- upvalues: Flag (ref), CreateResolveDepsModule (copy), LoadWhatsNewRegistryModule (copy), GetWhatsNewStoreModule (copy)
		if not Flag then
			local Deps = p1.deps or CreateResolveDepsModule.createResolveDeps()
			GetWhatsNewStoreModule().initialize({
				rootTourMap = LoadWhatsNewRegistryModule.loadBundledRegistry(Deps, { scopeActions = p1.scopeActions }),
				scopeActions = p1.scopeActions
			})
			Flag = true
		end
	end,
	resetForTests = function()
		-- upvalues: Flag (ref), GetWhatsNewStoreModule (copy)
		Flag = false
		GetWhatsNewStoreModule().resetForTests()
	end
}