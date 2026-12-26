-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ChatSheetViewModule = require(BuildExperience.Components.ChatSheet.ChatSheetView)
local _ = require(BuildExperience.Components.ChatSheet.useChatSheetViewModel)
local GetLibraryStoreModule = require(BuildExperience.Stores.GetLibraryStore)
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local GetLaunchFoundationThemeModule = if FFlagBuildExperienceLibraryAppTheme then require(script.Parent.getLaunchFoundationTheme) else nil
local LibraryChatSheetOverlayModule = require(script.Parent.LibraryChatSheetOverlay)
local UseLibraryChatSheetViewModelModule = require(script.Parent.useLibraryChatSheetViewModel)
local Map = { ["Color.Common.Backdrop"] = "Color.None" }

local function onBoundsChanged(p1, p2)
	-- upvalues: GetLibraryStoreModule (copy)
	local LibraryStoreModule = GetLibraryStoreModule()
	LibraryStoreModule.setWorldChatTop(p1)
	LibraryStoreModule.setWorldChatLeft(p2)
end

local Computed = SignalsModule.createComputed(function(p1)
	-- upvalues: GetLibraryStoreModule (copy)
	local WorldViewportRect = GetLibraryStoreModule().getWorldViewportRect(p1)
	
	return if WorldViewportRect == nil then nil else WorldViewportRect.Min.Y
end)

local function ViewportTopOverlay(Tbl)
	-- upvalues: SignalsReactModule (copy), Computed (copy), ReactModule (copy), LibraryChatSheetOverlayModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(Computed)
	local Copy = table.clone(Tbl)
	Copy.top = UseSignalStateResult
	
	return ReactModule.createElement(LibraryChatSheetOverlayModule, Copy)
end

return function(p1)
	-- upvalues: RoactUtilsModule (copy), FoundationModule (copy), UseLibraryChatSheetViewModelModule (copy), FFlagBuildExperienceLibraryAppTheme (copy), GetLaunchFoundationThemeModule (copy), ReactModule (copy), Map (copy), ViewportTopOverlay (copy), onBoundsChanged (copy), ChatSheetViewModule (copy)
	local UseSelectedThemeResult = RoactUtilsModule.Hooks.useSelectedTheme()
	local UseOverlayResult = FoundationModule.Hooks.useOverlay()
	local ScreenGui = if UseOverlayResult == nil then nil else UseOverlayResult:FindFirstAncestorWhichIsA("ScreenGui")
	local UseLibraryChatSheetViewModelModuleResult = UseLibraryChatSheetViewModelModule(p1)
	local LaunchFoundationThemeModule = if FFlagBuildExperienceLibraryAppTheme then GetLaunchFoundationThemeModule(UseSelectedThemeResult) else nil
	
	return ReactModule.createElement(FoundationModule.FoundationProvider, {
		colorMode = if LaunchFoundationThemeModule == nil then if UseSelectedThemeResult == "light" then FoundationModule.Enums.ColorMode.Light else FoundationModule.Enums.ColorMode.Dark else LaunchFoundationThemeModule.colorMode,
		themeName = if LaunchFoundationThemeModule == nil then nil else LaunchFoundationThemeModule.themeName,
		overlayGui = {
			DisplayOrder = if ScreenGui == nil then nil else ScreenGui.DisplayOrder
		},
		tokenOverrides = Map
	}, {
		Overlay = ReactModule.createElement(ViewportTopOverlay, {
			isOpen = UseLibraryChatSheetViewModelModuleResult.isOpen,
			snapPoints = UseLibraryChatSheetViewModelModuleResult.snapPoints,
			onBoundsChanged = onBoundsChanged,
			renderSheet = function(SnapPoints, OnFramesChanged, OnSnapPointChanged)
				-- upvalues: UseLibraryChatSheetViewModelModuleResult (copy), ReactModule (upval), ChatSheetViewModule (upval)
				local Copy = table.clone(UseLibraryChatSheetViewModelModuleResult)
				Copy.snapPoints = SnapPoints
				Copy.onFramesChanged = OnFramesChanged
				Copy.onSnapPointChanged = OnSnapPointChanged
				
				return ReactModule.createElement(ChatSheetViewModule, Copy)
			end
		})
	})
end