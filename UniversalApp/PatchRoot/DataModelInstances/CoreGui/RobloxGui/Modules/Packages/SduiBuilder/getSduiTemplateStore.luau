local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local SignalsModule = require(Parent.Signals)
local HostScopedModule = require(Parent.Host.hostScoped)
local CreateKeyedClientStorageModule = require(Parent.Data.createKeyedClientStorage)
local ObserveUserIdModule = require(Parent.Data.observeUserId)
local RunAppSduiInstallerOnceFunction = require(SduiBuilder.AppSduiInstaller).runAppSduiInstallerOnce
local CreateCachedTemplatesModule = require(SduiBuilder.createCachedTemplates)
local SduiTemplateBundleModule = require(SduiBuilder.sduiTemplateBundle)
local SduiTemplateCodecModule = require(SduiBuilder.sduiTemplateCodec)
local TemplateLocaleModule = require(SduiBuilder.templateLocale)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiBuilderTemplateStore = HostScopedModule("SduiBuilder.templateStore", function(p1)
	-- upvalues: RunAppSduiInstallerOnceFunction (copy), CreateCachedTemplatesModule (copy), SduiTemplateBundleModule (copy), CreateKeyedClientStorageModule (copy), SduiTemplateCodecModule (copy), TemplateLocaleModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), ObserveUserIdModule (copy), SignalsModule (copy)
	RunAppSduiInstallerOnceFunction()
	local CachedTemplatesModule = CreateCachedTemplatesModule({
		bundle = SduiTemplateBundleModule.get(),
		disk = CreateKeyedClientStorageModule(p1, "SduiTemplates/", 2592000000),
		codec = SduiTemplateCodecModule,
		localeId = TemplateLocaleModule.currentLocaleId,
		defer = function(p2)
			-- upvalues: p1 (copy)
			p1.clock.delay(0, p2)
		end,
		report = function(p2, p3)
			-- upvalues: SduiLoggerModule (upval), SduiErrorsModule (upval)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToAddTemplates, {
				name = `SduiTemplateStore.{p2}`,
				message = `cached templates {p2}: {p3}`
			}, "SduiTemplateStore")
		end
	})
	
	local function setUser(p2)
		-- upvalues: CachedTemplatesModule (copy)
		CachedTemplatesModule.setUser(if p2 == nil then nil else tostring(p2))
	end
	
	local UserIdResult = p1.identity.userId(false)
	CachedTemplatesModule.setUser(if UserIdResult == nil then nil else tostring(UserIdResult))
	local ObserveUserIdModuleResult = ObserveUserIdModule(p1.identity, setUser)
	local t = {}
	
	local function _(Key)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(0)
			Entry = { get = Signal, set = Signal2 }
			t[Key] = Entry
		end
		return Entry
	end
	
	return {
		store = {
			getTemplate = CachedTemplatesModule.getTemplate,
			getCachedRobloxComponentToTemplateId = CachedTemplatesModule.getMapping,
			getTemplateForRobloxComponent = function(p2, p3)
				-- upvalues: CachedTemplatesModule (copy)
				local MappingEntry = CachedTemplatesModule.getMapping(p2)[p3]
				
				return if MappingEntry == nil then nil else CachedTemplatesModule.getTemplate(MappingEntry)
			end,
			getSurfaceTemplateMaps = function(p2)
				-- upvalues: CachedTemplatesModule (copy)
				local Templates = {}
				local Templates1 = {}
				
				for i, value in CachedTemplatesModule.getMapping(p2) do
					local Template = CachedTemplatesModule.getTemplate(value)
					
					if Template then
						Templates1[i] = Template
						Templates[value] = Template
					end
				end
				return Templates, Templates1
			end,
			applyLive = function(p3)
				-- upvalues: CachedTemplatesModule (copy), t (copy)
				for i in CachedTemplatesModule.applyLive(p3) do
					local Entry = t[i]
					
					if Entry ~= nil then
						Entry.set(Entry.get(false) + 1)
					end
				end
			end,
			resolveTranslation = CachedTemplatesModule.resolveTranslation,
			getSurfaceRevision = function(Key)
				-- upvalues: t (copy), SignalsModule (upval)
				local Entry = t[Key]
				
				if Entry == nil then
					local Signal, Signal2 = SignalsModule.createSignal(0)
					Entry = { get = Signal, set = Signal2 }
					t[Key] = Entry
				end
				return Entry.get
			end
		},
		dispose = function()
			-- upvalues: ObserveUserIdModuleResult (copy), CachedTemplatesModule (copy)
			ObserveUserIdModuleResult()
			CachedTemplatesModule.setUser(nil)
		end
	}
end)

return function()
	-- upvalues: SduiBuilderTemplateStore (copy)
	return SduiBuilderTemplateStore.get().store
end