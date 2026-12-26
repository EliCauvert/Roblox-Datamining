-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Map = {
	["zh-cn"] = "zh-cn",
	zh_cn = "zh-cn",
	["zh-cjv"] = "zh-cn",
	zh_cjv = "zh-cn",
	["zh-hans"] = "zh-cn",
	zh_hans = "zh-cn",
	["zh-tw"] = "zh-tw",
	zh_tw = "zh-tw",
	["zh-hant"] = "zh-tw",
	zh_hant = "zh-tw",
	["en-us"] = "en-us",
	en_us = "en-us",
	en = "en-us",
	["en-gb"] = "en-gb",
	en_gb = "en-gb",
	["fr-ca"] = "fr-ca",
	fr_ca = "fr-ca",
	nb = "no",
	["nb-no"] = "no",
	nb_no = "no"
}

local function v1(Text: string)
	-- upvalues: Map (copy)
	if Map[Text] then
		return Map[Text]
	end
	local List = {}
	
	for i in Text:gmatch("([^%-_]+)") do
		table.insert(List, i)
	end
	return if List[1] then List[1] else "en-us"
end

local function v2(Text: string): boolean --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	return Text and string.match(Text, "^[%w%-_]+$") ~= nil
end

local function v3(Text: string): boolean --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	return Text and string.match(Text, "^[a-zA-Z0-9]+$") ~= nil
end

return function(p1, p2: string, p3: string): string
	-- upvalues: v1 (copy), v2 (copy), v3 (copy)
	local Enabled: boolean = v2(p2)
	local Enabled1: boolean = v3(p3)
	
	return `{p1 or "https://en.help.roblox.com/hc"}/{if Enabled then v1(p2) else "en-us"}/{if Enabled1 then `articles/{p3}` else ""}`
end