local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local UseThemeNameModule = require(Parent.DesignTokens.View.React.useThemeName)
local RootErrorBoundaryModule = require(Parent.ErrorRecovery.View.React.RootErrorBoundary)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local AppModule = require(script.Parent.App)

local function RootContent(p1)
	-- upvalues: UseColorModeModule (copy), UseThemeNameModule (copy), UseDeviceModule (copy), UseFoundationPreferencesModule (copy), TypedReactModule (copy), FoundationModule (copy), AppModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		theme = UseColorModeModule(),
		themeName = UseThemeNameModule(),
		device = UseDeviceModule(),
		overlayGui = p1.overlayGui,
		preferences = UseFoundationPreferencesModule()
	}, {
		App = TypedReactModule.createElement(AppModule, { app = p1.app })
	})
end

return function(p1)
	-- upvalues: TypedReactModule (copy), RootErrorBoundaryModule (copy), RootContent (copy)
	local App = p1.app
	
	return if App == nil then nil else TypedReactModule.createElement(RootErrorBoundaryModule, {}, TypedReactModule.createElement(RootContent, { app = App, overlayGui = p1.overlayGui }))
end