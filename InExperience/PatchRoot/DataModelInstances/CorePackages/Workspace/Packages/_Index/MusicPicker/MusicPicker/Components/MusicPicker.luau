-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local ReactModule = require(MusicPicker.Parent.React)
local MusicPickerContextModule = require(MusicPicker.Context.MusicPickerContext)
local MusicPickerViewModule = require(MusicPicker.Components.MusicPickerView)
local UseMusicPickerViewModelModule = require(MusicPicker.Hooks.useMusicPickerViewModel)
local UseMusicPickerAnalyticsModule = require(MusicPicker.Hooks.useMusicPickerAnalytics)
local _ = require(MusicPicker.Types.MusicPickerTypes)

local function MusicPickerBase(p1)
	-- upvalues: UseMusicPickerViewModelModule (copy), ReactModule (copy), MusicPickerViewModule (copy)
	local UseMusicPickerViewModelModuleResult = UseMusicPickerViewModelModule({
		tabs = p1.tabs,
		onQueryChanged = p1.onQueryChanged,
		onTabChanged = p1.onTabChanged,
		initialQuery = p1.initialQuery
	})
	
	return ReactModule.createElement(MusicPickerViewModule, {
		titleText = p1.titleText,
		searchPlaceholder = p1.searchPlaceholder,
		searchText = UseMusicPickerViewModelModuleResult.searchText,
		mode = UseMusicPickerViewModelModuleResult.mode,
		showTabs = p1.showTabs,
		tabs = p1.tabs,
		activeTabId = UseMusicPickerViewModelModuleResult.activeTabId,
		searchContent = p1.searchContent,
		onSearchChanged = UseMusicPickerViewModelModuleResult.onSearchChanged,
		onSubmitSearch = UseMusicPickerViewModelModuleResult.onSubmitSearch,
		onTabSelected = UseMusicPickerViewModelModuleResult.onTabSelected,
		onClose = p1.onClose,
		onSelect = p1.onSelect,
		safeAreaInsets = p1.safeAreaInsets
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), MusicPickerContextModule (copy), UseMusicPickerAnalyticsModule (copy), MusicPickerBase (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local T = {}
		
		for _, Tab in p1.tabs do
			for _, Item in Tab.content.items do
				T[Item.id] = Item
			end
		end
		for _, Item1 in p1.searchContent.items do
			T[Item1.id] = Item1
		end
		return T
	end, { p1.tabs, p1.searchContent })
	local UseContextResult = ReactModule.useContext(MusicPickerContextModule)
	local UseMusicPickerAnalyticsModuleResult = UseMusicPickerAnalyticsModule({
		source = p1.source,
		previewingId = UseContextResult.previewingId,
		savedIds = UseContextResult.savedIds,
		itemsById = UseMemoResult
	})
	
	return ReactModule.createElement(MusicPickerContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: UseContextResult (copy), UseMusicPickerAnalyticsModuleResult (copy)
			return {
				previewingId = UseContextResult.previewingId,
				togglePreview = function(PreviewingId)
					-- upvalues: UseContextResult (upval), UseMusicPickerAnalyticsModuleResult (upval)
					if UseContextResult.previewingId == PreviewingId then
						UseMusicPickerAnalyticsModuleResult(PreviewingId)
					end
					UseContextResult.togglePreview(PreviewingId)
				end,
				savedIds = UseContextResult.savedIds,
				toggleSaved = UseContextResult.toggleSaved,
				showSaveButton = UseContextResult.showSaveButton
			}
		end, { UseContextResult, UseMusicPickerAnalyticsModuleResult })
	}, { Picker = ReactModule.createElement(MusicPickerBase, p1) })
end