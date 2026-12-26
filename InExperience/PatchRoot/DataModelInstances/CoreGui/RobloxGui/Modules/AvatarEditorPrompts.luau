-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local RenderWithCoreScriptsStyleProviderModule = require(CoreGui:WaitForChild("RobloxGui").Modules.Common.renderWithCoreScriptsStyleProvider)
local RoactModule = require(CorePackages.Packages.Roact)
local RoduxModule = require(CorePackages.Packages.Rodux)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local FoundationModule = require(CorePackages.Packages.Foundation)
local AvatarEditorPromptsAppModule = require(script.Components.AvatarEditorPromptsApp)
local ReducerModule = require(script.Reducer)
local GetGameNameModule = require(script.Thunks.GetGameName)
local AvatarEditorPromptsPolicyModule = require(script.AvatarEditorPromptsPolicy)
local RoactGlobalConfigModule = require(script.RoactGlobalConfig)
local ConnectAvatarEditorServiceEventsModule = require(script.ConnectAvatarEditorServiceEvents)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), RoactGlobalConfigModule (copy), RoactModule (copy), RoduxModule (copy), ReducerModule (copy), GetGameNameModule (copy), RoactRoduxModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), FoundationModule (copy), AvatarEditorPromptsPolicyModule (copy), RenderWithCoreScriptsStyleProviderModule (copy), AvatarEditorPromptsAppModule (copy), CoreGui (copy), ConnectAvatarEditorServiceEventsModule (copy)
	local Meta = setmetatable({}, Module)
	
	if RoactGlobalConfigModule.propValidation then
		RoactModule.setGlobalConfig({ propValidation = true })
	end
	if RoactGlobalConfigModule.elementTracing then
		RoactModule.setGlobalConfig({ elementTracing = true })
	end
	Meta.store = RoduxModule.Store.new(ReducerModule, nil, { RoduxModule.thunkMiddleware })
	Meta.store:dispatch(GetGameNameModule)
	local Element = RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = Meta.store }, {
		LocalizationProvider = RoactModule.createElement(LocalizationProvider, {
			localization = Localization.new(LocalizationService.RobloxLocaleId)
		}, {
			FoundationProvider = RoactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
				PolicyProvider = RoactModule.createElement(AvatarEditorPromptsPolicyModule.Provider, { policy = { AvatarEditorPromptsPolicyModule.Mapper } }, {
					ThemeProvider = RenderWithCoreScriptsStyleProviderModule({
						AvatarEditorPromptsApp = RoactModule.createElement(AvatarEditorPromptsAppModule)
					})
				})
			})
		})
	})
	Meta.root = RoactModule.createElement("Folder", { Name = "AvatarEditorPromptsApp" }, Element)
	Meta.element = RoactModule.mount(Meta.root, CoreGui, "AvatarEditorPrompts")
	Meta.serviceConnections = ConnectAvatarEditorServiceEventsModule(Meta.store)
	
	return Meta
end

return Module.new()