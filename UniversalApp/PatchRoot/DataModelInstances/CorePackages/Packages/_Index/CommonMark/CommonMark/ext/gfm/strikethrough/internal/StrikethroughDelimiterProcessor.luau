-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.parser.delimiter.DelimiterProcessor)
local _ = require(CommonMark.parser.delimiter.DelimiterRun)
local NodesModule = require(CommonMark.node.Nodes)
local SourceSpansModule = require(CommonMark.node.SourceSpans)
local StrikethroughModule = require(CommonMark.ext.gfm.strikethrough.Strikethrough)
local Module = {}
Module.__index = Module

function Module.new(Enabled)
	-- upvalues: Module (copy)
	return (setmetatable({ _requireTwoTildes = Enabled == true }, Module))
end

function Module:getOpeningCharacter(): number
	return 126
end

function Module:getClosingCharacter(): number
	return 126
end

function Module.getMinLength(p1): number
	return if p1._requireTwoTildes then 2 else 1
end

function Module:process(p1, p2)
	-- upvalues: StrikethroughModule (copy), SourceSpansModule (copy), NodesModule (copy)
	if p1:length() == p2:length() and p1:length() <= 2 then
		local Opener = p1:getOpener()
		local Literal = Opener.literal
		local StrikethroughModuleResult = StrikethroughModule(if p1:length() == 1 then Literal else Literal .. Literal)
		local NewSourceSpans = SourceSpansModule.new()
		NewSourceSpans:addAllFrom((p1:getOpeners(p1:length())))
		
		for i in NodesModule.between(Opener, p2:getCloser()) do
			StrikethroughModuleResult:appendChild(i)
			NewSourceSpans:addAll(i:getSourceSpans())
		end
		NewSourceSpans:addAllFrom((p2:getClosers(p2:length())))
		StrikethroughModuleResult:setSourceSpans(NewSourceSpans:getSourceSpans())
		Opener:insertAfter(StrikethroughModuleResult)
		
		return p1:length()
	else
		return 0
	end
end

return Module