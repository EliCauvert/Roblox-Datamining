-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.5ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local ConstantsModule = require(script.Parent.Parent.Constants)
local Lists = ConstantsModule.LISTS
local StyledText = ConstantsModule.STYLED_TEXT
local Dividers = ConstantsModule.DIVIDERS
local InsertFunction = table.insert
local NodeTypeModule = require(Markdown.Enums.NodeType)
local GetNodeTypeModule = require(script.Parent.Parent.getNodeType)
local IsNodeBlockModule = require(script.Parent.Parent.isNodeBlock)
local T = {}

function T.buildTree(p1, p2)
	-- upvalues: NodeTypeModule (copy), GetNodeTypeModule (copy), InsertFunction (copy), StyledText (copy), T (copy), Lists (copy), IsNodeBlockModule (copy), Dividers (copy)
	local RootInfo = {
		name = "ROOT",
		offset = 1,
		children = {},
		type = NodeTypeModule.Root
	}
	local List = { RootInfo }
	local Index = 1
	while Index <= #p1 do
		local v1 = p1[Index]
		local Item = List[#List]
		
		if v1.name == "CODE_BLOCK" and v1.capture then
			InsertFunction(Item.children, {
				name = "CODE_BLOCK",
				text = string.gsub(v1.capture[2], "^%s*(.-)%s*$", "%1"),
				children = {},
				attributes = { language = v1.capture[1] },
				offset = v1.offset,
				type = GetNodeTypeModule("CODE_BLOCK", p2)
			})
		elseif v1.name == "INLINE_CODE" and v1.capture then
			InsertFunction(Item.children, {
				name = "STYLED_TEXT",
				attributes = { style = "INLINE_CODE" },
				children = {
					{
						name = "TEXT",
						text = v1.capture[1],
						children = {},
						offset = v1.offset,
						type = GetNodeTypeModule("TEXT", p2)
					}
				},
				offset = v1.offset,
				type = GetNodeTypeModule("STYLED_TEXT", p2)
			})
		elseif StyledText[v1.name] then
			if not T.closeNode(List, function(RootInfo): boolean
				-- upvalues: v1 (copy)
				if RootInfo.name == "STYLED_TEXT" and RootInfo.attributes and RootInfo.attributes.style then
					assert(RootInfo.attributes.style == v1.name, `Can't put {v13.name} at {v13.offset} inside {RootInfo.attributes.style} at {RootInfo.offset}`)
					
					return true
				else
					return false
				end
			end) then
				InsertFunction(List, {
					name = "STYLED_TEXT",
					attributes = { style = v1.name },
					children = {},
					offset = v1.offset,
					type = GetNodeTypeModule("STYLED_TEXT", p2)
				})
			end
		elseif Lists[v1.name] and v1.capture then
			T.closeNode(List, function(p3)
				-- upvalues: IsNodeBlockModule (upval)
				return IsNodeBlockModule(p3)
			end)
			InsertFunction(List, {
				name = "LIST_ITEM",
				children = {},
				attributes = { depth = #v1.capture[1], prefix = v1.capture[2] },
				offset = v1.offset,
				type = GetNodeTypeModule("LIST_ITEM", p2)
			})
		elseif v1.isBlock then
			T.closeNode(List, function(p3)
				-- upvalues: IsNodeBlockModule (upval)
				return IsNodeBlockModule(p3)
			end)
			local Attributes = {}
			
			if v1.name == "HEADING" and v1.capture then
				Attributes.depth = #v1.capture[1]
			end
			InsertFunction(if Dividers[v1.name] then List[#List].children else List, {
				name = v1.name,
				children = {},
				attributes = Attributes,
				offset = v1.offset,
				type = GetNodeTypeModule(v1.name, p2)
			})
		elseif v1.name == "ESCAPE" and v1.capture then
			InsertFunction(Item.children, {
				name = "TEXT",
				text = v1.capture[1],
				offset = v1.offset,
				children = {},
				type = GetNodeTypeModule("TEXT", p2)
			})
		elseif v1.name == "LINK" and v1.capture then
			InsertFunction(Item.children, {
				name = "LINK",
				text = v1.capture[1],
				url = v1.capture[2],
				offset = v1.offset,
				children = {
					{
						name = "TEXT",
						text = v1.capture[1],
						offset = string.find(v1.text, v1.capture[1], 1, true) or v1.offset,
						children = {},
						type = GetNodeTypeModule("TEXT", p2)
					}
				},
				type = GetNodeTypeModule("LINK", p2)
			})
		elseif v1.name == "IMAGE" and v1.capture then
			InsertFunction(Item.children, {
				name = v1.name,
				text = v1.capture[1],
				url = v1.capture[2],
				offset = v1.offset,
				children = {},
				type = GetNodeTypeModule("IMAGE", p2)
			})
		elseif v1.name == "OPEN_CLOSE" and v1.capture then
			local CaptureEntry2 = v1.capture[1]
			local CaptureEntry3 = v1.capture[2]
			
			if v1.capture and CaptureEntry2 == "br" then
				InsertFunction(Item.children, {
					name = "BREAK",
					children = {},
					offset = v1.offset,
					type = GetNodeTypeModule("BREAK", p2)
				})
			else
				InsertFunction(Item.children, {
					name = "TAG",
					text = CaptureEntry2,
					attributes = if CaptureEntry3 then T.parseXmlAttributes(CaptureEntry3) else {},
					children = {},
					offset = v1.offset,
					type = if p2.inlineTags[CaptureEntry2] then NodeTypeModule.InlineSpan else NodeTypeModule.Block
				})
			end
		elseif v1.name == "OPEN" and v1.capture then
			local CaptureEntry = v1.capture[1]
			local CaptureEntry1 = v1.capture[2]
			
			if v1.capture and CaptureEntry == "br" then
				InsertFunction(Item.children, {
					name = "BREAK",
					children = {},
					offset = v1.offset,
					type = GetNodeTypeModule("BREAK", p2)
				})
			else
				InsertFunction(List, {
					name = "TAG",
					text = CaptureEntry,
					attributes = if CaptureEntry1 then T.parseXmlAttributes(CaptureEntry1) else {},
					children = {},
					offset = v1.offset,
					type = if p2.inlineTags[CaptureEntry] then NodeTypeModule.InlineSpan else NodeTypeModule.Block
				})
			end
		elseif v1.name == "CLOSE" and v1.capture then
			local CaptureEntry = v1.capture[1]
			assert(T.closeNode(List, function(RootInfo): boolean
				-- upvalues: CaptureEntry (copy), v1 (copy)
				if RootInfo.name == "TAG" then
					assert(RootInfo.text == CaptureEntry, `Found <{RootInfo.text}> at {RootInfo.offset} when trying to close </{CaptureEntry}> at {v1.offset}`)
					
					return true
				else
					return false
				end
			end), `No open tag exists trying to close </{CaptureEntry}> at {v1.offset}`)
		else
			InsertFunction(Item.children, {
				name = v1.name,
				text = v1.text,
				children = {},
				offset = v1.offset,
				type = GetNodeTypeModule(v1.name, p2)
			})
		end
		Index += 1
	end
	T.closeNode(List, function(p3)
		-- upvalues: IsNodeBlockModule (upval)
		return IsNodeBlockModule(p3)
	end)
	T.closeNode(List, function(p3): boolean
		return p3.name == "ROOT"
	end)
	
	return RootInfo
end

function T.closeNode(List, p3)
	-- upvalues: T (copy), InsertFunction (copy)
	local LastNodeIndex: number = T.findLastNodeIndex(List, p3)
	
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

function T.findLastNodeIndex(p4, Callback): number?
	for i = #p4, 1, -1 do
		local v2 = p4[i]
		
		if if typeof(Callback) == "string" then v2.name == Callback else Callback(v2) then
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