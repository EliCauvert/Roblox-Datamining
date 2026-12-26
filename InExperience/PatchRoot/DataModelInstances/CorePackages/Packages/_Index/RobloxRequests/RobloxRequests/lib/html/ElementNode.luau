-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.2ms ]]

local T = {}
T.mt = { __index = T }

function T:new(List)
	-- upvalues: T (copy)
	local T1 = {}
	local IsMetaMatch = getmetatable(List) == T.mt or nil
	
	if type(List) == "table" then
		if IsMetaMatch or #List <= 0 then
			for i in pairs(List) do
				T1[i] = true
			end
		else
			for _, Value in ipairs(List) do
				T1[Value] = true
			end
		end
	elseif List ~= nil then
		T1 = { [List] = true }
	end
	return (setmetatable(T1, T.mt))
end

function T.add(p1, Key)
	if Key ~= nil then
		p1[Key] = true
	end
	return p1
end

function T.remove(p1, Key)
	if Key ~= nil then
		p1[Key] = nil
	end
	return p1
end

function T.tolist(List)
	local List1 = {}
	
	for i in pairs(List) do
		table.insert(List1, i)
	end
	return List1
end

T.to_list = T.tolist

function T.mt.__add(p1, p2)
	-- upvalues: T (copy)
	local NewResult = T:new()
	local NewResult1 = T:new(p1)
	local NewResult2 = T:new(p2)
	
	for i in pairs(NewResult1) do
		NewResult[i] = true
	end
	for i1 in pairs(NewResult2) do
		NewResult[i1] = true
	end
	return NewResult
end

function T.mt.__sub(p3, p4)
	-- upvalues: T (copy)
	local NewResult = T:new()
	local NewResult1 = T:new(p3)
	local NewResult2 = T:new(p4)
	
	for i in pairs(NewResult1) do
		NewResult[i] = true
	end
	for i1 in pairs(NewResult2) do
		NewResult[i1] = nil
	end
	return NewResult
end

function T.mt.__mul(p5, p6)
	-- upvalues: T (copy)
	local NewResult = T:new()
	local NewResult1 = T:new(p5)
	local NewResult2 = T:new(p6)
	
	for i in pairs(NewResult1) do
		NewResult[i] = NewResult2[i]
	end
	return NewResult
end

function T.mt.__tostring(List): string
	local Text = "{"
	local Str = ""
	
	for i in pairs(List) do
		Text ..= Str .. tostring(i)
		Str = ", "
	end
	return Text .. "}"
end

local Module = {}
Module.mt = { __index = Module }

function Module:new(Index, Text: string, Parent, p7, _closestart, _closeend)
	-- upvalues: T (copy), Module (copy)
	local Data = {
		level = 0,
		parent = nil,
		root = nil,
		id = nil,
		index = Index,
		name = Text,
		nodes = {},
		_openstart = _closestart,
		_openend = _closeend,
		_closestart = _closestart,
		_closeend = _closeend,
		attributes = {},
		classes = {},
		deepernodes = T:new(),
		deeperelements = {},
		deeperattributes = {},
		deeperids = {},
		deeperclasses = {}
	}
	Data.attrs = Data.attributes
	Data.children = Data.nodes
	Data.descendants = Data.deepernodes
	Data.descendant_elements = Data.deeperelements
	Data.descendant_attrs = Data.deeperattributes
	Data.descendent_ids = Data.deeperids
	Data.descendant_classes = Data.deeperclasses
	
	if Parent then
		if p7 then
			Data.root = Parent.root
			Data.parent = Parent
			Data.level = Parent.level + 1
			table.insert(Parent.nodes, Data)
		else
			Data.root = Parent.root
			Data.parent = Parent.parent or Parent
			Data.level = Parent.level
			table.insert(Parent.parent and Parent.parent.nodes or Parent.nodes, Data)
		end
	else
		Data.name = "root"
		Data.root = Data
		Data._text = Text
		local Length = string.len(Text)
		Data._openstart = 1
		Data._openend = Length
		Data._closestart = 1
		Data._closeend = Length
	end
	return (setmetatable(Data, Module.mt))
