local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local IconName = FoundationModule.Enums.IconName

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), IconName (copy)
	local AppNavRailBumperHintLeft: string = if p1.isLeftBumper then "AppNavRailBumperHintLeft" else "AppNavRailBumperHintRight"
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row align-x-center size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		testId = AppNavRailBumperHintLeft
	}, {
		Icon = TypedReactModule.createElement(FoundationModule.Icon, {
			name = IconName[if p1.isLeftBumper then p1.glyphs.left else p1.glyphs.right],
			size = FoundationModule.Enums.IconSize.Large,
			Visible = p1.visible,
			testId = `{AppNavRailBumperHintLeft}--icon`
		})
	})
end)