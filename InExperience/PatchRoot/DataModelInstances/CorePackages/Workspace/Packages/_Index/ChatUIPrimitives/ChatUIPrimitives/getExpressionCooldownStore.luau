-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CreateExpressionCooldownStoreModule = require(script.Parent.createExpressionCooldownStore)
local ExpressionCooldownStoreModule = require(script.Parent.expressionCooldownStore)
local Tbl = {}

return {
	getExpressionCooldownStore = function(Key)
		-- upvalues: ExpressionCooldownStoreModule (copy), Tbl (copy), CreateExpressionCooldownStoreModule (copy)
		if Key == nil then
			return ExpressionCooldownStoreModule
		end
		local Entry = Tbl[Key]
		
		if Entry == nil then
			Entry = CreateExpressionCooldownStoreModule()
			Tbl[Key] = Entry
		end
		return Entry
	end,
	_resetForTesting = function()
		-- upvalues: ExpressionCooldownStoreModule (copy), Tbl (copy)
		ExpressionCooldownStoreModule._resetForTesting()
		table.clear(Tbl)
	end
}