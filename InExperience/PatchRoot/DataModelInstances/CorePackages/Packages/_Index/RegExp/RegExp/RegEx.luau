-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 177.1ms ]]

local Meta = setmetatable({}, { __mode = "k" })
local T = {}
local T1 = {}
local T2 = {}
local I = nil

local function to_str_arr(Text: string, p1)
	if p1 then
		Text = string.sub(Text, utf8.offset(Text, p1))
	end
	local Length = utf8.len(Text)
	
	if Length <= 1999 then
		return { n = Length, s = Text, utf8.codepoint(Text, 1, #Text) }
	end
	local CeiledLength = math.ceil(Length / 1999)
	local Buffer = table.create(Length)
	local NewN = 1
	
	for i = 1, CeiledLength do
		local Packed = table.pack(utf8.codepoint(Text, utf8.offset(Text, i * 1999 - 1998), utf8.offset(Text, i * 1999 - (i == CeiledLength and 1998 - ((Length - 1) % 1999 + 1) or -1)) - 1))
		table.move(Packed, 1, Packed.n, NewN, Buffer)
		NewN += Packed.n
	end
	Buffer.s = Text
	Buffer.n = Length
	
	return Buffer
end

local function from_str_arr(p2): string
	local N = p2.n or #p2
	
	if N <= 7997 then
		return utf8.char(table.unpack(p2))
	end
	local Ceiled = math.ceil(N / 7997)
	local Buffer = table.create(Ceiled)
	
	for i = 1, Ceiled do
		Buffer[i] = utf8.char(table.unpack(p2, i * 7997 - 7996, i * 7997 - (i == Ceiled and 7997 - ((N - 1) % 7997 + 1) or 0)))
	end
	return table.concat(Buffer)
end

local function utf8_sub(Text: string, FoundIndex, FoundIndex1): string --[[ Line: 101 | Recovered 24 calls inlined by the compiler ]]
	local OffsetResult = utf8.offset(Text, FoundIndex1)
	
	return (string.sub(Text, utf8.offset(Text, FoundIndex), OffsetResult and OffsetResult - 1))
end

local Config = {
	a = "anchored",
	i = "caseless",
	m = "multiline",
	s = "dotall",
	u = "unicode",
	U = "ungreedy",
	x = "extended"
}
local Set = {
	alnum = true,
	alpha = true,
	ascii = true,
	blank = true,
	cntrl = true,
	digit = true,
	graph = true,
	lower = true,
	print = true,
	punct = true,
	space = true,
	upper = true,
	word = true,
	xdigit = true
}
local Map = {
	[68] = { "class", "digit", true },
	[83] = { "class", "space", true },
	[87] = { "class", "word", true },
	[100] = { "class", "digit", false },
	[115] = { "class", "space", false },
	[119] = { "class", "word", false },
	[72] = { "class", "blank", true },
	[86] = { "class", "vertical_tab", true },
	[104] = { "class", "blank", false },
	[118] = { "class", "vertical_tab", false },
	[78] = { 78 },
	[82] = { 82 },
	[66] = 8,
	[110] = 10,
	[114] = 13,
	[116] = 9
}
local Map1 = {
	[98] = { 98, { "class", "word", false } },
	[66] = { 66, { "class", "word", false } },
	[75] = { 75 },
	[71] = { 71 },
	[74] = { 74 },
	[90] = { 90 },
	[122] = { 122 }
}
local Set1 = {
	[33] = true,
	[34] = true,
	[35] = true,
	[36] = true,
	[37] = true,
	[38] = true,
	[39] = true,
	[40] = true,
	[41] = true,
	[42] = true,
	[43] = true,
	[44] = true,
	[45] = true,
	[46] = true,
	[47] = true,
	[58] = true,
	[59] = true,
	[60] = true,
	[61] = true,
	[62] = true,
	[63] = true,
	[64] = true,
	[91] = true,
	[92] = true,
	[93] = true,
	[94] = true,
	[95] = true,
	[96] = true,
	[123] = true,
	[124] = true,
	[125] = true,
	[126] = true
}
local List = { 36 }
local List1 = { 46 }
local List2 = { 94 }
local List3 = { 124 }

local function check_re(p3, p4, Callback)
	-- upvalues: Meta (copy), T (copy)
	return if p3 == "Match" then function(...)
		-- upvalues: Meta (upval), p4 (copy), Callback (copy)
		if select("#", ...) < 1 then
			error("missing argument #1 (Match expected)", 2)
		end
		local v1, A = ...
		
		if Meta[v1] and Meta[v1].name == "Match" then
			v1 = Meta[v1]
		else
			error(string.format("invalid argument #1 to %q (Match expected, got %s)", p4, (typeof(v1))), 2)
		end
		if (p4 == "group" or p4 == "span") and A == nil then
			A = 0
		end
		return Callback(v1, A)
	end else function(...)
		-- upvalues: Meta (upval), p4 (copy), T (upval), Callback (copy)
		local Selected: number = select("#", ...)
		
		if Selected < 1 then
			error("missing argument #1 (RegEx expected)", 2)
		elseif Selected < 2 then
			error("missing argument #2 (string expected)", 2)
		end
		local v1, Str, Largest, v2, v3, v4 = ...
		
		if Meta[v1] and Meta[v1].name == "RegEx" then
			if p4 == "sub" then
				if type(Largest) == "number" then
					Largest ..= ""
				elseif type(Largest) ~= "string" then
					error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(Largest))), 2)
				end
			elseif type(Str) == "number" then
				Str ..= ""
			elseif type(Str) ~= "string" then
				error(string.format("invalid argument #2 to %q (string expected, got %s)", p4, (typeof(Str))), 2)
			end
		else
			if type(v1) ~= "string" and type(v1) ~= "number" then
				error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", p4, (typeof(v1))), 2)
			end
			v1 = T.fromstring(v1)
		end
		if p4 ~= "sub" and p4 ~= "split" then
			local ValueType = typeof(Largest)
			
			if ValueType ~= "nil" then
				Largest = tonumber(Largest)
				
				if Largest then
					if Largest < 0 then
						Largest = #Str + math.floor(Largest + 0.5) + 1
					else
						Largest = math.max(math.floor(Largest + 0.5), 1)
					end
				else
					error(string.format("invalid argument #3 to %q (number expected, got %s)", p4, ValueType), 2)
				end
			end
		end
		local Entry = Meta[v1]
		
		if p4 == "match" or p4 == "matchiter" then
			v2 = (...)
		elseif p4 == "sub" then
			v4 = (...)
		end
		return Callback(Entry, Str, Largest, v2, v3, v4)
	end
end

local function match_tostr(p3): string
	-- upvalues: Meta (copy), utf8_sub (copy)
	local Spans = Meta[p3].spans
	local SpanEntry = Spans[0][1]
	local SpanEntry1: number = Spans[0][2]
	
	if SpanEntry1 <= SpanEntry then
		return string.format("Match (%d..%d, empty)", SpanEntry, SpanEntry1 - 1)
	else
		local Input: string = Spans.input
		
		return string.format("Match (%d..%d): %s", SpanEntry, SpanEntry1 - 1, utf8_sub(Input, SpanEntry, SpanEntry1))
	end
end

local function new_match(Spans, GroupId, Source, Input)
	-- upvalues: I (ref), T2 (ref), match_tostr (copy), Meta (copy)
	Spans.source = Source
	Spans.input = Input
	local Proxy = newproxy(true)
	local Meta1 = getmetatable(Proxy)
	Meta1.__metatable = I
	Meta1.__index = setmetatable(Spans, T2)
	Meta1.__tostring = match_tostr
	Meta[Proxy] = { name = "Match", spans = Spans, group_id = GroupId }
	
	return Proxy
end

local function v20(p3, p4): string?
	-- upvalues: utf8_sub (copy)
	local Span = p3.spans[type(p4) == "number" and p4 or p3.group_id[p4]]
	
	if Span then
		local Input: string = p3.spans.input
		local SpanEntry = Span[1]
		
		return utf8_sub(Input, SpanEntry, Span[2])
	else
		return nil
	end
end

local Str = "group"

function T2.group(...)
	-- upvalues: Meta (copy), Str (copy), v20 (copy)
	if select("#", ...) < 1 then
		error("missing argument #1 (Match expected)", 2)
	end
	local v1, A = ...
	
	if Meta[v1] and Meta[v1].name == "Match" then
		v1 = Meta[v1]
	else
		error(string.format("invalid argument #1 to %q (Match expected, got %s)", Str, (typeof(v1))), 2)
	end
	if (Str == "group" or Str == "span") and A == nil then
		A = 0
	end
	return v20(v1, A)
end

local function v22(p3, p4)
	local Span = p3.spans[type(p4) == "number" and p4 or p3.group_id[p4]]
	
	if Span then
		return Span[1], Span[2] - 1
	else
		return nil
	end
end

local Str1 = "span"

function T2.span(...)
	-- upvalues: Meta (copy), Str1 (copy), v22 (copy)
	if select("#", ...) < 1 then
		error("missing argument #1 (Match expected)", 2)
	end
	local v1, A = ...
	
	if Meta[v1] and Meta[v1].name == "Match" then
		v1 = Meta[v1]
	else
		error(string.format("invalid argument #1 to %q (Match expected, got %s)", Str1, (typeof(v1))), 2)
	end
	if (Str1 == "group" or Str1 == "span") and A == nil then
		A = 0
	end
	return v22(v1, A)
end

local function v24(p3)
	-- upvalues: utf8_sub (copy)
	local Spans = p3.spans
	
	if Spans.n > 0 then
		local Buffer = table.create(Spans.n)
		
		for i = 0, Spans.n do
			local Span = Spans[i]
			
			if Span then
				local Input: string = Spans.input
				local SpanEntry = Span[1]
				Buffer[i] = utf8_sub(Input, SpanEntry, Span[2])
			end
		end
		return table.unpack(Buffer, 1, Spans.n)
	else
		local Input: string = Spans.input
		local SpanEntry = Spans[0][1]
		
		return utf8_sub(Input, SpanEntry, Spans[0][2])
	end
end

local Str2 = "groups"

function T2.groups(...)
	-- upvalues: Meta (copy), Str2 (copy), v24 (copy)
	if select("#", ...) < 1 then
		error("missing argument #1 (Match expected)", 2)
	end
	local v1, A = ...
	
	if Meta[v1] and Meta[v1].name == "Match" then
		v1 = Meta[v1]
	else
		error(string.format("invalid argument #1 to %q (Match expected, got %s)", Str2, (typeof(v1))), 2)
	end
	if (Str2 == "group" or Str2 == "span") and A == nil then
		A = 0
	end
	return v24(v1, A)
end

local function v26(p4)
	-- upvalues: utf8_sub (copy)
	local Spans = p4.spans
	local T = {}
	
	for i, Value in pairs(p4.group_id) do
		local Span = Spans[Value]
		
		if Span then
			local Input: string = Spans.input
			local SpanEntry = Span[1]
			T[i] = utf8_sub(Input, SpanEntry, Span[2])
		end
	end
	return T
end

local Str3 = "groupdict"

function T2.groupdict(...)
	-- upvalues: Meta (copy), Str3 (copy), v26 (copy)
	if select("#", ...) < 1 then
		error("missing argument #1 (Match expected)", 2)
	end
	local v1, A = ...
	
	if Meta[v1] and Meta[v1].name == "Match" then
		v1 = Meta[v1]
	else
		error(string.format("invalid argument #1 to %q (Match expected, got %s)", Str3, (typeof(v1))), 2)
	end
	if (Str3 == "group" or Str3 == "span") and A == nil then
		A = 0
	end
	return v26(v1, A)
end

