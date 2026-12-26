-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local _ = require(Markdown.Adapter)
local CommonMarkModule = require(Parent.CommonMark)
local FlagsModule = require(Markdown.Flags)
local FormattingTagsExtensionModule = require(Markdown.Parsers.FormattingTags.FormattingTagsExtension)
local _ = require(Markdown.Types)
local CreateParserModule = require(Markdown.Adapter.createParser)
local Frozen = table.freeze({
	"Heading",
	"FencedCodeBlock",
	"IndentedCodeBlock",
	"ThematicBreak",
	"ListBlock"
})
local Frozen1 = table.freeze({
	"Code", "BackslashEscape", "Emphasis", "Link", "Image", "HardLineBreak"
})
local Frozen2 = table.freeze(FormattingTagsExtensionModule.create({ parseTags = true, maxNesting = 32 }))
local Frozens = {
	table.freeze(require(script.NoNestedQuote).extension()),
	table.freeze(CommonMarkModule.Ext.Gfm.Strikethrough.StrikethroughExtension.builder():requireTwoTildes(false):build()),
	table.freeze(require(script.Underline.UnderlineExtension).create()),
	table.freeze(require(script.Mention.MentionExtension).create())
}

if FlagsModule.FFlagMarkdownFormattingTags then
	table.insert(Frozens, Frozen2)
end
local Frozen3 = table.freeze(Frozens)
local ParserModule = CreateParserModule({
	extensions = Frozen3,
	parserOptions = {
		linkReferenceDefinitions = false,
		maxOpenBlockParsers = 32,
		maxInlineNesting = 32,
		enabledBlockTypes = Frozen,
		enabledInlineTypes = Frozen1
	}
})
local Frozen4 = table.freeze({ extensions = Frozen3 })
local Module = {
	parseOptions = ParserModule.parseOptions,
	renderOptions = Frozen4,
	formattingTagsExtension = Frozen2,
	parse = function(p1, p2)
		-- upvalues: ParserModule (copy)
		return ParserModule.parseDocument(p1, p2)
	end,
	toRendererAst = function(p1, p2)
		-- upvalues: ParserModule (copy)
		return ParserModule.toRendererAst(p1, p2)
	end
}

function Module.safeParse(p1, p2)
	-- upvalues: Module (copy)
	return pcall(Module.parse, p1, p2)
end

function Module.renderHtml(p1)
	-- upvalues: CommonMarkModule (copy), Frozen4 (copy)
	return CommonMarkModule.renderHtml(p1, Frozen4)
end

return Module