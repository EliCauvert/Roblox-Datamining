local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local UseThemeNameModule = require(Parent.DesignTokens.View.React.useThemeName)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RoseChromeModule = require(Parent.RoseChrome.View.React.RoseChrome)

return function(p1)
	-- upvalues: UseColorModeModule (copy), UseThemeNameModule (copy), UseDeviceModule (copy), UseFoundationPreferencesModule (copy), TypedReactModule (copy), Parent (copy), AppShellRootModule (copy), AppBackgroundModule (copy), RoseChromeModule (copy), FoundationModule (copy)
	local App = p1.app
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: App (copy)
		local App1 = App.app
		
		return {
			headerBarWidgets = nil,
			contributionRenderers = nil,
			shell = App1.shell,
			chrome = App1.chrome,
			scrollAway = App1.scrollAway,
			bumpers = App1.bumpers,
			focusFrames = App1.layout.focusFrames
		}
	end, { App })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: Parent (upval), App (copy), UseMemoResult (copy)
		return require(Parent.FoundationChrome.View.React.createChromeRenderers)(App.app.chromeViewModels, {
			shell = UseMemoResult.shell,
			headerBarWidgets = UseMemoResult.headerBarWidgets,
			contributionRenderers = UseMemoResult.contributionRenderers
		}).renderHeader
	end, { UseMemoResult })
	
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		theme = UseColorModeModule(),
		themeName = UseThemeNameModule(),
		device = UseDeviceModule(),
		preferences = UseFoundationPreferencesModule()
	}, {
		Root = TypedReactModule.useMemo(function()
			-- upvalues: TypedReactModule (upval), AppShellRootModule (upval), App (copy), AppBackgroundModule (upval), UseMemoResult (copy), UseMemoResult1 (copy), RoseChromeModule (upval)
			return TypedReactModule.createElement(AppShellRootModule, {
				layout = App.app.layout,
				backgroundLayer = TypedReactModule.createElement(AppBackgroundModule, {
					zIndex = 0,
					chromeProps = UseMemoResult,
					windowFrame = App.app.layout.windowFrameInGui
				}),
				renderHeader = UseMemoResult1,
				affixedLayer = TypedReactModule.createElement(RoseChromeModule, { viewModel = App.chrome })
			})
		end, { App, UseMemoResult, UseMemoResult1 })
	})
end