local function v28(p5)
	-- upvalues: utf8_sub (copy)
	local Spans = p5.spans
	local Buffer = table.create(Spans.n)
	
	for i = 0, Spans.n do
		local Span = Spans[i]
		
		if Span then
			local Input: string = Spans.input
			local SpanEntry = Span[1]
			Buffer[i] = utf8_sub(Input, SpanEntry, Span[2])
		end
	end
	Buffer.n = Spans.n
	
	return Buffer
end

local Str4 = "groupdict"

function T2.grouparr(...)
	-- upvalues: Meta (copy), Str4 (copy), v28 (copy)
	if select("#", ...) < 1 then
		error("missing argument #1 (Match expected)", 2)
	end
	local v1, A = ...
	
	if Meta[v1] and Meta[v1].name == "Match" then
		v1 = Meta[v1]
	else
		error(string.format("invalid argument #1 to %q (Match expected, got %s)", Str4, (typeof(v1))), 2)
	end
	if (Str4 == "group" or Str4 == "span") and A == nil then
		A = 0
	end
	return v28(v1, A)
end

local Config1 = {
	CR = 0,
	LF = 1,
	CRLF = 2,
	ANYRLF = 3,
	ANY = 4,
	NUL = 5
}

local function is_newline(p6, Total: number, p7): boolean
	local Newline = p7.newline
	local v1 = p6[Total]
	
	return if Newline == 0 then v1 == 13 elseif Newline == 2 then v1 == 10 and p6[Total - 1] == 32 elseif Newline == 3 then v1 == 10 or v1 == 13 elseif Newline == 4 then v1 == 10 or (v1 == 11 or (v1 == 12 or (v1 == 13 or (v1 == 133 or (v1 == 8232 or v1 == 8233))))) elseif Newline == 5 then v1 == 0 else v1 == 10
end

local function tkn_char_match(Entry, p6, Total, p7, p8)
	-- upvalues: tkn_char_match (copy), Set1 (copy), is_newline (copy)
	local v1 = p6[Total]
	
	if not v1 then
		return false
	end
	if p7.ignoreCase and v1 >= 97 and v1 <= 122 then
		v1 -= 32
	end
	if type(Entry) == "number" then
		return Entry == v1
	end
	if Entry[1] == "charset" then
		for _, Value in ipairs(Entry[3]) do
			if tkn_char_match(Value, p6, Total, p7, p8) then
				return not Entry[2]
			end
		end
		return Entry[2]
	else
		if Entry[1] == "range" then
			return Entry[2] <= v1 and v1 <= Entry[3] or p7.ignoreCase and (v1 >= 65 and (v1 <= 90 and Entry[2] <= v1 + 32) and v1 + 32 <= Entry[3])
		end
		if Entry[1] == "class" then
			local Entry1 = Entry[2]
			local Entry2 = Entry[3]
			local IsL = false
			
			if Entry1 == "xdigit" then
				IsL = v1 >= 48 and v1 <= 57 or (v1 >= 65 and v1 <= 70 or v1 >= 97 and v1 <= 102)
			elseif Entry1 == "ascii" then
				IsL = v1 <= 127
			elseif Entry1 == "vertical_tab" then
				IsL = v1 >= 10 and v1 <= 13 or (v1 == 8232 or v1 == 8233)
			elseif p7.unicode then
				local Text = (false)[v1] or "Cn"
				local Segment = Text:sub(1, 1)
				
				if Entry1 == "alnum" then
					IsL = Segment == "L" or (Text == "Nl" or Text == "Nd")
				elseif Entry1 == "alpha" then
					IsL = Segment == "L" or Text == "Nl"
				elseif Entry1 == "blank" then
					IsL = Text == "Zs" or v1 == 9
				elseif Entry1 == "cntrl" then
					IsL = Text == "Cc"
				elseif Entry1 == "digit" then
					IsL = Text == "Nd"
				elseif Entry1 == "graph" then
					IsL = Segment ~= "P" and Segment ~= "C"
				elseif Entry1 == "lower" then
					IsL = Text == "Ll"
				elseif Entry1 == "print" then
					IsL = Segment ~= "C"
				elseif Entry1 == "punct" then
					IsL = Segment == "P"
				elseif Entry1 == "space" then
					IsL = Segment == "Z" or v1 >= 9 and v1 <= 13
				elseif Entry1 == "upper" then
					IsL = Text == "Lu"
				elseif Entry1 == "word" then
					IsL = Segment == "L" or (Text == "Nl" or (Text == "Nd" or Text == "Pc"))
				end
			elseif Entry1 == "alnum" then
				IsL = v1 >= 48 and v1 <= 57 or (v1 >= 65 and v1 <= 90 or v1 >= 97 and v1 <= 122)
			elseif Entry1 == "alpha" then
				IsL = v1 >= 65 and v1 <= 90 or v1 >= 97 and v1 <= 122
			elseif Entry1 == "blank" then
				IsL = v1 == 9 or v1 == 32
			elseif Entry1 == "cntrl" then
				IsL = v1 <= 31 or v1 == 127
			elseif Entry1 == "digit" then
				IsL = v1 >= 48 and v1 <= 57
			elseif Entry1 == "graph" then
				IsL = v1 >= 33 and v1 <= 126
			elseif Entry1 == "lower" then
				IsL = v1 >= 97 and v1 <= 122
			elseif Entry1 == "print" then
				IsL = v1 >= 32 and v1 <= 126
			elseif Entry1 == "punct" then
				IsL = Set1[v1]
			elseif Entry1 == "space" then
				IsL = v1 >= 9 and v1 <= 13 or v1 == 32
			elseif Entry1 == "upper" then
				IsL = v1 >= 65 and v1 <= 90
			elseif Entry1 == "word" then
				IsL = v1 >= 48 and v1 <= 57 or (v1 >= 65 and v1 <= 90 or (v1 >= 97 and v1 <= 122 or v1 == 95))
			end
			return if Entry2 then not IsL else IsL
		elseif Entry[1] ~= "category" then
			return if Entry[1] == 46 then p7.dotAll or not is_newline(p6, Total, p8) elseif Entry[1] == 78 then not is_newline(p6, Total, p8) else Entry[1] == 82 and (if p8.newline_seq == 0 then v1 == 10 or v1 == 13 else v1 == 10 or (v1 == 11 or (v1 == 12 or (v1 == 13 or (v1 == 133 or (v1 == 8232 or v1 == 8233))))))
		else
			local Text = (false)[v1] or "Cn"
			local Entry3 = Entry[3]
			local CountEntry3 = #Entry3
			
			if CountEntry3 == 3 then
				local Ln = if Entry3 == "Xan" or Entry3 == "Xwd" then Text:find("^[LN]") or Entry3 == "Xwd" and v1 == 95 elseif Entry3 == "Xps" or Entry3 == "Xsp" then Text:sub(1, 1) == "Z" or v1 >= 9 and v1 <= 13 else Entry3 == "Xuc" and tkn_char_match(false, p6, Total, p7, p8)
				
				return if Entry[2] then not Ln else Ln
			else
				return if Text:sub(1, CountEntry3) == Entry3 then not Entry[2] else Entry[2]
			end
		end
	end
end

local function find_alternation(p9, Jmp, NewCount: number)
	-- upvalues: List3 (copy)
	while true do
		local v2 = p9[Jmp]
		local IsTable = type(v2) == "table"
		if v2 == List3 then
			return Jmp, NewCount
		elseif IsTable and v2[1] == 40 then
			if NewCount then
				NewCount += v2.count
			end
			Jmp = v2[3]
		elseif IsTable and v2[1] == "quantifier" and type(v2[5]) == "table" and v2[5][1] == 40 then
			if NewCount then
				NewCount += v2[5].count
			end
			Jmp = v2[5][3]
		else
			if not v2 or IsTable and v2[1] == 41 then
				return nil, NewCount
			elseif NewCount then
				if IsTable and v2[1] == "quantifier" then
					NewCount += v2[3]
				else
					NewCount += 1
				end
			end
		end
		Jmp += 1
	end
end

