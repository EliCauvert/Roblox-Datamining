-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.7ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local Flags = require(Markdown.Parent.MarkdownCore).Flags
local NodeTypeModule = require(Markdown.Enums.NodeType)
local TableAlignmentModule = require(Markdown.Enums.TableAlignment)
local InsertFunction = table.insert
local ConstantsModule = require(script.Parent.Parent.Constants)
local Containers = ConstantsModule.CONTAINERS
local InlineText = ConstantsModule.INLINE_TEXT
local PlainText = ConstantsModule.PLAIN_TEXT
local StyledText = ConstantsModule.STYLED_TEXT
local GetNodeTypeModule = require(script.Parent.Parent.getNodeType)
local IsNodeBlockModule = require(script.Parent.Parent.isNodeBlock)
local T = {}

local function trimLeadingWhitespace(Children, IsSegmentMatch)
	-- upvalues: InsertFunction (copy)
	local T = {}
	local IsSegmentMatch1: boolean = IsSegmentMatch
	
	for _, Child in Children do
		if IsSegmentMatch1 and Child.name == "TEXT" and Child.text then
			Child.text = Child.text:gsub("^[ \t]+", "")
			
			if #Child.text == 0 then
				continue
			end
		end
		IsSegmentMatch1 = Child.name == "BREAK" and (Child.text ~= nil and string.sub(Child.text, -1) == "\n")
		InsertFunction(T, Child)
	end
	return T
end

local function makeContentInline(TableCellInfo, p1)
	-- upvalues: NodeTypeModule (copy), GetNodeTypeModule (copy), makeContentInline (copy)
	if TableCellInfo.name == "TAG" then
		TableCellInfo.type = NodeTypeModule.InlineSpan
	elseif TableCellInfo.name == "DIVIDER" then
		TableCellInfo.name = "BREAK"
		TableCellInfo.type = GetNodeTypeModule("BREAK", p1)
	end
	for _, Child in TableCellInfo.children do
		makeContentInline(Child, p1)
	end
end

function T.postProcessTree(TableCellInfo, p2)
	-- upvalues: Flags (copy), NodeTypeModule (copy), Containers (copy), makeContentInline (copy), InlineText (copy), T (copy), InsertFunction (copy), PlainText (copy), IsNodeBlockModule (copy), trimLeadingWhitespace (copy)
	local T1 = {}
	local Total = 1
	local Children = TableCellInfo.children
	local InlineTag = TableCellInfo.name == "TAG" and (p2.inlineTags[TableCellInfo.text] or Flags.FFlagMarkdownTagFallbacks and TableCellInfo.type == NodeTypeModule.InlineSpan)
	local NoInlineTag: boolean = Containers[TableCellInfo.name] and not InlineTag
	local IsTypeMatch: boolean = Flags.FFlagMarkdownTagFallbacks and (TableCellInfo.type == NodeTypeModule.TextBlock or TableCellInfo.type == NodeTypeModule.InlineSpan)
	while Total <= #Children do
		local Child = Children[Total]
		
		if IsTypeMatch and Child.name == "TAG" then
			makeContentInline(Child, p2)
		end
		local InlineTag1 = Child.name == "TAG" and (Child.text and p2.inlineTags[Child.text])
		
		if (InlineText[Child.name] or InlineTag1) and NoInlineTag then
			local Paragraph, Paragraph2 = T.buildParagraph(Children, Total, p2)
			assert(Paragraph > 0, "Did not find an inline node when expected")
			
			if #Paragraph2.children > 0 then
				InsertFunction(T1, Paragraph2)
			end
			Total += Paragraph
		elseif PlainText[Child.name] then
			local MergeTextNodesResult, MergeTextNodesResult2 = T.mergeTextNodes(Children, Total, nil, p2)
			assert(MergeTextNodesResult > 0, "Did not find a text node when expected")
			
			if MergeTextNodesResult2.text and #MergeTextNodesResult2.text > 0 then
				InsertFunction(T1, MergeTextNodesResult2)
			end
			Total += MergeTextNodesResult
		elseif Child.name == "LIST_ITEM" then
			local List, List2 = T.buildList(Children, Total, p2)
			InsertFunction(T1, List2)
			assert(List > 0, "Did not find a list node when expected")
			Total += List
		elseif Child.name == "TABLE_ROW" then
			local Table1, Table2 = T.buildTable(Children, Total, p2)
			InsertFunction(T1, Table2)
			assert(Table1 > 0, "Did not find a table row node when expected")
			Total += Table1
		elseif Child.name == "QUOTE" then
			local Quote, Quote2 = T.buildQuote(Children, Total, p2)
			InsertFunction(T1, Quote2)
			assert(Quote > 0, "Did not find a quote node when expected")
			Total += Quote
		elseif Child.name == "LINE_BREAK" then
			Total += 1
		else
			Child.children = T.postProcessTree(Child, p2)
			InsertFunction(T1, Child)
			Total += 1
		end
	end
	if IsNodeBlockModule(TableCellInfo) then
		T1 = trimLeadingWhitespace(T1, false)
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

