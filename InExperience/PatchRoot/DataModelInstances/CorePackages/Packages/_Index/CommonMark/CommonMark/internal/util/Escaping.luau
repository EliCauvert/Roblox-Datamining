-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local CaseFoldingModule = require(CommonMark.internal.data.CaseFolding)
local Html5EntitiesModule = require(CommonMark.internal.util.Html5Entities)
local Utf8Module = require(CommonMark.internal.port.Utf8)
local ByteFunction = string.byte
local FindFunction = string.find
local GsubFunction = string.gsub
local SubFunction = string.sub
local Module = { ESCAPABLE = "[!\"#$%%&'()*+,./:;<=>?@%[\\%]^_`{|}~%-]" }
local Text = "^\\" .. Module.ESCAPABLE

local function findPattern(p1, p2, p3: number): number --[[ Line: 38 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: FindFunction (copy)
	local FindResult: number = FindFunction(p1, p2, p3 + 1)
	
	return if FindResult then FindResult - 1 else -1
end

local function matchEntity(p1, p2: number)
	-- upvalues: FindFunction (copy)
	local A = p2 + 1
	local _, Xx09AFaF2 = FindFunction(p1, "^#[Xx][0-9A-Fa-f]*;", A + 1)
	
	if Xx09AFaF2 ~= nil then
		local Xx09AFaFDelta = Xx09AFaF2 - A - 3
		
		return if Xx09AFaFDelta >= 1 and Xx09AFaFDelta <= 6 then Xx09AFaF2 else nil
	end
	local _, _092 = FindFunction(p1, "^#[0-9]*;", A + 1)
	
	if _092 ~= nil then
		local B = _092 - A - 2
		
		return if B >= 1 and B <= 7 then _092 else nil
	end
	local _, AZaZAZaZ092 = FindFunction(p1, "^[A-Za-z][A-Za-z0-9]*;", A + 1)
	
	if AZaZAZaZ092 == nil then
		return nil
	else
		local AZaZAZaZDelta = AZaZAZaZ092 - A - 2
		
		return if AZaZAZaZDelta >= 1 and AZaZAZaZDelta <= 31 then AZaZAZaZ092 else nil
	end
end

local function findEntityOrEscapedChar(p1, p2: number)
	-- upvalues: FindFunction (copy), ByteFunction (copy), Text (copy), matchEntity (copy), findPattern (copy)
	local A: number = findPattern(p1, "[\\&]", p2)
	local FindResult = nil
	while A ~= -1 do
		if ByteFunction(p1, A + 1) == 92 then
			local _, FindResult2 = FindFunction(p1, Text, A + 1)
			FindResult = FindResult2
		else
			FindResult = matchEntity(p1, A)
		end
		if FindResult ~= nil then
			return A, FindResult
		end
		A = findPattern(p1, "[\\&]", A + 1)
	end
	return -1, -1
end

local function encodedLength(CodePointAtResult: number): number --[[ Line: 88 | Recovered 2 calls inlined by the compiler ]]
	return if CodePointAtResult < 128 then 1 elseif CodePointAtResult < 2048 then 2 elseif CodePointAtResult < 65536 then 3 else 4
end

local function findEscapeInUri(p3, p4: number)
	-- upvalues: FindFunction (copy), ByteFunction (copy), Utf8Module (copy), findPattern (copy), encodedLength (copy)
	local AZaZ09: number = findPattern(p3, "[^:/?#@!$&'()*+,;=A-Za-z0-9%-._~]", p4)
	
	if AZaZ09 == -1 then
		return -1, -1
	elseif ByteFunction(p3, AZaZ09 + 1) == 37 then
		local _, _09AFaF09AFaF2 = FindFunction(p3, "^[0-9A-Fa-f]?[0-9A-Fa-f]?", AZaZ09 + 2)
		
		return AZaZ09, _09AFaF09AFaF2
	else
		local CodePointAtResult: number = Utf8Module.codePointAt(p3, AZaZ09)
		
		return AZaZ09, AZaZ09 + encodedLength(CodePointAtResult)
	end
end

local List = {
	"0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F"
}

local function v11(p3)
	-- upvalues: ByteFunction (copy), SubFunction (copy), Html5EntitiesModule (copy)
	if ByteFunction(p3, 1) == 92 then
		return (SubFunction(p3, 2, #p3))
	else
		return Html5EntitiesModule.entityToString(p3)
	end
end

local function v12(p3)
	-- upvalues: ByteFunction (copy), SubFunction (copy), List (copy)
	if ByteFunction(p3, 1) == 37 then
		return if #p3 == 3 then p3 else "%25" .. SubFunction(p3, 2, #p3)
	end
	local List1 = {}
	
	for i = 1, #p3 do
		local ByteResult: number = ByteFunction(p3, i)
		List1[i] = "%" .. List[ByteResult // 16 + 1] .. List[ByteResult % 16 + 1]
	end
	return table.concat(List1)
end

local Map = {
	["&"] = "&amp;",
	["<"] = "&lt;",
	[">"] = "&gt;",
	["\""] = "&quot;"
}

function Module.escapeHtml(p4)
	-- upvalues: FindFunction (copy), GsubFunction (copy), Map (copy)
	return if FindFunction(p4, "[&<>\"]") == nil then p4 else GsubFunction(p4, "[&<>\"]", Map)
end

local function replaceAll(Callback, p4, Callback1)
	-- upvalues: SubFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(p4, 0)
	
	if CallbackResult == -1 then
		return p4
	end
	local List = {}
	local A = 0
	local Count = 0
	repeat
		local B = A + 1
		List[B] = SubFunction(p4, Count + 1, CallbackResult)
		A = B + 1
		List[A] = Callback1((SubFunction(p4, CallbackResult + 1, CallbackResult2)))
		Count = CallbackResult2
		CallbackResult, CallbackResult2 = Callback(p4, Count)
	until CallbackResult == -1
	if Count ~= #p4 then
		List[A + 1] = SubFunction(p4, Count + 1, #p4)
	end
	return table.concat(List)
end

function Module.unescapeString(p4)
	-- upvalues: FindFunction (copy), replaceAll (copy), findEntityOrEscapedChar (copy), v11 (copy)
	if FindFunction(p4, "[\\&]") == nil then
		return p4
	else
		return replaceAll(findEntityOrEscapedChar, p4, v11)
	end
end

function Module.percentEncodeUrl(p4)
	-- upvalues: replaceAll (copy), findEscapeInUri (copy), v12 (copy)
	return replaceAll(findEscapeInUri, p4, v12)
end

local function trim(p4)
	-- upvalues: ByteFunction (copy), SubFunction (copy)
	local Count = 0
	local CountP16 = #p4
	while Count < CountP16 and ByteFunction(p4, Count + 1) <= 32 do
		Count += 1
	end
	while Count < CountP16 and ByteFunction(p4, CountP16 - 1 + 1) <= 32 do
		CountP16 -= 1
	end
	return (SubFunction(p4, Count + 1, CountP16))
end

local function caseFold(p5)
	-- upvalues: FindFunction (copy), Utf8Module (copy), CaseFoldingModule (copy), SubFunction (copy), findPattern (copy), encodedLength (copy)
	local AZ: number = FindFunction(p5, "[A-Z\128-\255]", 1)
	local AZDelta: number = if AZ then AZ - 1 else -1
	
	if AZDelta == -1 then
		return p5
	end
	local List = {}
	local A = 0
	local B = 0
	while AZDelta ~= -1 do
		local CodePointAtResult: number = Utf8Module.codePointAt(p5, AZDelta)
		local EncodedLengthResult: number = encodedLength(CodePointAtResult)
		local CaseFoldingModuleEntry = CaseFoldingModule[CodePointAtResult]
		
		if CaseFoldingModuleEntry ~= nil then
			local C = A + 1
			List[C] = SubFunction(p5, B + 1, AZDelta)
			A = C + 1
			List[A] = CaseFoldingModuleEntry
			B = AZDelta + EncodedLengthResult
		end
		AZDelta = findPattern(p5, "[A-Z\128-\255]", AZDelta + EncodedLengthResult)
	end
	List[A + 1] = SubFunction(p5, B + 1, #p5)
	
	return table.concat(List)
end

function Module.normalizeLabelContent(p6)
	-- upvalues: trim (copy), caseFold (copy), GsubFunction (copy)
	return (GsubFunction(caseFold((trim(p6))), "[ \t\r\n]+", " "))
end

Module._findEntityOrEscapedChar = findEntityOrEscapedChar
Module._findEscapeInUri = findEscapeInUri

return Module