local Parent = script:FindFirstAncestor("ExperienceSurface").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local BackgroundStyle = { Transparency = 1 }

return function(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), BackgroundStyle (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full data-testid=ExperienceSurfaceView",
		backgroundStyle = BackgroundStyle
	})
end