function T.buildParagraph(Children, Total: number, p3, p4)
	-- upvalues: InlineText (copy), PlainText (copy), T (copy), InsertFunction (copy), trimLeadingWhitespace (copy), Flags (copy), makeContentInline (copy), GetNodeTypeModule (copy)
	local Children1 = {}
	local Total1 = 0
	local Total2: number = Total
	while Total2 <= #Children do
		local Child = Children[Total2]
		local InlineTag = Child.name == "TAG" and (Child.text and p3.inlineTags[Child.text])
		local InlineTextEntry = InlineText[Child.name] or InlineTag
		
		if PlainText[Child.name] then
			local MergeTextNodesResult, MergeTextNodesResult2 = T.mergeTextNodes(Children, Total2, p4, p3)
			
			if MergeTextNodesResult2.text and #MergeTextNodesResult2.text > 0 then
				InsertFunction(Children1, MergeTextNodesResult2)
			end
			assert(MergeTextNodesResult > 0, "Did not find a rich text node when expected")
			Total1 += MergeTextNodesResult
			Total2 += MergeTextNodesResult
		elseif Child.name == "STYLED_TEXT" then
			local _, Paragraph2 = T.buildParagraph(Child.children, 1, p3, true)
			
			if Child.attributes and Child.attributes.style == "INLINE_CODE" then
				Child.children = T.applyCodeSpanRules(Paragraph2.children)
			else
				Child.children = trimLeadingWhitespace(Paragraph2.children, false)
			end
			InsertFunction(Children1, Child)
			Total1 += 1
			Total2 += 1
		else
			if not InlineTextEntry then break end
			if Flags.FFlagMarkdownTagFallbacks and Child.name == "TAG" then
				makeContentInline(Child, p3)
			end
			InsertFunction(Children1, Child)
			Total1 += 1
			Total2 += 1
		end
	end
	if not p4 then
		local Child = Children[Total - 1]
		Children1 = trimLeadingWhitespace(Children1, not (Child and Child.name == "TAG"))
	end
	return Total1, {
		name = "PARAGRAPH",
		children = Children1,
		offset = Children[Total].offset,
		type = GetNodeTypeModule("PARAGRAPH", p3)
	}
end

function T.outputRichText(TableCellInfo, p5)
	-- upvalues: StyledText (copy), T (copy)
	local StyledTextEntry = if TableCellInfo.attributes then StyledText[TableCellInfo.attributes.style] else nil
	
	if StyledTextEntry then
		local MergeTextNodesResult, MergeTextNodesResult2 = T.mergeTextNodes(TableCellInfo.children, 1, nil, p5)
		assert(MergeTextNodesResult == #TableCellInfo.children, `Found non-inline content inside inline element at {TableCellInfo.offset}`)
		
		return `<{StyledTextEntry}>{MergeTextNodesResult2.text}</{StyledTextEntry}>`
	elseif TableCellInfo.text then
		return TableCellInfo.text
	else
		assert(false, `No text for node at {TableCellInfo.offset}`)
	end
end

function T.buildList(Children, Total, p6)
	-- upvalues: T (copy), InsertFunction (copy), GetNodeTypeModule (copy)
	local Total1 = 0
	local Depth = Children[Total].attributes.depth
	local Children1 = {}
	local Total2: number = Total
	while Total2 <= #Children do
		local Child = Children[Total2]
		
		if Child.name ~= "LIST_ITEM" then break end
		if Child.attributes.depth == Depth then
			Child.children = T.postProcessTree(Child, p6)
			InsertFunction(Children1, Child)
			Total1 += 1
			Total2 += 1
		else
			if not (Depth < Child.attributes.depth) then break end
			local List, List2 = T.buildList(Children, Total2, p6)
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
		type = GetNodeTypeModule("LIST", p6)
	}
