local config = {
	env = {},
	cwd = function(): string
		return ""
	end
}
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:initialize(Root, Sep)
	self.root = Root
	self.sep = Sep
end

function Module:getRoot(_)
	return self.root
end

function Module:getSep()
	return self.sep
end

function Module:pathsEqual(Segment, p1): boolean
	return Segment == p1
end

function Module:_splitPath(NormalizeSeparatorsResult)
	local NormalizeSeparatorsResult1 = self:normalizeSeparators(NormalizeSeparatorsResult)
	local Text = ""
	
	if self:isAbsolute(NormalizeSeparatorsResult1) or self:isDriveRelative(NormalizeSeparatorsResult1) then
		Text = self:getRoot(NormalizeSeparatorsResult1)
		NormalizeSeparatorsResult1 = NormalizeSeparatorsResult1:sub(Text:len() + 1)
	end
	local MatchResult: string? = NormalizeSeparatorsResult1:match("[" .. self.sep .. "]*$")
	
	if MatchResult then
		NormalizeSeparatorsResult1 = NormalizeSeparatorsResult1:sub(1, -MatchResult:len() - 1)
	end
	local MatchResult1: string = NormalizeSeparatorsResult1:match("[^" .. self.sep .. "]+$") or ""
	
	return Text, MatchResult1 and NormalizeSeparatorsResult1:sub(1, -MatchResult1:len() - 1) or NormalizeSeparatorsResult1, MatchResult1
end

function Module:_normalizeArray(List, p1)
	local Count = 0
	
	for i = #List, 1, -1 do
		local Entry = List[i]
		
		if Entry == "." then
			table.remove(List, i)
		elseif Entry == ".." then
			table.remove(List, i)
			Count += 1
		elseif Count > 0 then
			table.remove(List, i)
			Count -= 1
		end
	end
	if p1 then
		while Count > 0 do
			table.insert(List, 1, "..")
			Count -= 1
		end
	end
end

