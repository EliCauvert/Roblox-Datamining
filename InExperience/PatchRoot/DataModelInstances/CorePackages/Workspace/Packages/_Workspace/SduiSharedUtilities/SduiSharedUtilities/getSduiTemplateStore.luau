-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local CryoModule = require(SduiSharedUtilities.Parent.Cryo)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)

local function createSduiTemplateStore()
	-- upvalues: CryoModule (copy)
	local JoinResult = {}
	local T = {}
	local T1 = {}
	
	return {
		getTemplate = function(p1)
			-- upvalues: JoinResult (ref)
			return JoinResult[p1]
		end,
		addTemplates = function(p1)
			-- upvalues: JoinResult (ref), CryoModule (upval)
			JoinResult = CryoModule.Dictionary.join(JoinResult, p1)
		end,
		recordSurfaceTemplates = function(Key, List)
			-- upvalues: T (ref)
			if List == nil then return end
			local Entry = T[Key]
			
			if Entry == nil then
				Entry = {}
				T[Key] = Entry
			end
			for i, Value in List do
				Entry[i] = Value
			end
		end,
		getCachedRobloxComponentToTemplateId = function(p1)
			-- upvalues: T (ref)
			local Entry = T[p1]
			
			return if Entry == nil then {} else Entry
		end,
		getTemplateForRobloxComponent = function(p1, p2)
			-- upvalues: T (ref), JoinResult (ref)
			local Entry = T[p1]
			
			if Entry == nil then
				return nil
			else
				local Entry1 = Entry[p2]
				
				return if Entry1 == nil then nil else JoinResult[Entry1]
			end
		end,
		getSurfaceTemplateMaps = function(p1)
			-- upvalues: T (ref), JoinResult (ref)
			local T1 = {}
			local T2 = {}
			local Entry = T[p1]
			
			if Entry == nil then
				return T1, T2
			end
			for i, Value in Entry do
				local JoinResultEntry = JoinResult[Value]
				
				if JoinResultEntry then
					T2[i] = JoinResultEntry
					T1[Value] = JoinResultEntry
				end
			end
			return T1, T2
		end,
		addLocalizedLiterals = function(List)
			-- upvalues: T1 (ref)
			T1 = T1 or {}
			assert(T1, "localizedLiterals is nil")
			
			for i, Value in List do
				T1[i] = Value
			end
		end,
		getLocalizedLiterals = function()
			-- upvalues: T1 (ref)
			return T1 or {}
		end,
		clear = function()
			-- upvalues: JoinResult (ref), T (ref), T1 (ref)
			JoinResult = {}
			T = {}
			T1 = {}
		end
	}
end

local v1 = nil

return function()
	-- upvalues: v1 (ref), createSduiTemplateStore (copy)
	if v1 == nil then
		v1 = createSduiTemplateStore()
	end
	return v1
end