end

local function isEmptyQuoteLine(Children): boolean
	for _, Child in Children do
		if Child.name ~= "TEXT" or Child.text and #Child.text > 0 then
			return false
		end
	end
	return true
end

function T.buildQuote(Children, Total, p7)
	-- upvalues: T (copy), InsertFunction (copy), isEmptyQuoteLine (copy), GetNodeTypeModule (copy)
	local Count = 0
	local T1 = {}
	local Total1: number = Total
	while Total1 <= #Children and Children[Total1].name == "QUOTE" do
		local Child = Children[Total1]
		InsertFunction(T1, { node = Child, children = T.postProcessTree(Child, p7) })
		Count += 1
		Total1 += 1
	end
	local Index = 1
	local CountT1 = #T1
	while Index <= CountT1 and isEmptyQuoteLine(T1[Index].children) do
		Index += 1
	end
	while Index <= CountT1 and isEmptyQuoteLine(T1[CountT1].children) do
		CountT1 -= 1
	end
	local Children1 = {}
	
	for i = Index, CountT1 do
		local Entry = T1[i]
		
		if Index < i then
			InsertFunction(Children1, {
				name = "BREAK",
				children = {},
				offset = Entry.node.offset,
				type = GetNodeTypeModule("BREAK", p7)
			})
		end
		for _, Child in Entry.children do
			if Child.name ~= "TEXT" or Child.text ~= "" then
				InsertFunction(Children1, Child)
			end
		end
	end
	local Child = Children[Total]
	Child.children = Children1
	
	return Count, Child
end

local function buildTableCellsLegacy(TableCellInfo, p8)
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
				type = GetNodeTypeModule("TABLE_CELL", p8)
			}
			TableCellInfo1.children = T.postProcessTree(TableCellInfo1, p8)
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

