local Parent = script.Parent.Parent
local Number = require(Parent.LuauPolyfill).Number
local JestMatcherUtilsModule = require(Parent.JestMatcherUtils)
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local INVERTEDCOLORFunction = JestMatcherUtilsModule.INVERTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local PrintReceivedFunction = JestMatcherUtilsModule.printReceived
local StringifyFunction = JestMatcherUtilsModule.stringify

local function _(Text: string)
	return (Text:gsub("(\\)", "\\%1"):gsub("(\")", "\\%1"))
end

local function printReceivedStringContainExpectedSubstring(Text: string, Index: number, Count: number): string
	-- upvalues: RECEIVEDCOLORFunction (copy), INVERTEDCOLORFunction (copy)
	return RECEIVEDCOLORFunction("\"" .. Text:sub(0, Index - 1):gsub("(\\)", "\\%1"):gsub("(\")", "\\%1")) .. INVERTEDCOLORFunction((Text:sub(Index, Index + Count - 1):gsub("(\\)", "\\%1"):gsub("(\")", "\\%1"))) .. RECEIVEDCOLORFunction((Text:sub(Index + Count, #Text):gsub("(\\)", "\\%1"):gsub("(\")", "\\%1"))) .. "\""
end

local function printReceivedStringContainExpectedResult(p1, Entry)
	-- upvalues: PrintReceivedFunction (copy), printReceivedStringContainExpectedSubstring (copy)
	return if Entry == nil then PrintReceivedFunction(p1) else printReceivedStringContainExpectedSubstring(p1, Entry.index, #Entry[1])
end

local function printReceivedArrayContainExpectedItem(List, p1): string
	-- upvalues: StringifyFunction (copy), INVERTEDCOLORFunction (copy), RECEIVEDCOLORFunction (copy)
	local List1 = {}
	
	for i, value in ipairs(List) do
		local StringifyResult = StringifyFunction(value)
		
		if i == p1 then
			List1[i] = INVERTEDCOLORFunction(StringifyResult)
		else
			List1[i] = RECEIVEDCOLORFunction(StringifyResult)
		end
	end
	return RECEIVEDCOLORFunction("{") .. table.concat(List1, RECEIVEDCOLORFunction(", ")) .. RECEIVEDCOLORFunction("}")
end

local function printCloseTo(p2, p3, p4: number, p5): string
	-- upvalues: StringifyFunction (copy), Number (copy), EXPECTEDCOLORFunction (copy), RECEIVEDCOLORFunction (copy)
	local StringifyResult = StringifyFunction(p2)
	local Exponential = nil
	
	if StringifyResult:find("e") then
		StringifyResult = StringifyResult:gsub("%+0", "+"):gsub("%-0", "-")
		Exponential = Number.toExponential(p3, 0)
	else
		Exponential = if p4 >= 0 and p4 < 20 then string.format("%." .. p4 + 1 .. "f", p3) else StringifyFunction(p3)
	end
	return if p5 then string.format("Expected precision:  %s  %s\nExpected difference: %s< %s\nReceived difference: %s  %s", "      ", StringifyFunction(p4), "never ", EXPECTEDCOLORFunction(Exponential), "      ", RECEIVEDCOLORFunction(StringifyResult)) else string.format("Expected precision:  %s  %s\nExpected difference: %s< %s\nReceived difference: %s  %s", "", StringifyFunction(p4), "", EXPECTEDCOLORFunction(Exponential), "", RECEIVEDCOLORFunction(StringifyResult))
end

local function printExpectedConstructorName(p2, p3): string
	return printConstructorName(p2, p3, false, true) .. "\n"
end

local function printExpectedConstructorNameNot(p2, p3): string
	return printConstructorName(p2, p3, true, true) .. "\n"
end

local function printReceivedConstructorName(p2, p3): string
	return printConstructorName(p2, p3, false, false) .. "\n"
end

local function printable(Index): boolean
	return if typeof(Index) == "table" then tostring(Index):find("table: 0x") == nil elseif typeof(Index) == "function" then tostring(Index):find("function: 0x") == nil elseif typeof(Index) == "userdata" then tostring(Index):find("userdata: 0x") == nil else typeof(Index) ~= "thread" or tostring(Index):find("thread: 0x") == nil
end

local function printReceivedConstructorNameNot(p2, p3, Index): string
	-- upvalues: printable (copy), EXPECTEDCOLORFunction (copy)
	if typeof((tostring(Index))) ~= "string" or #tostring(Index) == 0 or typeof((tostring(p3))) ~= "string" or #tostring(p3) == 0 then
		return printConstructorName(p2, p3, false, false) .. "\n"
	elseif printable(Index) and printable(p3) then
		local PrintConstructorNameResult = printConstructorName(p2, p3, true, false)
		
		return (if getmetatable(p3) and getmetatable(p3).__index == Index then PrintConstructorNameResult .. " extends " else PrintConstructorNameResult .. " extends … extends ") .. EXPECTEDCOLORFunction((tostring(Index))) .. "\n"
	else
		return printConstructorName(p2, p3, true, false) .. "\n"
	end
end

function printConstructorName(Text, List, p2, p3): string
	-- upvalues: printable (copy), EXPECTEDCOLORFunction (copy), RECEIVEDCOLORFunction (copy), StringifyFunction (copy)
	local Text1 = Text .. ": "
	local Text2: string = if p2 then if p3 then Text1 .. "never " else Text1 .. "      " else Text1 .. ""
	
	if not printable(List) then
		local Text3 = "{ "
		local Flag = true
		local Enabled = false
		
		for i, value in pairs(List) do
			local Formatted: string? = nil
			
			if printable(i) and printable(value) then
				Formatted = string.format("%s: %s, ", StringifyFunction(i), StringifyFunction(value))
			elseif printable(i) and i:find("__") ~= 1 then
				Formatted = string.format("%s, ", StringifyFunction(i))
			end
			if Formatted then
				if #Text3 + #Formatted > 64 then
					Flag = false
					break
				else
					Enabled = true
					Text3 ..= Formatted
				end
			end
		end
		if Enabled == false then
			return if p3 then Text2 .. EXPECTEDCOLORFunction((tostring(List))) else Text2 .. RECEIVEDCOLORFunction((tostring(List)))
		else
			local Text4: string = if Flag then Text3:sub(1, -3) .. " }" else Text3 .. "... }"
			
			return if p3 then Text2 .. EXPECTEDCOLORFunction(Text4) else Text2 .. RECEIVEDCOLORFunction(Text4)
		end
	elseif #tostring(List) == 0 then
		return string.format("%s name is an empty string", Text)
	elseif p3 then
		Text2 ..= EXPECTEDCOLORFunction((tostring(List)))
		
		return Text2
	else
		Text2 ..= RECEIVEDCOLORFunction((tostring(List)))
		
		return Text2
	end
end

return {
	printReceivedStringContainExpectedSubstring = printReceivedStringContainExpectedSubstring,
	printReceivedStringContainExpectedResult = printReceivedStringContainExpectedResult,
	printReceivedArrayContainExpectedItem = printReceivedArrayContainExpectedItem,
	printCloseTo = printCloseTo,
	printExpectedConstructorName = printExpectedConstructorName,
	printExpectedConstructorNameNot = printExpectedConstructorNameNot,
	printReceivedConstructorName = printReceivedConstructorName,
	printReceivedConstructorNameNot = printReceivedConstructorNameNot
}