end

function Module.text(p7): string
	return (string.sub(p7.root._text, p7._openstart, p7._closeend))
end

Module.gettext = Module.text

function Module.settext(p7, _text)
	p7.root._text = _text
end

function Module.textonly(p7)
	return (p7:text():gsub("<[^>]*>", ""))
end

function Module.content(p7): string
	return (string.sub(p7.root._text, p7._openend + 1, p7._closestart - 1))
end

Module.getcontent = Module.content

function Module.addattribute(p7, Text: string, Text1: string)
	p7.attributes[Text] = Text1
	
	if string.lower(Text) == "id" then
		p7.id = Text1
		
		return
	end
	if string.lower(Text) == "class" then
		for i in string.gmatch(Text1, "%S+") do
			table.insert(p7.classes, i)
		end
	end
end

function Module.links(p8)
	local Hrefs = {}
	
	for _, Value in ipairs(p8:select("a[href]")) do
		if #Value.attributes.href > 0 then
			table.insert(Hrefs, Value.attributes.href)
		end
	end
	return Hrefs
end

function Module.absolutelinks(p9, p10)
	local Text = (p10 or (p9.page_url or "")):split("?")[1]:split("#")[1]
	local Parts = Text:split("://")
	local Part = Parts[#Parts]:split("/")[1]
	local Part1 = Text:find("://") and Text:split("://")[1] or "http"
	while Text:sub(-1, -1) == "/" do
		Text = Text:sub(1, -2)
	end
	local Hrefs = {}
	
	for _, Value in ipairs(p9:select("a[href]")) do
		if #Value.attributes.href > 0 then
			local Href = Value.attributes.href
			
			if not Href:find("://") then
				if Href:sub(1, 2) == "//" then
					Href = Part1 .. ":" .. Href
				elseif Href:sub(1, 1) == "/" then
					Href = Part1 .. "://" .. Part .. Href
				else
					Href = Text .. "/" .. Href
				end
			end
			table.insert(Hrefs, Href)
		end
	end
	return Hrefs
end

Module.absolute_links = Module.absolutelinks

local function insert(Deeperattributes, Id, Parent) --[[ Line: 208 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	Deeperattributes[Id] = Deeperattributes[Id] or T:new()
	Deeperattributes[Id]:add(Parent)
end

function Module.close(Parent, _closestart, _closeend)
	-- upvalues: T (copy), insert (copy)
	if _closestart and _closeend then
		Parent._closestart = _closestart
		Parent._closeend = _closeend
	end
	local Parent1 = Parent
	while true do
		Parent1 = Parent1.parent
		if not Parent1 then break end
		Parent1.deepernodes:add(Parent)
		local Deeperelements = Parent1.deeperelements
		local Name = Parent.name
		insert(Deeperelements, Name, Parent)
		
		for Attribute in pairs(Parent.attributes) do
			local Deeperattributes = Parent1.deeperattributes
			insert(Deeperattributes, Attribute, Parent)
		end
		if Parent.id then
			local Deeperids = Parent1.deeperids
			local Id = Parent.id
			insert(Deeperids, Id, Parent)
		end
		for _, Class in ipairs(Parent.classes) do
			local Deeperclasses = Parent1.deeperclasses
			insert(Deeperclasses, Class, Parent)
		end
	end
end

local function escape(Text: string): string
	return string.gsub(Text, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
end

local function _select(p11, Text: string)
	-- upvalues: T (copy), escape (copy)
	if not Text or type(Text) ~= "string" or Text == "" then
		return T:new()
	end
	local Map = {
		[""] = p11.deeperelements,
		["["] = p11.deeperattributes,
		["#"] = p11.deeperids,
		["."] = p11.deeperclasses
	}
	
	local function match(p12, Text: string)
		-- upvalues: T (upval), Map (copy), p11 (copy), escape (upval)
		local v1 = nil
		local v2 = nil
		local Text1: string? = nil
		
		if p12 == "[" then
			Text, v1, v2, Text1 = string.match(Text, "([^=|%*~%$!%^]+)([|%*~%$!%^]?)(=?)(.*)")
		end
		local NewResult = T:new(Map[p12][Text])
		
		if v2 == "=" then
			if #Text1 < 2 then
				Text1 = "'" .. Text1 .. "'"
			end
			local Segment = string.sub(Text1, 2, #Text1 - 1)
			
			if v1 == "!" then
				NewResult = T:new(p11.deepernodes)
			end
			for i in pairs(NewResult) do
				local Attribute: string = i.attributes[Text]
				
				if v1 == "" and Attribute ~= Segment then
					NewResult:remove(i)
				elseif v1 == "!" and Attribute == Segment then
					NewResult:remove(i)
				elseif v1 == "|" and string.match(Attribute, "^[^-]*") ~= Segment then
					NewResult:remove(i)
				elseif v1 == "*" and string.match(Attribute, escape(Segment)) ~= Segment then
					NewResult:remove(i)
				elseif v1 == "~" then
					NewResult:remove(i)
					
					for i1 in string.gmatch(Attribute, "%S+") do
						if i1 == Segment then
							NewResult:add(i)
							break
						end
					end
				elseif v1 == "^" and string.match(Attribute, "^" .. string.gsub(Segment, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")) ~= Segment then
					NewResult:remove(i)
				elseif v1 == "$" and string.match(Attribute, string.gsub(Segment, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1") .. "$") ~= Segment then
					NewResult:remove(i)
				end
			end
		end
		return NewResult
	end
	
	local NewResult, NewResult2, NewResult3 = T:new({ p11 })
	
	for Text1 in string.gmatch(Text, "%S+") do
		if Text1 == ">" then
			NewResult3 = true
			continue
		end
		NewResult2 = T:new()
		
		for i in pairs(NewResult) do
			NewResult2 += if NewResult3 then T:new(i.nodes) else i.deepernodes
		end
		NewResult3 = false
		
		if Text1 ~= "*" then
			local NewResult1, NewResult2_1 = T:new()
			local Init = 0
			while true do
				local _, FoundAt3_1, FoundAt4, Text2, FoundAt6, FoundAt7
				_, Init, FoundAt3_1, FoundAt4, Text2, FoundAt6, FoundAt7 = string.find(Text1, "(%(?%)?)([:%[#.]?)([%w-_\\]+)([|%*~%$!%^]?=?)(['\"]?)", Init + 1)
				if not Text2 then break end
				if FoundAt4 == ":" then
					NewResult2_1 = Text2
					continue
				else
					if FoundAt3_1 == ")" then
						NewResult2_1 = nil
					end
					if FoundAt4 == "[" and FoundAt7 ~= "" then
						local _, FoundAt3
						_, Init, FoundAt3 = string.find(Text1, "(%b" .. FoundAt7 .. FoundAt7 .. ")]", Init)
						Text2 ..= FoundAt6 .. FoundAt3
					end
					local MatchResult = match(FoundAt4, Text2)
					
					if NewResult2_1 == "not" then
						NewResult1 += MatchResult
					else
						NewResult2 *= MatchResult
					end
				end
			end
			NewResult2 -= NewResult1
			NewResult = T:new(NewResult2)
		end
	end
	local List = NewResult2:tolist()
	table.sort(List, function(A, B): boolean
		return A.index < B.index
	end)
	
	return List
end

function Module.select(p13, p14)
	-- upvalues: _select (copy)
	return _select(p13, p14)
end

Module.mt.__call = _select

return Module