local function re_rawfind(Token, Str_arr, Total, p10, VerbFlags, p11)
	-- upvalues: find_alternation (copy), tkn_char_match (copy), is_newline (copy), utf8_sub (copy)
	local Jmp = 0
	local Total1 = Total
	local Total2 = Total
	local List = {}
	local Jmp1 = nil
	local v3 = nil
	local v4 = nil
	local v5 = nil
	local Flag = nil
	local v6 = nil
	local B = nil
	local v7 = nil
	while Jmp do
		if Jmp == 0 then
			Jmp += 1
			local Alternation = find_alternation(Token, Jmp)
			
			if Alternation then
				table.insert(List, 1, { "alternation", Alternation, Total1 })
			end
		else
			local TokenEntry = Token[Jmp]
			local TokenEntry1 = type(TokenEntry) == "table" and TokenEntry[1]
			
			if not TokenEntry then break end
			if TokenEntry == "ACCEPT" then
				Flag = true
				Jmp1 = Jmp
				repeat
					Jmp1 += 1
					local IsTable = type(Token[Jmp1]) == "table"
					local TokenEntry2 = Token[Jmp1]
					if IsTable and (TokenEntry2[1] == 40 or TokenEntry2[1] == "quantifier" and type(TokenEntry2[5]) == "table" and TokenEntry2[5][1] == 40) then
						Jmp1 = TokenEntry2[1] == "quantifier" and TokenEntry2[5][3] or TokenEntry2[3]
					elseif IsTable and TokenEntry2[1] == 41 and (TokenEntry2[4] == 33 or TokenEntry2[4] == 61) then
						Flag = false
						Jmp = Jmp1
						break
					end
				until not TokenEntry2
				if Flag then break end
			else
				if TokenEntry == "PRUNE" or TokenEntry == "SKIP" then
					table.insert(List, 1, { TokenEntry, Total1 })
					Jmp += 1
				elseif TokenEntry1 == 40 then
					table.insert(List, 1, {
						"group", Jmp, Total1, nil, TokenEntry[2], TokenEntry[3], TokenEntry[4]
					})
					Jmp += 1
					local Alternation, Alternation2 = find_alternation(Token, Jmp, if TokenEntry[4] == 33 then TokenEntry[5] and 0 else TokenEntry[4] == 61 and (TokenEntry[5] and 0))
					
					if Alternation then
						table.insert(List, 1, { "alternation", Alternation, Total1 })
					end
					if Alternation2 then
						Total1 -= Alternation2
					end
				elseif TokenEntry1 == 41 and TokenEntry[4] ~= 33 then
					local Removed = nil
					if TokenEntry[4] == 33 or TokenEntry[4] == 61 then
						while true do
							v4 = nil
							Removed = table.remove(List, 1)
							if Removed[1] ~= "group" or Removed[2] ~= TokenEntry[3] then continue end
							if (TokenEntry[4] == 33 or TokenEntry[4] == 61) and not TokenEntry[5] then
								Total1 = Removed[3]
							end
							if not v4 then break end
							table.insert(List, 1, v4)
							break
						end
					elseif TokenEntry[4] == 62 then
						repeat
							local Removed1 = table.remove(List, 1)
						until not Removed1 or Removed1[1] == "group" and Removed1[2] == TokenEntry[3]
					else
						for _, Value in ipairs(List) do
							if Value[1] == "group" and Value[2] == TokenEntry[3] then
								if Value.jmp then
									Jmp = Value.jmp
								end
								Value[4] = Total1
								
								if not (Value[7] == "quantifier" and Value[10] + 1 < Value[9]) then break end
								if Token[TokenEntry[3]][4] ~= "lazy" or Value[10] + 1 < Value[8] then
									Jmp = TokenEntry[3]
								end
								local TokenEntry3 = Token[TokenEntry[3]]
								table.insert(List, 1, {
									"group", Value[2], Total1, nil, TokenEntry3[5][2], TokenEntry3[5][3],
									"quantifier", TokenEntry3[2], TokenEntry3[3], Value[10] + 1, Value[11],
									TokenEntry3[4]
								})
								
								if not Value[11] then break end
								table.insert(List, 1, { "alternation", Value[11], Total1 })
								break
							end
						end
					end
					Jmp += 1
					continue
				elseif TokenEntry1 == 75 then
					table.insert(List, 1, { "matchStart", Total1 })
					Jmp += 1
				elseif TokenEntry1 == 124 then
					local Jmp2 = Jmp
					repeat
						Jmp2 += 1
						local IsTable = type(Token[Jmp2]) == "table"
						local TokenEntry4 = Token[Jmp2]
						if IsTable and (TokenEntry4[1] == 40 or TokenEntry4[1] == "quantifier" and type(TokenEntry4[5]) == "table" and TokenEntry4[5][1] == 40) then
							Jmp2 = TokenEntry4[1] == "quantifier" and TokenEntry4[5][3] or TokenEntry4[3]
						end
					until IsTable and TokenEntry4[1] == 41 or not TokenEntry4
					if Token[Jmp2] then
						for _, Value in ipairs(List) do
							if Value[1] == "group" and Value[6] == Jmp2 then
								Jmp = Value[6]
								break
							end
						end
					else
						Jmp = Jmp2
					end
				elseif TokenEntry1 == "recurmatch" then
					table.insert(List, 1, {
						"group",
						TokenEntry[3],
						Total1,
						nil,
						nil,
						Token[TokenEntry[3]][3],
						nil,
						jmp = Jmp
					})
					Jmp = TokenEntry[3] + 1
					local Alternation1, _ = find_alternation(Token, Jmp)
					
					if Alternation1 then
						table.insert(List, 1, { "alternation", Alternation1, Total1 })
					end
				else
					local Inverted = nil
					
					if TokenEntry == "FAIL" then
						Inverted = false
					elseif TokenEntry1 == 41 then
						repeat
							local Removed1 = table.remove(List, 1)
						until Removed1[1] == "group" and Removed1[2] == TokenEntry[3]
					elseif TokenEntry1 == "quantifier" then
						if type(TokenEntry[5]) == "table" and TokenEntry[5][1] == 40 then
							local Alternation3 = find_alternation(Token, Jmp + 1)
							
							if Alternation3 then
								table.insert(List, 1, { "alternation", Alternation3, Total1 })
							end
							table.insert(List, if Alternation3 then 2 else 1, {
								"group", Jmp, Total1, nil, TokenEntry[5][2], TokenEntry[5][3], "quantifier",
								TokenEntry[2], TokenEntry[3], 0, Alternation3, TokenEntry[4]
							})
							
							if TokenEntry[4] == "lazy" and TokenEntry[2] == 0 then
								Jmp = TokenEntry[5][3]
							end
							Inverted = true
						else
							v6 = nil
							v3 = nil
							B = 1
							local IsBackref: boolean = type(TokenEntry[5]) == "table" and TokenEntry[5][1] == "backref"
							
							if IsBackref then
								B = 0
								local TokenEntry6 = TokenEntry[5][2]
								
								for _, Value in ipairs(List) do
									if Value[1] == "group" and Value[5] == TokenEntry6 then
										v6 = Value[3]
										v3 = Value[4]
										B = v3 - v6
										break
									end
								end
							end
							local Total3 = Total1 + TokenEntry[2] * B
							local A = 0
							while A < TokenEntry[3] do
								if IsBackref then
									if not v6 or not v3 then break end
									local S: string = Str_arr.s
									local Utf8_subResult: string = utf8_sub(S, v6, v3)
									local S1: string = Str_arr.s
									
									if Utf8_subResult ~= utf8_sub(S1, Total1, Total1 + B) then break end
								elseif not tkn_char_match(TokenEntry[5], Str_arr, Total1, p10, VerbFlags) then
									break
								end
								Total1 += B
								A += 1
							end
							Inverted = A >= TokenEntry[2]
							
							if Inverted and TokenEntry[4] ~= "possessive" then
								if TokenEntry[4] == "lazy" then
									local Temp: number = Total1
									Total1 = Total3
									Total3 = Temp
								end
								table.insert(List, 1, {
									"quantifier",
									Jmp,
									Total1,
									math.min(Total3, Str_arr.n + 1),
									(if TokenEntry[4] == "lazy" then 1 else -1) * B
								})
							end
						end
					elseif TokenEntry1 == "backref" then
						v5 = nil
						v7 = nil
						local TokenEntry5 = TokenEntry[2]
						
						for _, Value in ipairs(List) do
							if Value[1] == "group" and Value[5] == TokenEntry5 then
								v5 = Value[3]
								v7 = Value[4]
								break
							end
						end
						if v5 and v7 then
							local Total4: number = Total1
							Total1 += v7 - v5
							local S: string = Str_arr.s
							local Utf8_subResult: string = utf8_sub(S, v5, v7)
							local S2: string = Str_arr.s
							Inverted = Utf8_subResult == utf8_sub(S2, Total4, Total1)
						end
					else
						local Str_arrEntry = Str_arr[Total1]
						
						if TokenEntry1 == 36 or (TokenEntry1 == 90 or TokenEntry1 == 122) then
							Inverted = Total1 == Str_arr.n + 1 or (TokenEntry1 == 36 and p10.multiline and is_newline(Str_arr, Total1 + 1, VerbFlags) or TokenEntry1 == 90 and Total1 == Str_arr.n and is_newline(Str_arr, Total1, VerbFlags))
						elseif TokenEntry1 == 94 or TokenEntry1 == 65 or TokenEntry1 == 71 then
							Inverted = Total1 == 1 or (TokenEntry1 == 94 and p10.multiline and is_newline(Str_arr, Total1 - 1, VerbFlags) or TokenEntry1 == 71 and Total1 == Total)
						elseif TokenEntry1 == 66 or TokenEntry1 == 98 then
							local IsTotalMatch = Total1 == 1 or p10.multiline and is_newline(Str_arr, Total1 - 1, VerbFlags)
							local IsTotalMatch1 = Total1 == Str_arr.n + 1 or p10.multiline and is_newline(Str_arr, Total1, VerbFlags)
							local v8 = if tkn_char_match(TokenEntry[2], Str_arr[Total1 - 1], p10) then 0 else tkn_char_match(TokenEntry[2], Str_arrEntry, p10) and 1
							
							if v8 == 0 then
								Inverted = IsTotalMatch1 or not tkn_char_match(TokenEntry[2], Str_arrEntry, p10)
							elseif v8 then
								Inverted = IsTotalMatch or not tkn_char_match(TokenEntry[2], Str_arr[Total1 - 1], p10)
							end
							if TokenEntry1 == 66 then
								Inverted = not Inverted
							end
						else
							Inverted = tkn_char_match(TokenEntry, Str_arr, Total1, p10, VerbFlags)
							Total1 += 1
						end
					end
					local Item = nil
					local ItemEntry = nil
					repeat
						if Inverted then break end
						while true do
							ItemEntry = List[1] and List[1][1]
							Item = List[1]
							if ItemEntry and ItemEntry ~= "PRUNE" and ItemEntry ~= "SKIP" then
								if ItemEntry == "alternation" then
									Jmp = Item[2]
									Total1 = Item[3]
									local Alternation4, Alternation2_1 = find_alternation(Token, Jmp + 1)
									
									if Alternation4 then
										Item[2] = Alternation4
									else
										table.remove(List, 1)
									end
									if not Alternation2_1 then break end
									Total1 -= Alternation2_1
									break
								end
								if ItemEntry == "group" then
									if Item[7] == "quantifier" then
										if Item[12] == "greedy" and Item[8] <= Item[10] or Item[12] == "lazy" and Item[10] < Item[9] and not Item[13] then
											Jmp = Item[12] == "greedy" and Item[6] or Item[2]
											Total1 = Item[3]
											
											if Item[12] == "greedy" then
												table.remove(List, 1)
												break
											end
											if Item[8] <= Item[10] then
												Item[13] = true
												break
											end
										end
									elseif Item[7] == 33 then
										table.remove(List, 1)
										Jmp = Item[6]
										Total1 = Item[3]
										break
									end
								elseif ItemEntry == "quantifier" and math.sign(Item[4] - Item[3]) == math.sign(Item[5]) then
									Item[3] += Item[5]
									Jmp = Item[2]
									Total1 = Item[3]
									break
								end
								table.remove(List, 1)
							else
								if ItemEntry then
									table.clear(List)
								end
								if Str_arr.n < Total2 then
									return not p11 and nil
								end
								Total2 = ItemEntry == "SKIP" and Item[2] or Total2 + 1
								Jmp = 0
								Total1 = Total2
								break
							end
						end
					until true
					Jmp += 1
					continue
				end
			end
		end
	end
	if p11 then
		return true
	end
	local Flag1 = false
	local Buffer = table.create(Token.group_n)
	local GroupN = Token.group_n
	Buffer[0] = { Total2, Total1 }
	Buffer.n = GroupN
	
	for _, Value1 in ipairs(List) do
		if Value1[1] == "matchStart" and not Flag1 then
			Flag1 = true
			Buffer[0][1] = Value1[2]
		elseif Value1[1] == "group" and (Value1[5] and not Buffer[Value1[5]]) then
			Buffer[Value1[5]] = { Value1[3], Value1[4] }
		end
	end
	return Buffer
end

local function v35(p12, p13, p14)
	-- upvalues: re_rawfind (copy), to_str_arr (copy)
	return (re_rawfind(p12.token, to_str_arr(p13, p14), 1, p12.flags, p12.verb_flags, true))
end

local Str5 = "test"

function T1.test(...)
	-- upvalues: Meta (copy), Str5 (copy), T (copy), v35 (copy)
	local Selected: number = select("#", ...)
	
	if Selected < 1 then
		error("missing argument #1 (RegEx expected)", 2)
	elseif Selected < 2 then
		error("missing argument #2 (string expected)", 2)
	end
	local v9, Str, Largest, v10, v11, v12 = ...
	
	if Meta[v9] and Meta[v9].name == "RegEx" then
		if Str5 == "sub" then
			if type(Largest) == "number" then
				Largest ..= ""
			elseif type(Largest) ~= "string" then
				error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(Largest))), 2)
			end
		elseif type(Str) == "number" then
			Str ..= ""
		elseif type(Str) ~= "string" then
			error(string.format("invalid argument #2 to %q (string expected, got %s)", Str5, (typeof(Str))), 2)
		end
	else
		if type(v9) ~= "string" and type(v9) ~= "number" then
			error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", Str5, (typeof(v9))), 2)
		end
		v9 = T.fromstring(v9)
	end
	if Str5 ~= "sub" and Str5 ~= "split" then
		local ValueType = typeof(Largest)
		
		if ValueType ~= "nil" then
			Largest = tonumber(Largest)
			
			if Largest then
				if Largest < 0 then
					Largest = #Str + math.floor(Largest + 0.5) + 1
				else
					Largest = math.max(math.floor(Largest + 0.5), 1)
				end
			else
				error(string.format("invalid argument #3 to %q (number expected, got %s)", Str5, ValueType), 2)
			end
		end
	end
	local Entry = Meta[v9]
	
	if Str5 == "match" or Str5 == "matchiter" then
		v10 = (...)
	elseif Str5 == "sub" then
		v12 = (...)
	end
	return v35(Entry, Str, Largest, v10, v11, v12)
end

