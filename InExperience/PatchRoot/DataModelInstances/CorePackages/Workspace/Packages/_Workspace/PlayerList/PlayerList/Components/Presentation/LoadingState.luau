-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local View = FoundationModule.View
local Loading = FoundationModule.Loading
local IconSize = FoundationModule.Enums.IconSize
local UseLegacyAndTransparencyAwarePanelStyleModule = require(Parent.Hooks.useLegacyAndTransparencyAwarePanelStyle)

return ReactModule.memo(function(p1)
	-- upvalues: UseLegacyAndTransparencyAwarePanelStyleModule (copy), ReactModule (copy), View (copy), Loading (copy), IconSize (copy)
	local UseLegacyAndTransparencyAwarePanelStyleModuleResult = UseLegacyAndTransparencyAwarePanelStyleModule(p1.useLegacyPanelStyling)
	
	return ReactModule.createElement(View, {
		tag = UseLegacyAndTransparencyAwarePanelStyleModuleResult.panelTag,
		LayoutOrder = p1.layoutOrder,
		backgroundStyle = UseLegacyAndTransparencyAwarePanelStyleModuleResult.backgroundStyle
	}, {
		Spinner = ReactModule.createElement(Loading, { size = IconSize.XLarge })
	})
end)