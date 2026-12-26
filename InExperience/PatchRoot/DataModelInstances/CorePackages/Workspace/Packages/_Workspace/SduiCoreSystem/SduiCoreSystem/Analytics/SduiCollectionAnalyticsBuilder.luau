-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local CryoModule = require(Parent.Cryo)
local UnifiedLoggingModule = require(Parent.UnifiedLogging)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.SduiComponentType)
local _ = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiCoreSystem.addSduiErrorContextFields)
local ValidateInterfaceModule = require(SduiCoreSystem.validateInterface)
local AnalyticsConstantsModule = require(SduiCoreSystem.Analytics.analyticsConstants)
local FFlagSduiSkipFeedAnalyticsPosition = require(Parent.SharedFlags).FFlagSduiSkipFeedAnalyticsPosition
local T = {}
local Callback = if FFlagSduiSkipFeedAnalyticsPosition then function(p1)
	-- upvalues: AnalyticsConstantsModule (copy)
	p1[AnalyticsConstantsModule.DoesNotAdvanceStartRow] = nil
end else nil
local Config = {
	index = -1,
	id = "unknown",
	itemComponentType = "unknown"
}
local Config1 = {
	collectionId = -1,
	contentType = "unknown",
	itemsPerRow = -1,
	collectionPosition = -1,
	totalNumberOfItems = -1,
	startRowNumber = -1,
	collectionComponentType = "unknown",
	refId = "unknown"
}

return {
	buildAndValidateCollectionAnalyticsData = function(p1, p2, p3, CollectionComponentType, ItemsPerRow, TotalNumberOfItems, _, Name, StartRowNumber)
		-- upvalues: CryoModule (copy), T (copy), FFlagSduiSkipFeedAnalyticsPosition (copy), Callback (copy), UnifiedLoggingModule (copy), ValidateInterfaceModule (copy), SduiErrorsModule (copy), Config1 (copy)
		local JoinResult = CryoModule.Dictionary.join(p2 or T, p3 or T)
		
		if FFlagSduiSkipFeedAnalyticsPosition then
			Callback(JoinResult)
		end
		JoinResult.collectionId = tonumber(JoinResult.collectionId) or JoinResult.collectionId
		JoinResult.collectionPosition = tonumber(JoinResult.collectionPosition)
		JoinResult.itemsPerRow = ItemsPerRow
		JoinResult.startRowNumber = StartRowNumber
		JoinResult.totalNumberOfItems = TotalNumberOfItems
		JoinResult.collectionComponentType = CollectionComponentType
		local ValidateInterfaceModuleResult, ValidateInterfaceModuleResult2 = ValidateInterfaceModule(JoinResult, UnifiedLoggingModule.SduiAnalyticsTypes.CollectionAnalyticsDataInterface, true)
		
		if not ValidateInterfaceModuleResult then
			p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidCollectionAnalyticsData, {
				componentType = CollectionComponentType,
				name = Name,
				message = ValidateInterfaceModuleResult2
			}, p1.appPage)
			JoinResult = CryoModule.Dictionary.join(Config1, JoinResult)
		end
		return JoinResult
	end,
	buildAndValidateItemAnalyticsData = function(p1, p2, p3, p4, Name, Callback1: (any) -> (), p5)
		-- upvalues: CryoModule (copy), T (copy), FFlagSduiSkipFeedAnalyticsPosition (copy), Callback (copy), UnifiedLoggingModule (copy), ValidateInterfaceModule (copy), FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsModule (copy), SduiErrorsModule (copy), Config (copy)
		local JoinResult = CryoModule.Dictionary.join(p3 or T, p2 or T, p4 or T)
		
		if FFlagSduiSkipFeedAnalyticsPosition then
			Callback(JoinResult)
		end
		local ValidateInterfaceModuleResult, ValidateInterfaceModuleResult2 = ValidateInterfaceModule(JoinResult, UnifiedLoggingModule.SduiAnalyticsTypes.ItemAnalyticsDataInterface, true)
		
		if not ValidateInterfaceModuleResult then
			if Callback1 then
				Callback1(ValidateInterfaceModuleResult2)
			else
				local Data = { name = Name, message = ValidateInterfaceModuleResult2 }
				
				if FFlagSduiErrorPaths then
					AddSduiErrorContextFieldsModule(Data, p5)
				end
				p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidItemAnalyticsData, Data, p1.appPage)
			end
			JoinResult = CryoModule.Dictionary.join(Config, JoinResult)
		end
		return JoinResult
	end,
	DUMMY_COLLECTION_DATA = Config1,
	DUMMY_ITEM_DATA = Config
}