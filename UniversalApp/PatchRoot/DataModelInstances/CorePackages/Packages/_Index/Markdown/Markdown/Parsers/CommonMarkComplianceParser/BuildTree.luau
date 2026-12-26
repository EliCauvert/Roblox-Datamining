-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.5ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local ConstantsModule = require(script.Parent.Parent.Constants)
local Lists = ConstantsModule.LISTS
local StyledText = ConstantsModule.STYLED_TEXT
local Dividers = ConstantsModule.DIVIDERS
local NodeTypeModule = require(Markdown.Enums.NodeType)
local GetNodeTypeModule = require(script.Parent.Parent.getNodeType)
local IsNodeBlockModule = require(script.Parent.Parent.isNodeBlock)
local Flags = require(Markdown.Parent.MarkdownCore).Flags
local InsertFunction = table.insert
local Set = {
	area = true,
	base = true,
	br = true,
	col = true,
	embed = true,
	hr = true,
	img = true,
	input = true,
	link = true,
	meta = true,
	source = true,
	track = true,
	wbr = true
}
local Flags1 = { Button = true }
local T = {}

local function createTextNode(TextNode, p1)
	-- upvalues: GetNodeTypeModule (copy)
	return {
		name = "TEXT",
		text = TextNode.text,
		children = {},
		offset = TextNode.offset,
		type = GetNodeTypeModule("TEXT", p1)
	}
end

local function createHorizontalRuleNode(p1, p2, p3)
	-- upvalues: NodeTypeModule (copy), GetNodeTypeModule (copy)
	local IsTypeMatch: boolean = p2.type == NodeTypeModule.Root or p2.type == NodeTypeModule.Block and p2.name ~= "TABLE_ROW"
	local Divider: string = if IsTypeMatch then "DIVIDER" else "BREAK"
	
	return {
		name = Divider,
		children = {},
		offset = p1.offset,
		type = GetNodeTypeModule(Divider, p3)
	}
end

local function isLineStartAfter(TextNode, p1): boolean
	if TextNode.isBlock then
		return true
	elseif TextNode.name == "TEXT" then
		local Match: string? = string.match(TextNode.text, "\n([^\n]*)$")
		
		return if Match then string.find(Match, "^[ \t]*$") ~= nil else p1 and string.find(TextNode.text, "^[ \t]*$") ~= nil
	else
		return false
	end
end

local function isWellFormedOpenTag(Text: string): boolean
	local Match: string? = string.match(Text, "^<%a[%w%-]*(.-)>$")
	while Match and string.find(Match, "%S") do
		local Match1: string? = string.match(Match, "^%s+[%a_:][%w_%.:%-]*(.*)$")
		
		if not Match1 then
			return false
		end
		Match = string.match(Match1, "^%s*=%s*\"[^\"]*\"(.*)$") or (string.match(Match1, "^%s*=%s*'[^']*'(.*)$") or (string.match(Match1, "^%s*=%s*[^%s\"'=<>`]+(.*)$") or Match1))
	end
	return Match ~= nil
end

