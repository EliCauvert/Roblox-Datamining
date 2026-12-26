-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local UnifiedEventLogConstantsModule = require(script.Parent.Parent.UnifiedEventLogConstants)
local List = {}

return {
	addToSelectionList = function(p1)
		-- upvalues: List (ref)
		table.insert(List, p1)
	end,
	removeFromSelectionList = function(p1)
		-- upvalues: UnifiedEventLogConstantsModule (copy), List (ref)
		local Text = UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "itemId"
		local Text1 = UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "itemType"
		
		for i, Value in List do
			if Value[Text] == p1[Text] and Value[Text1] == p1[Text1] then
				table.remove(List, i)
				break
			end
		end
	end,
	getSelectionList = function()
		-- upvalues: List (ref)
		return List
	end,
	clearSelectionList = function()
		-- upvalues: List (ref)
		List = {}
	end
}