-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.9ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local ConstantsModule = require(script.Parent.Parent.Constants)
local PostProcessTokensModule = require(script.Parent.PostProcessTokens)
local UtilsModule = require(script.Parent.Utils)
local Flags = require(Markdown.Parent.MarkdownCore).Flags
local InsertFunction = table.insert
local Set = {
	ACTION = true,
	OPEN = true,
	CLOSE = true,
	OPEN_CLOSE = true
}

local function createInlineCodeTracker(Text)
	local v1 = -1
	local Count = nil
	local Count1 = 0
	local v2 = -1
	local Flag = nil
	
	local function finishRun() --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Count1 (ref), Count (ref), Flag (ref)
		if Count1 == 0 then return end
		if Count == nil then
			Count = Count1
		elseif Count == Count1 then
			Count = nil
		end
		Count1 = 0
		Flag = nil
	end
	
	local function startLine(p1) --[[ Line: 47 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), Count (ref), Count1 (ref), v2 (ref), Flag (ref)
		if p1 ~= v1 then
			v1 = p1
			Count = nil
			Count1 = 0
			v2 = -1
			Flag = nil
		end
	end
	
	return {
		addBacktick = function(p1, StartIndex)
			-- upvalues: v1 (ref), Count (ref), Count1 (ref), v2 (ref), Flag (ref), startLine (copy)
			startLine(p1)
			if StartIndex ~= v2 + 1 and Count1 ~= 0 then
				if Count == nil then
					Count = Count1
				elseif Count == Count1 then
					Count = nil
				end
				Count1 = 0
				Flag = nil
			end
			Count1 += 1
			v2 = StartIndex
		end,
		isInside = function(p1): boolean
			-- upvalues: v1 (ref), Count (ref), Count1 (ref), v2 (ref), Flag (ref), finishRun (copy), startLine (copy)
			startLine(p1)
			finishRun()
			return Count ~= nil
		end,
		isInsideClosed = function(p1, StartIndex: number): boolean
			-- upvalues: v1 (ref), Count (ref), Count1 (ref), v2 (ref), Flag (ref), Text (copy), finishRun (copy), startLine (copy)
			startLine(p1)
			finishRun()
			if Count == nil then
				return false
			end
			if Flag == nil then
				Flag = false
				
				for i in string.gmatch(string.sub(Text, StartIndex, (string.find(Text, "\n", StartIndex, true) or #Text + 1) - 1), "`+") do
					if #i == Count then
						Flag = true
						break
					end
				end
			end
			return Flag
		end
	}
end

local List = { { "TABLE_ROW", "^[ \t]*|?" } }

local function getTableRowCells(Text: string)
	-- upvalues: InsertFunction (copy)
	local T = {}
	
	for i in string.gmatch(string.gsub(string.gsub(string.gsub(string.match(Text, "^%s*(.-)%s*$") or "", "^|", ""), "|$", ""), "\\|", "") .. "|", "([^|]*)|") do
		InsertFunction(T, i)
	end
	return T
end

local function isDelimiterRow(Text: string): boolean
	-- upvalues: getTableRowCells (copy)
	if not string.find(Text, "|", 1, true) then
		return false
	end
	for _, Value in getTableRowCells(Text) do
		if not string.match(Value, "^%s*:?%-+:?%s*$") then
			return false
		end
	end
	return true
end

local Patterns = {
	"^ ? ? ?##?#?#?#?#?[ \t]", "^ ? ? ?##?#?#?#?#?$",
	"^ ? ? ?%-[ \t]*%-[ \t]*%-[ \t]*[%- \t]*$",
	"^ ? ? ?%*[ \t]*%*[ \t]*%*[ \t]*[%* \t]*$",
	"^ ? ? ?_[ \t]*_[ \t]*_[ \t]*[_ \t]*$", "^%s*[%*%-] ", "^%s*```", "^%s*~~~",
	"^%s*>", "^%s*[0-9]+%.[ \t]", "^%s*[A-Za-z]%.[ \t]"
}

local function startsOtherBlock(Text: string): boolean
	-- upvalues: Patterns (copy)
	for _, Pattern in Patterns do
		if string.find(Text, Pattern) then
			return true
		end
	end
	return false
end

local function couldBecomeDelimiterRow(Text: string, Count): boolean --[[ Line: 154 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getTableRowCells (copy)
	return string.find(Text, "^[%s|:%-]*$") ~= nil and #getTableRowCells(Text) <= Count
end

local function isTableRow(Text: string, Init: number, IsTableRow, Enabled)
	-- upvalues: isDelimiterRow (copy), Patterns (copy), getTableRowCells (copy), couldBecomeDelimiterRow (copy)
	local FoundAt: number? = string.find(Text, "\n", Init, true)
	local Segment = string.sub(Text, Init, if FoundAt then FoundAt - 1 else #Text)
	
	if IsTableRow then
		local v3 = false
		
		if string.find(Segment, "%S") ~= nil then
			v3 = isDelimiterRow(Segment)
			
			if not v3 then
				local Flag = false
				
				for _, Pattern in Patterns do
					if string.find(Segment, Pattern) then
						Flag = true
						break
					end
				end
				v3 = not Flag
			end
		end
		return v3
	else
		if string.find(Segment, "|", 1, true) then
			local Flag = false
			
			for _, Pattern1 in Patterns do
				if string.find(Segment, Pattern1) then
					Flag = true
					break
				end
			end
			if not Flag then
				local IsSegmentMatch: boolean = Enabled and string.sub(Segment, 1, 1) == "|"
				
				if FoundAt then
					local FoundAt1: number? = string.find(Text, "\n", FoundAt + 1, true)
					local Segment1 = string.sub(Text, FoundAt + 1, if FoundAt1 then FoundAt1 - 1 else #Text)
					local Count = #getTableRowCells(Segment)
					
					return isDelimiterRow(Segment1) and #getTableRowCells(Segment1) == Count or IsSegmentMatch and (not FoundAt1 and couldBecomeDelimiterRow(Segment1, Count))
				else
					return IsSegmentMatch
				end
			end
		end
		return false
	end
end

local List1 = { { "BREAK", "^\\\n" }, { "ESCAPE", "^\\(%p)" } }
local List2 = { { "IMAGE", "^!%[([^%]]+)%]%(([^%)]+)%)" } }
local List3 = {
	{ "OPEN_CLOSE", "^<([%w-]+)%s?([^>]*)/>" },
	{ "CLOSE", "^</([%w-]+)%s?([^>]*)>" },
	{ "OPEN", "^<([%w-]+)%s?([^>]*)>" }
}
local List4 = { { "BOLD_2", "^%*%*" }, { "BOLD", "^%*" } }
local List5 = { { "ITALIC_2", "^__" }, { "ITALIC", "^_" } }
local List6 = { { "STRIKE", "^~" } }
local List7 = { { "INLINE_CODE", "^`" } }
local Map = {
	["\\"] = List1,
	["!"] = List2,
	["<"] = List3,
	["*"] = List4,
	_ = List5,
	["~"] = List6,
	["`"] = List7
}
local Map1 = {
	["\n"] = {
		{ "LINE_BREAK", "^\n", 1 },
		{ "HEADING", "^ ? ? ?(##?#?#?#?#?)[ \t]+", 1 },
		{ "HEADING", "^ ? ? ?(##?#?#?#?#?)\n", 1 },
		{
			"DIVIDER",
			"^ ? ? ?%-[ \t]*%-[ \t]*%-[ \t]*[%- \t]*\n",
			1
		},
		{
			"DIVIDER",
			"^ ? ? ?%*[ \t]*%*[ \t]*%*[ \t]*[%* \t]*\n",
			1
		},
		{ "DIVIDER", "^ ? ? ?_[ \t]*_[ \t]*_[ \t]*[_ \t]*\n", 1 },
		{ "BULLET_LIST_ITEM", "^(%s*)(%* )" },
		{ "BULLET_LIST_ITEM_2", "^(%s*)(- )" },
		{ "CODE_BLOCK", "^```[ \t]*([^\n]*)[ \t]*\n(.-)```" },
		{ "CODE_BLOCK", "^```[ \t]*([^\n]*)[ \t]*\n(.+)$" },
		{ "CODE_BLOCK", "^~~~[ \t]*([^\n]*)[ \t]*\n(.-)~~~" },
		{ "CODE_BLOCK", "^~~~[ \t]*([^\n]*)[ \t]*\n(.+)$" },
		{ "QUOTE", "^%s*>" },
		{ "ORDERED_LIST_ITEM", "^(%s*)([0-9]+)%.[ \t]+" },
		{ "ORDERED_LIST_ITEM", "^(%s*)([A-Za-z])%.[ \t]+" },
		{ "TABLE_ROW", "^|" }
	},
	["\\"] = List1,
	["-"] = { { "TABLE_HEADER", "^[-]+" } },
	["="] = { { "TABLE_HEADER_2", "^[=]+" } },
	["!"] = List2,
	["|"] = { { "TABLE_DIVIDER", "^|" } },
	["<"] = List3,
	["*"] = List4,
	_ = List5,
	["~"] = List6,
	["["] = {
		{
			"LINK",
			"^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]\"([^\n]+)\"[ \t]*%)"
		},
		{
			"LINK",
			"^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]'([^\n]+)'[ \t]*%)"
		},
		{
			"LINK",
			"^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]%(([^\n]+)%)[ \t]*%)"
		},
		{ "LINK", "^%[([^%]]*)%]%([ \t]*%)" },
		{ "LINK", "^%[([^%]]*)%]%([ \t]*<>[ \t]*%)" },
		{ "LINK", "^%[([^%]]*)%]%([ \t]*<([^\n\t]+)>[ \t]*%)" },
		{ "LINK", "^%[([^%]]*)%]%([ \t]*([^\n\t ]+)[ \t]*%)" },
		{ "ACTION", "^%[%[([^%]]+)%]%]" }
	},
	["`"] = List7
}
local List8 = { { "LINE_BREAK", "^[ \t\r]+\n", 1 } }
table.move(Map1["\n"], 1, #Map1["\n"], #List8 + 1, List8)

local function withoutTableRow(List)
	-- upvalues: InsertFunction (copy)
	local T = {}
	
	for _, Value in List do
		if Value[1] ~= "TABLE_ROW" then
			InsertFunction(T, Value)
		end
	end
	return T
end

local WithoutTableRowResult = withoutTableRow(Map1["\n"])
local WithoutTableRowResult1 = withoutTableRow(List8)
local Data = {
	LINK = {
		startToken = "LINK_START",
		endToken = "LINK_END",
		textStartOffset = 1,
		mapToText = function(p1)
			return p1.capture and p1.capture[1] or ""
		end
	}
}
local List9 = { { "HEADING", "^  ? ?(#+)%s*\n", 1 } }

local function tokenizeTextSpan(Text: string, NewOffset: number, p1, p2)
	-- upvalues: Flags (copy), createInlineCodeTracker (copy), isTableRow (copy), Map (copy), WithoutTableRowResult1 (copy), List8 (copy), List (copy), WithoutTableRowResult (copy), Map1 (copy), List9 (copy), UtilsModule (copy), Set (copy), ConstantsModule (copy), InsertFunction (copy), PostProcessTokensModule (copy)
	local StartIndex = 0
	local StartIndex1 = 0
	local A = 0
	local T = {}
	local v4 = nil
	local IsTableRow = false
	local IsIsStreaming: boolean = Flags.FFlagMarkdownTables and p2.isStreaming == true
	local InlineCodeTracker = if Flags.FFlagMarkdownTagFallbacks then createInlineCodeTracker(Text) else nil
	local B = nil
	local Segment = nil
	local Flag = nil
	local List1 = nil
	local Entry = nil
	local CharacterContext = nil
	local Segment1 = nil
	local C = nil
	local v5 = nil
	while StartIndex <= #Text do
		Segment = if StartIndex == 0 and not p1 then "\n" else string.sub(Text, StartIndex, StartIndex)
		local NoP11: boolean = Segment == "\n" and not p1
		local IsTableRow1 = Flags.FFlagMarkdownTables and (NoP11 and isTableRow(Text, StartIndex + 1, IsTableRow, IsIsStreaming and (StartIndex <= 1 or string.sub(Text, StartIndex - 1, StartIndex - 1) == "\n")))
		local NoIsTableRow1: boolean = Flags.FFlagMarkdownTables and (NoP11 and not IsTableRow1)
		local Entry1 = if p1 then Map[Segment] or {} elseif Segment == "\n" and v4 == "QUOTE" then if NoIsTableRow1 then WithoutTableRowResult1 else List8 elseif IsTableRow1 then List elseif NoIsTableRow1 then WithoutTableRowResult else Map1[Segment] or List9
		Flag = false
		v5 = nil
		B = 0
		
		if Segment == "\n" and not p1 then
			B = 1
			A = StartIndex
		end
		for _, Value in Entry1 do
			local Pattern = Value[2]
			local StartIndex2, EndIndex = string.find(Text, Pattern, StartIndex + B)
			
			if StartIndex2 and EndIndex then
				Segment1 = string.sub(Text, StartIndex2, EndIndex)
				Entry = Value[1]
				C = #Segment1 - (Value[3] or 0)
				CharacterContext = nil
				
				if not p1 then
					local _, EndIndex1 = string.find(Segment1, "\n[^\n]*$")
					
					if EndIndex1 then
						A = EndIndex1 + StartIndex2
					end
				end
				local IsSegmentMatch: boolean = Flags.FFlagMarkdownTables and (v4 == "TABLE_ROW" and Segment1 == "\\|")
				
				if (Entry ~= "ESCAPE" or IsSegmentMatch or not (if InlineCodeTracker then InlineCodeTracker.isInside(A) else UtilsModule.isInsideInlineCode(T, A))) and (not InlineCodeTracker or not Set[Entry] or not InlineCodeTracker.isInsideClosed(A, StartIndex)) then
					if ConstantsModule.STYLED_TEXT[Entry] then
						CharacterContext = UtilsModule.getCharacterContext(Text, StartIndex, B + C)
					end
					List1 = { string.match(Text, Pattern, StartIndex + B) }
					
					if not p1 or Segment ~= "<" or #List1 <= 0 or p2.inlineTags[List1[1]] then
						if StartIndex ~= StartIndex1 then
							InsertFunction(T, {
								name = "TEXT",
								text = string.sub(Text, StartIndex1, StartIndex - 1),
								offset = StartIndex1 + NewOffset
							})
						end
						local IsSegmentMatch1: boolean = not p1 and Segment == "\n"
						
						if IsSegmentMatch1 then
							v4 = Entry
						end
						InsertFunction(T, {
							name = Entry,
							text = Segment1,
							capture = if #List1 > 0 then List1 else nil,
							isBlock = IsSegmentMatch1,
							offset = StartIndex + NewOffset,
							context = CharacterContext
						})
						
						if InlineCodeTracker and Entry == "INLINE_CODE" then
							InlineCodeTracker.addBacktick(A, StartIndex)
						end
						StartIndex += B + C
						StartIndex1 = StartIndex
						Flag = true
						v5 = Entry
						break
					end
				end
			end
		end
		if not Flag then
			StartIndex += 1
		end
		if Flags.FFlagMarkdownTables and NoP11 then
			IsTableRow = v5 == "TABLE_ROW"
		end
	end
	if StartIndex ~= StartIndex1 then
		InsertFunction(T, {
			name = "TEXT",
			text = string.sub(Text, StartIndex1, StartIndex - 1),
			offset = StartIndex1 + NewOffset
		})
	end
	return PostProcessTokensModule(T)
end

return function(Text: string, p3)
	-- upvalues: tokenizeTextSpan (copy), Data (copy), InsertFunction (copy)
	local T = {}
	
	for _, Value in tokenizeTextSpan(Text, 0, false, p3) do
		local Entry = Data[Value.name]
		
		if Entry then
			local List = {
				{
					name = Entry.startToken,
					offset = Value.offset,
					text = string.sub(Text, Value.offset, Value.offset + Entry.textStartOffset - 1),
					capture = Value.capture
				}
			}
			local MapToTextResult = Entry.mapToText(Value)
			local KenizeTextSpan = tokenizeTextSpan(MapToTextResult, Value.offset + Entry.textStartOffset, true, p3)
			table.move(KenizeTextSpan, 1, #KenizeTextSpan, 2, List)
			local NewOffset = Value.offset + Entry.textStartOffset + #MapToTextResult
			InsertFunction(List, {
				name = Entry.endToken,
				offset = NewOffset,
				text = string.sub(Text, NewOffset, Value.offset + #Value.text - 1)
			})
			table.move(List, 1, #List, #T + 1, T)
		else
			InsertFunction(T, Value)
		end
	end
	return T
end