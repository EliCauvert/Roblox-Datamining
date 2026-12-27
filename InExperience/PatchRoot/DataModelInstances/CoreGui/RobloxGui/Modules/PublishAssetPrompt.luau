local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local RenderWithCoreScriptsStyleProviderModule = require(script.Parent.Common.renderWithCoreScriptsStyleProvider)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local RoactModule = require(CorePackages.Packages.Roact)
local RoduxModule = require(CorePackages.Packages.Rodux)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local PublishAssetPromptAppModule = require(script.Components.PublishAssetPromptApp)
local ReducerModule = require(script.Reducer)
local ConnectAssetServiceEventsModule = require(script.ConnectAssetServiceEvents)
local FFlagUseSignalsForPublishAssetPromptModule = require(script.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStoreModule = if FFlagUseSignalsForPublishAssetPromptModule then require(script.Stores.GetIECPublishPromptStore) else nil
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), RoactModule (copy), PublishAssetPromptAppModule (copy), FFlagUseSignalsForPublishAssetPromptModule (copy), GetIECPublishPromptStoreModule (copy), RoduxModule (copy), ReducerModule (copy), RenderWithCoreScriptsStyleProviderModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), RoactRoduxModule (copy), CoreGui (copy), ConnectAssetServiceEventsModule (copy)
	local self = setmetatable({}, Module)
	local Element = RoactModule.createElement(PublishAssetPromptAppModule)
	
	if FFlagUseSignalsForPublishAssetPromptModule then
		self.store = GetIECPublishPromptStoreModule(false)
	else
		self.store = RoduxModule.Store.new(ReducerModule, nil, { RoduxModule.thunkMiddleware })
	end
	local RenderWithCoreScriptsStyleProviderModuleResult = RenderWithCoreScriptsStyleProviderModule({
		LocalizationProvider = RoactModule.createElement(LocalizationProvider, {
			localization = Localization.new(LocalizationService.RobloxLocaleId)
		}, { PublishAssetPromptApp = Element })
	})
	self.root = RoactModule.createElement("Folder", { Name = "PublishAssetPrompt" }, if FFlagUseSignalsForPublishAssetPromptModule then RenderWithCoreScriptsStyleProviderModuleResult else RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = self.store }, {
		ThemeProvider = RenderWithCoreScriptsStyleProviderModuleResult
	}))
	self.element = RoactModule.mount(self.root, CoreGui, "PublishAssetPrompt")
	self.serviceConnections = ConnectAssetServiceEventsModule(self.store)
	
	return self
end

return Module.new()