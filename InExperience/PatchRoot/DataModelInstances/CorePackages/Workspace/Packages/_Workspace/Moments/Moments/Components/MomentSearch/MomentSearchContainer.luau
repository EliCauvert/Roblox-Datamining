-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local MomentSearchViewModule = require(script.Parent.MomentSearchView)
local UseMomentSearchViewModelModule = require(script.Parent.useMomentSearchViewModel)

return function(p1)
	-- upvalues: UseMomentSearchViewModelModule (copy), FoundationModule (copy), ReactModule (copy), MomentSearchViewModule (copy)
	local UseMomentSearchViewModelModuleResult = UseMomentSearchViewModelModule(p1)
	local UsePreferencesResult = FoundationModule.Hooks.usePreferences()
	
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full" }, {
		Theme = ReactModule.createElement(FoundationModule.FoundationProvider, {
			colorMode = FoundationModule.Enums.ColorMode.Dark,
			preferences = {
				preferredTextSize = UsePreferencesResult.preferredTextSize,
				preferredTransparency = UsePreferencesResult.preferredTransparency,
				reducedMotion = UsePreferencesResult.reducedMotion,
				scale = FoundationModule.Hooks.useTokens().Config.UI.Scale
			}
		}, {
			Search = ReactModule.createElement(MomentSearchViewModule, UseMomentSearchViewModelModuleResult)
		})
	})
end