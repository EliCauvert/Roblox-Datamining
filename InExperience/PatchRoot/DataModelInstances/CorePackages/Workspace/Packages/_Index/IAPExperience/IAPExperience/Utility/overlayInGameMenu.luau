-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local AppCommonLibModule = require(Parent.AppCommonLib)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

return function(Component)
	-- upvalues: AppCommonLibModule (copy), FFlagKeepSideSheetOpenBesideMenu (copy), Parent (copy), ReactModule (copy)
	if AppCommonLibModule.IsVRAppBuild() or AppCommonLibModule.isTenFootInterface() then
		return Component
	else
		return ReactModule.createElement("ScreenGui", {
			Enabled = true,
			IgnoreGuiInset = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Global,
			DisplayOrder = if FFlagKeepSideSheetOpenBesideMenu then require(Parent.InExperienceSideSheetStore.Constants).PurchasePromptDisplayOrder else 10
		}, { Component = Component })
	end
end