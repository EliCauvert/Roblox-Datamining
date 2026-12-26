-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url
local FFlagAddThumbnailSelectorReport = require(Parent.SharedFlags).FFlagAddThumbnailSelectorReport

return function(Callback, List)
	-- upvalues: FFlagAddThumbnailSelectorReport (copy), HttpService (copy), Url (copy)
	if FFlagAddThumbnailSelectorReport and List == nil then
		List = {}
	end
	local Config = { tags = {} }
	
	for i, Value in List do
		if typeof(Value) ~= "table" then
			if FFlagAddThumbnailSelectorReport then
				Value = tostring(Value):split(",")
			else
				Value = { (tostring(Value)) }
			end
		end
		local ValueList = {}
		
		for _, Value1 in Value do
			table.insert(ValueList, { data = tostring(Value1) })
		end
		Config.tags[i] = { valueList = ValueList }
	end
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Config (copy)
		return HttpService:JSONEncode(Config)
	end)
	
	if not Success then
		warn("Failed to encode report data")
	end
	return Callback(Url.APIS_URL .. "abuse-reporting/v2/abuse-report", "POST", { postBody = Result })
end