local function buildTableLegacy(p9, p10, p11)
	-- upvalues: buildTableCellsLegacy (copy), InsertFunction (copy), GetNodeTypeModule (copy)
	local Count = 0
	local Children = {}
	
	for i = p10, #p9 do
		local TableCellInfo = p9[i]
		
		if TableCellInfo.name ~= "TABLE_ROW" then break end
		local TableCellsLegacy = buildTableCellsLegacy(TableCellInfo, p11)
		
		if TableCellsLegacy then
			TableCellInfo.children = TableCellsLegacy
			InsertFunction(Children, TableCellInfo)
		elseif #Children > 0 then
			Children[#Children].name = "TABLE_HEADER"
		end
		Count += 1
	end
	return Count, {
		name = "TABLE",
		children = Children,
		offset = p9[p10].offset,
		type = GetNodeTypeModule("TABLE", p11)
	}
end

local function getDelimiterAlignment(p12)
	-- upvalues: TableAlignmentModule (copy)
	local Text = ""
	
	for _, Child in p12.children do
		Text ..= Child.text or ""
	end
	local Match: string = string.match(Text, "^%s*(.-)%s*$") or ""
	local IsSegmentMatch = string.sub(Match, 1, 1) == ":"
	local IsSegmentMatch1 = string.sub(Match, -1) == ":"
	
	return if IsSegmentMatch and IsSegmentMatch1 then TableAlignmentModule.Center elseif IsSegmentMatch1 then TableAlignmentModule.Right elseif IsSegmentMatch then TableAlignmentModule.Left else nil
end

function T.buildTable(Children, Total, p13)
	-- upvalues: Flags (copy), buildTableLegacy (copy), T (copy), getDelimiterAlignment (copy), InsertFunction (copy), GetNodeTypeModule (copy)
	if not Flags.FFlagMarkdownTables then
		return buildTableLegacy(Children, Total, p13)
	end
	local Count = 0
	local Children1 = {}
	local T1 = {}
	
	for i = Total, #Children do
		local Child = Children[i]
		
		if Child.name ~= "TABLE_ROW" then break end
		local TableCells, TableCells2 = T.buildTableCells(Child, p13)
		
		if TableCells2 and Count == 1 then
			Children1[1].name = "TABLE_HEADER"
			
			for i1, TableCell in TableCells do
				T1[i1] = getDelimiterAlignment(TableCell)
			end
		else
			Child.children = TableCells
			InsertFunction(Children1, Child)
		end
		Count += 1
	end
	if Children1[1] then
		local CountChildren = #Children1[1].children
		
		for _, Value in Children1 do
			for _ = #Value.children + 1, CountChildren do
				InsertFunction(Value.children, T.buildTableCell({}, Value, p13))
			end
			for _ = CountChildren + 1, #Value.children do
				table.remove(Value.children)
			end
			for i, Child in Value.children do
				local Entry = T1[i]
				
				if Entry then
					Child.attributes = { alignment = Entry }
				end
			end
		end
	end
	return Count, {
		name = "TABLE",
		children = Children1,
		offset = Children[Total].offset,
		type = GetNodeTypeModule("TABLE", p13)
	}
end

local function isDividerCell(TableCell): boolean
	local Text = ""
	
	for _, Child in TableCell.children do
		if Child.name ~= "TEXT" then
			return false
		end
		Text ..= Child.text or ""
	end
	return Text:match("^%s*:?%-+:?%s*$") ~= nil
end

local function hasContent(List): boolean
	for _, Value in List do
		if Value.name ~= "TEXT" or Value.text and Value.text:find("%S") then
			return true
		end
	end
	return false
end

function T.buildTableCell(Entry, p14, p15)
	-- upvalues: GetNodeTypeModule (copy), T (copy)
	local TableCellInfo = {
		name = "TABLE_CELL",
		children = Entry,
		offset = if Entry[1] then Entry[1].offset else p14.offset,
		type = GetNodeTypeModule("TABLE_CELL", p15)
	}
	TableCellInfo.children = T.postProcessTree(TableCellInfo, p15)
	
	return TableCellInfo
end

function T.buildTableCells(p14, p15)
	-- upvalues: T (copy), InsertFunction (copy), isDividerCell (copy), hasContent (copy)
	local T1 = {}
	local Children = {}
	local v1 = true
	
	for i = 1, #p14.children do
		local Child = p14.children[i]
		
		if Child.name == "TABLE_DIVIDER" then
			local TableCell = T.buildTableCell(Children, p14, p15)
			InsertFunction(T1, TableCell)
			v1 = v1 and isDividerCell(TableCell)
			Children = {}
		else
			InsertFunction(Children, Child)
		end
	end
	if hasContent(Children) then
		local TableCell = T.buildTableCell(Children, p14, p15)
		InsertFunction(T1, TableCell)
		v1 = v1 and isDividerCell(TableCell)
	end
	return T1, v1 and #T1 > 0
end

function T.mergeTextNodes(Children, Total, p16, p17)
	-- upvalues: PlainText (copy), GetNodeTypeModule (copy)
	local Text = ""
	local Count = 0
	
	for i = Total, #Children do
		local Child = Children[i]
		
		if not PlainText[Child.name] then break end
		Text ..= Child.text
		Count += 1
	end
	if not p16 then
		Text = Text:gsub("^\n*(.-)\n*$", "%1")
	end
	return Count, {
		name = "TEXT",
		text = Text,
		children = {},
		offset = Children[Total].offset,
		type = GetNodeTypeModule("TEXT", p17)
	}
end

function T.applyCodeSpanRules(Children)
	local v2 = nil
	local v3 = nil
	local Flag = false
	
	for _, Child in Children do
		if Child.text and #Child.text > 0 then
			if v2 == nil then
				v2 = Child
			end
			v3 = Child
			
			if Child.text:find("[^\n ]") then
				Flag = true
			end
		end
	end
	if v2 == nil or v3 == nil then
		return Children
	end
	local Text = (v2.text or ""):gsub("\n", " ")
	local Text1 = (v3.text or ""):gsub("\n", " ")
	
	if Text:sub(1, 1) == " " and Text1:sub(-1, -1) == " " and Flag then
		if v2 == v3 then
			Text = Text:sub(2, -2)
			Text1 = Text
		else
			Text = Text:sub(2)
			Text1 = Text1:sub(1, -2)
		end
	end
	v2.text = Text
	v3.text = Text1
	
	return Children
end

return T.postProcessTree