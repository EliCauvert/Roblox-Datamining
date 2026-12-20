local TypedTutilsModule = require(script:FindFirstAncestor("SduiRenderer").Parent.TypedTutils.TypedTutils)

return table.freeze({
	sameState = function(p1, p2): boolean
		return p1.sduiContext == p2.sduiContext and (p1.debugName == p2.debugName and (p1.inherited == p2.inherited and (p1.props == p2.props and p1.childConfigs == p2.childConfigs))) and p1.status == p2.status
	end,
	sameView = function(p1, p2): boolean
		return p1.status == p2.status and (p1.props == p2.props and (p1.nested == p2.nested and (p1.lists == p2.lists and (p1.component == p2.component and (p1.slots == p2.slots and p1.slotLists == p2.slotLists))))) and p1.viewProps == p2.viewProps
	end,
	sameChildConfigs = function(p1, p2)
		-- upvalues: TypedTutilsModule (copy)
		return TypedTutilsModule.shallowEqual(p1.nested, p2.nested) and TypedTutilsModule.shallowEqual(p1.lists, p2.lists)
	end,
	sameSlotNodes = function(List, List1): boolean
		for i, value in List do
			if List1[i] ~= value then
				return false
			end
		end
		for i1 in List1 do
			if List[i1] == nil then
				return false
			end
		end
		return true
	end,
	sameSlotLists = function(List, List1): boolean
		local Flag = nil
		for i, value in List do
			local Entry = List1[i]
			
			if Entry ~= nil then
				for i1, value1 in value do
					if Entry[i1] ~= value1 then
						Flag = false
						if Flag then
							continue
						end
					else
						continue
					end
				end
				Flag = true
				
				for i2 in Entry do
					if value[i2] == nil then
						Flag = false
						break
					end
				end
			end
			return false
		end
		for i3 in List1 do
			if List[i3] == nil then
				return false
			end
		end
		return true
	end,
	sameEntries = function(List, p1): boolean
		-- upvalues: TypedTutilsModule (copy)
		if #List ~= #p1 then
			return false
		end
		for i, value in List do
			local v1 = p1[i]
			
			if value.identity ~= v1.identity or not TypedTutilsModule.shallowEqual(value.inputs, v1.inputs) then
				return false
			end
		end
		return true
	end
})