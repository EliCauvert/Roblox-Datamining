-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.BlockQuote)
local _ = require(CommonMark.node.BulletList)
local _ = require(CommonMark.node.Code)
local _ = require(CommonMark.node.CustomBlock)
local _ = require(CommonMark.node.CustomNode)
local _ = require(CommonMark.node.Document)
local _ = require(CommonMark.node.Emphasis)
local _ = require(CommonMark.node.FencedCodeBlock)
local _ = require(CommonMark.node.HardLineBreak)
local _ = require(CommonMark.node.Heading)
local _ = require(CommonMark.node.HtmlBlock)
local _ = require(CommonMark.node.HtmlInline)
local _ = require(CommonMark.node.Image)
local _ = require(CommonMark.node.IndentedCodeBlock)
local _ = require(CommonMark.node.Link)
local _ = require(CommonMark.node.LinkReferenceDefinition)
local _ = require(CommonMark.node.ListItem)
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.node.OrderedList)
local _ = require(CommonMark.node.Paragraph)
local _ = require(CommonMark.node.SoftLineBreak)
local _ = require(CommonMark.node.StrongEmphasis)
local _ = require(CommonMark.node.Text)
local _ = require(CommonMark.node.ThematicBreak)
local Module = {}
Module.__index = Module

function Module.visitBlockQuote(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitBulletList(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitCode(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitDocument(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitEmphasis(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitFencedCodeBlock(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitHardLineBreak(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitHeading(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitThematicBreak(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitHtmlInline(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitHtmlBlock(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitImage(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitIndentedCodeBlock(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitLink(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitListItem(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitOrderedList(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitParagraph(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitSoftLineBreak(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitStrongEmphasis(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitText(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitLinkReferenceDefinition(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitCustomBlock(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitCustomNode(p1, p2)
	p1:visitChildren(p2)
end

function Module.visitChildren(p1, p2)
	local FirstChild = p2:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		FirstChild:accept(p1)
		FirstChild = Next
	end
end

return Module