-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local EscapingModule = require(CommonMark.internal.util.Escaping)
local _ = require(CommonMark.parser.beta.InlineContentParser)
local _ = require(CommonMark.parser.beta.InlineContentParserFactory)
local _ = require(CommonMark.parser.beta.InlineParserState)
local NodesModule = require(CommonMark.node.Nodes)
local ParsedInlineModule = require(CommonMark.parser.beta.ParsedInline)
local _ = string.byte
local CharFunction = string.char
local FindFunction = string.find
local Module = {}
Module.__index = Module
local Text = "^" .. EscapingModule.ESCAPABLE .. "$"

function Module.new(Enabled)
	-- upvalues: Module (copy)
	return (setmetatable({ _hardLineBreakEnabled = Enabled ~= false }, Module))
end

function Module:tryParse(p1)
	-- upvalues: ParsedInlineModule (copy), NodesModule (copy), FindFunction (copy), CharFunction (copy), Text (copy)
	local ScannerResult = p1:scanner()
	ScannerResult:next()
	local PeekResult = ScannerResult:peek()
	
	if PeekResult == 10 and self._hardLineBreakEnabled then
		ScannerResult:next()
		
		return ParsedInlineModule.of(NodesModule.HardLineBreak(), ScannerResult:position())
	elseif FindFunction(CharFunction(PeekResult), Text) == nil then
		return ParsedInlineModule.of(NodesModule.Text("\\"), ScannerResult:position())
	else
		ScannerResult:next()
		
		return ParsedInlineModule.of(NodesModule.Text((CharFunction(PeekResult))), ScannerResult:position())
	end
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(_hardLineBreakEnabled)
	-- upvalues: Module1 (copy)
	return (setmetatable({ _hardLineBreakEnabled = _hardLineBreakEnabled }, Module1))
end

function Module1:getTriggerCharacters()
	return { [92] = true }
end

function Module1:create()
	-- upvalues: Module (copy)
	return Module.new(self._hardLineBreakEnabled)
end

Module.Factory = Module1

return Module