local function v37(p12, Input, p13, Source)
	-- upvalues: re_rawfind (copy), to_str_arr (copy), new_match (copy)
	local Re_rawfindResult = re_rawfind(p12.token, to_str_arr(Input, p13), 1, p12.flags, p12.verb_flags, false)
	
	return if Re_rawfindResult then new_match(Re_rawfindResult, p12.group_id, Source, Input) else nil
end

local Str6 = "match"

function T1.match(...)
	-- upvalues: Meta (copy), Str6 (copy), T (copy), v37 (copy)
	local Selected: number = select("#", ...)
	
	if Selected < 1 then
		error("missing argument #1 (RegEx expected)", 2)
	elseif Selected < 2 then
		error("missing argument #2 (string expected)", 2)
	end
	local v9, Str, Largest, v10, v11, v12 = ...
	
	if Meta[v9] and Meta[v9].name == "RegEx" then
		if Str6 == "sub" then
			if type(Largest) == "number" then
				Largest ..= ""
			elseif type(Largest) ~= "string" then
				error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(Largest))), 2)
			end
		elseif type(Str) == "number" then
			Str ..= ""
		elseif type(Str) ~= "string" then
			error(string.format("invalid argument #2 to %q (string expected, got %s)", Str6, (typeof(Str))), 2)
		end
	else
		if type(v9) ~= "string" and type(v9) ~= "number" then
			error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", Str6, (typeof(v9))), 2)
		end
		v9 = T.fromstring(v9)
	end
	if Str6 ~= "sub" and Str6 ~= "split" then
		local ValueType = typeof(Largest)
		
		if ValueType ~= "nil" then
			Largest = tonumber(Largest)
			
			if Largest then
				if Largest < 0 then
					Largest = #Str + math.floor(Largest + 0.5) + 1
				else
					Largest = math.max(math.floor(Largest + 0.5), 1)
				end
			else
				error(string.format("invalid argument #3 to %q (number expected, got %s)", Str6, ValueType), 2)
			end
		end
	end
	local Entry = Meta[v9]
	
	if Str6 == "match" or Str6 == "matchiter" then
		v10 = (...)
	elseif Str6 == "sub" then
		v12 = (...)
	end
	return v37(Entry, Str, Largest, v10, v11, v12)
end

local function v39(p12, p13, p14, Source)
	-- upvalues: to_str_arr (copy), re_rawfind (copy), new_match (copy)
	local Str_arr = to_str_arr(p13, p14)
	local Total = 1
	
	return function()
		-- upvalues: Total (ref), Str_arr (ref), re_rawfind (upval), p12 (copy), new_match (upval), Source (copy)
		local Re_rawfindResult = Total <= Str_arr.n + 1 and re_rawfind(p12.token, Str_arr, Total, p12.flags, p12.verb_flags, false)
		
		if Re_rawfindResult then
			Total = Re_rawfindResult[0][2] + (if Re_rawfindResult[0][2] <= Re_rawfindResult[0][1] then 1 else 0)
			
			return (new_match(Re_rawfindResult, p12.group_id, Source, Str_arr.s))
		else
			return nil
		end
	end
end

local Str7 = "matchall"

function T1.matchall(...)
	-- upvalues: Meta (copy), Str7 (copy), T (copy), v39 (copy)
	local Selected: number = select("#", ...)
	
	if Selected < 1 then
		error("missing argument #1 (RegEx expected)", 2)
	elseif Selected < 2 then
		error("missing argument #2 (string expected)", 2)
	end
	local v9, Str, Largest, v10, v11, v12 = ...
	
	if Meta[v9] and Meta[v9].name == "RegEx" then
		if Str7 == "sub" then
			if type(Largest) == "number" then
				Largest ..= ""
			elseif type(Largest) ~= "string" then
				error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(Largest))), 2)
			end
		elseif type(Str) == "number" then
			Str ..= ""
		elseif type(Str) ~= "string" then
			error(string.format("invalid argument #2 to %q (string expected, got %s)", Str7, (typeof(Str))), 2)
		end
	else
		if type(v9) ~= "string" and type(v9) ~= "number" then
			error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", Str7, (typeof(v9))), 2)
		end
		v9 = T.fromstring(v9)
	end
	if Str7 ~= "sub" and Str7 ~= "split" then
		local ValueType = typeof(Largest)
		
		if ValueType ~= "nil" then
			Largest = tonumber(Largest)
			
			if Largest then
				if Largest < 0 then
					Largest = #Str + math.floor(Largest + 0.5) + 1
				else
					Largest = math.max(math.floor(Largest + 0.5), 1)
				end
			else
				error(string.format("invalid argument #3 to %q (number expected, got %s)", Str7, ValueType), 2)
			end
		end
	end
	local Entry = Meta[v9]
	
	if Str7 == "match" or Str7 == "matchiter" then
		v10 = (...)
	elseif Str7 == "sub" then
		v12 = (...)
	end
	return v39(Entry, Str, Largest, v10, v11, v12)
end

