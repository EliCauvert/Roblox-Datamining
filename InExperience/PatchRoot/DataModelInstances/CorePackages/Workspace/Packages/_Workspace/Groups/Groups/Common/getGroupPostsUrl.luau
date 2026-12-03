local Groups = script:FindFirstAncestor("Groups")
local FFlagEnableGroupWebViewAppParamModule = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)
local ConstantsModule = require(Groups.Common.constants)
local Category = require(Groups.Parent.UrlBuilder).UrlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

return function(GroupId, p1)
	-- upvalues: Category (copy), FFlagEnableGroupWebViewAppParamModule (copy), ConstantsModule (copy)
	local CategoryResult = Category({ groupId = GroupId, category = `category-{p1}` })
	
	return if FFlagEnableGroupWebViewAppParamModule then CategoryResult .. ConstantsModule.WEB_APP_VIEW_PARAM else CategoryResult
end