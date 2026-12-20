local Parent = script:FindFirstAncestor("AppShellDev").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local UseStyleSheetFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useStyleSheet

return function(p1)
	-- upvalues: UseStyleSheetFunction (copy), ReactRobloxModule (copy), TypedReactModule (copy)
	return ReactRobloxModule.createPortal(TypedReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetFunction() }), p1.overlay)
end