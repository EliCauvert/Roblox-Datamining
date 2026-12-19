local SduiErrorsModule = require(script:FindFirstAncestor("ServerConfiguredEvents").Parent.SduiBuilder.SduiErrors)

return function(p1, p2, p3, Name): string
	-- upvalues: SduiErrorsModule (copy)
	local CollectionId = nil
	local CollectionComponentType = nil
	
	if p2 then
		CollectionId = p2.collectionId
		CollectionComponentType = p2.collectionComponentType
		
		if not CollectionComponentType then
			p3.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.GetImpressionsTagMissingCollectionComponentType, { name = Name }, p3.appPage)
		end
		if not CollectionId then
			p3.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.GetImpressionsTagMissingCollectionId, { name = Name }, p3.appPage)
		end
	else
		p3.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.GetImpressionsTagMissingCollectionData, { name = Name }, p3.appPage)
	end
	return `{Name}_{CollectionComponentType}_{p3.routeName or p3.appPage}_{CollectionId or -1}_{p1}`
end