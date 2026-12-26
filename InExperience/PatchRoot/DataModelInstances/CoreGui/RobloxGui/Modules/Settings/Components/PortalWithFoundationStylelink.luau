-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local View = FoundationModule.View
local UseStyleSheetFunction = FoundationModule.Hooks.useStyleSheet

return function(p1)
	-- upvalues: UseStyleSheetFunction (copy), CryoModule (copy), ReactModule (copy), ReactRobloxModule (copy), View (copy)
	local JoinResult = CryoModule.Dictionary.join({
		StyleLink = ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetFunction() })
	}, p1.children)
	
	return ReactRobloxModule.createPortal(ReactModule.createElement(View, { tag = "auto-xy" }, JoinResult), p1.parent)
end