-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.Signals)
local _ = require(Parent.UnifiedLogging)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local _ = require(SduiCoreSystem.SduiComponentType)
local T = {}
local Metatable = {
	__index = function(p1, p2)
		if p2 == "analyticsData" then
			return p1.getAnalyticsDataSnapshot()
		elseif p2 == "ancestorAnalyticsData" then
			return p1.getAncestorAnalyticsDataSnapshot()
		else
			return nil
		end
	end
}

return function(p1, p2, p3, p4)
	-- upvalues: T (copy), FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), CryoModule (copy), Metatable (copy)
	local CurrentComponentType = p4.currentComponentType
	local CurrentParserName = p4.currentParserName
	local LocalAnalyticsData = nil
	local Methods = {
		getAnalyticsDataSnapshot = function()
			-- upvalues: p1 (copy), T (upval), p2 (copy), p4 (copy), CurrentComponentType (copy), CurrentParserName (copy), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), LocalAnalyticsData (ref), CryoModule (upval)
			local Copy = table.clone(p1 or T)
			
			if p2 then
				xpcall(function()
					-- upvalues: p2 (upval), Copy (copy)
					for i, Value in p2 do
						Copy[i] = Value(false).data
					end
				end, function(Err)
					-- upvalues: p4 (upval), CurrentComponentType (upval), CurrentParserName (upval), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
					local Data = {
						message = Err,
						name = p4.debugName,
						componentType = CurrentComponentType,
						parserName = CurrentParserName
					}
					
					if FFlagSduiErrorPaths then
						AddSduiErrorContextFieldsModule(Data, p4.errorContext)
					end
					SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToComputeAnalyticsData, Data, p4.appPage)
				end)
			end
			return if LocalAnalyticsData then CryoModule.Dictionary.join(Copy, LocalAnalyticsData) else Copy
		end,
		getAncestorAnalyticsDataSnapshot = function()
			-- upvalues: p3 (copy), T (upval), CryoModule (upval)
			if p3 then
				return CryoModule.Dictionary.join(p3.ancestorAnalyticsData or T, p3.analyticsData or T)
			else
				return T
			end
		end,
		setLocalAnalyticsData = function(Value)
			-- upvalues: LocalAnalyticsData (ref)
			LocalAnalyticsData = Value
		end,
		getCollectionData = function()
			-- upvalues: p3 (copy)
			if p3 and p3.getCollectionData then
				return p3.getCollectionData()
			else
				return nil
			end
		end
	}
	setmetatable(Methods, Metatable)
	
	return Methods
end