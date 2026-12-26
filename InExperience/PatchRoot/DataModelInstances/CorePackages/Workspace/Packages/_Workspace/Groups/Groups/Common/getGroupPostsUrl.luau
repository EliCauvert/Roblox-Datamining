-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Groups = script:FindFirstAncestor("Groups")
local UrlBuilder = require(Groups.Parent.UrlBuilder).UrlBuilder
local FFlagEnableGroupWebViewAppParamModule = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)
local ConstantsModule = require(Groups.Common.constants)
local Category = UrlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

return function(GroupId, p1)
	-- upvalues: Category (copy), FFlagEnableGroupWebViewAppParamModule (copy), ConstantsModule (copy)
	local CategoryResult = Category({ groupId = GroupId, category = `category-{p1}` })
	
	return if FFlagEnableGroupWebViewAppParamModule then CategoryResult .. ConstantsModule.WEB_APP_VIEW_PARAM else CategoryResult
end