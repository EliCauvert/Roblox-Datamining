local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.TypingTypes)

return function(List, List1, StartedAt, NextOrder: number)
	-- upvalues: ConstantsModule (copy)
	local t = {}
	local Count = 0
	local Changed = false
	
	for _, value in ipairs(List1) do
		if ConstantsModule.MAX_TYPERS <= Count then break end
		if type(value) == "number" and t[value] == nil then
			local Entry = if List then List[value] else nil
			
			if Entry then
				t[value] = Entry
			else
				NextOrder += 1
				t[value] = { startedAt = StartedAt, order = NextOrder }
				Changed = true
			end
			Count += 1
		end
	end
	if List then
		for i in List do
			if t[i] == nil then
				Changed = true
				break
			end
		end
	end
	return {
		typers = if Count > 0 then t else nil,
		changed = Changed,
		nextOrder = NextOrder
	}
end