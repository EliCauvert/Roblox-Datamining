-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local _ = require(Parent.RobloxAppLocales)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceUpdateVerbiageModule = require(BuildExperience.Flags.FFlagBuildExperienceUpdateVerbiage)
local FIntBuildExperienceVersionHistoryLoadMoreViewportPercentModule = require(BuildExperience.Flags.FIntBuildExperienceVersionHistoryLoadMoreViewportPercent)
local LatestVersionCardViewModule = require(script.Parent.LatestVersionCard.LatestVersionCardView)
local LiveVersionCardViewModule = require(script.Parent.LiveVersionCard.LiveVersionCardView)
local RestoreVersionDialogModule = require(script.Parent.RestoreVersionDialog)
local VersionHistoryCardModule = require(script.Parent.VersionHistoryCard)
local VersionHistorySectionModule = require(script.Parent.VersionHistorySection)
local UseScrollEndReachedModule = require(script.Parent.useScrollEndReached)
local VersionHistoryUtilsModule = require(script.Parent.VersionHistoryUtils)
local UseScrollPerformanceTrackerModule = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local Checkbox = FoundationModule.Checkbox
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local VersionHistoryVersionsTitle = LocalizationStringsModule.VERSION_HISTORY_VERSIONS_TITLE

local function VersionHistoryContent(p1)
	-- upvalues: UseScrollPerformanceTrackerModule (copy), UseScrollEndReachedModule (copy), FIntBuildExperienceVersionHistoryLoadMoreViewportPercentModule (copy), ReactModule (copy), Sheet (copy)
	UseScrollPerformanceTrackerModule("LuaApp_Build_VersionHistory_Scroll", p1.scrollingFrameRef)
	UseScrollEndReachedModule(p1.scrollingFrameRef, FIntBuildExperienceVersionHistoryLoadMoreViewportPercentModule / 100, p1.onEndReached)
	
	return ReactModule.createElement(Sheet.Content, { scrollingFrameRef = p1.scrollingFrameRef }, p1.children)
end

