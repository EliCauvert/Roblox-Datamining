-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local _ = require(Markdown.Adapter)
local CommonMarkModule = require(Parent.CommonMark)
local FlagsModule = require(Markdown.Flags)
local FormattingTagsExtensionModule = require(Markdown.Parsers.FormattingTags.FormattingTagsExtension)
local MarkdownCoreModule = require(Parent.MarkdownCore)
local TablesExtensionModule = require(Markdown.Adapter.Tables.TablesExtension)
local _ = require(Markdown.Types)
local CreateParserModule = require(Markdown.Adapter.createParser)
local Frozen = table.freeze(FormattingTagsExtensionModule.create({ maxNesting = 100 }))
local List = {}

if FlagsModule.FFlagMarkdownFormattingTags then
	table.insert(List, Frozen)
end
if FlagsModule.FFlagMarkdownCommonMarkTables and MarkdownCoreModule.Flags.FFlagMarkdownTables then
	table.insert(List, TablesExtensionModule.create())
end
local Frozen1 = table.freeze(List)
local ParserModule = CreateParserModule({ extensions = Frozen1 })
local Frozen2 = table.freeze({ extensions = Frozen1 })
local Data = {
	parseOptions = ParserModule.parseOptions,
	renderOptions = Frozen2,
	formattingTagsExtension = Frozen,
	parse = function(p1, p2)
		-- upvalues: ParserModule (copy)
		return ParserModule.parseDocument(p1, p2)
	end,
	toRendererAst = function(p1, p2)
		-- upvalues: ParserModule (copy)
		return ParserModule.toRendererAst(p1, p2)
	end
}

function Data.safeParse(p1, p2)
	-- upvalues: Data (copy)
	return pcall(Data.parse, p1, p2)
end

function Data.renderHtml(p1)
	-- upvalues: CommonMarkModule (copy), Frozen2 (copy)
	return CommonMarkModule.renderHtml(p1, Frozen2)
end

return Data