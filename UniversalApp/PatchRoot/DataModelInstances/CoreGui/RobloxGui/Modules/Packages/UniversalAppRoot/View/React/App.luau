local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local CreateRenderersModule = require(Parent.AppChromeContributions.View.React.createRenderers)
local CreateSpotlightFieldModule = require(Parent.AppChromeContributions.View.React.createSpotlightField)
local SubtabRowModule = require(Parent.UniversalAppRoot.Generated.SubtabRow)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), CreateRenderersModule (copy), SubtabRowModule (copy), Parent (copy), CreateSpotlightFieldModule (copy), AppShellRootModule (copy), AppBackgroundModule (copy), AffixedChromeModule (copy)
	local App = p1.app
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: App (copy), CreateRenderersModule (upval), SubtabRowModule (upval)
		return {
			shell = App.shell,
			chrome = App.chrome,
			scrollAway = App.scrollAway,
			headerBarWidgets = if App.headerBarWidgets then App.headerBarWidgets.react() else nil,
			contributionRenderers = CreateRenderersModule(SubtabRowModule, App.chromeViewModels.studioCta, App.stickyShortcutBar),
			bumpers = App.bumpers,
			focusFrames = App.layout.focusFrames
		}
	end, { App })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: Parent (upval), App (copy), UseMemoResult (copy)
		return require(Parent.FoundationChrome.View.React.createChromeRenderers)(App.chromeViewModels, {
			shell = UseMemoResult.shell,
			headerBarWidgets = UseMemoResult.headerBarWidgets,
			contributionRenderers = UseMemoResult.contributionRenderers
		})
	end, { UseMemoResult })
	
	return TypedReactModule.createElement(AppShellRootModule, {
		layout = App.layout,
		backgroundLayer = TypedReactModule.createElement(AppBackgroundModule, { zIndex = 0, chromeProps = UseMemoResult }),
		renderHeader = UseMemoResult1.renderHeader,
		spotlightField = TypedReactModule.useMemo(function()
			-- upvalues: App (copy), CreateSpotlightFieldModule (upval)
			local SearchFieldViewModel = App.searchFieldViewModel
			
			return if SearchFieldViewModel then CreateSpotlightFieldModule(SearchFieldViewModel) else nil
		end, { App }),
		affixedLayer = TypedReactModule.createElement(AffixedChromeModule, {
			chromeProps = UseMemoResult,
			navigationBar = UseMemoResult1.NavigationBar,
			navigationRail = UseMemoResult1.NavigationRail
		})
	})
end)