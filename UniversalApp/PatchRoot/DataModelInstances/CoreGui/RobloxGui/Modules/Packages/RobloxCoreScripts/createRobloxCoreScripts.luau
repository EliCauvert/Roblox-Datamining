local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local AssembleAppModule = require(Parent.AppRoot.assembleApp)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local CreateRoseChromeViewModelModule = require(Parent.RoseChrome.createRoseChromeViewModel)
local CreateInExperienceHostModule = require(script.Parent.createInExperienceHost)
local CreateRobloxCoreScriptsAssemblyModule = require(script.Parent.createRobloxCoreScriptsAssembly)
local TopbarInsetWriterModule = require(script.Parent.topbarInsetWriter)

return function(p1)
	-- upvalues: CreateInExperienceHostModule (copy), SetRuntimeHostFunction (copy), GetLocalizationStoreFunction (copy), CreateRobloxCoreScriptsAssemblyModule (copy), AssembleAppModule (copy), CreateRoseChromeViewModelModule (copy), TopbarInsetWriterModule (copy)
	local InExperienceHostModule = CreateInExperienceHostModule()
	SetRuntimeHostFunction(InExperienceHostModule)
	GetLocalizationStoreFunction().registerSource("pages", p1.pageStrings.load)
	local RobloxCoreScriptsAssemblyModule = CreateRobloxCoreScriptsAssemblyModule(p1.registry)
	RobloxCoreScriptsAssemblyModule.sduiRegistrations = p1.sduiRegistrations
	local AssembleAppModuleResult = AssembleAppModule(RobloxCoreScriptsAssemblyModule)
	local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
	local PbarInsetWriterModule = TopbarInsetWriterModule(RoseChromeViewModelModule, InExperienceHostModule.getDisplayStore())
	
	return {
		app = AssembleAppModuleResult,
		chrome = RoseChromeViewModelModule,
		destroy = function()
			-- upvalues: PbarInsetWriterModule (copy), AssembleAppModuleResult (copy)
			PbarInsetWriterModule()
			AssembleAppModuleResult.destroy()
		end
	}
end