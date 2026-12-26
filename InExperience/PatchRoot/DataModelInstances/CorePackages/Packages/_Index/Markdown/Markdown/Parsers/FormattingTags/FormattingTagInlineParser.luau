-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local FormattingTagModule = require(script.Parent.FormattingTag)
local _ = string.byte
local Set = { [98] = true, [105] = true, [117] = true, [115] = true }
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryParse(p1)
	-- upvalues: Set (copy), CommonMarkModule (copy), FormattingTagModule (copy)
	local ScannerResult = p1:scanner()
	local PositionResult = ScannerResult:position()
	ScannerResult:next()
	ScannerResult:nextChar(47)
	
	if not Set[ScannerResult:peek()] then
		return CommonMarkModule.Parser.Beta.ParsedInline.none()
	end
	ScannerResult:next()
	
	if ScannerResult:nextChar(62) then
		return CommonMarkModule.Parser.Beta.ParsedInline.of(FormattingTagModule.text((ScannerResult:getSource(PositionResult, ScannerResult:position()):getContent())), ScannerResult:position())
	else
		return CommonMarkModule.Parser.Beta.ParsedInline.none()
	end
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

return Module