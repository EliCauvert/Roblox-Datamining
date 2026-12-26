-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Types)
local InsertFunction = table.insert

return function(Text: string)
	-- upvalues: InsertFunction (copy)
	local Map = {
		["\n"] = {
			{ "LINE_BREAK", "^\n", "^\n", 1 },
			{ "HEADING", "^[#]+", "^([#]+)" },
			{ "DIVIDER", "^[-]+[ \t]*\n", "^([-]+)[ \t]*\n", 1 },
			{ "DIVIDER", "^[=]+[ \t]*\n", "^([=]+)[ \t]*\n", 1 },
			{ "BULLET_LIST_ITEM", "^%s*%*", "^(%s*)(%*)" },
			{ "BULLET_LIST_ITEM_2", "^%s*-", "^(%s*)(-)" },
			{ "CODE_BLOCK", "^```[%w]*\n.-```", "^```([%w]*)\n(.-)```" },
			{ "CODE_BLOCK", "^```[%w]*\n.+$", "^```([%w]*)\n(.+)$" },
			{ "QUOTE", "^%s*>" },
			{
				"ORDERED_LIST_ITEM",
				"^%s*[0-9]+%.[ \t]+",
				"^(%s*)([0-9]+)%.[ \t]+"
			},
			{
				"ORDERED_LIST_ITEM",
				"^%s*[A-Za-z]%.[ \t]+",
				"^(%s*)([A-Za-z])%.[ \t]+"
			},
			{ "TABLE_ROW", "^|" }
		},
		["\\"] = { { "ESCAPE", "^\\.", "^\\(.)" } },
		["-"] = { { "TABLE_HEADER", "^[-]+" } },
		["="] = { { "TABLE_HEADER_2", "^[=]+" } },
		["!"] = {
			{
				"IMAGE",
				"^!%[[^%]]+%]%([^%)]+%)",
				"^!%[([^%]]+)%]%(([^%)]+)%)"
			}
		},
		["|"] = { { "TABLE_DIVIDER", "^|" } },
		["<"] = {
			{ "OPEN_CLOSE", "^<[^>]*/>", "^<([%w-]+)%s?([^>]*)/>" },
			{ "CLOSE", "^</[^>]*>", "^</([%w-]+)%s?([^>]*)>" },
			{ "OPEN", "^<[^>]*>", "^<([%w-]+)%s?([^>]*)>" }
		},
		["*"] = { { "BOLD_2", "^%*%*" }, { "BOLD", "^%*" } },
		_ = { { "ITALIC_2", "^__" }, { "ITALIC", "^_" } },
		["~"] = { { "STRIKE", "^~" } },
		["["] = {
			{
				"LINK",
				"^%[[^%]]+%]%([^%)]+%)",
				"^%[([^%]]+)%]%(([^%)]+)%)"
			},
			{ "ACTION", "^%[%[[^%]]+%]%]", "^%[%[([^%]]+)%]%]" }
		},
		["`"] = {
			{ "INLINE_CODE", "^`[^\n`]*`", "^`([^\n`]*)`" },
			{ "INLINE_CODE", "^`[^\n`]+$", "^`([^\n`]+)$" }
		}
	}
	local Offset = 0
	local Offset1 = 0
	local T = {}
	local Segment = nil
	local A = nil
	local Segment1 = nil
	local MatchResult = nil
	local Flag = nil
	while Offset <= #Text do
		Segment = if Offset == 0 then "\n" else Text:sub(Offset, Offset)
		local Entry = Map[Segment]
		Flag = false
		
		if Entry then
			A = if Segment == "\n" then 1 else 0
			Segment1 = Text:sub(Offset + A)
			
			for _, Value in Entry do
				MatchResult = Segment1:match(Value[2])
				
				if MatchResult then
					local Entry1 = Value[1]
					local Entry11 = Value[3]
					local B = #MatchResult - (Value[4] or 0)
					
					if Offset ~= Offset1 then
						InsertFunction(T, {
							name = "TEXT",
							text = Text:sub(Offset1, Offset - 1),
							offset = Offset1
						})
					end
					local Data = {
						name = Entry1,
						text = MatchResult,
						capture = if Entry11 then { Segment1:match(Entry11) } else nil,
						isBlock = Segment == "\n"
					}
					Data.offset = Offset
					InsertFunction(T, Data)
					Offset += A + B
					Offset1 = Offset
					Flag = true
					break
				end
			end
		end
		if not Flag then
			Offset += 1
		end
	end
	if Offset ~= Offset1 then
		InsertFunction(T, {
			name = "TEXT",
			text = Text:sub(Offset1, Offset - 1),
			offset = Offset1
		})
	end
	return T
end