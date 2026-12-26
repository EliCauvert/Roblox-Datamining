-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local FFlagBuildExperienceFoundationTabsModule = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildInspirationTabModule = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGAModule = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagSubTabSizeSmall = require(Parent.SharedFlags).FFlagSubTabSizeSmall
local BuildTabStripModule = require(BuildExperience.Components.BuildTabStrip.BuildTabStrip)
local CreateBuildHomeTabStoreModule = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local _ = require(script.Parent.useBuildHomeTabsViewModel)
local View = FoundationModule.View
local CreateNextOrderFunction = ReactUtilsModule.createNextOrder
local BuildHomeTab = CreateBuildHomeTabStoreModule.BUILD_HOME_TAB

local function isPageShown(TabOrderEntry, p1, IsActiveTabMatch) --[[ Line: 41 | Recovered 3 calls inlined by the compiler ]]
	return IsActiveTabMatch or math.abs(TabOrderEntry - p1) < 1
end

local function renderInspirationPage(Frame, Content)
	-- upvalues: BuildHomeTab (copy), ReactModule (copy), View (copy), isPageShown (copy)
	local Inspiration = BuildHomeTab.Inspiration
	local TabOrderEntry = Frame.tabOrder[Inspiration]
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		Position = Frame.pageOffset:map(function(p1): UDim2
			-- upvalues: TabOrderEntry (copy)
			return UDim2.fromScale(TabOrderEntry - p1, 0)
		end),
		testId = `BuildHomeTabs.{Inspiration}Page`
	}, {
		Content = ReactModule.createElement(View, {
			tag = "size-full",
			Visible = Frame.pageOffset:map(function(p1): boolean
				-- upvalues: TabOrderEntry (copy), Frame (copy), Inspiration (copy), isPageShown (upval)
				return isPageShown(TabOrderEntry, p1, Frame.activeTab == Inspiration)
			end),
			testId = `BuildHomeTabs.{Inspiration}Content`
		}, { Content = Content })
	})
end

return function(Frame)
	-- upvalues: CreateNextOrderFunction (copy), ReactModule (copy), View (copy), FFlagBuildUpdatedSearchUXForGAModule (copy), FFlagBuildExperienceFoundationTabsModule (copy), FoundationModule (copy), FFlagSubTabSizeSmall (copy), BuildTabStripModule (copy), BuildHomeTab (copy), FFlagBuildInspirationTabModule (copy), renderInspirationPage (copy), isPageShown (copy)
	local TabOrder = Frame.tabOrder
	local PageOffset = Frame.pageOffset
	local NextOrder = CreateNextOrderFunction()
	
	return ReactModule.createElement(View, {
		tag = "col fill size-full",
		testId = "BuildHomeTabs",
		LayoutOrder = Frame.LayoutOrder
	}, {
		TabsLayout = if FFlagBuildUpdatedSearchUXForGAModule or Frame.showTabs then ReactModule.createElement(View, {
			tag = "composition-layout-detail size-full-0 auto-y",
			LayoutOrder = NextOrder()
		}, {
			TabsBody = ReactModule.createElement(View, { tag = "composition-content-body col size-full-0 auto-y" }, {
				Tabs = if FFlagBuildExperienceFoundationTabsModule then ReactModule.createElement(FoundationModule.Tabs, {
					testId = "BuildHomeTabs.Tabs",
					activeTabId = Frame.activeTab,
					onActivated = Frame.onTabActivated,
					tabs = Frame.tabs,
					size = if FFlagSubTabSizeSmall then FoundationModule.Enums.InputSize.Small else FoundationModule.Enums.InputSize.Medium,
					fillBehavior = Frame.tabsFillBehavior
				}) else ReactModule.createElement(BuildTabStripModule, {
					testId = "BuildHomeTabs.Tabs",
					activeTabId = Frame.activeTab,
					activeOffset = PageOffset,
					onActivated = Frame.onTabActivated,
					tabs = Frame.tabs
				})
			})
		}) else nil,
		Panes = ReactModule.createElement(View, {
			tag = "fill size-full clip",
			testId = "BuildHomeTabs.Panes",
			LayoutOrder = NextOrder()
		}, {
			GamesPage = ReactModule.createElement(View, {
				tag = "size-full",
				testId = "BuildHomeTabs.GamesPage",
				Position = PageOffset:map(function(p1): UDim2
					-- upvalues: TabOrder (copy), BuildHomeTab (upval)
					return UDim2.fromScale(TabOrder[BuildHomeTab.Games] - p1, 0)
				end)
			}, {
				Content = ReactModule.createElement(View, {
					tag = "size-full",
					testId = "BuildHomeTabs.GamesContent",
					Visible = PageOffset:map(function(p1): boolean
						-- upvalues: TabOrder (copy), BuildHomeTab (upval), Frame (copy), isPageShown (upval)
						local TabOrderEntry = TabOrder[BuildHomeTab.Games]
						
						return isPageShown(TabOrderEntry, p1, Frame.activeTab == BuildHomeTab.Games)
					end)
				}, { Content = Frame.gamesContent })
			}),
			PreviewsPage = ReactModule.createElement(View, {
				tag = "size-full",
				testId = "BuildHomeTabs.PreviewsPage",
				Position = PageOffset:map(function(p1): UDim2
					-- upvalues: TabOrder (copy), BuildHomeTab (upval)
					return UDim2.fromScale(TabOrder[BuildHomeTab.Previews] - p1, 0)
				end)
			}, {
				Content = ReactModule.createElement(View, {
					tag = "size-full",
					testId = "BuildHomeTabs.PreviewsContent",
					Visible = PageOffset:map(function(p1): boolean
						-- upvalues: TabOrder (copy), BuildHomeTab (upval), Frame (copy), isPageShown (upval)
						local TabOrderEntry = TabOrder[BuildHomeTab.Previews]
						
						return isPageShown(TabOrderEntry, p1, Frame.activeTab == BuildHomeTab.Previews)
					end)
				}, { Content = Frame.previewsContent })
			}),
			InspirationPage = if FFlagBuildInspirationTabModule and Frame.inspirationContent and TabOrder[BuildHomeTab.Inspiration] ~= nil then renderInspirationPage(Frame, Frame.inspirationContent) else nil
		})
	})
end