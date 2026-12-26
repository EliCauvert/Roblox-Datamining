-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Stores.createUniversalShareSheetStore)
local GetUniversalShareSheetStoreModule = require(script.Parent.Stores.GetUniversalShareSheetStore)

return {
	RecipientSource = require(script.Parent.Recipients.RecipientSource).RecipientSource,
	show = function(p1)
		-- upvalues: GetUniversalShareSheetStoreModule (copy)
		GetUniversalShareSheetStoreModule().show(p1)
	end,
	hide = function()
		-- upvalues: GetUniversalShareSheetStoreModule (copy)
		GetUniversalShareSheetStoreModule().hide()
	end
}