return function(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), VersionHistoryVersionsTitle (copy), FFlagBuildExperienceUpdateVerbiageModule (copy), LocalizationModule (copy), LatestVersionCardViewModule (copy), VersionHistoryCardModule (copy), View (copy), Checkbox (copy), Text (copy), UseScaledValueFunction (copy), VersionHistorySectionModule (copy), LiveVersionCardViewModule (copy), Sheet (copy), VersionHistoryContent (copy), RestoreVersionDialogModule (copy), VersionHistoryUtilsModule (copy)
	local TestId = p1.testId or "version-history-bottom-sheet"
	local UseRefResult = ReactModule.useRef(nil)
	local ScrollingFrameRef = p1.scrollingFrameRef or UseRefResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(true)
	local UseLocalizationResult = UseLocalizationFunction({
		allVersions = LocalizationStringsModule.VERSION_HISTORY_ALL_VERSIONS,
		hideAutosaved = LocalizationStringsModule.VERSION_HISTORY_HIDE_AUTOSAVED,
		published = LocalizationStringsModule.VERSION_HISTORY_PUBLISHED,
		title = VersionHistoryVersionsTitle
	})
	local UseContextResult = if FFlagBuildExperienceUpdateVerbiageModule then ReactModule.useContext(LocalizationModule.LocalizationRoactContext) else nil
	local HideAutosaved = UseLocalizationResult.hideAutosaved
	local Title = UseLocalizationResult.title
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy)
		UseStateResult2(nil)
		p1.onClose()
	end, { p1.onClose })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p2)
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult1 (copy), UseStateResult2 (copy)
		if not UseStateResult1 then
			UseStateResult2(nil)
		end
	end, { UseStateResult1 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), p1 (copy), UseStateResult1 (copy), UseStateResult2_1 (copy), UseStateResult2 (copy)
		if UseStateResult == nil then return end
		if p1.isRestoreDisabled or UseStateResult1 then return end
		UseStateResult2_1(true)
		local OnRestoreResult = p1.onRestore(UseStateResult)
		
		if OnRestoreResult == nil then
			UseStateResult2_1(false)
		else
			OnRestoreResult:andThen(function()
				-- upvalues: UseStateResult2_1 (upval), UseStateResult2 (upval), p1 (upval)
				UseStateResult2_1(false)
				UseStateResult2(nil)
				
				if p1.onRestoreStarted ~= nil then
					p1.onRestoreStarted()
				end
			end):catch(function()
				-- upvalues: UseStateResult2_1 (upval)
				UseStateResult2_1(false)
			end)
		end
	end, {
		UseStateResult,
		p1.isRestoreDisabled,
		p1.onRestore,
		p1.onRestoreStarted,
		UseStateResult1
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), LatestVersionCardViewModule (upval), UseStateResult3 (copy), TestId (copy), VersionHistoryCardModule (upval), UseResult1 (copy)
		local Elements = {}
		local HasLatestVersion = p1.latestVersion ~= nil
		
		if HasLatestVersion then
			Elements.LatestVersionCard = ReactModule.createElement(LatestVersionCardViewModule, p1.latestVersion)
		end
		for LayoutOrder, Entry in p1.entries do
			if (not HasLatestVersion or LayoutOrder ~= 1) and (not UseStateResult3 or not Entry.isAutosaved) then
				Elements[Entry.id] = ReactModule.createElement(VersionHistoryCardModule, {
					layoutOrder = LayoutOrder,
					versionLabel = Entry.versionLabel,
					title = Entry.title,
					description = Entry.description,
					badgeText = Entry.badgeText,
					isRestoreDisabled = p1.isRestoreDisabled,
					onRestore = function()
						-- upvalues: UseResult1 (upval), Entry (copy)
						UseResult1(Entry)
					end,
					testId = `{TestId}-card-{Entry.id}`
				})
			end
		end
		return Elements
	end, {
		p1.entries, p1.isRestoreDisabled, p1.latestVersion, UseStateResult3,
		UseResult1, TestId
	})
	local Data = {
		AutosaveFilter = ReactModule.createElement(View, { LayoutOrder = 1, tag = "row size-full-0 auto-y" }, {
			Checkbox = ReactModule.createElement(Checkbox, {
				label = HideAutosaved,
				isChecked = UseStateResult3,
				onActivated = UseStateResult2_2,
				testId = `{TestId}-autosave-filter`
			})
		}),
		Status = if p1.statusText then ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y padding-bottom-medium text-body-medium text-wrap text-align-x-left content-default",
			Text = p1.statusText
		}) else nil,
		Cards = ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "col gap-medium size-full-0 auto-y padding-bottom-large"
		}, UseMemoResult)
	}
	local Published = UseLocalizationResult.published
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Sheet = ReactModule.createElement(Sheet.Root, {
			defaultSnapPointIndex = 2,
			isOpen = p1.isOpen == nil or p1.isOpen,
			snapPoints = { 0.5, 1 },
			onClose = UseResult,
			testId = TestId
		}, {
			Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = true }, {
				Title = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					Text = Title,
					tag = {
						["shrink auto-xy text-wrap text-align-x-left content-emphasis"] = true,
						["text-heading-medium"] = true
					}
				})
			}),
			Content = ReactModule.createElement(VersionHistoryContent, {
				scrollingFrameRef = ScrollingFrameRef,
				onEndReached = p1.onEndReached
			}, {
				Sections = ReactModule.createElement(View, {
					tag = "col size-full-0 auto-y",
					layout = {
						FillDirection = Enum.FillDirection.Vertical,
						Padding = UDim.new(0, (UseScaledValueFunction(32)))
					},
					testId = `{TestId}-sections`
				}, {
					Published = if p1.liveVersion then ReactModule.createElement(VersionHistorySectionModule, {
						layoutOrder = 1,
						title = Published,
						testId = `{TestId}-published`
					}, {
						LiveVersionCard = ReactModule.createElement(LiveVersionCardViewModule, p1.liveVersion)
					}) else nil,
					AllVersions = ReactModule.createElement(VersionHistorySectionModule, {
						layoutOrder = 2,
						title = UseLocalizationResult.allVersions,
						testId = `{TestId}-all-versions`
					}, Data)
				})
			})
		}),
		RestoreDialog = if UseStateResult then ReactModule.createElement(RestoreVersionDialogModule, {
			isOpen = true,
			title = if FFlagBuildExperienceUpdateVerbiageModule and UseContextResult then UseContextResult:Format(LocalizationStringsModule.VERSION_HISTORY_RESTORE_DIALOG_TITLE, {
				VERSION = VersionHistoryUtilsModule.formatVersionNumber(UseStateResult.versionNumber, UseContextResult)
			}) else UseStateResult.versionLabel,
			description = if FFlagBuildExperienceUpdateVerbiageModule and UseContextResult then UseContextResult:Format(LocalizationStringsModule.VERSION_HISTORY_RESTORE_DIALOG_DESCRIPTION, {
				VERSION = VersionHistoryUtilsModule.formatVersionNumber(UseStateResult.versionNumber, UseContextResult),
				CREATED_DATE = VersionHistoryUtilsModule.formatDate(UseStateResult.createdTime, UseLocalizationResult[LocalizationModule.RobloxLocaleIdKey])
			}) else UseStateResult.description,
			isLoading = UseStateResult1,
			onRestore = UseResult3,
			onCancel = UseResult2
		}) else nil
	})
end