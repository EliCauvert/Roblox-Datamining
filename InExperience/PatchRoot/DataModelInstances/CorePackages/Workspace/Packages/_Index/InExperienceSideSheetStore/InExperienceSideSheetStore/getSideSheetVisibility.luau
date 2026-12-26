-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("InExperienceSideSheetStore").Parent
local _ = require(Parent.Signals)
local GetDrawerVisibleStoreModule = require(Parent.Drawer.GetDrawerVisibleStore)

return function(p1)
	-- upvalues: GetDrawerVisibleStoreModule (copy)
	return GetDrawerVisibleStoreModule(p1).getDrawerVisible(p1)
end