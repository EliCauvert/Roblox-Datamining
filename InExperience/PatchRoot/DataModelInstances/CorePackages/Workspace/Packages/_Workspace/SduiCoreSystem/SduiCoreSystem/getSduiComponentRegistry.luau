-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.React)
local _ = require(SduiCoreSystem.SduiComponentType)
local _ = require(SduiCoreSystem.SduiBuilderTypes)

local function createSduiComponentRegistry()
	local T = {}
	
	return {
		getComponent = function(p1)
			-- upvalues: T (copy)
			local Entry = T[p1]
			local v1 = nil
			
			if Entry then
				if not Entry.component and Entry.getLazyComponent then
					Entry.component = Entry.getLazyComponent()
				end
				v1 = Entry
			else
				v1 = nil
			end
			return if v1 then v1.component else nil
		end,
		getComponentDefinition = function(p1)
			-- upvalues: T (copy)
			local Entry = T[p1]
			
			if not Entry then
				return nil
			end
			if not Entry.component and Entry.getLazyComponent then
				Entry.component = Entry.getLazyComponent()
			end
			return Entry
		end,
		registerComponentDefinition = function(Key, p1)
			-- upvalues: T (copy)
			T[Key] = p1
		end,
		registerComponentDefinitions = function(List)
			-- upvalues: T (copy)
			for i, Value in List do
				T[i] = Value
			end
		end,
		getRegisteredComponentTypes = function()
			-- upvalues: T (copy)
			local List = {}
			
			for i in T do
				table.insert(List, i)
			end
			table.sort(List)
			
			return List
		end
	}
end

local v1 = nil

return function()
	-- upvalues: v1 (ref), createSduiComponentRegistry (copy)
	if v1 == nil then
		v1 = createSduiComponentRegistry()
	end
	return v1
end