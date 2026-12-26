-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local v1 = script
local AbstractBlockParserModule = require(v1.parser.block.AbstractBlockParser)
local AbstractVisitorModule = require(v1.node.AbstractVisitor)
local ApiOptionsModule = require(v1.internal.port.ApiOptions)
local AsciiMatcherModule = require(v1.text.AsciiMatcher)
local AutolinkInlineParserModule = require(v1.internal.inline.AutolinkInlineParser)
local BlockContinueModule = require(v1.parser.block.BlockContinue)
local _ = require(v1.parser.block.BlockParser)
local _ = require(v1.parser.block.BlockParserFactory)
local BlockQuoteParserModule = require(v1.internal.BlockQuoteParser)
local BlockStartModule = require(v1.parser.block.BlockStart)
local _ = require(v1.text.CharMatcher)
local CharactersModule = require(v1.text.Characters)
local CustomBlockModule = require(v1.node.CustomBlock)
local CustomNodeModule = require(v1.node.CustomNode)
local _ = require(v1.parser.delimiter.DelimiterProcessor)
local _ = require(v1.parser.delimiter.DelimiterRun)
local EmphasisDelimiterProcessorModule = require(v1.internal.inline.EmphasisDelimiterProcessor)
local _ = require(v1.Extension)
local _ = require(v1.parser.IncludeSourceSpans)
local _ = require(v1.parser.beta.InlineContentParser)
local _ = require(v1.parser.beta.InlineContentParserFactory)
local _ = require(v1.parser.InlineParser)
local _ = require(v1.parser.InlineParserContext)
local _ = require(v1.parser.beta.InlineParserState)
local _ = require(v1.parser.beta.LinkInfo)
local _ = require(v1.parser.beta.LinkProcessor)
local LinkResultModule = require(v1.parser.beta.LinkResult)
local LinkedHashMapModule = require(v1.internal.port.LinkedHashMap)
local _ = require(v1.parser.block.MatchedBlockParser)
local NodesModule = require(v1.node.Nodes)
local ParsedInlineModule = require(v1.parser.beta.ParsedInline)
local _ = require(v1.parser.block.ParserState)
local _ = require(v1.parser.beta.Position)
local ScannerModule = require(v1.parser.beta.Scanner)
local SourceLineModule = require(v1.parser.SourceLine)
local SourceLinesModule = require(v1.parser.SourceLines)
local SourceSpanModule = require(v1.node.SourceSpan)
local SourceSpansModule = require(v1.node.SourceSpans)
local StrikethroughExtensionModule = require(v1.ext.gfm.strikethrough.StrikethroughExtension)
local _ = require(v1.ext.gfm.tables.TableBlock)
local _ = require(v1.ext.gfm.tables.TableBody)
local TableCellModule = require(v1.ext.gfm.tables.TableCell)
local _ = require(v1.ext.gfm.tables.TableHead)
local _ = require(v1.ext.gfm.tables.TableRow)
local TablesExtensionModule = require(v1.ext.gfm.tables.TablesExtension)
local _ = require(v1.node.Visitor)

local function freezeWithLazyMembers(Tbl, p1)
	local Copy = table.clone(Tbl)
	
	local function member(Key) --[[ Line: 180 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Copy (copy), p1 (copy)
		local Entry = Copy[Key]
		
		if Entry == nil and p1[Key] ~= nil then
			Entry = p1[Key]()
			Copy[Key] = Entry
		end
		return Entry
	end
	
	setmetatable(Tbl, table.freeze({
		__index = function(_, p2)
			-- upvalues: Copy (copy), p1 (copy), member (copy)
			return member(p2)
		end,
		__iter = function()
			-- upvalues: p1 (copy), Copy (copy)
			for i in p1 do
				if Copy[i] == nil and p1[i] ~= nil then
					Copy[i] = p1[i]()
				end
			end
			return next, Copy
		end
	}))
	table.freeze(Tbl)
	
	return Tbl
end

return {
	Node = table.freeze({
		AbstractVisitor = AbstractVisitorModule,
		CustomBlock = CustomBlockModule,
		CustomNode = CustomNodeModule,
		Nodes = NodesModule,
		SourceSpan = SourceSpanModule,
		SourceSpans = SourceSpansModule
	}),
	Parser = table.freeze({
		SourceLine = SourceLineModule,
		SourceLines = SourceLinesModule,
		Beta = table.freeze({
			LinkResult = LinkResultModule,
			ParsedInline = ParsedInlineModule,
			Scanner = ScannerModule
		}),
		Block = table.freeze({
			AbstractBlockParser = AbstractBlockParserModule,
			BlockContinue = BlockContinueModule,
			BlockStart = BlockStartModule
		}),
		Delimiter = table.freeze({
			EmphasisLikeDelimiterProcessor = EmphasisDelimiterProcessorModule
		})
	}),
	Renderer = table.freeze({
		Html = freezeWithLazyMembers({
			DefaultUrlSanitizer = nil,
			LinkedHashMap = LinkedHashMapModule
		}, {
			DefaultUrlSanitizer = function()
				-- upvalues: v1 (copy)
				return require(v1.renderer.html.DefaultUrlSanitizer)
			end
		})
	}),
	Text = table.freeze({
		AsciiMatcher = AsciiMatcherModule,
		Characters = CharactersModule
	}),
	Ext = table.freeze({
		Gfm = table.freeze({
			Strikethrough = table.freeze({ StrikethroughExtension = StrikethroughExtensionModule }),
			Tables = table.freeze({
				TableCell = TableCellModule,
				TablesExtension = TablesExtensionModule
			})
		})
	}),
	Internal = table.freeze({
		AutolinkInlineParser = AutolinkInlineParserModule,
		BlockQuoteParser = BlockQuoteParserModule
	}),
	parse = function(p2, p3)
		-- upvalues: ApiOptionsModule (copy)
		return ApiOptionsModule.getParser(p3):parse(p2)
	end,
	renderHtml = function(p2, p3)
		-- upvalues: ApiOptionsModule (copy)
		return ApiOptionsModule.getHtmlRenderer(p3):render(p2)
	end
}