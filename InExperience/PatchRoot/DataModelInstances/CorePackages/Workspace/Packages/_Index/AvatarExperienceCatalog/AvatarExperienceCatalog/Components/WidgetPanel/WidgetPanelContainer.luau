-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local ReactModule = require(AvatarExperienceCatalog.Parent.React)
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)
local WidgetPanelViewModule = require(script.Parent.WidgetPanelView)
local UseWidgetPanelViewModelModule = require(script.Parent.useWidgetPanelViewModel)

return ReactModule.memo(function(p1)
	-- upvalues: UseWidgetPanelViewModelModule (copy), ReactModule (copy), WidgetPanelViewModule (copy)
	local UseWidgetPanelViewModelModuleResult = UseWidgetPanelViewModelModule(p1)
	
	if UseWidgetPanelViewModelModuleResult.status == "visible" then
		return ReactModule.createElement(WidgetPanelViewModule, UseWidgetPanelViewModelModuleResult.viewProps)
	else
		return nil
	end
end)