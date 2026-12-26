-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Types)
local InsertFunction = table.insert
local ConstantsModule = require(script.Parent.Parent.Constants)
local Containers = ConstantsModule.CONTAINERS
local InlineText = ConstantsModule.INLINE_TEXT
local PlainText = ConstantsModule.PLAIN_TEXT
local StyledText = ConstantsModule.STYLED_TEXT
local GetNodeTypeModule = require(script.Parent.Parent.getNodeType)
local IsNodeBlockModule = require(script.Parent.Parent.isNodeBlock)
local T = {}

function T.postProcessTree(TableCellInfo, p1)
	-- upvalues: Containers (copy), InlineText (copy), T (copy), InsertFunction (copy), PlainText (copy), IsNodeBlockModule (copy)
	local T1 = {}
	local Total = 1
	local Children = TableCellInfo.children
	local InlineTag = TableCellInfo.name == "TAG" and p1.inlineTags[TableCellInfo.text]
	local NoInlineTag: boolean = Containers[TableCellInfo.name] and not InlineTag
	while Total <= #Children do
		local Child = Children[Total]
		local InlineTag1 = Child.name == "TAG" and (Child.text and p1.inlineTags[Child.text])
		
		if (InlineText[Child.name] or InlineTag1) and NoInlineTag then
			local Paragraph, Paragraph2 = T.buildParagraph(Children, Total, p1)
			assert(Paragraph > 0, "Did not find an inline node when expected")
			
			if #Paragraph2.children > 0 then
				InsertFunction(T1, Paragraph2)
			end
			Total += Paragraph
		elseif PlainText[Child.name] then
			local MergeTextNodesResult, MergeTextNodesResult2 = T.mergeTextNodes(Children, Total, p1)
			assert(MergeTextNodesResult > 0, "Did not find a text node when expected")
			
			if MergeTextNodesResult2.text and #MergeTextNodesResult2.text > 0 then
				InsertFunction(T1, MergeTextNodesResult2)
			end
			Total += MergeTextNodesResult
		elseif Child.name == "LIST_ITEM" then
			local List, List2 = T.buildList(Children, Total, p1)
			InsertFunction(T1, List2)
			assert(List > 0, "Did not find a list node when expected")
			Total += List
		elseif Child.name == "TABLE_ROW" then
			local Table1, Table2 = T.buildTable(Children, Total, p1)
			InsertFunction(T1, Table2)
			assert(Table1 > 0, "Did not find a table row node when expected")
			Total += Table1
		elseif Child.name == "LINE_BREAK" then
			Total += 1
		else
			Child.children = T.postProcessTree(Child, p1)
			InsertFunction(T1, Child)
			Total += 1
		end
	end
	if IsNodeBlockModule(TableCellInfo) then
		local Entry = T1[1]
		
		if Entry and Entry.text then
			Entry.text = Entry.text:gsub("^%s+", "")
		end
		local Entry1 = T1[#T1]
		
		if Entry1 and Entry1.text then
			Entry1.text = Entry1.text:gsub("%s+$", "")
		end
	end
	return T1
end

function T.buildParagraph(Children, Total, p2)
	-- upvalues: InlineText (copy), PlainText (copy), T (copy), InsertFunction (copy), GetNodeTypeModule (copy)
	local Children1 = {}
	local Total1 = 0
	local Total2: number = Total
	while Total2 <= #Children do
		local Child = Children[Total2]
		local InlineTag = Child.name == "TAG" and (Child.text and p2.inlineTags[Child.text])
		local InlineTextEntry = InlineText[Child.name] or InlineTag
		
		if PlainText[Child.name] then
			local MergeTextNodesResult, MergeTextNodesResult2 = T.mergeTextNodes(Children, Total2, p2)
			
			if MergeTextNodesResult2.text and #MergeTextNodesResult2.text > 0 then
				InsertFunction(Children1, MergeTextNodesResult2)
			end
			assert(MergeTextNodesResult > 0, "Did not find a rich text node when expected")
			Total1 += MergeTextNodesResult
			Total2 += MergeTextNodesResult
		else
			if not InlineTextEntry then break end
			InsertFunction(Children1, Child)
			Total1 += 1
			Total2 += 1
		end
	end
	return Total1, {
		name = "PARAGRAPH",
		children = Children1,
		offset = Children[Total].offset,
		type = GetNodeTypeModule("PARAGRAPH", p2)
	}
end

function T.outputRichText(TableCellInfo, p3)
	-- upvalues: StyledText (copy), T (copy)
	local StyledTextEntry = if TableCellInfo.attributes then StyledText[TableCellInfo.attributes.style] else nil
	
	if StyledTextEntry then
		local MergeTextNodesResult, MergeTextNodesResult2 = T.mergeTextNodes(TableCellInfo.children, 1, p3)
		assert(MergeTextNodesResult == #TableCellInfo.children, `Found non-inline content inside inline element at {TableCellInfo.offset}`)
		
		return `<{StyledTextEntry}>{MergeTextNodesResult2.text}</{StyledTextEntry}>`
	elseif TableCellInfo.text then
		return TableCellInfo.text
	else
		assert(false, `No text for node at {TableCellInfo.offset}`)
	end
end

function T.buildList(Children, Total, p4)
	-- upvalues: T (copy), InsertFunction (copy), GetNodeTypeModule (copy)
	local Total1 = 0
	local Depth = Children[Total].attributes.depth
	local Children1 = {}
	local Total2: number = Total
	while Total2 <= #Children do
		local Child = Children[Total2]
		
		if Child.name ~= "LIST_ITEM" then break end
		if Child.attributes.depth == Depth then
			Child.children = T.postProcessTree(Child, p4)
			InsertFunction(Children1, Child)
			Total1 += 1
			Total2 += 1
		else
			if not (Depth < Child.attributes.depth) then break end
			local List, List2 = T.buildList(Children, Total2, p4)
			InsertFunction(Children1, List2)
			assert(List > 0, "Did not find a list node when expected")
			Total2 += List
			Total1 += List
		end
	end
	return Total1, {
		name = "LIST",
		attributes = { depth = Depth },
		children = Children1,
		offset = Children[Total].offset,
		type = GetNodeTypeModule("LIST", p4)
	}
end

function T.buildTable(Children, Total, p5)
	-- upvalues: T (copy), InsertFunction (copy), GetNodeTypeModule (copy)
	local Count = 0
	local Children1 = {}
	
	for i = Total, #Children do
		local Child = Children[i]
		
		if Child.name ~= "TABLE_ROW" then break end
		local TableCells = T.buildTableCells(Child, p5)
		
		if TableCells then
			Child.children = TableCells
			InsertFunction(Children1, Child)
		elseif #Children1 > 0 then
			Children1[#Children1].name = "TABLE_HEADER"
		end
		Count += 1
	end
	return Count, {
		name = "TABLE",
		children = Children1,
		offset = Children[Total].offset,
		type = GetNodeTypeModule("TABLE", p5)
	}
end

function T.buildTableCells(TableCellInfo, p6)
	-- upvalues: GetNodeTypeModule (copy), T (copy), InsertFunction (copy)
	local T1 = {}
	local Children = {}
	local Enabled = true
	local Child = TableCellInfo.children[1]
	
	for i = 1, #TableCellInfo.children do
		local Child1 = TableCellInfo.children[i]
		
		if Child1.name == "TABLE_DIVIDER" then
			local TableCellInfo1 = {
				name = "TABLE_CELL",
				children = Children,
				offset = if Children[1] then Children[1].offset else TableCellInfo.offset,
				type = GetNodeTypeModule("TABLE_CELL", p6)
			}
			TableCellInfo1.children = T.postProcessTree(TableCellInfo1, p6)
			InsertFunction(T1, TableCellInfo1)
			local Enabled1: boolean = Child.text and Child.text:match("^[ \t-=]+$") ~= nil
			Enabled = Enabled and Enabled1 or false
			Children = {}
		else
			InsertFunction(Children, Child1)
		end
	end
	return if Enabled then nil else T1
end

function T.mergeTextNodes(Children, Total, p7)
	-- upvalues: PlainText (copy), GetNodeTypeModule (copy)
	local Text = ""
	local Count = 0
	
	for i = Total, #Children do
		local Child = Children[i]
		
		if not PlainText[Child.name] then break end
		Text ..= Child.text
		Count += 1
	end
	return Count, {
		name = "TEXT",
		text = Text:gsub("^\n*(.-)\n*$", "%1"),
		children = {},
		offset = Children[Total].offset,
		type = GetNodeTypeModule("TEXT", p7)
	}
end

return T.postProcessTree