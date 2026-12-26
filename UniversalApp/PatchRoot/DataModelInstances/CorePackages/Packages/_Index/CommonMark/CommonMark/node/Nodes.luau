-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local BlockQuoteModule = require(CommonMark.node.BlockQuote)
local BulletListModule = require(CommonMark.node.BulletList)
local CodeModule = require(CommonMark.node.Code)
local _ = require(CommonMark.node.CustomBlock)
local _ = require(CommonMark.node.CustomNode)
local _ = require(CommonMark.node.Delimited)
local DocumentModule = require(CommonMark.node.Document)
local EmphasisModule = require(CommonMark.node.Emphasis)
local FencedCodeBlockModule = require(CommonMark.node.FencedCodeBlock)
local HardLineBreakModule = require(CommonMark.node.HardLineBreak)
local HeadingModule = require(CommonMark.node.Heading)
local HtmlBlockModule = require(CommonMark.node.HtmlBlock)
local HtmlInlineModule = require(CommonMark.node.HtmlInline)
local ImageModule = require(CommonMark.node.Image)
local IndentedCodeBlockModule = require(CommonMark.node.IndentedCodeBlock)
local LinkModule = require(CommonMark.node.Link)
local LinkReferenceDefinitionModule = require(CommonMark.node.LinkReferenceDefinition)
local _ = require(CommonMark.node.ListBlock)
local ListItemModule = require(CommonMark.node.ListItem)
local _ = require(CommonMark.node.Node)

return {
	BlockQuote = BlockQuoteModule,
	BulletList = BulletListModule,
	Code = CodeModule,
	Document = DocumentModule,
	Emphasis = EmphasisModule,
	FencedCodeBlock = FencedCodeBlockModule,
	HardLineBreak = HardLineBreakModule,
	Heading = HeadingModule,
	HtmlBlock = HtmlBlockModule,
	HtmlInline = HtmlInlineModule,
	Image = ImageModule,
	IndentedCodeBlock = IndentedCodeBlockModule,
	Link = LinkModule,
	LinkReferenceDefinition = LinkReferenceDefinitionModule,
	ListItem = ListItemModule,
	OrderedList = require(CommonMark.node.OrderedList),
	Paragraph = require(CommonMark.node.Paragraph),
	SoftLineBreak = require(CommonMark.node.SoftLineBreak),
	StrongEmphasis = require(CommonMark.node.StrongEmphasis),
	Text = require(CommonMark.node.Text),
	ThematicBreak = require(CommonMark.node.ThematicBreak),
	between = function(p1, Next)
		local Next1 = p1:getNext()
		
		return function()
			-- upvalues: Next1 (ref), Next (copy)
			if Next1 == nil or Next1 == Next then
				return nil
			else
				local Next2 = Next1
				Next1 = Next2:getNext()
				
				return Next2
			end
		end
	end
}