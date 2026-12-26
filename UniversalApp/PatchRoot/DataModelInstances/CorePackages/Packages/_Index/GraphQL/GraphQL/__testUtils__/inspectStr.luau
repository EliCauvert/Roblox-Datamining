-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local HttpService = game:GetService("HttpService")

local function replaceLeadingQuote(Text: string): string --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	local Replaced = string.gsub(Text, "\n\"", "\n`")
	
	return if Replaced.sub(Replaced, 1, 1) == "\"" then "`" .. string.sub(Replaced, 2) else Replaced
end

local function replaceTrailingQuote(Text: string): string --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	local Replaced = string.gsub(Text, "\"\n", "`\n")
	
	return if Replaced.sub(Replaced, -1) == "\"" then string.sub(Replaced, 1, -2) .. "`" else Replaced
end

return {
	inspectStr = function(Input): string
		-- upvalues: HttpService (copy), replaceLeadingQuote (copy), replaceTrailingQuote (copy)
		if Input == nil then
			return "nil"
		else
			return (string.gsub(string.gsub(replaceTrailingQuote(replaceLeadingQuote(HttpService:JSONEncode(Input))), "\\\"", "\""), "\\\\", "\\"))
		end
	end
}