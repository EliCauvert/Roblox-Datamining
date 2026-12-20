local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local AssembleAppModule = require(Parent.AppRoot.assembleApp)
local CreateApiModule = require(Parent.ToastNotifications.createApi)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local StartToastNotificationsModule = require(Parent.ToastNotifications.startToastNotifications)
local StartSquadsModule = require(Parent.Squads.startSquads)
local StartFramerateThrottleModule = require(script.Parent.startFramerateThrottle)
local PagesSessionRoutesModule = require(Parent.Pages.PagesSessionRoutes)
local CreateModule = require(Parent.AppChromeContributions.create)
local Create = require(Parent.AppChromeContributions.headerWidgets).create
local CreateWidgetsModule = require(Parent.AppChromeContributions.createWidgets)
local CreateChromePolicyModule = require(Parent.AppPolicy.createChromePolicy)
local TabsEnabledModule = require(Parent.AppPolicy.tabsEnabled)
local PagesTabsModule = require(Parent.Pages.PagesTabs)
local SubtabsEnabledModule = require(Parent.AppPolicy.subtabsEnabled)
local PagesSubtabsModule = require(Parent.Pages.PagesSubtabs)
local UniversalAppRootPatchesModule = require(script.Parent.UniversalAppRootPatches)
local ThemeArtModule = require(Parent.AppTheme.themeArt)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local AttachAppTelemetryModule = require(script.Parent.attachAppTelemetry)

local function robloxAppAssembly(Registry, p1)
	-- upvalues: UniversalAppRootPatchesModule (copy), ThemeArtModule (copy), PagesSessionRoutesModule (copy), CreateModule (copy), Create (copy), CreateWidgetsModule (copy), AttachAppTelemetryModule (copy), CreateApiModule (copy), StartToastNotificationsModule (copy), StartSquadsModule (copy), StartFramerateThrottleModule (copy)
	return {
		hasBumpers = true,
		createRegistry = Registry.create,
		createNavigationStructure = function()
			-- upvalues: Registry (copy), UniversalAppRootPatchesModule (upval)
			return Registry.createNavigationStructure(UniversalAppRootPatchesModule)
		end,
		shell = {
			startup = { startupRoute = "Startup", landingRoute = "Landing" }
		},
		chrome = {
			hasNavBar = true,
			themeArt = function(p2)
				-- upvalues: ThemeArtModule (upval), p1 (copy)
				return ThemeArtModule(p1.getTheme(p2 or false))
			end
		},
		sessionRoutes = PagesSessionRoutesModule,
		contributions = {
			create = CreateModule,
			createHeaderWidgets = Create,
			createWidgets = CreateWidgetsModule
		},
		telemetry = AttachAppTelemetryModule,
		interactionFeedbackConfigs = function()
			return require(script.Parent.interactionFeedbackConfigs)
		end,
		soundLibrary = function()
			return require(script.Parent.soundLibrary)()
		end,
		startServices = function(Host)
			-- upvalues: CreateApiModule (upval), StartToastNotificationsModule (upval), StartSquadsModule (upval), StartFramerateThrottleModule (upval)
			local ApiModule = CreateApiModule()
			local StartToastNotificationsModuleResult = StartToastNotificationsModule(Host, ApiModule)
			local StartSquadsModuleResult = StartSquadsModule({
				host = Host,
				toast = ApiModule,
				launchExperience = function(PlaceId)
					-- upvalues: Host (copy)
					Host.launchExperience(PlaceId.placeId, {
						gameInstanceId = PlaceId.gameInstanceId,
						isPrivateServer = PlaceId.isPrivateParty,
						joinAttemptId = PlaceId.joinAttemptId,
						joinAttemptOrigin = PlaceId.joinAttemptOrigin
					})
				end
			})
			local StartFramerateThrottleModuleResult = StartFramerateThrottleModule(Host)
			
			return function()
				-- upvalues: StartFramerateThrottleModuleResult (copy), StartSquadsModuleResult (copy), StartToastNotificationsModuleResult (copy)
				StartFramerateThrottleModuleResult()
				StartSquadsModuleResult.stop()
				StartToastNotificationsModuleResult()
			end
		end
	}
end

return function(p1)
	-- upvalues: GetLocalizationStoreFunction (copy), GetRuntimeHostFunction (copy), robloxAppAssembly (copy), CreateChromePolicyModule (copy), PagesTabsModule (copy), TabsEnabledModule (copy), HostFlagsModule (copy), PagesSubtabsModule (copy), SubtabsEnabledModule (copy), UniversalAppRootPatchesModule (copy), AssembleAppModule (copy)
	GetLocalizationStoreFunction().registerSource("pages", p1.pageStrings.load)
	local RuntimeHost = GetRuntimeHostFunction()
	local RobloxAppAssemblyResult = robloxAppAssembly(p1.registry, RuntimeHost)
	RobloxAppAssemblyResult.policy = CreateChromePolicyModule()
	RobloxAppAssemblyResult.tabsEnabled = {
		read = function()
			-- upvalues: PagesTabsModule (upval), TabsEnabledModule (upval), RuntimeHost (copy), HostFlagsModule (upval)
			return PagesTabsModule.enabledById(TabsEnabledModule(RuntimeHost.experiments, RuntimeHost.getDisplayStore().getDevice(false), HostFlagsModule()))
		end,
		policyUserId = function(p2)
			-- upvalues: RuntimeHost (copy)
			return RuntimeHost.experiments.policyUserId(p2 or false)
		end
	}
	RobloxAppAssemblyResult.subtabsEnabled = PagesSubtabsModule.enabledById(SubtabsEnabledModule(HostFlagsModule()), UniversalAppRootPatchesModule)
	RobloxAppAssemblyResult.sduiRegistrations = p1.sduiRegistrations
	
	return AssembleAppModule(RobloxAppAssemblyResult)
end