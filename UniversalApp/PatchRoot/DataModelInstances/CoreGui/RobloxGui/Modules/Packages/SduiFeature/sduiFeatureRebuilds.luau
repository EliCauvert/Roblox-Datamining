local Parent = script:FindFirstAncestor("SduiFeature").Parent
local SignalsModule = require(Parent.Signals)
local HostScopedModule = require(Parent.Host.hostScoped)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
local SduiFeatureRebuilds = HostScopedModule("SduiFeature.rebuilds", function(_)
	local Surfaces = {}
	
	return {
		surfaces = Surfaces,
		dispose = function()
			-- upvalues: Surfaces (copy)
			for _, surface in Surfaces do
				surface.stop()
			end
			table.clear(Surfaces)
		end
	}
end)

local function rebuildKeys(p1, Name, BuiltAt)
	-- upvalues: GetSduiFeatureStoreModule (copy), TemplateLocaleModule (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy)
	local SduiFeatureStoreModule = GetSduiFeatureStoreModule()
	local CurrentResult = TemplateLocaleModule.current()
	
	for i, key in p1.keys do
		local EntryResult = SduiFeatureStoreModule.entry(i)
		local DataResult = EntryResult.data(false)
		
		if DataResult == nil then
			p1.keys[i] = nil
		elseif i ~= p1.applying and key.builtAt ~= BuiltAt and key.locale == CurrentResult then
			key.builtAt = BuiltAt
			local Success, Result = pcall(key.rebuild, DataResult)
			
			if not Success then
				GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToBuildClientBindingConfig, {
					message = `rebuild errored for {i}: {tostring(Result)}`,
					name = Name
				}, Name)
			elseif Result ~= nil then
				EntryResult.replaceData(Result)
			end
		end
	end
end

local function watch(p2, Key)
	-- upvalues: GetSduiFeatureStoreModule (copy), SignalsModule (copy), rebuildKeys (copy)
	local RevisionResult = p2.revision(false)
	local SduiFeatureStoreModule = GetSduiFeatureStoreModule()
	local GenerationResult = SduiFeatureStoreModule.generation(false)
	p2.stop = SignalsModule.createEffect(function(p3)
		-- upvalues: SduiFeatureStoreModule (copy), p2 (copy), GenerationResult (ref), RevisionResult (ref), rebuildKeys (upval), Key (copy)
		local GenerationResult1 = SduiFeatureStoreModule.generation(p3)
		local RevisionResult1 = p2.revision(p3)
		
		if GenerationResult1 ~= GenerationResult then
			GenerationResult = GenerationResult1
			table.clear(p2.keys)
		end
		if RevisionResult1 ~= RevisionResult then
			RevisionResult = RevisionResult1
			rebuildKeys(p2, Key, RevisionResult1)
		end
	end)
end

return (table.freeze({
	register = function(Key, p2, Locale, Rebuild)
		-- upvalues: SduiFeatureRebuilds (copy), GetSduiTemplateStoreModule (copy), watch (copy)
		local Surfaces = SduiFeatureRebuilds.get().surfaces
		local Surface = Surfaces[Key]
		
		if Surface == nil then
			local config = {
				keys = {},
				revision = GetSduiTemplateStoreModule().getSurfaceRevision(Key),
				stop = function() end
			}
			Surfaces[Key] = config
			watch(config, Key)
			Surface = config
		end
		Surface.keys[p2] = {
			rebuild = Rebuild,
			builtAt = Surface.revision(false),
			locale = Locale
		}
	end,
	applying = function(p2, Applying, Callback)
		-- upvalues: SduiFeatureRebuilds (copy)
		local Surface = SduiFeatureRebuilds.get().surfaces[p2]
		
		if Surface == nil then
			return Callback()
		end
		Surface.applying = Applying
		local Success, Result = pcall(Callback)
		Surface.applying = nil
		
		if not Success then
			error(Result, 0)
		end
		return Result
	end
}))