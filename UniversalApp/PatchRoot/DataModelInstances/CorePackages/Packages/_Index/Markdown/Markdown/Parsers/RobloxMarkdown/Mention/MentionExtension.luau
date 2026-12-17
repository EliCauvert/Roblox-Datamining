local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Adapter.AdapterTypes)
local _ = require(Markdown.Parent.CommonMark)
local FlagsModule = require(Markdown.Flags)
local _ = require(script.Parent.Mention)
local MentionInlineParserModule = require(script.Parent.MentionInlineParser)

local function mentionText(p1): string
	return `@{p1.name or p1.id}`
end

local function isInLink(p1): boolean
	local Parent = p1:getParent()
	while Parent ~= nil and not Parent.isBlock do
		if Parent.kind == "Link" then
			return true
		end
		Parent = Parent:getParent()
	end
	return false
end

local function adaptMention(p2, p3)
	-- upvalues: FlagsModule (copy), isInLink (copy)
	if FlagsModule.FFlagMarkdownMentionNode and not isInLink(p2) then
		p3:append(p3:append(p3.parent, "MENTION", { userId = p2.id, name = p2.name }), "TEXT").text = `@{p2.name or p2.id}`
		
		return
	else
		p3:text(`@{p2.name or p2.id}`)
	end
end

return {
	create = function()
		-- upvalues: MentionInlineParserModule (copy), adaptMention (copy), mentionText (copy)
		return {
			extendParser = function(p2)
				-- upvalues: MentionInlineParserModule (upval)
				p2:customInlineContentParserFactory(MentionInlineParserModule.Factory.new())
			end,
			extendHtmlRenderer = function(p2)
				local MentionHtmlNodeRendererModule = require(script.Parent.MentionHtmlNodeRenderer)
				p2:nodeRendererFactory({
					create = function(_, p3)
						-- upvalues: MentionHtmlNodeRendererModule (copy)
						return (MentionHtmlNodeRendererModule.new(p3))
					end
				})
			end,
			extendAdapter = function(p2)
				-- upvalues: adaptMention (upval), mentionText (upval)
				p2:inline("Mention", { handler = adaptMention, text = mentionText })
			end
		}
	end
}