-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local ArgCheckModule = require(Parent.ArgCheck)
local Url = require(Parent.Http).Url
local _ = require(GenericAbuseReporting.Enums.AbuseVector)
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportSubmissionTargetV4 = require(Parent.SharedFlags).FFlagAbuseReportSubmissionTargetV4
local AbuseReportSubmissionLegacyChatV5 = game:DefineFastFlag("AbuseReportSubmissionLegacyChatV5", false)
local Version: string = if require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6) and AbuseReportSubmissionLegacyChatV5 and FFlagAbuseReportSubmissionTargetV4 then "&version=6" elseif AbuseReportSubmissionLegacyChatV5 and FFlagAbuseReportSubmissionTargetV4 then "&version=5" elseif FFlagAbuseReportSubmissionTargetV4 then "&version=4" elseif FFlagAbuseReportInExpPlayerListV3 then "&version=3" else "&version=2"

return function(Callback, Input, Input1)
	-- upvalues: ArgCheckModule (copy), LocalizationService (copy), HttpService (copy), Url (copy), Version (copy)
	ArgCheckModule.assert(Input, "abuseVector is required")
	ArgCheckModule.isType(Input, "string", "fetchConfigWithAttributes expects abuseVector as a string")
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local AttributesName: string = if Input1 and next(Input1) ~= nil then `&attributes={HttpService:UrlEncode((HttpService:JSONEncode(Input1)))}` else ""
	local v1 = HttpService:UrlEncode(Input)
	
	return Callback(`{Url.APIS_URL}abuse-reporting/v1/dynamic-config?abuseVector={v1}&locale={HttpService:UrlEncode(RobloxLocaleId)}&entryPoint=ua{AttributesName}{Version}`, "GET")
end