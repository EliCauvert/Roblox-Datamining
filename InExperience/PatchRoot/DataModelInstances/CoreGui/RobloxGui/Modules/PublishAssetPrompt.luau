-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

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
	local Meta = setmetatable({}, Module)
	local Element = RoactModule.createElement(PublishAssetPromptAppModule)
	
	if FFlagUseSignalsForPublishAssetPromptModule then
		Meta.store = GetIECPublishPromptStoreModule(false)
	else
		Meta.store = RoduxModule.Store.new(ReducerModule, nil, { RoduxModule.thunkMiddleware })
	end
	local RenderWithCoreScriptsStyleProviderModuleResult = RenderWithCoreScriptsStyleProviderModule({
		LocalizationProvider = RoactModule.createElement(LocalizationProvider, {
			localization = Localization.new(LocalizationService.RobloxLocaleId)
		}, { PublishAssetPromptApp = Element })
	})
	local RenderWithCoreScriptsStyleProviderModuleResult1 = if FFlagUseSignalsForPublishAssetPromptModule then RenderWithCoreScriptsStyleProviderModuleResult else RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = Meta.store }, {
		ThemeProvider = RenderWithCoreScriptsStyleProviderModuleResult
	})
	Meta.root = RoactModule.createElement("Folder", { Name = "PublishAssetPrompt" }, RenderWithCoreScriptsStyleProviderModuleResult1)
	Meta.element = RoactModule.mount(Meta.root, CoreGui, "PublishAssetPrompt")
	Meta.serviceConnections = ConnectAssetServiceEventsModule(Meta.store)
	
	return Meta
end

return Module.new()