-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RequestTypeModule = require(script:FindFirstAncestor("PurchasePrompt").Enums.RequestType)
local BlackbirdUpsellHiddenRequestTypes2 = game:DefineFastString("BlackbirdUpsellHiddenRequestTypes2", "")

local function trim(Text: string) --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	return (Text:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function matchesHiddenRequestTypeList(None, Text: string): boolean
	-- upvalues: RequestTypeModule (copy), trim (copy)
	if None == nil or None == RequestTypeModule.None then
		return false
	end
	if Text == "" then
		return false
	end
	local Lowered = string.lower((tostring(None)))
	
	for i in string.gmatch(Text, "[^,]+") do
		local Lowered1 = string.lower(trim(i))
		
		if Lowered1 ~= "" and Lowered == "requesttype." .. Lowered1 then
			return true
		end
	end
	return false
end

return {
	isRequestTypeHiddenFromBlackbirdUpsell = function(p1)
		-- upvalues: matchesHiddenRequestTypeList (copy), BlackbirdUpsellHiddenRequestTypes2 (copy)
		return (matchesHiddenRequestTypeList(p1, BlackbirdUpsellHiddenRequestTypes2))
	end,
	matchesHiddenRequestTypeList = matchesHiddenRequestTypeList
}