local function mayCloseLaterInStream(Token, StartsLine, p1) --[[ Line: 104 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Flags1 (copy), isWellFormedOpenTag (copy)
	local CaptureEntry = Token.capture[1]
	
	return not Flags1[CaptureEntry] and (if p1.inlineTags[CaptureEntry] == true then isWellFormedOpenTag(Token.text) else StartsLine and isWellFormedOpenTag(Token.text))
end

local function findUnpairedTags(List, p1)
	-- upvalues: isLineStartAfter (copy), Set (copy), InsertFunction (copy), Flags1 (copy), isWellFormedOpenTag (copy), mayCloseLaterInStream (copy)
	local T = {}
	local T1 = {}
	local v1 = true
	local IsTableRow = false
	local A = 1
	
	local function closeOpenTagsFrom(p2) --[[ Line: 120 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T1 (copy), T (copy)
		for i = #T1, p2, -1 do
			T[T1[i].token] = true
			T1[i] = nil
		end
	end
	local v2 = nil
	
	for _, Token in List do
		local StartsLine: boolean = v1
		v1 = isLineStartAfter(Token, v1)
		
		if Token.isBlock then
			if IsTableRow then
				closeOpenTagsFrom(A)
			end
			for i, Value in T1 do
				if p1.inlineTags[Value.tag] then
					closeOpenTagsFrom(i)
					break
				end
			end
			IsTableRow = Token.name == "TABLE_ROW"
			A = if IsTableRow then #T1 + 1 else 1
		elseif IsTableRow and Token.name == "TABLE_DIVIDER" then
			closeOpenTagsFrom(A)
		end
		if Token.capture then
			local CaptureEntry = Token.capture[1]
			
			if Token.name == "OPEN" and not Set[CaptureEntry] then
				InsertFunction(T1, {
					token = Token,
					tag = CaptureEntry,
					startsLine = StartsLine
				})
			elseif Token.name == "CLOSE" then
				v2 = nil
				
				for i = #T1, A, -1 do
					if T1[i].tag ~= CaptureEntry then
						continue
					end
					v2 = i
					break
				end
				if v2 then
					closeOpenTagsFrom(v2 + 1)
					T1[v2] = nil
				else
					T[Token] = true
				end
			end
		end
	end
	for _, Value1 in T1 do
		if p1.isStreaming then
			local Token = Value1.token
			local StartsLine = Value1.startsLine
			
			if mayCloseLaterInStream(Token, StartsLine, p1) then
				continue
			end
		end
		T[Value1.token] = true
	end
	return T
end

function T.buildTree(p3, p4)
	-- upvalues: Flags (copy), findUnpairedTags (copy), NodeTypeModule (copy), GetNodeTypeModule (copy), InsertFunction (copy), T (copy), Flags1 (copy), StyledText (copy), createTextNode (copy), Lists (copy), IsNodeBlockModule (copy), Dividers (copy), createHorizontalRuleNode (copy), Set (copy)
	local UnpairedTags = if Flags.FFlagMarkdownTagFallbacks then findUnpairedTags(p3, p4) else {}
	local RootInfo = {
		name = "ROOT",
		offset = 1,
		children = {},
		type = NodeTypeModule.Root
	}
	local List = { RootInfo }
	local Index = 1
	while Index <= #p3 do
		local TextNode = p3[Index]
		local Item = List[#List]
		
		if TextNode.name == "CODE_BLOCK" and TextNode.capture then
			InsertFunction(Item.children, {
				name = "CODE_BLOCK",
				text = string.gsub(TextNode.capture[2], "^%s*(.-)%s*$", "%1"),
				children = {},
				attributes = { language = TextNode.capture[1] },
				offset = TextNode.offset,
				type = GetNodeTypeModule("CODE_BLOCK", p4)
			})
		elseif TextNode.name == "EMPHASIS_START" then
			InsertFunction(List, {
				name = "STYLED_TEXT",
				attributes = { style = TextNode.text },
				children = {},
				offset = TextNode.offset,
				type = GetNodeTypeModule("STYLED_TEXT", p4)
			})
		elseif TextNode.name == "EMPHASIS_END" then
			T.closeNode(List, function(p5): boolean
				return p5.name == "STYLED_TEXT"
			end)
		elseif Flags.FFlagMarkdownTagFallbacks and UnpairedTags[TextNode] and TextNode.name == "OPEN" and TextNode.capture and Flags1[TextNode.capture[1]] then
			local CaptureEntry = TextNode.capture[2]
			InsertFunction(Item.children, {
				name = "TAG",
				text = TextNode.capture[1],
				attributes = if CaptureEntry then T.parseXmlAttributes(CaptureEntry) else {},
				children = {},
				offset = TextNode.offset,
				type = NodeTypeModule.Block
			})
		elseif StyledText[TextNode.name] or Flags.FFlagMarkdownTagFallbacks and UnpairedTags[TextNode] then
			InsertFunction(Item.children, (createTextNode(TextNode, p4)))
		elseif Lists[TextNode.name] and TextNode.capture then
			T.closeNode(List, function(p5)
				-- upvalues: IsNodeBlockModule (upval)
				return IsNodeBlockModule(p5)
			end)
			InsertFunction(List, {
				name = "LIST_ITEM",
				children = {},
				attributes = {
					depth = #TextNode.capture[1],
					prefix = TextNode.capture[2]
				},
				offset = TextNode.offset,
				type = GetNodeTypeModule("LIST_ITEM", p4)
			})
		elseif TextNode.name == "HEADING" and not TextNode.isBlock then
			if not T.closeNode(List, function(p5): boolean
				return p5.name == "HEADING"
			end) then
				InsertFunction(Item.children, (createTextNode(TextNode, p4)))
			end
		elseif TextNode.isBlock then
			T.closeNode(List, function(p5)
				-- upvalues: IsNodeBlockModule (upval)
				return IsNodeBlockModule(p5)
			end)
			local Children = if Dividers[TextNode.name] then List[#List].children else List
			local Attributes = {}
			local Children1 = {}
			
			if TextNode.name == "HEADING" and TextNode.capture then
				Attributes.depth = #TextNode.capture[1]
			end
			InsertFunction(Children, {
				name = TextNode.name,
				children = Children1,
				attributes = Attributes,
				offset = TextNode.offset,
				type = GetNodeTypeModule(TextNode.name, p4)
			})
		elseif TextNode.name == "ESCAPE" and TextNode.capture then
			InsertFunction(Item.children, {
				name = "TEXT",
				text = TextNode.capture[1],
				offset = TextNode.offset,
				children = {},
				type = GetNodeTypeModule("TEXT", p4)
			})
		elseif TextNode.name == "LINK_START" and TextNode.capture then
			InsertFunction(List, {
				name = "LINK",
				text = TextNode.capture[1],
				attributes = { url = TextNode.capture[2], title = TextNode.capture[3] },
				children = {},
				offset = TextNode.offset,
				type = GetNodeTypeModule("LINK", p4)
			})
		elseif TextNode.name == "LINK_END" then
			T.closeNode(List, function(p5): boolean
				return p5.name == "LINK"
			end)
		elseif TextNode.name == "IMAGE" and TextNode.capture then
			InsertFunction(Item.children, {
				name = TextNode.name,
				text = TextNode.capture[1],
				attributes = { url = TextNode.capture[2], title = TextNode.capture[3] },
				offset = TextNode.offset,
				children = {},
				type = GetNodeTypeModule("IMAGE", p4)
			})
		elseif TextNode.name == "OPEN_CLOSE" and TextNode.capture then
			local CaptureEntry = TextNode.capture[1]
			local CaptureEntry1 = TextNode.capture[2]
			
			if TextNode.capture and CaptureEntry == "br" then
				InsertFunction(Item.children, {
					name = "BREAK",
					children = {},
					offset = TextNode.offset,
					type = GetNodeTypeModule("BREAK", p4)
				})
			elseif Flags.FFlagMarkdownTagFallbacks and CaptureEntry == "hr" then
				InsertFunction(Item.children, (createHorizontalRuleNode(TextNode, Item, p4)))
			else
				InsertFunction(Item.children, {
					name = "TAG",
					text = CaptureEntry,
					attributes = if CaptureEntry1 then T.parseXmlAttributes(CaptureEntry1) else {},
					children = {},
					offset = TextNode.offset,
					type = if p4.inlineTags[CaptureEntry] then NodeTypeModule.InlineSpan else NodeTypeModule.Block
				})
			end
		elseif TextNode.name == "OPEN" and TextNode.capture then
			local CaptureEntry = TextNode.capture[1]
			local CaptureEntry2 = TextNode.capture[2]
			
			if TextNode.capture and CaptureEntry == "br" then
				InsertFunction(Item.children, {
					name = "BREAK",
					children = {},
					offset = TextNode.offset,
					type = GetNodeTypeModule("BREAK", p4)
				})
			elseif Flags.FFlagMarkdownTagFallbacks and CaptureEntry == "hr" then
				InsertFunction(Item.children, (createHorizontalRuleNode(TextNode, Item, p4)))
			elseif Flags.FFlagMarkdownTagFallbacks and Set[CaptureEntry] then
				InsertFunction(Item.children, {
					name = "TAG",
					text = CaptureEntry,
					attributes = if CaptureEntry2 then T.parseXmlAttributes(CaptureEntry2) else {},
					children = {},
					offset = TextNode.offset,
					type = if p4.inlineTags[CaptureEntry] then NodeTypeModule.InlineSpan else NodeTypeModule.Block
				})
			else
				InsertFunction(List, {
					name = "TAG",
					text = CaptureEntry,
					attributes = if CaptureEntry2 then T.parseXmlAttributes(CaptureEntry2) else {},
					children = {},
					offset = TextNode.offset,
					type = if p4.inlineTags[CaptureEntry] then NodeTypeModule.InlineSpan else NodeTypeModule.Block
				})
			end
		elseif Flags.FFlagMarkdownTagFallbacks and TextNode.name == "CLOSE" and TextNode.capture then
			local CaptureEntry = TextNode.capture[1]
			
			if not T.closeNode(List, function(TextNode): boolean
				-- upvalues: CaptureEntry (copy)
				return TextNode.name == "TAG" and TextNode.text == CaptureEntry
			end) then
				InsertFunction(Item.children, (createTextNode(TextNode, p4)))
			end
		elseif TextNode.name == "CLOSE" and TextNode.capture then
			local CaptureEntry3 = TextNode.capture[1]
			assert(T.closeNode(List, function(TextNode1): boolean
				-- upvalues: CaptureEntry3 (copy), TextNode (copy)
				if TextNode1.name == "TAG" then
					assert(TextNode1.text == CaptureEntry3, `Found <{TextNode1.text}> at {TextNode1.offset} when trying to close </{CaptureEntry3}> at {TextNode.offset}`)
					
					return true
				else
					return false
				end
			end), `No open tag exists trying to close </{CaptureEntry3}> at {TextNode.offset}`)
		elseif Item.name == "HEADING" then
			local FoundAt: number? = string.find(TextNode.text, "\n", 1, true)
			
			if not FoundAt then
				InsertFunction(Item.children, {
					name = TextNode.name,
					text = TextNode.text,
					children = {},
					offset = TextNode.offset,
					type = GetNodeTypeModule(TextNode.name, p4)
				})
				Index += 1
				continue
			else
				local Segment = string.sub(TextNode.text, 1, FoundAt - 1)
				local Segment1 = string.sub(TextNode.text, FoundAt + 1)
				
				if string.find(Segment1, "%S") == nil then
					InsertFunction(Item.children, {
						name = TextNode.name,
						text = TextNode.text,
						children = {},
						offset = TextNode.offset,
						type = GetNodeTypeModule(TextNode.name, p4)
					})
					Index += 1
					continue
				else
					InsertFunction(Item.children, {
						name = TextNode.name,
						text = Segment,
						children = {},
						offset = TextNode.offset,
						type = GetNodeTypeModule(TextNode.name, p4)
					})
					T.closeNode(List, function(p5): boolean
						return p5.name == "HEADING"
					end)
					InsertFunction(List, {
						name = "PARAGRAPH",
						children = {
							{
								name = "TEXT",
								text = Segment1,
								children = {},
								offset = TextNode.offset + FoundAt + 1,
								type = GetNodeTypeModule("TEXT", p4)
							}
						},
						offset = TextNode.offset,
						type = GetNodeTypeModule("PARAGRAPH", p4)
					})
				end
			end
		else
			InsertFunction(Item.children, {
				name = TextNode.name,
				text = TextNode.text,
				children = {},
				offset = TextNode.offset,
				type = GetNodeTypeModule(TextNode.name, p4)
			})
		end
		Index += 1
	end
	T.closeNode(List, function(p5)
		-- upvalues: IsNodeBlockModule (upval)
		return IsNodeBlockModule(p5)
	end)
	T.closeNode(List, function(p5): boolean
		return p5.name == "ROOT"
	end)
	
	return RootInfo
end

function T.closeNode(List, p5)
	-- upvalues: T (copy), InsertFunction (copy)
	local LastNodeIndex: number = T.findLastNodeIndex(List, p5)
	
	if not LastNodeIndex then
		return nil
	end
	local Item = List[LastNodeIndex]
	
	for i = LastNodeIndex + 1, #List do
		InsertFunction(Item.children, List[i])
	end
	for _ = LastNodeIndex + 1, #List do
		table.remove(List)
	end
	local Item1 = List[LastNodeIndex - 1]
	
	if Item1 then
		table.remove(List)
		InsertFunction(Item1.children, Item)
	end
	return Item
end

function T.findLastNodeIndex(p6, Callback): number?
	for i = #p6, 1, -1 do
		local v3 = p6[i]
		
		if if typeof(Callback) == "string" then v3.name == Callback else Callback(v3) then
			return i
		end
	end
	return nil
end

function T.parseXmlAttributes(CaptureEntry: string)
	local T = {}
	
	for i, Value in CaptureEntry:gmatch("%s*([A-Za-z0-9_-]+)=\"([^\"]+)\"%s*") do
		T[i] = Value
	end
	return T
end

return T.buildTree