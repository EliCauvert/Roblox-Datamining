local Parent = script:FindFirstAncestor("ShareSheet").Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local FoundationModule = require(Parent.Foundation)
local InExperienceLocalesModule = require(Parent.InExperienceLocales)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagShareSheetLazyHostModule = require(script.Parent.Flags.FFlagShareSheetLazyHost)
local GetUniversalShareSheetStoreModule = require(script.Parent.Stores.GetUniversalShareSheetStore)
local UniversalShareSheetHostModule = if FFlagShareSheetLazyHostModule then nil else require(script.Parent.Components.UniversalShareSheet.UniversalShareSheetHost)
local GetLocalizationServiceStoreFunction = LocalizationModule.GetLocalizationServiceStore
local Localization = InExperienceLocalesModule.Localization
local LocalizationProvider = LocalizationModule.LocalizationProvider
local UniversalShareSheetHostModule1 = nil

local function LazyUniversalShareSheetHost()
	-- upvalues: GetUniversalShareSheetStoreModule (copy), SignalsReactModule (copy), UniversalShareSheetHostModule1 (ref), ReactModule (copy)
	if SignalsReactModule.useSignalState(GetUniversalShareSheetStoreModule().getRequest) ~= nil and UniversalShareSheetHostModule1 == nil then
		UniversalShareSheetHostModule1 = require(script.Parent.Components.UniversalShareSheet.UniversalShareSheetHost)
	end
	return if UniversalShareSheetHostModule1 == nil then nil else ReactModule.createElement(UniversalShareSheetHostModule1)
end

local function UniversalShareSheetScreenGui()
	-- upvalues: ReactModule (copy), GetLocalizationServiceStoreFunction (copy), SignalsReactModule (copy), Localization (copy), FoundationModule (copy), AppCommonLibModule (copy), LocalizationProvider (copy), FFlagShareSheetLazyHostModule (copy), LazyUniversalShareSheetHost (copy), UniversalShareSheetHostModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetLocalizationServiceStoreFunction().getRobloxLocaleId)
	
	return ReactModule.createElement("ScreenGui", {
		DisplayOrder = 15,
		IgnoreGuiInset = true,
		Name = "UniversalShareSheetScreenGui",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ref = UseStateResult2
	}, {
		FoundationProvider = ReactModule.createElement(FoundationModule.FoundationProvider, {
			colorMode = FoundationModule.Enums.ColorMode.Dark,
			device = AppCommonLibModule.getDeviceType()
		}, {
			LocalizationProvider = ReactModule.createElement(LocalizationProvider, {
				localization = ReactModule.useMemo(function()
					-- upvalues: Localization (upval), UseSignalStateResult (copy)
					return Localization.new(UseSignalStateResult)
				end, { UseSignalStateResult })
			}, {
				OverlayProvider = if UseStateResult == nil then nil else ReactModule.createElement(FoundationModule.OverlayProvider, { gui = UseStateResult }, {
					Host = ReactModule.createElement(if FFlagShareSheetLazyHostModule then LazyUniversalShareSheetHost else UniversalShareSheetHostModule)
				})
			})
		})
	})
end

return {
	mount = function(Parent)
		-- upvalues: ReactRobloxModule (copy), ReactModule (copy), UniversalShareSheetScreenGui (copy)
		local UniversalShareSheetScreenGuiRoot = Instance.new("Folder")
		UniversalShareSheetScreenGuiRoot.Name = "UniversalShareSheetScreenGuiRoot"
		UniversalShareSheetScreenGuiRoot.Parent = Parent
		local Root = ReactRobloxModule.createRoot(UniversalShareSheetScreenGuiRoot)
		Root:render(ReactModule.createElement(UniversalShareSheetScreenGui))
		
		return Root
	end
}