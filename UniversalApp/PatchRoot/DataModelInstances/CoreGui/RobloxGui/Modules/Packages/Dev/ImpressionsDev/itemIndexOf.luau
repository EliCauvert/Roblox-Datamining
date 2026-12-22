local ImpressionsConstantsModule = require(script:FindFirstAncestor("ImpressionsDev").Parent.Parent.Impressions.ImpressionsConstants)

return function(Object)
	-- upvalues: ImpressionsConstantsModule (copy)
	local Attribute = Object:GetAttribute(ImpressionsConstantsModule.ItemIndex)
	
	return if type(Attribute) == "number" then Attribute else nil
end