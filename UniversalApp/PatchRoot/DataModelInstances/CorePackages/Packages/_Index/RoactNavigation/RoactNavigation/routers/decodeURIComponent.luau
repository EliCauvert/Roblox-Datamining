-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local RegExpModule = require(Parent.RegExp)

local function stringMatch(Joined, AFAF)
	local ExecResult = AFAF:exec(Joined)
	local List = {}
	while ExecResult do
		local ExecResultEntry = ExecResult[1]
		table.insert(List, ExecResultEntry)
		ExecResult = AFAF:exec((ExecResult.input:sub(ExecResult.index + ExecResultEntry:len())))
	end
	return List
end

local function TypeError(p1)
	return p1
end

local AFAF092 = RegExpModule("(%[a-fA-F0-9]{2})+", "i")

local function decodeURIComponent(Character): string
	-- upvalues: AFAF092 (copy)
	local ExecResult = AFAF092:exec(Character)
	local Character1: string = Character
	
	if ExecResult then
		local Numbers = {}
		
		for i in ExecResult[1]:gmatch("%%(%x%x)") do
			local Number: number? = tonumber(i, 16)
			
			if Number >= 128 then
				error("malformed URI sequence")
			end
			table.insert(Numbers, Number)
		end
		Character1 = utf8.char(unpack(Numbers))
	end
	return Character1
end

local AFAF092_1 = RegExpModule("%[a-fA-F0-9]{2}", "i")
local AFAF092_2 = RegExpModule("(%[a-fA-F0-9]{2})+", "i")

local function decodeComponents(List, Index)
	-- upvalues: decodeURIComponent (copy), Array (copy), decodeComponents (copy)
	local Success, Result = pcall(decodeURIComponent, table.concat(List, ""))
	
	if Success then
		return Result
	elseif #List == 1 then
		return List
	else
		local Index1 = Index or 1
		local SliceResult = Array.slice(List, 1, Index1 + 1)
		local SliceResult1 = Array.slice(List, Index1 + 1)
		
		return Array.concat(decodeComponents(SliceResult), decodeComponents(SliceResult1))
	end
end

local function decode(p1: string)
	-- upvalues: decodeURIComponent (copy), stringMatch (copy), AFAF092_1 (copy), decodeComponents (copy)
	local Success, Result = pcall(decodeURIComponent, p1)
	
	if Success then
		return Result
	end
	local StringMatchResult = stringMatch(p1, AFAF092_1)
	local Index = 2
	while StringMatchResult[Index] do
		p1 = table.concat(decodeComponents(StringMatchResult, Index), "")
		StringMatchResult = stringMatch(p1, AFAF092_1)
		Index += 1
	end
	return p1
end

local function escapePercent(Text: string): string --[[ Line: 107 | Recovered 2 calls inlined by the compiler ]]
	return (Text:gsub("%%", "%%%%"))
end

local function customDecodeURIComponent(Text: string): string
	-- upvalues: AFAF092_2 (copy), decodeURIComponent (copy), decode (copy), escapePercent (copy)
	local Character = utf8.char(65533)
	local Map = {
		["%FE%FF"] = Character .. Character,
		["%FF%FE"] = Character .. Character
	}
	local List = { "%FE%FF", "%FF%FE" }
	local ExecResult = AFAF092_2:exec(Text)
	while ExecResult do
		local ExecResultEntry = ExecResult[1]
		local Success, Result = xpcall(decodeURIComponent, function(_)
			-- upvalues: decode (upval), ExecResultEntry (copy), Map (copy), List (copy)
			local DecodeResult = decode(ExecResultEntry)
			
			if DecodeResult ~= ExecResultEntry then
				if Map[ExecResultEntry] == nil then
					table.insert(List, ExecResultEntry)
				end
				Map[ExecResultEntry] = DecodeResult
			end
		end, ExecResultEntry)
		
		if Success then
			if Map[ExecResultEntry] == nil then
				table.insert(List, ExecResultEntry)
			end
			Map[ExecResultEntry] = Result
		end
		ExecResult = AFAF092_2:exec((ExecResult.input:sub(ExecResult.index + ExecResultEntry:len())))
	end
	Map["%C2"] = Character
	table.insert(List, "%C2")
	
	for _, Value in List do
		Text = string.gsub(Text, escapePercent(Value), escapePercent(Map[Value]))
	end
	return Text
end

return function(Text: string)
	-- upvalues: customDecodeURIComponent (copy)
	if type(Text) ~= "string" then
		error("Expected `encodedURI` to be of type `string`, got `" .. typeof(Text) .. "`")
	end
	return (customDecodeURIComponent((Text:gsub("%+", " "))))
end