-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent.Adapter)
local _ = require(Parent1.CommonMark)
local _ = require(Parent.Parsers.FormattingTags.FormattingTag)
local _ = require(Parent.Parsers.RobloxMarkdown.Mention.Mention)
local _ = require(Parent.Parsers.RobloxMarkdown.Underline.Underline)
local _ = require(Parent.Adapter.createParser)

return {
	ParserDocument = nil,
	ParserNode = nil,
	Mention = nil,
	FormattingTag = nil,
	FormattingTagText = nil,
	Underline = nil,
	Parser = nil,
	ParserConfig = nil,
	Extension = nil,
	AdapterAsName = nil,
	AdapterAttributes = nil,
	AdapterBlockName = nil,
	AdapterBlockRule = nil,
	AdapterBuilder = nil,
	AdapterContext = nil,
	AdapterEntryOptions = nil,
	AdapterExtension = nil,
	AdapterFallback = nil,
	AdapterFlattenOptions = nil,
	AdapterGap = nil,
	AdapterGapKind = nil,
	AdapterHandler = nil,
	AdapterInlineName = nil,
	AdapterInlineRule = nil,
	AdapterListOptions = nil,
	AdapterPassName = nil,
	AdapterQuoteOptions = nil,
	AdapterRendererName = nil,
	AdapterStyle = nil
}