local function insert_tokenized_sub(p12, p13, Spans, List)
	-- upvalues: insert_tokenized_sub (copy)
	for _, Value in ipairs(List) do
		if type(Value) ~= "table" then
			if Spans[Value] then
				table.move(p13, Spans[Value][1], Spans[Value][2] - 1, #p12 + 1, p12)
			end
			continue
		end
		if Value[1] ~= "condition" then
			table.move(Value, 1, #Value, #p12 + 1, p12)
		elseif Spans[Value[2]] then
			if Value[3] then
				insert_tokenized_sub(p12, p13, Spans, Value[3])
			else
				table.move(p13, Spans[Value[2]][1], Spans[Value[2]][2] - 1, #p12 + 1, p12)
			end
		elseif Value[4] then
			insert_tokenized_sub(p12, p13, Spans, Value[4])
		end
	end
	p12.n = #p12
	
	return p12
end

local function v42(p14, Callback, p15, p16: number?, p17, Source)
	-- upvalues: to_str_arr (copy), Map (copy), re_rawfind (copy), insert_tokenized_sub (copy), new_match (copy), from_str_arr (copy), utf8_sub (copy)
	if p17 ~= nil and type(p17) ~= "number" and type(p17) ~= "string" then
		error(string.format("invalid argument #5 to 'sub' (string expected, got %s)", (typeof(p17))), 3)
	end
	local Flags = { l = false, o = false, u = false }
	
	for i in string.gmatch(p17 or "", utf8.charpattern) do
		if Flags[i] ~= false then
			error("invalid regular expression substitution flag " .. i, 3)
		end
		Flags[i] = true
	end
	local ValueType = type(Callback)
	
	if ValueType == "number" then
		Callback ..= ""
	elseif ValueType ~= "string" and ValueType ~= "function" and (not Flags.o or ValueType ~= "table") then
		error(string.format("invalid argument #2 to 'sub' (string/function%s expected, got %s)", if Flags.o then "/table" else "", (typeof(Callback))), 3)
	end
	if tonumber(p16) then
		p16 = tonumber(p16)
		
		if p16 <= -1 or p16 ~= p16 then
			p16 = math.huge
		end
	elseif p16 == nil then
		p16 = math.huge
	else
		error(string.format("invalid argument #4 to 'sub' (number expected, got %s)", (typeof(p16))), 3)
	end
	if p16 < 1 then
		return p15, 0
	end
	local Total = 0
	
	if ValueType == "string" then
		Callback = to_str_arr(Callback)
		
		if not Flags.l then
			local A = 0
			local Buffer = table.create(3)
			local GroupN = p14.token.group_n
			local List4 = {}
			while A < Callback.n do
				local C: number = A
				repeat
					C += 1
				until not Callback[C] or (Callback[C] == 36 or Callback[C] == 92) or (Callback[C] == 58 or Callback[C] == 125) and List4[1]
				Total += C - A - 1
				
				if C - A > 1 then
					table.insert(Buffer, table.move(Callback, A + 1, C - 1, 1, table.create(C - A - 1)))
				end
				if Callback[C] == 58 then
					local Item = List4[1]
					
					if Item[2] then
						error("malformed substitution pattern", 3)
					end
					Item[2] = table.move(Buffer, Item[3], #Buffer, 1, table.create(#Buffer + 1 - Item[3]))
					
					for i1 = #Buffer, Item[3], -1 do
						Buffer[i1] = nil
					end
				elseif Callback[C] == 125 then
					local Removed = table.remove(List4, 1)
					local MoveResult = table.move(Buffer, Removed[3], #Buffer, 1, table.create(#Buffer + 1 - Removed[3]))
					
					for i2 = #Buffer, Removed[3], -1 do
						Buffer[i2] = nil
					end
					table.insert(Buffer, {
						"condition",
						Removed[1],
						Removed[2] ~= true and (Removed[2] or MoveResult),
						Removed[2] and MoveResult
					})
				elseif Callback[C] then
					C += 1
					local CallbackEntry: number = Callback[C]
					
					if CallbackEntry then
						if CallbackEntry == 92 and Callback[C - 1] == 36 then
							local List1 = Buffer[#Buffer]
							
							if type(List1) == "table" then
								table.insert(List1, 36)
							else
								table.insert(Buffer, { 36 })
							end
							C -= 1
							Total += 1
						elseif CallbackEntry == 48 then
							table.insert(Buffer, 0)
						elseif CallbackEntry > 48 and CallbackEntry <= 57 then
							local CallbackEntryDelta = CallbackEntry - 48
							while Callback[C + 1] and (Callback[C + 1] >= 48 and Callback[C + 1] <= 57) do
								CallbackEntryDelta ..= Callback[C + 1] - 48
								C += 1
							end
							local Number1: number? = tonumber(CallbackEntryDelta)
							
							if not Flags.u and GroupN < Number1 then
								error("reference to non-existent subpattern", 3)
							end
							table.insert(Buffer, Number1)
						elseif CallbackEntry == 123 and Callback[C - 1] == 36 then
							C += 1
							local D: number = C
							while Callback[C] and (Callback[C] >= 48 and Callback[C] <= 57 or Callback[C] >= 65 and Callback[C] <= 90 or Callback[C] >= 97 and Callback[C] <= 122 or Callback[C] == 95) do
								C += 1
							end
							if (Callback[C] == 125 or Callback[C] == 58 and (Callback[C + 1] == 43 or Callback[C + 1] == 45)) and C ~= D then
								local S: string = Callback.s
								local Utf8_subResult: string = utf8_sub(S, D, C)
								local Number = nil
								
								if Callback[D] >= 48 and Callback[D] <= 57 then
									Number = tonumber(Utf8_subResult)
									
									if not Flags.u and GroupN < Number then
										error("reference to non-existent subpattern", 3)
									end
								else
									Number = p14.group_id[Utf8_subResult]
									
									if not Flags.u and (not Number or GroupN < Number) then
										error("reference to non-existent subpattern", 3)
									end
								end
								if Callback[C] == 58 then
									C += 1
									table.insert(List4, { Number, Callback[C] == 45, #Buffer + 1 })
								else
									table.insert(Buffer, Number)
								end
							else
								error("malformed substitution pattern", 3)
							end
						else
							local v9 = nil
							
							if Callback[C - 1] == 36 then
								if CallbackEntry ~= 36 then
									local List2 = Buffer[#Buffer]
									
									if type(List2) == "table" then
										table.insert(List2, 36)
									else
										table.insert(Buffer, { 36 })
									end
								end
							else
								v9 = Map[Callback[C]]
								
								if type(v9) ~= "number" then
									v9 = nil
								end
							end
							local List3 = Buffer[#Buffer]
							
							if type(List3) == "table" then
								table.insert(List3, v9 or Callback[C])
							else
								table.insert(Buffer, { v9 or Callback[C] })
							end
							Total += 1
						end
					else
						if Callback[C - 1] == 92 then
							error("replacement string must not end with a trailing backslash", 3)
						end
						local List = Buffer[#Buffer]
						
						if type(List) == "table" then
							table.insert(List, Callback[C - 1])
						else
							table.insert(Buffer, { Callback[C - 1] })
						end
					end
				end
				A = C
			end
			if List4[1] then
				error("malformed substitution pattern", 3)
			end
			if Buffer[2] or type(Buffer[1]) ~= "table" or Buffer[1][1] == "condition" then
				Callback = Buffer
				ValueType = "subst_string"
			else
				local BufferEntry = Buffer[1]
				Callback.n = #Buffer[1]
				Callback = BufferEntry
			end
		end
	end
	local Str_arr = to_str_arr(p15)
	local Count = 0
	local Total1 = 1
	local Count1 = 0
	while Total1 <= Str_arr.n + Count + 1 do
		local Re_rawfindResult = re_rawfind(p14.token, Str_arr, Total1, p14.flags, p14.verb_flags, false)
		
		if not Re_rawfindResult then break end
		local MoveResult = nil
		
		if ValueType == "string" then
			MoveResult = Callback
		elseif ValueType == "subst_string" then
			MoveResult = insert_tokenized_sub(table.create(Total), Str_arr, Re_rawfindResult, Callback)
		else
			local CallbackResult = nil
			local Match = nil
			if ValueType == "table" then
				local S: string = Str_arr.s
				local Re_rawfindResultEntry = Re_rawfindResult[0][1]
				Match = utf8_sub(S, Re_rawfindResultEntry, Re_rawfindResult[0][2])
				CallbackResult = Callback[Match]
			else
				Match = new_match(Re_rawfindResult, p14.group_id, Source, Str_arr.s)
				CallbackResult = Callback(Match)
			end
			if CallbackResult == Match or Flags.o and not CallbackResult then
				local Re_rawfindResultEntryDelta = Re_rawfindResult[0][2] - Re_rawfindResult[0][1]
				MoveResult = table.move(Str_arr, Re_rawfindResult[0][1], Re_rawfindResult[0][2] - 1, 1, table.create(Re_rawfindResultEntryDelta))
				MoveResult.n = Re_rawfindResultEntryDelta
			elseif type(CallbackResult) == "string" then
				MoveResult = to_str_arr(CallbackResult)
			elseif type(CallbackResult) == "number" then
				MoveResult = to_str_arr(CallbackResult .. "")
			elseif Flags.o then
				error(string.format("invalid replacement value (a %s)", (type(CallbackResult))), 3)
			else
				MoveResult = { n = 0 }
			end
		end
		local B = Re_rawfindResult[0][2] - Re_rawfindResult[0][1]
		local Smallest = math.min(MoveResult.n, B)
		
		for i = 0, Smallest - 1 do
			Str_arr[Re_rawfindResult[0][1] + i] = MoveResult[i + 1]
		end
		local Index = Re_rawfindResult[0][1] + Smallest
		Total1 = Re_rawfindResult[0][2]
		
		if MoveResult.n < B then
			for _ = 1, B - MoveResult.n do
				table.remove(Str_arr, Index)
				Count -= 1
				Total1 -= 1
			end
		elseif B < MoveResult.n then
			for i = 1, MoveResult.n - B do
				table.insert(Str_arr, Index + i - 1, MoveResult[Smallest + i])
				Count += 1
				Total1 += 1
			end
		end
		if B <= 0 then
			Total1 += 1
		end
		Count1 += 1
		
		if p16 < Count1 + 1 then break end
	end
	return from_str_arr(Str_arr), Count1
end

local Str8 = "sub"

function T1.sub(...)
	-- upvalues: Meta (copy), Str8 (copy), T (copy), v42 (copy)
	local Selected: number = select("#", ...)
	
	if Selected < 1 then
		error("missing argument #1 (RegEx expected)", 2)
	elseif Selected < 2 then
		error("missing argument #2 (string expected)", 2)
	end
	local v10, Str, Largest, v11, v12, v13 = ...
	
	if Meta[v10] and Meta[v10].name == "RegEx" then
		if Str8 == "sub" then
			if type(Largest) == "number" then
				Largest ..= ""
			elseif type(Largest) ~= "string" then
				error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(Largest))), 2)
			end
		elseif type(Str) == "number" then
			Str ..= ""
		elseif type(Str) ~= "string" then
			error(string.format("invalid argument #2 to %q (string expected, got %s)", Str8, (typeof(Str))), 2)
		end
	else
		if type(v10) ~= "string" and type(v10) ~= "number" then
			error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", Str8, (typeof(v10))), 2)
		end
		v10 = T.fromstring(v10)
	end
	if Str8 ~= "sub" and Str8 ~= "split" then
		local ValueType = typeof(Largest)
		
		if ValueType ~= "nil" then
			Largest = tonumber(Largest)
			
			if Largest then
				if Largest < 0 then
					Largest = #Str + math.floor(Largest + 0.5) + 1
				else
					Largest = math.max(math.floor(Largest + 0.5), 1)
				end
			else
				error(string.format("invalid argument #3 to %q (number expected, got %s)", Str8, ValueType), 2)
			end
		end
	end
	local Entry = Meta[v10]
	
	if Str8 == "match" or Str8 == "matchiter" then
		v11 = (...)
	elseif Str8 == "sub" then
		v13 = (...)
	end
	return v42(Entry, Str, Largest, v11, v12, v13)
end

local function v44(p18, p19, p20: number?)
	-- upvalues: to_str_arr (copy), re_rawfind (copy), utf8_sub (copy)
	if tonumber(p20) then
		p20 = tonumber(p20)
		
		if p20 <= -1 or p20 ~= p20 then
			p20 = math.huge
		end
	elseif p20 == nil then
		p20 = math.huge
	else
		error(string.format("invalid argument #3 to 'split' (number expected, got %s)", (typeof(p20))), 3)
	end
	local Str_arr = to_str_arr(p19)
	local Total = 1
	local Count = 0
	local List = {}
	local A = 0
	while Total <= Str_arr.n + 1 do
		Count += 1
		local Re_rawfindResult = Count <= p20 and re_rawfind(p18.token, Str_arr, Total, p18.flags, p18.verb_flags, false)
		
		if not Re_rawfindResult then break end
		local S: string = Str_arr.s
		table.insert(List, utf8_sub(S, Total - A, Re_rawfindResult[0][1]))
		A = if Re_rawfindResult[0][2] <= Re_rawfindResult[0][1] then 1 else 0
		Total = Re_rawfindResult[0][2] + A
	end
	table.insert(List, (string.sub(Str_arr.s, utf8.offset(Str_arr.s, Total - A))))
	
	return List
end

local Str9 = "split"

function T1.split(...)
	-- upvalues: Meta (copy), Str9 (copy), T (copy), v44 (copy)
	local Selected: number = select("#", ...)
	
	if Selected < 1 then
		error("missing argument #1 (RegEx expected)", 2)
	elseif Selected < 2 then
		error("missing argument #2 (string expected)", 2)
	end
	local v10, Str, Largest, v11, v12, v13 = ...
	
	if Meta[v10] and Meta[v10].name == "RegEx" then
		if Str9 == "sub" then
			if type(Largest) == "number" then
				Largest ..= ""
			elseif type(Largest) ~= "string" then
				error(string.format("invalid argument #3 to 'sub' (string expected, got %s)", (typeof(Largest))), 2)
			end
		elseif type(Str) == "number" then
			Str ..= ""
		elseif type(Str) ~= "string" then
			error(string.format("invalid argument #2 to %q (string expected, got %s)", Str9, (typeof(Str))), 2)
		end
	else
		if type(v10) ~= "string" and type(v10) ~= "number" then
			error(string.format("invalid argument #1 to %q (RegEx expected, got %s)", Str9, (typeof(v10))), 2)
		end
		v10 = T.fromstring(v10)
	end
	if Str9 ~= "sub" and Str9 ~= "split" then
		local ValueType = typeof(Largest)
		
		if ValueType ~= "nil" then
			Largest = tonumber(Largest)
			
			if Largest then
				if Largest < 0 then
					Largest = #Str + math.floor(Largest + 0.5) + 1
				else
					Largest = math.max(math.floor(Largest + 0.5), 1)
				end
			else
				error(string.format("invalid argument #3 to %q (number expected, got %s)", Str9, ValueType), 2)
			end
		end
	end
	local Entry = Meta[v10]
	
	if Str9 == "match" or Str9 == "matchiter" then
		v11 = (...)
	elseif Str9 == "sub" then
		v13 = (...)
	end
	return v44(Entry, Str, Largest, v11, v12, v13)
end

local function re_index(p21, p22)
	-- upvalues: T1 (ref), Meta (copy)
	return T1[p22] or Meta[p21].flags[p22]
end

local function re_tostr(p21): string
	-- upvalues: Meta (copy)
	return Meta[p21].pattern_repr .. Meta[p21].flag_repr
end

local Set2 = {
	[58] = true,
	[33] = true,
	[61] = true,
	[62] = true,
	[124] = true
}

local function tokenize_ptn(List4, p21)
	-- upvalues: Config1 (copy), Set2 (copy), List3 (copy), List1 (copy), Map (copy), Set (copy), Map1 (copy), List2 (copy), List (copy), utf8_sub (copy)
	if p21.unicode then
		return "USE_UNICODE_DATA has always been false, so you cannot also use the unicode flag"
	end
	local FoundIndex: number? = 1
	local N = List4.n
	local NewLargest = 0
	local List5 = {}
	local NewLargests = {}
	local Config = { newline = 1, newline_seq = 1, not_empty = 0 }
	local Count = nil
	local Item3 = nil
	local NewCount = nil
	local Largest = nil
	local Entry1 = nil
	local v10 = nil
	local Item7 = nil
	while FoundIndex <= N do
		local Item: number = List4[FoundIndex]
		
		if Item == 40 then
			local Entry = nil
			
			if List4[FoundIndex + 1] == 42 then
				FoundIndex += 2
				local FoundIndex1: number = FoundIndex
				while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 or (List4[FoundIndex] == 95 or List4[FoundIndex] == 58)) do
					FoundIndex += 1
				end
				if List4[FoundIndex] ~= 41 and List4[FoundIndex - 1] ~= 58 then
					return "quantifier doesn't follow a repeatable pattern"
				end
				local S = List4.s
				local OffsetResult = utf8.offset(S, FoundIndex)
				local OffsetResult1 = utf8.offset(S, FoundIndex1)
				local Segment = string.sub(S, OffsetResult1, OffsetResult and OffsetResult - 1)
				
				if Segment == "positive_lookahead:" or Segment == "negative_lookhead:" or Segment == "positive_lookbehind:" or Segment == "negative_lookbehind:" or Segment:find("^[pn]l[ab]:$") then
					OffsetResult = 40
					OffsetResult1 = if Segment:find("^n") then 33 else 61
					S = {
						OffsetResult,
						nil,
						nil,
						OffsetResult1,
						Segment:find("b", 3, true) and 1
					}
					Entry = S
				elseif Segment == "atomic:" then
					Entry = {
						40,
						nil,
						nil,
						62,
						nil
					}
				elseif Segment == "ACCEPT" or Segment == "FAIL" or Segment == "F" or Segment == "PRUNE" or Segment == "SKIP" then
					S = if Segment == "F" then "FAIL" else Segment
					Entry = S
				else
					if Config1[Segment] then
						Config.newline = Segment
					elseif Segment == "BSR_ANYCRLF" or Segment == "BSR_UNICODE" then
						S = if Segment == "BSR_UNICODE" then 1 else 0
						Config.newline_seq = S
					else
						if Segment ~= "NOTEMPTY" and Segment ~= "NOTEMPTY_ATSTART" then
							return "unknown or malformed verb"
						end
						S = if Segment == "NOTEMPTY" then 1 else 2
						Config.not_empty = S
					end
					if List5[1] then
						return "this verb must be placed at the beginning of the regex"
					end
				end
			elseif List4[FoundIndex + 1] == 63 then
				FoundIndex += 2
				
				if List4[FoundIndex] == 35 then
					FoundIndex = table.find(List4, 41, FoundIndex)
					
					if not FoundIndex then
						return "unterminated parenthetical"
					end
					FoundIndex += 1
					continue
				else
					if not List4[FoundIndex] then
						return "unterminated parenthetical"
					end
					Entry = {
						40,
						nil,
						nil,
						List4[FoundIndex],
						nil
					}
					
					if List4[FoundIndex] == 48 and List4[FoundIndex + 1] == 41 then
						Entry[1] = "recurmatch"
						Entry[2] = 0
						Entry[3] = 0
						Entry[5] = nil
					elseif List4[FoundIndex] > 48 and List4[FoundIndex] <= 57 then
						local FoundIndex2: number = FoundIndex
						FoundIndex += 1
						while List4[FoundIndex] >= 48 and List4[FoundIndex] <= 48 do
							FoundIndex += 1
						end
						if List4[FoundIndex] ~= 41 then
							return "invalid group structure"
						end
						local S: string = List4.s
						local OffsetResult = utf8.offset(S, FoundIndex)
						Entry[1] = "recurmatch"
						Entry[2] = tonumber((string.sub(S, utf8.offset(S, FoundIndex2), OffsetResult and OffsetResult - 1)))
						Entry[4] = nil
					elseif List4[FoundIndex] == 60 and List4[FoundIndex + 1] == 33 or List4[FoundIndex + 1] == 61 then
						FoundIndex += 1
						Entry[4] = List4[FoundIndex]
						Entry[5] = 1
					elseif List4[FoundIndex] == 124 then
						Entry[5] = NewLargest
					elseif List4[FoundIndex] == 80 or List4[FoundIndex] == 60 or List4[FoundIndex] == 39 then
						if List4[FoundIndex] == 80 then
							FoundIndex += 1
						end
						if List4[FoundIndex] == 61 then
							local NewFoundIndex1 = FoundIndex + 1
							while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 or List4[FoundIndex] == 95) do
								FoundIndex += 1
							end
							if not List4[FoundIndex] then
								return "unterminated parenthetical"
							end
							if List4[FoundIndex] ~= 41 or FoundIndex == NewFoundIndex1 then
								return "invalid group structure"
							end
							local S: string = List4.s
							Entry = { "backref", utf8_sub(S, NewFoundIndex1, FoundIndex) }
						else
							if List4[FoundIndex] ~= 60 and (List4[FoundIndex - 1] == 80 or List4[FoundIndex] ~= 39) then
								return "invalid group structure"
							end
							local B: number = if List4[FoundIndex] == 39 then 39 else 62
							local NewFoundIndex2 = FoundIndex + 1
							FoundIndex += 1
							
							if List4[FoundIndex] == 41 then
								return "missing character in subpattern"
							end
							if List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 then
								return "subpattern name must not begin with a digit"
							end
							if not (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 or List4[FoundIndex] == 95) then
								return "invalid character in subpattern"
							end
							FoundIndex += 1
							while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 or List4[FoundIndex] == 95) do
								FoundIndex += 1
							end
							if not List4[FoundIndex] then
								return "unterminated parenthetical"
							end
							if List4[FoundIndex] ~= B then
								return "invalid character in subpattern"
							end
							local S1: string = List4.s
							local Utf8_subResult: string = utf8_sub(S1, NewFoundIndex2, FoundIndex)
							NewLargest += 1
							
							if (NewLargests[Utf8_subResult] or NewLargest) ~= NewLargest then
								return "subpattern name already exists"
							end
							for i, NewLargest1 in pairs(NewLargests) do
								if Utf8_subResult ~= i and NewLargest == NewLargest1 then
									return "different names for subpatterns of the same number aren't permitted"
								end
							end
							NewLargests[Utf8_subResult] = NewLargest
							Entry[2] = NewLargest
							Entry[4] = nil
						end
					elseif not Set2[List4[FoundIndex]] then
						return "invalid group structure"
					end
				end
			else
				NewLargest += 1
				Entry = { 40, NewLargest, nil, nil }
			end
			if Entry then
				table.insert(List5, Entry)
			end
		elseif Item == 41 then
			local A = #List5 + 1
			Count = -1
			NewCount = 0
			Largest = 0
			Entry1 = 0
			repeat
				A -= 1
				Item3 = List5[A]
				local IsTable = type(List5[A]) == "table"
				if IsTable and Item3[1] == 40 then
					Entry1 += 1
					
					if NewCount and Item3.count then
						NewCount += Item3.count
					end
					if not Item3[3] then
						if Item3[4] == 124 then
							NewLargest = Item3[5] + math.max(Largest, Entry1)
						end
						if NewCount == Count or Count == -1 then
							Count = NewCount
							break
						else
							Count = nil
							break
						end
					end
				elseif Item3 == List3 then
					if NewCount == Count or Count == -1 then
						Count = NewCount
						NewCount = 0
					else
						Count = nil
						NewCount = nil
					end
					Largest = math.max(Largest, Entry1)
					Entry1 = 0
				elseif NewCount then
					if IsTable and Item3[1] == "quantifier" then
						if Item3[2] == Item3[3] then
							NewCount += Item3[2]
						else
							NewCount = nil
						end
					else
						NewCount += 1
					end
				end
			until A < 1
			if A < 1 then
				return "unmatched ) in regular expression"
			end
			Entry1 = List5[A]
			Largest = #List5 + 1
			NewCount = {
				41,
				Entry1[2],
				A,
				Entry1[4],
				Entry1[5],
				count = Count
			}
			
			if (Entry1[4] == 33 or Entry1[4] == 61) and (Entry1[5] and not Count) then
				return "lookbehind assertion is not fixed width"
			end
			Entry1[3] = Largest
			table.insert(List5, NewCount)
		elseif Item == 46 then
			table.insert(List5, List1)
		elseif Item == 91 then
			local Flag1 = false
			v10 = nil
			FoundIndex += 1
			local FoundIndex3: number = FoundIndex
			
			if List4[FoundIndex] == 94 then
				Flag1 = true
				FoundIndex += 1
			elseif List4[FoundIndex] == 46 or List4[FoundIndex] == 58 or List4[FoundIndex] == 61 then
				v10 = List4[FoundIndex]
			end
			local List6 = nil
			if List4[FoundIndex] == 91 or List4[FoundIndex] == 92 then
				List6 = {}
			else
				List6 = { List4[FoundIndex] }
				FoundIndex += 1
			end
			while List4[FoundIndex] ~= 93 do
				if not List4[FoundIndex] then
					return "unterminated character class"
				end
				if List4[FoundIndex] == 45 and List6[1] and type(List6[1]) == "number" then
					if List4[FoundIndex + 1] == 93 then
						table.insert(List6, 1, 45)
					else
						FoundIndex += 1
						local v11 = List4[FoundIndex]
						
						if v11 == 91 then
							if List4[FoundIndex + 1] == 46 or List4[FoundIndex + 1] == 58 or List4[FoundIndex + 1] == 61 then
								local NewFoundIndex: number? = FoundIndex + 2
								repeat
									NewFoundIndex = table.find(List4, 93, NewFoundIndex)
								until not NewFoundIndex or List4[NewFoundIndex - 1] ~= 92
								if not NewFoundIndex then
									return "unterminated character class"
								end
								if List4[NewFoundIndex - 1] == List4[FoundIndex + 1] and NewFoundIndex - 1 ~= FoundIndex + 1 then
									return "invalid range in character class"
								end
							end
							if List6[1] > 91 then
								return "invalid range in character class"
							end
						elseif v11 == 92 then
							FoundIndex += 1
							
							if List4[FoundIndex] == 120 then
								local ItemDelta: number? = nil
								local v12 = nil
								FoundIndex += 1
								
								if List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57) or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) then
									local Item1 = List4[FoundIndex]
									ItemDelta = Item1 - (if List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 then 55 elseif List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then 87 else 48)
									FoundIndex += 1
									
									if List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57) or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) then
										Item1 = List4[FoundIndex]
										v12 = Item1 - (if List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 then 55 elseif List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then 87 else 48)
									else
										FoundIndex -= 1
									end
								else
									FoundIndex -= 1
								end
								v11 = ItemDelta and (v12 and 16 * ItemDelta + v12 or ItemDelta) or 0
							elseif List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
								local ItemDelta3 = List4[FoundIndex] - 48
								local v13: number? = nil
								local v14: number? = nil
								FoundIndex += 1
								
								if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
									v13 = List4[FoundIndex] - 48
									FoundIndex += 1
									
									if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
										v14 = List4[FoundIndex] - 48
									else
										FoundIndex -= 1
									end
								else
									FoundIndex -= 1
								end
								v11 = v13 and (v14 and 64 * ItemDelta3 + 8 * v13 + v14 or 8 * ItemDelta3 + v13) or ItemDelta3
							else
								v11 = Map[List4[FoundIndex]] or List4[FoundIndex]
								
								if type(v11) ~= "number" then
									return "invalid range in character class"
								end
							end
						elseif v11 < List6[1] then
							return "invalid range in character class"
						end
						List6[1] = { "range", List6[1], v11 }
					end
				elseif List4[FoundIndex] == 91 then
					if List4[FoundIndex + 1] == 46 or (List4[FoundIndex + 1] == 58 or List4[FoundIndex + 1] == 61) then
						local NewFoundIndex3: number? = FoundIndex + 2
						repeat
							NewFoundIndex3 = table.find(List4, 93, NewFoundIndex3)
						until not NewFoundIndex3 or List4[NewFoundIndex3 - 1] ~= 92
						if not NewFoundIndex3 then
							return "unterminated character class"
						end
						if List4[NewFoundIndex3 - 1] == List4[FoundIndex + 1] and NewFoundIndex3 - 1 ~= FoundIndex + 1 then
							if List4[NewFoundIndex3 - 1] == 46 or List4[NewFoundIndex3 - 1] == 61 then
								return "POSIX collating elements aren't supported"
							end
							if List4[NewFoundIndex3 - 1] == 58 then
								local IsItemMatch = List4[FoundIndex + 3] == 94
								local S6: string = List4.s
								local Utf8_subResult: string = utf8_sub(S6, FoundIndex + (if IsItemMatch then 3 else 2), NewFoundIndex3 - 1)
								
								if not Set[Utf8_subResult] then
									return "unknown POSIX class name"
								end
								table.insert(List6, 1, { "class", Utf8_subResult, IsItemMatch })
								FoundIndex = NewFoundIndex3
							end
						else
							table.insert(List6, 1, 91)
						end
					else
						table.insert(List6, 1, 91)
					end
				elseif List4[FoundIndex] == 92 then
					FoundIndex += 1
					
					if List4[FoundIndex] == 120 then
						local v15: number? = nil
						local ItemDelta2 = nil
						FoundIndex += 1
						
						if List4[FoundIndex] == 123 then
							FoundIndex += 1
							local FoundIndex5: number = FoundIndex
							while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102)) do
								FoundIndex += 1
							end
							if List4[FoundIndex] ~= 125 or FoundIndex == FoundIndex5 then
								return "malformed hexadecimal character"
							end
							if FoundIndex - FoundIndex5 > 4 then
								return "character offset too large"
							end
							local S7: string = List4.s
							table.insert(List6, 1, (tonumber(utf8_sub(S7, FoundIndex5, FoundIndex), 16)))
						else
							if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) then
								local Item2 = List4[FoundIndex]
								v15 = Item2 - (if List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 then 55 elseif List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then 87 else 48)
								FoundIndex += 1
								
								if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) then
									Item2 = List4[FoundIndex]
									ItemDelta2 = Item2 - (if List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 then 55 elseif List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then 87 else 48)
								else
									FoundIndex -= 1
								end
							else
								FoundIndex -= 1
							end
							table.insert(List6, 1, v15 and (ItemDelta2 and 16 * v15 + ItemDelta2 or v15) or 0)
						end
					elseif List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
						local ItemDelta6 = List4[FoundIndex] - 48
						local v16: number? = nil
						local ItemDelta1: number? = nil
						FoundIndex += 1
						
						if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
							v16 = List4[FoundIndex] - 48
							FoundIndex += 1
							
							if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
								ItemDelta1 = List4[FoundIndex] - 48
							else
								FoundIndex -= 1
							end
						else
							FoundIndex -= 1
						end
						table.insert(List6, 1, v16 and (ItemDelta1 and 64 * ItemDelta6 + 8 * v16 + ItemDelta1 or 8 * ItemDelta6 + v16) or ItemDelta6)
					elseif List4[FoundIndex] ~= 69 then
						if List4[FoundIndex] == 81 then
							local NewFoundIndex = FoundIndex + 1
							repeat
								FoundIndex = table.find(List4, 92, FoundIndex + 1)
							until not FoundIndex or List4[FoundIndex + 1] == 69
							table.move(List4, NewFoundIndex, FoundIndex and FoundIndex - 1 or #List4, #List5 + 1, List5)
							
							if not FoundIndex then break end
							FoundIndex += 1
						elseif List4[FoundIndex] == 78 then
							if List4[FoundIndex + 1] ~= 123 or List4[FoundIndex + 2] ~= 85 or List4[FoundIndex + 3] ~= 43 or not p21.unicode then
								return "invalid escape sequence"
							end
							FoundIndex += 4
							local FoundIndex7: number = FoundIndex
							while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) do
								FoundIndex += 1
							end
							if List4[FoundIndex] ~= 125 or FoundIndex == FoundIndex7 then
								return "malformed Unicode code point"
							end
							local S8: string = List4.s
							table.insert(List6, 1, (tonumber(utf8_sub(S8, FoundIndex7, FoundIndex))))
						else
							if List4[FoundIndex] == 80 or List4[FoundIndex] == 112 then
								return "USE_UNICODE_DATA in regexp has always been disabled. Do not use the flag \\p"
							end
							if List4[FoundIndex] == 111 then
								FoundIndex += 1
								
								if List4[FoundIndex] ~= 123 then
									return "malformed octal code"
								end
								FoundIndex += 1
								local FoundIndex4: number = FoundIndex
								while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55) do
									FoundIndex += 1
								end
								if List4[FoundIndex] ~= 125 or FoundIndex == FoundIndex4 then
									return "malformed octal code"
								end
								local S3: string = List4.s
								local Number1: number? = tonumber(utf8_sub(S3, FoundIndex4, FoundIndex), 8)
								
								if Number1 > 65535 then
									return "character offset too large"
								end
								table.insert(List6, 1, Number1)
							else
								local Entry2 = Map[List4[FoundIndex]]
								table.insert(List6, 1, type(Entry2) == "string" and { "class", Entry2, false } or (Entry2 or List4[FoundIndex]))
							end
						end
					end
				elseif p21.ignoreCase and List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then
					table.insert(List6, 1, List4[FoundIndex] - 32)
				else
					table.insert(List6, 1, List4[FoundIndex])
				end
				FoundIndex += 1
			end
			if List4[FoundIndex - 1] == v10 and FoundIndex - 1 ~= FoundIndex3 then
				return if v10 == 58 then "POSIX named classes are only support within a character set" else "POSIX collating elements aren't supported"
			end
			if List6[2] or Flag1 then
				table.insert(List5, { "charset", Flag1, List6 })
			else
				table.insert(List5, List6[1])
			end
		elseif Item == 92 then
			FoundIndex += 1
			local Item5: number = List4[FoundIndex]
			
			if not Item5 then
				return "pattern may not end with a trailing backslash"
			end
			if Item5 >= 48 and Item5 <= 57 then
				local FoundIndex8: number = FoundIndex
				while List4[FoundIndex + 1] and (List4[FoundIndex + 1] >= 48 and List4[FoundIndex + 1] <= 57) do
					FoundIndex += 1
				end
				local S = List4.s
				local OffsetResult: number? = utf8.offset(S, FoundIndex + 1)
				local OffsetResult2 = utf8.offset(S, FoundIndex8)
				local Number: number? = tonumber((string.sub(S, OffsetResult2, OffsetResult and OffsetResult - 1)))
				
				if NewLargest < Number and FoundIndex ~= FoundIndex8 then
					FoundIndex = FoundIndex8
					local v17: number? = nil
					S = nil
					OffsetResult = nil
					
					if List4[FoundIndex] <= 55 then
						v17 = List4[FoundIndex] - 48
						FoundIndex += 1
						
						if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
							S = List4[FoundIndex] - 48
							FoundIndex += 1
							
							if List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 then
								OffsetResult = List4[FoundIndex] - 48
							else
								FoundIndex -= 1
							end
						else
							FoundIndex -= 1
						end
					end
					OffsetResult2 = v17 and (S and (OffsetResult and 64 * v17 + 8 * S + OffsetResult or 8 * v17 + S) or v17) or List4[FoundIndex8]
					table.insert(List5, OffsetResult2)
				else
					table.insert(List5, { "backref", Number })
				end
			elseif Item5 ~= 69 then
				if Item5 == 81 then
					local NewFoundIndex4 = FoundIndex + 1
					repeat
						FoundIndex = table.find(List4, 92, FoundIndex + 1)
					until not FoundIndex or List4[FoundIndex + 1] == 69
					table.move(List4, NewFoundIndex4, FoundIndex and FoundIndex - 1 or #List4, #List5 + 1, List5)
					
					if not FoundIndex then break end
					FoundIndex += 1
				elseif Item5 == 78 then
					if List4[FoundIndex + 1] == 123 and (List4[FoundIndex + 2] == 85 and List4[FoundIndex + 3] == 43 and p21.unicode) then
						FoundIndex += 4
						local FoundIndex9: number = FoundIndex
						while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) do
							FoundIndex += 1
						end
						if List4[FoundIndex] ~= 125 or FoundIndex == FoundIndex9 then
							return "malformed Unicode code point"
						end
						local S2: string = List4.s
						table.insert(List5, (tonumber(utf8_sub(S2, FoundIndex9, FoundIndex))))
					else
						table.insert(List5, Map[78])
					end
				else
					if Item5 == 80 or Item5 == 112 then
						return "USE_UNICODE_DATA in regexp has always been disabled. Do not use the flag \\p"
					end
					if Item5 == 103 and (List4[FoundIndex + 1] == 123 or List4[FoundIndex + 1] >= 48 and List4[FoundIndex + 1] <= 57) then
						local Flag = false
						FoundIndex += 1
						
						if List4[FoundIndex] == 123 then
							FoundIndex += 1
							Flag = true
						elseif List4[FoundIndex] < 48 or List4[FoundIndex] > 57 then
							return "malformed reference code"
						end
						local FoundIndex10: number = FoundIndex
						while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102)) do
							FoundIndex += 1
						end
						if Flag and List4[FoundIndex] ~= 125 then
							return "malformed reference code"
						end
						local S: string = List4.s
						table.insert(List5, {
							"backref",
							(tonumber(utf8_sub(S, FoundIndex10, FoundIndex + (if Flag then 0 else 1))))
						})
						
						if not Flag then
							FoundIndex -= 1
						end
					elseif Item5 == 111 then
						FoundIndex += 1
						
						if List4[FoundIndex + 1] ~= 123 then
							return "malformed octal code"
						end
						FoundIndex += 1
						local FoundIndex6: number = FoundIndex
						while List4[FoundIndex] and List4[FoundIndex] >= 48 and List4[FoundIndex] <= 55 do
							FoundIndex += 1
						end
						if List4[FoundIndex] ~= 125 or FoundIndex == FoundIndex6 then
							return "malformed octal code"
						end
						local S: string = List4.s
						local Number: number? = tonumber(utf8_sub(S, FoundIndex6, FoundIndex), 8)
						
						if Number > 65535 then
							return "character offset too large"
						end
						table.insert(List5, Number)
					elseif Item5 == 120 then
						local ItemDelta5: number? = nil
						local ItemDelta4 = nil
						FoundIndex += 1
						
						if List4[FoundIndex] == 123 then
							FoundIndex += 1
							local FoundIndex11: number = FoundIndex
							while List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or (List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102)) do
								FoundIndex += 1
							end
							if List4[FoundIndex] ~= 125 or FoundIndex == FoundIndex11 then
								return "malformed hexadecimal code"
							end
							if FoundIndex - FoundIndex11 > 4 then
								return "character offset too large"
							end
							local S: string = List4.s
							table.insert(List5, (tonumber(utf8_sub(S, FoundIndex11, FoundIndex), 16)))
						else
							if List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) then
								local Item4 = List4[FoundIndex]
								ItemDelta5 = Item4 - (if List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 then 55 elseif List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then 87 else 48)
								FoundIndex += 1
								
								if List4[FoundIndex] and (List4[FoundIndex] >= 48 and List4[FoundIndex] <= 57 or List4[FoundIndex] >= 65 and List4[FoundIndex] <= 70 or List4[FoundIndex] >= 97 and List4[FoundIndex] <= 102) then
									Item4 = List4[FoundIndex]
									ItemDelta4 = Item4 - (if List4[FoundIndex] >= 65 and List4[FoundIndex] <= 90 then 55 elseif List4[FoundIndex] >= 97 and List4[FoundIndex] <= 122 then 87 else 48)
								else
									FoundIndex -= 1
								end
							else
								FoundIndex -= 1
							end
							table.insert(List5, ItemDelta5 and (ItemDelta4 and 16 * ItemDelta5 + ItemDelta4 or ItemDelta5) or 0)
						end
					else
						table.insert(List5, Map1[Item5] or Map[Item5] or Item5)
					end
				end
			end
		elseif Item == 42 or Item == 43 or (Item == 63 or Item == 123) then
			local Number2: number? = nil
			local v18: number? = nil
			
			if Item == 123 then
				local NewFoundIndex = FoundIndex + 1
				local v19: number? = nil
				while List4[FoundIndex + 1] and (List4[FoundIndex + 1] >= 48 and List4[FoundIndex + 1] <= 57 or List4[FoundIndex + 1] == 44 and not v19 and FoundIndex + 1 ~= NewFoundIndex) do
					FoundIndex += 1
					
					if List4[FoundIndex] == 44 then
						v19 = FoundIndex
					end
				end
				if List4[FoundIndex + 1] == 125 then
					FoundIndex += 1
					
					if v19 then
						local S5 = List4.s
						local OffsetResult3 = utf8.offset(S5, v19)
						local EndIndex: number = OffsetResult3 and OffsetResult3 - 1
						Number2 = tonumber((string.sub(S5, utf8.offset(S5, NewFoundIndex), EndIndex)))
						local Number = nil
						
						if v19 + 1 == FoundIndex then
							Number = math.huge
						else
							S5 = List4.s
							local OffsetResult = utf8.offset(S5, FoundIndex)
							EndIndex = utf8.offset(S5, v19 + 1)
							Number = tonumber((string.sub(S5, EndIndex, OffsetResult and OffsetResult - 1)))
						end
						v18 = Number
						
						if v18 < Number2 then
							return "numbers out of order in {} quantifier"
						end
					else
						local S4: string = List4.s
						Number2 = tonumber(utf8_sub(S4, NewFoundIndex, FoundIndex))
						v18 = Number2
					end
				else
					table.move(List4, NewFoundIndex - 1, FoundIndex, #List5 + 1, List5)
				end
			else
				Number2 = if Item == 43 then 1 else 0
				v18 = if Item == 63 then 1 else math.huge
			end
			if Number2 then
				local Possessive: string = if p21.ungreedy then "lazy" else "greedy"
				
				if List4[FoundIndex + 1] == 43 or List4[FoundIndex + 1] == 63 then
					FoundIndex += 1
					Possessive = if List4[FoundIndex] == 43 then "possessive" elseif p21.ungreedy then "greedy" else "lazy"
				end
				local CountList5 = #List5
				local Item6 = List5[CountList5]
				
				if not Item6 or type(Item6) == "table" and (Item6[1] == "quantifier" or (Item6[1] == 40 or Map1[Item6[1]])) or (Item6 == List3 or type(Item6) == "string") then
					return "quantifier doesn't follow a repeatable pattern"
				end
				if v18 == 0 then
					table.remove(List5)
				elseif Number2 ~= 1 or v18 ~= 1 then
					if type(Item6) == "table" and Item6[1] == 41 then
						CountList5 = Item6[3]
					end
					List5[CountList5] = {
						"quantifier",
						Number2,
						v18,
						Possessive,
						List5[CountList5]
					}
				end
			end
		elseif Item == 124 then
			table.insert(List5, List3)
			local CountList5 = #List5
			repeat
				CountList5 -= 1
				Item7 = List5[CountList5]
				local IsTable = type(List5[CountList5]) == "table"
				if IsTable and Item7[1] == 41 then
					CountList5 = List5[CountList5][3]
				elseif IsTable and Item7[1] == 40 then
					if Item7[4] ~= 124 then break end
					NewLargest = Item7[5]
					break
				end
			until not Item7
		elseif Item == 36 or Item == 94 then
			table.insert(List5, Item == 94 and List2 or List)
		elseif p21.ignoreCase and Item >= 97 and Item <= 122 then
			table.insert(List5, Item - 32)
		elseif p21.extended and (Item >= 9 and Item <= 13 or (Item == 32 or Item == 35)) then
			if Item == 35 then
				repeat
					FoundIndex += 1
				until not List4[FoundIndex] or (List4[FoundIndex] == 10 or List4[FoundIndex] == 13)
			end
		else
			table.insert(List5, Item)
		end
		FoundIndex += 1
	end
	N = 0
	local Value = nil
	
	for _, Value in ipairs(List5) do
		if type(Value) ~= "table" or Value[1] ~= 40 and (Value[1] ~= "quantifier" or type(Value[5]) ~= "table" or Value[5][1] ~= 40) then
			if type(Value) == "table" and (Value[1] == "backref" or Value[1] == "recurmatch") then
				if not NewLargests[Value[2]] and (type(Value[2]) ~= "number" or NewLargest < Value[2]) then
					return "reference to a non-existent or invalid subpattern"
				end
				if Value[1] == "recurmatch" and Value[2] ~= 0 then
					for i1, Value1 in ipairs(List5) do
						if type(Value1) == "table" and (Value1[1] == 40 and Value1[2] == Value[2]) then
							Value[3] = i1
							break
						end
					end
				elseif type(Value[2]) == "string" then
					Value[2] = NewLargests[Value[2]]
				end
				continue
			end
			continue
		end
		if Value[1] == "quantifier" then
			Value = Value[5]
		end
		if not Value[3] then
			return "unterminated parenthetical"
		elseif Value[2] then
			N = math.max(N, Value[2])
		end
	end
	List5.group_n = N
	
	return List5, NewLargests, Config
end

if not tonumber(256) then
	error(string.format("expected number for options.cacheSize, got %s", "number"), 2)
end
local Number: number? = tonumber(256)
local Tbl1 = nil
local Tbl = nil

if Number then
	if Number < 0 or Number ~= Number then
		error("cache size cannot be a negative number or a NaN", 2)
	elseif Number == math.huge then
		Tbl1 = { nil }
		Tbl = { nil }
	elseif Number >= 4294967296 then
		error("cache size too large", 2)
	else
		Tbl1 = table.create(256)
		Tbl = table.create(256)
	end
end
if Number then
	function T.pruge()
		-- upvalues: Tbl (ref), Tbl1 (ref)
		table.clear(Tbl)
		table.clear(Tbl1)
	end
end
local function new_re(p22, Flags, Joined, Pattern_repr)
	-- upvalues: Number (copy), Tbl1 (ref), Tbl (ref), tokenize_ptn (copy), Meta (copy), T1 (ref), re_tostr (copy), I (ref)
	local Formatted = Number and string.format("%s|%s", p22.s, Joined)
	local Entry = Number and Tbl1[table.find(Tbl, Formatted)]
	local Unpacked3 = nil
	local Unpacked = nil
	local Unpacked2 = nil
	
	if Entry then
		Unpacked, Unpacked2, Unpacked3 = table.unpack(Entry, 1, 3)
	else
		Unpacked, Unpacked2, Unpacked3 = tokenize_ptn(p22, Flags)
		
		if type(Unpacked) == "string" then
			error(Unpacked, 2)
		end
		if Number and Unpacked[1] then
			table.insert(Tbl, 1, Formatted)
			table.insert(Tbl1, 1, { Unpacked, Unpacked2, Unpacked3 })
			
			if Number ~= math.huge then
				table.remove(Tbl, Number + 1)
				table.remove(Tbl1, Number + 1)
			end
		end
	end
	local Proxy = newproxy(true)
	Meta[Proxy] = {
		name = "RegEx",
		flags = Flags,
		flag_repr = Joined,
		pattern_repr = Pattern_repr,
		token = Unpacked,
		group_id = Unpacked2,
		verb_flags = Unpacked3
	}
	local Meta1 = getmetatable(Proxy)
	Meta1.__index = setmetatable(Flags, T1)
	Meta1.__tostring = re_tostr
	Meta1.__metatable = I
	
	return Proxy
end

local function escape_fslash(Text): string
	return (if #Text % 2 == 0 then "\\" else "") .. Text .. "."
end

local function sort_flag_chr(A: string, B: string): boolean
	return A:lower() < B:lower()
end

function T.new(...)
	-- upvalues: Config (copy), sort_flag_chr (copy), new_re (copy), to_str_arr (copy), escape_fslash (copy)
	if select("#", ...) == 0 then
		error("missing argument #1 (string expected)", 2)
	end
	local Text, v20 = ...
	
	if type(Text) == "number" then
		Text ..= ""
	elseif type(Text) ~= "string" then
		error(string.format("invalid argument #1 (string expected, got %s)", (typeof(Text))), 2)
	end
	if type(v20) ~= "string" and type(v20) ~= "number" and v20 ~= nil then
		error(string.format("invalid argument #2 (string expected, got %s)", (typeof(v20))), 2)
	end
	local Flags = {
		anchored = false,
		caseless = false,
		multiline = false,
		dotall = false,
		unicode = false,
		ungreedy = false,
		extended = false
	}
	local List = {}
	
	for i in string.gmatch(v20 or "", utf8.charpattern) do
		if Flags[Config[i]] ~= false then
			error("invalid regular expression flag " .. i, 3)
		end
		Flags[Config[i]] = true
		table.insert(List, i)
	end
	table.sort(List, sort_flag_chr)
	
	return (new_re(to_str_arr(Text), Flags, table.concat(List), string.format("/%s/", Text:gsub("(\\*)/", escape_fslash))))
end

function T.fromstring(...)
	-- upvalues: to_str_arr (copy), Config (copy), sort_flag_chr (copy), new_re (copy)
	if select("#", ...) == 0 then
		error("missing argument #1 (string expected)", 2)
	end
	local Text = (...)
	
	if type(Text) == "number" then
		Text ..= ""
	elseif type(Text) ~= "string" then
		error(string.format("invalid argument #1 (string expected, got %s)", typeof(Text), 2))
	end
	local Str_arr = to_str_arr(Text)
	local Codepoint: number = Str_arr[1]
	
	if Codepoint then
		if Codepoint == 92 or Codepoint >= 48 and Codepoint <= 57 or Codepoint >= 65 and Codepoint <= 90 or Codepoint >= 97 and Codepoint <= 122 then
			error("delimiter must not be alphanumeric or a backslash", 2)
		end
	else
		error("empty regex", 2)
	end
	local FoundIndex: number? = 1
	repeat
		FoundIndex = table.find(Str_arr, Codepoint, FoundIndex + 1)
		if not FoundIndex then
			error(string.format("no ending delimiter ('%s') found", utf8.char(Codepoint)), 2)
		end
		local Count = 1
		while Str_arr[FoundIndex - Count] == 92 do
			Count += 1
		end
	until Count % 2 == 1
	local Flags = {
		anchored = false,
		caseless = false,
		multiline = false,
		dotall = false,
		unicode = false,
		ungreedy = false,
		extended = false
	}
	local List = {}
	while FoundIndex < Str_arr.n do
		local Character = utf8.char(table.remove(Str_arr))
		Str_arr.n -= 1
		
		if Flags[Config[Character]] ~= false then
			error("invalid regular expression flag " .. Character, 3)
		end
		Flags[Config[Character]] = true
		table.insert(List, Character)
	end
	table.sort(List, sort_flag_chr)
	local Joined = table.concat(List)
	table.remove(Str_arr, 1)
	table.remove(Str_arr)
	Str_arr.n -= 2
	Str_arr.s = string.sub(Str_arr.s, 2, 1 + Str_arr.n)
	
	return (new_re(Str_arr, Flags, Joined, (string.sub(Text, 1, 2 + Str_arr.n))))
end

local Map2 = {
	["\0"] = "\\x00",
	["\n"] = "\\n",
	["\t"] = "\\t",
	["\r"] = "\\r",
	["\f"] = "\\f"
}

function T.escape(...)
	-- upvalues: Map2 (copy)
	if select("#", ...) == 0 then
		error("missing argument #1 (string expected)", 2)
	end
	local Text1, v21, Text = ...
	
	if type(Text1) == "number" then
		Text1 ..= ""
	elseif type(Text1) ~= "string" then
		error(string.format("invalid argument #1 to 'escape' (string expected, got %s)", (typeof(Text1))), 2)
	end
	if Text == nil then
		Text = ""
	elseif type(Text) == "number" then
		Text ..= ""
	elseif type(Text) ~= "string" then
		error(string.format("invalid argument #3 to 'escape' (string expected, got %s)", (typeof(Text))), 2)
	end
	if utf8.len(Text) > 1 or Text:match("^[%a\\]$") then
		error("delimiter have not be alphanumeric", 2)
	end
	return (string.gsub(Text1, "[\0\f\n\r\t]", Map2):gsub(string.format("[\\%s#()%%%%*+.?[%%]^{|%s]", if v21 then "%s" else "", (if Text:find("^[%%%]]$") then "%" else "") .. Text), "\\%1"))
end

function T.type(...)
	-- upvalues: Meta (copy)
	if select("#", ...) == 0 then
		error("missing argument #1", 2)
	end
	return Meta[(...)] and Meta[(...)].name
end

for i, Value in pairs(T1) do
	T[i] = Value
end
T1 = { __index = T1 }
I = T.fromstring("/The\\s*metatable\\s*is\\s*(?:locked|inaccessible)(?#Nice try :])/i")
getmetatable(I).__metatable = I

local function readonly_table()
	error("Attempt to modify a readonly table", 2)
end

T2 = {
	__index = T2,
	__metatable = I,
	__newindex = readonly_table
}
T.Match = setmetatable({}, T2)

return (setmetatable({}, {
	__index = T,
	__metatable = I,
	__newindex = readonly_table
}))