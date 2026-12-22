local Localization = require(script:FindFirstAncestor("Localization").Parent.Host.createLogger)("Localization")

local function _(Text: string): string
	return string.match(Text, "^(%w+)[-_]")
end

return {
	format = function(Text: string, Replacement): string
		return if Replacement then string.gsub(Text, "{(.-)}", Replacement) else Text
	end,
	getRelevantLanguages = function(Text: string)
		local List = { Text }
		local Match: string? = string.match(Text, "^(%w+)[-_]")
		
		if Match then
			table.insert(List, Match)
		end
		table.insert(List, "en-us")
		
		return List
	end,
	translate = function(Callback, Text: string, Key, Replacement)
		-- upvalues: Localization (copy)
		local Match: string? = string.match(Text, "^(%w+)[-_]")
		local CallbackResult = Callback(Text, Key) or ((if Match then Callback(Match, Key) else nil) or Callback("en-us", Key))
		
		if CallbackResult == nil then
			Localization.warning(string.format("Couldn't find value for translation key %q!\nTried these languages: %s, %s, %s", Key, Text, tostring(Match), "en-us"), { key = Key, localeId = Text })
			
			return Key
		else
			return if Replacement then string.gsub(CallbackResult, "{(.-)}", Replacement) else CallbackResult
		end
	end
}