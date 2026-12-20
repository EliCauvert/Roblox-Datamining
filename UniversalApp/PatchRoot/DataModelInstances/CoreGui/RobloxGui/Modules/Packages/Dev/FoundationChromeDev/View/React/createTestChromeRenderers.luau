local Parent = script:FindFirstAncestor("FoundationChromeDev").Parent.Parent
local HeaderBarModule = require(Parent.FoundationChrome.Components.HeaderBar)
local NavigationBarModule = require(Parent.FoundationChrome.NavigationBar)
local NavigationRailModule = require(Parent.FoundationChrome.NavigationRail)
local CreateChromeViewModelsModule = require(Parent.FoundationChrome.createChromeViewModels)
local APPVIEWMODELROOTModule = require(Parent.PageRuntime.APP_VIEW_MODEL_ROOT)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), CreateChromeViewModelsModule (copy), HeaderBarModule (copy), TypedReactModule (copy), NavigationBarModule (copy), NavigationRailModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		rootKey = APPVIEWMODELROOTModule,
		tethered = p1.shell.tethered,
		focusFrames = p1.focusFrames
	})
	local ChromeViewModelsModule = CreateChromeViewModelsModule({
		navigation = true,
		parent = ViewModelParentModule,
		shell = p1.shell,
		chrome = p1.chrome,
		scrollAway = p1.scrollAway,
		focusFrames = p1.focusFrames,
		bumpers = p1.bumpers,
		hasHeaderBarWidgets = p1.headerBarWidgets ~= nil
	})
	
	local function HeaderBar(p2)
		-- upvalues: ChromeViewModelsModule (copy), HeaderBarModule (upval), TypedReactModule (upval), p1 (copy)
		local HeaderBarOfResult = ChromeViewModelsModule.headerBarOf(p2.headerKey)
		
		return if HeaderBarOfResult == nil then nil else TypedReactModule.createElement(HeaderBarModule.react(), {
			viewModel = HeaderBarOfResult,
			headerBarWidgets = p1.headerBarWidgets,
			contributionRenderers = p1.contributionRenderers,
			shell = p1.shell
		})
	end
	
	return {
		chromeViewModels = ChromeViewModelsModule,
		HeaderBar = HeaderBar,
		renderHeader = function(HeaderKey)
			-- upvalues: TypedReactModule (upval), HeaderBar (copy)
			return TypedReactModule.createElement(HeaderBar, { headerKey = HeaderKey })
		end,
		NavigationBar = function(p2)
			-- upvalues: ChromeViewModelsModule (copy), TypedReactModule (upval), NavigationBarModule (upval)
			local NavigationBar = ChromeViewModelsModule.navigationBar
			
			return if NavigationBar == nil then nil else TypedReactModule.createElement(NavigationBarModule.react(), { viewModel = NavigationBar, zIndex = p2.zIndex })
		end,
		NavigationRail = function(p2)
			-- upvalues: ChromeViewModelsModule (copy), NavigationRailModule (upval), TypedReactModule (upval), p1 (copy)
			local NavigationRail = ChromeViewModelsModule.navigationRail
			
			return if NavigationRail == nil then nil else TypedReactModule.createElement(NavigationRailModule.react(), {
				viewModel = NavigationRail,
				contributionRenderers = p1.contributionRenderers,
				zIndex = p2.zIndex
			})
		end,
		destroy = ViewModelParentModule2
	}
end