function Module._splitBySeparators(p2, Text: string)
	local t = {}
	
	for i in Text:gmatch("[^" .. p2.sep .. "]+") do
		t[#t + 1] = i
	end
	return t
end

function Module:normalize(FilteredjoinResult)
	local NormalizeSeparatorsResult = self:normalizeSeparators(FilteredjoinResult)
	local IsAbsolute = self:isAbsolute(NormalizeSeparatorsResult)
	local Root = IsAbsolute and self:getRoot(NormalizeSeparatorsResult) or nil
	local IsSegmentMatch = NormalizeSeparatorsResult:sub(#NormalizeSeparatorsResult) == self.sep
	
	if Root then
		NormalizeSeparatorsResult = NormalizeSeparatorsResult:sub(Root:len() + 1)
	end
	local SplitBySeparatorsResult = self:_splitBySeparators(NormalizeSeparatorsResult)
	self:_normalizeArray(SplitBySeparatorsResult, not IsAbsolute)
	local Joined = table.concat(SplitBySeparatorsResult, self.sep)
	
	if #Joined == 0 then
		return if IsAbsolute then Root else "."
	end
	if IsSegmentMatch then
		Joined ..= self.sep
	end
	if IsAbsolute then
		Joined = Root .. Joined
	end
	return Joined
end

function Module._filterparts(p3, NormalizeSeparatorsResults)
	local Segments = {}
	
	for _, normalizeSeparatorsResult in NormalizeSeparatorsResults do
		if normalizeSeparatorsResult and normalizeSeparatorsResult ~= "" then
			table.insert(Segments, normalizeSeparatorsResult)
		end
	end
	for i, segment in Segments do
		if i > 1 then
			while segment:sub(1, 1) == p3.sep do
				segment = segment:sub(2)
			end
		end
		if i < #Segments then
			while segment:sub(#segment) == p3.sep do
				segment = segment:sub(1, #segment - 1)
			end
		end
		Segments[i] = segment
	end
	return Segments
end

function Module:_rawjoin(List): string
	return table.concat(List, self.sep)
end

function Module:_filteredjoin(...)
	local NormalizeSeparatorsResults = { ... }
	
	for i, normalizeSeparatorsResult in NormalizeSeparatorsResults do
		NormalizeSeparatorsResults[i] = self:normalizeSeparators(normalizeSeparatorsResult)
	end
	local FilterpartsResult = self:_filterparts(NormalizeSeparatorsResults)
	
	return self:_rawjoin(FilterpartsResult), FilterpartsResult
end

function Module:join(...)
	return self:normalize((self:_filteredjoin(...)))
end

function Module:resolve(...)
	-- upvalues: config (copy)
	local list = { ... }
	local JoinResult = ""
	local Text = nil
	local Flag = false
	
	for i = #list, 1, -1 do
		local Entry = list[i]
		
		if Entry and Entry ~= "" then
			local Root = Text and self:getRoot(Entry)
			
			if self:isDriveRelative(Entry) then
				Root = Root or self:getRoot(Entry)
				Text = Text or Root
				Entry = Entry:sub(Root:len() + 1)
			end
			if not Root or Text:sub(1, 2) == Root:sub(1, 2) then
				JoinResult = self:join(self:normalize(Entry), JoinResult)
				
				if self:isAbsolute(JoinResult) then
					Flag = true
					break
				end
			end
		end
	end
	if not Flag then
		if Text then
			local EnvEntry: string = config.env["=" .. Text]
			
			if EnvEntry and self:pathsEqual(EnvEntry:sub(1, 2), Text) then
				JoinResult = self:join(EnvEntry, JoinResult)
			else
				JoinResult = self:join(Text, JoinResult)
			end
		else
			JoinResult = self:join("", JoinResult)
		end
	end
	local MatchResult: string? = JoinResult:match("[" .. self.sep .. "]*$")
	
	if MatchResult then
		JoinResult = JoinResult:sub(1, -MatchResult:len() - 1)
	end
	return JoinResult
end

function Module:_commonParts(...)
	local List = {}
	local List1 = {}
	
	for _, value in { ... } do
		table.insert(List1, self:_splitBySeparators(value))
	end
	for i = 1, #List1[1] do
		local Entry = List1[1][i]
		
		for i1 = 2, #List1 do
			if not self:pathsEqual(Entry, List1[i1][i]) then
				return List
			end
		end
		table.insert(List, Entry)
	end
	return List
end

function Module:relative(p4, p5)
	local SplitPathResult, SplitPathResult2, SplitPathResult3 = self:_splitPath(p4)
	local SplitPathResult1, SplitPathResult2_1, SplitPathResult3_1 = self:_splitPath(p5)
	
	if not self:pathsEqual(SplitPathResult, SplitPathResult1) then
		return p5
	end
	local Text = SplitPathResult2 .. SplitPathResult3
	local Text1 = SplitPathResult2_1 .. SplitPathResult3_1
	local CommonPartsResult = self:_commonParts(Text, Text1)
	local SplitBySeparatorsResult = self:_splitBySeparators(Text)
	local SplitBySeparatorsResult1 = self:_splitBySeparators(Text1)
	local List = {}
	
	if #CommonPartsResult > 0 then
		for _ = #CommonPartsResult, #SplitBySeparatorsResult - 1 do
			table.insert(List, "..")
		end
	end
	for i = #CommonPartsResult + 1, #SplitBySeparatorsResult1 do
		table.insert(List, SplitBySeparatorsResult1[i])
	end
	return self:_rawjoin(List)
end

function Module:dirname(p6)
	local NormalizeSeparatorsResult = self:normalizeSeparators(p6)
	
	if NormalizeSeparatorsResult:sub(NormalizeSeparatorsResult:len()) == self.sep then
		NormalizeSeparatorsResult = NormalizeSeparatorsResult:sub(1, -2)
	end
	local SplitPathResult, SplitPathResult2 = self:_splitPath(NormalizeSeparatorsResult)
	
	return if #SplitPathResult2 > 0 then SplitPathResult .. SplitPathResult2:sub(1, #SplitPathResult2 - 1) elseif #SplitPathResult > 0 then SplitPathResult else "."
end

function Module:basename(p6, Text: string): string
	local _, _, SplitPathResult3 = self:_splitPath(p6)
	
	if Text then
		local StartIndex: number = SplitPathResult3:find(Text:gsub(".", ".") .. "$")
		
		if StartIndex then
			SplitPathResult3 = SplitPathResult3:sub(1, StartIndex - 1)
		end
	end
	return SplitPathResult3
end

function Module:extname(p6)
	local BasenameResult = self:basename(p6)
	
	return if BasenameResult == ".." then "" else BasenameResult:match(".(%.[^.]*)$") or ""
end

function Module:isDriveRelative(): boolean
	return false
end

function Module:isAbsolute(NormalizeSeparatorsResult: string): boolean
	return NormalizeSeparatorsResult:sub(1, self.root:len()) == self.root
end

function Module:normalizeSeparators(p6)
	return p6
end

return { Path = Module }