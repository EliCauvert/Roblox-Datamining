local GetRuntimeHostFunction = require(script:FindFirstAncestor("LayoutCore").Parent.Host.RuntimeHost).getRuntimeHost
local PreloadThemeFontsModule = require(script.Parent.preloadThemeFonts)

return function(p1, p2)
	-- upvalues: GetRuntimeHostFunction (copy), PreloadThemeFontsModule (copy)
	return PreloadThemeFontsModule((p2 or GetRuntimeHostFunction()).getTheme(false), p1)
end