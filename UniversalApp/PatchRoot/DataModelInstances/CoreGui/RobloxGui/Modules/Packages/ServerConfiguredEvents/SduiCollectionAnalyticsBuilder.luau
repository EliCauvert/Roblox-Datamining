local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local TypedCryoModule = require(Parent.TypedCryo.TypedCryo)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(Parent.SduiBuilder.addSduiErrorContextFields)
local AnalyticsConstantsModule = require(Parent.SduiBuilder.Analytics.analyticsConstants)
local ValidateInterfaceModule = require(Parent.SduiBuilder.validateInterface)
local SduiAnalyticsTypesModule = require(ServerConfiguredEvents.SduiAnalyticsTypes)
local JoinFunction = TypedCryoModule.Dictionary.join
local Frozen = table.freeze({})
local config = {
	index = -1,
	id = "unknown",
	itemComponentType = "unknown"
}
local config1 = {
	collectionId = -1,
	contentType = "unknown",
	itemsPerRow = -1,
	collectionPosition = -1,
	totalNumberOfItems = -1,
	startRowNumber = -1,
	collectionComponentType = "unknown",
	refId = "unknown"
}

local function _(p1)
	-- upvalues: AnalyticsConstantsModule (copy)
	p1[AnalyticsConstantsModule.DoesNotAdvanceStartRow] = nil
end

local _ = function(p1, Key, p2)
	if p2 == nil then
		p1[Key] = nil
		
		return
	else
		p1[Key] = p2
	end
end

return {
	buildAndValidateCollectionAnalyticsData = function(p1, p2, p3, CollectionComponentType, ItemsPerRow, TotalNumberOfItems, _, Name, StartRowNumber)
		-- upvalues: JoinFunction (copy), Frozen (copy), AnalyticsConstantsModule (copy), SduiAnalyticsTypesModule (copy), ValidateInterfaceModule (copy), SduiErrorsModule (copy), config1 (copy)
		local JoinResult = JoinFunction(p2 or Frozen, p3 or Frozen)
		JoinResult[AnalyticsConstantsModule.DoesNotAdvanceStartRow] = nil
		local Number: number = tonumber(JoinResult.collectionId) or JoinResult.collectionId
		
		if Number == nil then
			JoinResult.collectionId = nil
		else
			JoinResult.collectionId = Number
		end
		local Number1: number? = tonumber(JoinResult.collectionPosition)
		
		if Number1 == nil then
			JoinResult.collectionPosition = nil
		else
			JoinResult.collectionPosition = Number1
		end
		JoinResult.itemsPerRow = ItemsPerRow
		
		if StartRowNumber == nil then
			JoinResult.startRowNumber = nil
		else
			JoinResult.startRowNumber = StartRowNumber
		end
		JoinResult.totalNumberOfItems = TotalNumberOfItems
		JoinResult.collectionComponentType = CollectionComponentType
		local ValidateInterfaceModuleResult, ValidateInterfaceModuleResult2 = ValidateInterfaceModule(JoinResult, SduiAnalyticsTypesModule.CollectionAnalyticsDataInterface, true)
		
		if not ValidateInterfaceModuleResult then
			p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidCollectionAnalyticsData, {
				componentType = CollectionComponentType,
				name = Name,
				message = ValidateInterfaceModuleResult2
			}, p1.appPage)
			JoinResult = JoinFunction(config1, JoinResult)
		end
		return JoinResult
	end,
	buildAndValidateItemAnalyticsData = function(p1, p2, p3, p4, Name, Callback: (any) -> (), p5)
		-- upvalues: JoinFunction (copy), Frozen (copy), AnalyticsConstantsModule (copy), SduiAnalyticsTypesModule (copy), ValidateInterfaceModule (copy), AddSduiErrorContextFieldsModule (copy), SduiErrorsModule (copy), config (copy)
		local JoinResult = JoinFunction(p3 or Frozen, p2 or Frozen, p4 or Frozen)
		JoinResult[AnalyticsConstantsModule.DoesNotAdvanceStartRow] = nil
		local ValidateInterfaceModuleResult, ValidateInterfaceModuleResult2 = ValidateInterfaceModule(JoinResult, SduiAnalyticsTypesModule.ItemAnalyticsDataInterface, true)
		
		if not ValidateInterfaceModuleResult then
			if Callback then
				Callback(ValidateInterfaceModuleResult2)
			else
				local config1 = { name = Name, message = ValidateInterfaceModuleResult2 }
				AddSduiErrorContextFieldsModule(config1, p5)
				p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidItemAnalyticsData, config1, p1.appPage)
			end
			JoinResult = JoinFunction(config, JoinResult)
		end
		return JoinResult
	end,
	DUMMY_COLLECTION_DATA = config1
}