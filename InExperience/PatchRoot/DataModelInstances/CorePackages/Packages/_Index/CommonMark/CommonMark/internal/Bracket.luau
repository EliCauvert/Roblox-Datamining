-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.internal.Delimiter)
local _ = require(CommonMark.parser.beta.Position)
local _ = require(CommonMark.node.Text)
local Module = {}
Module.__index = Module

local function new(MarkerNode, MarkerPosition, BracketNode, BracketPosition, ContentPosition, Previous, PreviousDelimiter) --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Module (copy)
	return (setmetatable({
		allowed = true,
		bracketAfter = false,
		contentNestingDepth = 0,
		markerNode = MarkerNode,
		markerPosition = MarkerPosition,
		bracketNode = BracketNode,
		bracketPosition = BracketPosition,
		contentPosition = ContentPosition,
		previous = Previous,
		previousDelimiter = PreviousDelimiter
	}, Module))
end

function Module.link(BracketNode, BracketPosition, ContentPosition, Previous, PreviousDelimiter)
	-- upvalues: Module (copy)
	return (setmetatable({
		markerNode = nil,
		markerPosition = nil,
		allowed = true,
		bracketAfter = false,
		contentNestingDepth = 0,
		bracketNode = BracketNode,
		bracketPosition = BracketPosition,
		contentPosition = ContentPosition,
		previous = Previous,
		previousDelimiter = PreviousDelimiter
	}, Module))
end

function Module.withMarker(MarkerNode, MarkerPosition, BracketNode, BracketPosition, ContentPosition, Previous, PreviousDelimiter)
	-- upvalues: Module (copy), new (copy)
	return new(MarkerNode, MarkerPosition, BracketNode, BracketPosition, ContentPosition, Previous, PreviousDelimiter)
end

return Module