-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Groups = script:FindFirstAncestor("Groups")
local UrlBuilder = require(Groups.Parent.UrlBuilder).UrlBuilder
local FFlagEnableGroupWebViewAppParamModule = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)
local ConstantsModule = require(Groups.Common.constants)
local Tab = UrlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local GroupId = UrlBuilder.fromString("www:communities/{groupId}")

return function(GroupId1, Tab1)
	-- upvalues: Tab (copy), FFlagEnableGroupWebViewAppParamModule (copy), ConstantsModule (copy), GroupId (copy)
	if Tab1 then
		local TabResult = Tab({ groupId = GroupId1, tab = Tab1 })
		
		return if FFlagEnableGroupWebViewAppParamModule then TabResult .. ConstantsModule.WEB_APP_VIEW_PARAM else TabResult
	else
		return GroupId({ groupId = GroupId1 })
	end
end