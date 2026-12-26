-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AsciiMatcherModule = require(CommonMark.text.AsciiMatcher)
local _ = require(CommonMark.text.CharMatcher)
local _ = require(CommonMark.parser.beta.InlineContentParser)
local _ = require(CommonMark.parser.beta.InlineContentParserFactory)
local _ = require(CommonMark.parser.beta.InlineParserState)
local NodesModule = require(CommonMark.node.Nodes)
local ParsedInlineModule = require(CommonMark.parser.beta.ParsedInline)
local _ = string.byte
local FindFunction = string.find
local SubFunction = string.sub
local Module = {}
Module.__index = Module
local BuildResult = AsciiMatcherModule.builder():c(60):c(62):build()

local function isUri(Content): boolean --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FindFunction (copy)
	local _, AZaZAZaZ092 = FindFunction(Content, "^[A-Za-z][A-Za-z0-9.+%-]*:")
	
	if AZaZAZaZ092 == nil then
		return false
	else
		local AZaZAZaZDelta = AZaZAZaZ092 - 1
		
		return not (AZaZAZaZDelta < 2 or AZaZAZaZDelta > 32) and FindFunction(Content, "[%z\1- <>]", AZaZAZaZ092 + 1) == nil
	end
end

local function isDomainLabel(p1): boolean
	-- upvalues: FindFunction (copy)
	return #p1 <= 63 and (FindFunction(p1, "^[A-Za-z0-9]$") ~= nil or FindFunction(p1, "^[A-Za-z0-9][A-Za-z0-9%-]*[A-Za-z0-9]$") ~= nil)
end

local function isEmail(Content): boolean
	-- upvalues: FindFunction (copy), SubFunction (copy)
	local _, A = FindFunction(Content, "^[A-Za-z0-9.!#$%%&'*+/=?^_`{|}~%-]+@")
	
	if A == nil then
		return false
	end
	local B = A + 1
	while true do
		local C: number = FindFunction(Content, ".", B, true)
		local SubResult = SubFunction(Content, B, if C == nil then #Content else C - 1)
		if #SubResult > 63 or FindFunction(SubResult, "^[A-Za-z0-9]$") == nil and FindFunction(SubResult, "^[A-Za-z0-9][A-Za-z0-9%-]*[A-Za-z0-9]$") == nil then
			return false
		elseif C ~= nil then
			B = C + 1
		else
			return true
		end
	end
end

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryParse(p1)
	-- upvalues: BuildResult (copy), ParsedInlineModule (copy), FindFunction (copy), isEmail (copy), NodesModule (copy), isUri (copy)
	local ScannerResult = p1:scanner()
	ScannerResult:next()
	local PositionResult = ScannerResult:position()
	
	if ScannerResult:findMatcher(BuildResult) > 0 then
		if ScannerResult:peek() ~= 62 then
			return ParsedInlineModule.none()
		end
		local Source = ScannerResult:getSource(PositionResult, ScannerResult:position())
		local Content = Source:getContent()
		ScannerResult:next()
		local v1: string? = nil
		local IsUri: boolean = isUri(Content)
		if IsUri then
			v1 = Content
		elseif isEmail(Content) then
			v1 = "mailto:" .. Content
		end
		if v1 ~= nil then
			local LinkResult = NodesModule.Link(v1, nil)
			local TextResult = NodesModule.Text(Content)
			TextResult:setSourceSpans(Source:getSourceSpans())
			LinkResult:appendChild(TextResult)
			
			return ParsedInlineModule.of(LinkResult, ScannerResult:position())
		end
	end
	return ParsedInlineModule.none()
end

local Module1 = {}
Module1.__index = Module1

function Module1.new()
	-- upvalues: Module1 (copy)
	return (setmetatable({}, Module1))
end

function Module1:getTriggerCharacters()
	return { [60] = true }
end

function Module1:create()
	-- upvalues: Module (copy)
	return Module.new()
end

Module.Factory = Module1
Module._isUri = isUri
Module._isEmail = isEmail

return Module