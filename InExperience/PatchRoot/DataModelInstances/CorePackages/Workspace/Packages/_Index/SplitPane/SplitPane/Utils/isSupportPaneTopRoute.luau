-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SplitPaneStoreModule = require(script.Parent.Parent.Stores.SplitPaneStore)

return function(p1, p2)
	-- upvalues: SplitPaneStoreModule (copy)
	local SupportPaneTopRouteMatcher = SplitPaneStoreModule.getStore().getSupportPaneTopRouteMatcher(false)
	
	return SupportPaneTopRouteMatcher ~= nil and SupportPaneTopRouteMatcher(p1, p2)
end