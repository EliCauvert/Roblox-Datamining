-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitViewModule = require(Parent.AppSplitView)
local ResponsiveModule = require(Parent.Responsive)
local SplitPaneStoreModule = require(script.Parent.Parent.Stores.SplitPaneStore)
local SupportPaneMode = AppSplitViewModule.Enums.SupportPaneMode

return {
	resolveOpenedMode = function(Directional)
		-- upvalues: ResponsiveModule (copy), SupportPaneMode (copy)
		return if Directional == ResponsiveModule.Input.Directional then SupportPaneMode.Expanded else SupportPaneMode.Normal
	end,
	resolveInputChangedMode = function(Directional)
		-- upvalues: ResponsiveModule (copy), SupportPaneMode (copy), SplitPaneStoreModule (copy)
		if Directional == ResponsiveModule.Input.Directional then
			return SupportPaneMode.Expanded
		else
			return SplitPaneStoreModule.getStore().getSupportPaneMode()
		end
	end,
	expandSupportPaneIfCollapsed = function()
		-- upvalues: SplitPaneStoreModule (copy), SupportPaneMode (copy), ResponsiveModule (copy)
		local Store = SplitPaneStoreModule.getStore()
		
		if Store.getSupportPaneModeIfActive(false) == SupportPaneMode.Collapsed then
			Store.setTemporarySupportPaneMode(if ResponsiveModule.GetInputModeStore(false).getPreferredInputType(false) == ResponsiveModule.Input.Directional then SupportPaneMode.Expanded else SupportPaneMode.Normal)
		end
	end
}