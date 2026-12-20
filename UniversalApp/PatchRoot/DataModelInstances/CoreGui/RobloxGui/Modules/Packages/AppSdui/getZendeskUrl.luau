local function mapZendeskLocale(Text: string)
	local Replaced = string.gsub(Text, "_", "-")
	
	return if Replaced == "zh-cn" or Replaced == "zh-cjv" or Replaced == "zh-hans" then "zh-cn" elseif Replaced == "zh-tw" or Replaced == "zh-hant" then "zh-tw" elseif Replaced == "en-us" or Replaced == "en" then "en-us" elseif Replaced == "en-gb" then "en-gb" elseif Replaced == "fr-ca" then "fr-ca" elseif Replaced == "nb" or Replaced == "nb-no" then "no" else nil
end

local function getZendeskLocale(Text: string)
	-- upvalues: mapZendeskLocale (copy)
	local MapZendeskLocaleResult = mapZendeskLocale(Text)
	
	if MapZendeskLocaleResult then
		return MapZendeskLocaleResult
	end
	local List = {}
	
	for i in string.gmatch(Text, "([^%-_]+)") do
		table.insert(List, i)
	end
	return if List[1] then List[1] else "en-us"
end

local function _(Text: string): boolean
	return Text ~= nil and string.match(Text, "^[%w%-_]+$") ~= nil
end

local _ = function(Text: string): boolean
	return Text ~= nil and string.match(Text, "^[a-zA-Z0-9]+$") ~= nil
end

return function(p1, Text: string, Text1: string): string
	-- upvalues: getZendeskLocale (copy)
	local HasMatch: boolean = Text ~= nil and string.match(Text, "^[%w%-_]+$") ~= nil
	local HasMatch1: boolean = Text1 ~= nil and string.match(Text1, "^[a-zA-Z0-9]+$") ~= nil
	
	return `{p1 or "https://en.help.roblox.com/hc"}/{if HasMatch then getZendeskLocale(Text) else "en-us"}/{if HasMatch1 then `articles/{Text1}` else ""}`
end