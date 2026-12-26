-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local ReactModule = require(script:FindFirstAncestor("SduiSharedContent").Parent.React)

local function getDelimiter(p1) --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	return if p1 == nil or p1 == "" then " " else p1
end

local function getRevealInterval(RevealInterval: number): number --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	return if RevealInterval == nil then 0.05 else math.max(RevealInterval, 0)
end

local function shouldRenderDelimiter(p1): boolean
	return not p1
end

local function getTagName(Text: string, p1): string
	return string.match(Text, if p1 then "^<%s*/%s*([%w]+)" else "^<%s*([%w]+)")
end

local function isSelfClosingTag(Text: string, p1): boolean
	return p1 == "br" or string.match(Text, "/%s*>$") ~= nil
end

local function removeLastMatchingTag(List, Match)
	for i = #List, 1, -1 do
		if List[i] == Match then
			table.remove(List, i)
			break
		end
	end
end

local function buildBalancedText(List, p1): string
	local Joined = table.concat(List)
	
	for i = #p1, 1, -1 do
		Joined ..= `</{p1[i]}>`
	end
	return Joined
end

local function appendFrame(List1, List, Matches) --[[ Line: 61 | Recovered 2 calls inlined by the compiler ]]
	local Joined = table.concat(List)
	
	for i = #Matches, 1, -1 do
		Joined ..= `</{Matches[i]}>`
	end
	if Joined ~= List1[#List1] then
		table.insert(List1, Joined)
	end
end

local function buildRevealTextFrames(Text: string, Delimiter, RichText, RemoveDelimiter)
	-- upvalues: removeLastMatchingTag (copy), appendFrame (copy), getDelimiter (copy)
	if Text == nil or Text == "" then
		return { Text or "" }
	end
	local Delimiter1 = getDelimiter(Delimiter)
	local T = {}
	local List = {}
	local Matches = {}
	local Flag = false
	local StartIndex = 1
	local CountText = #Text
	local CountDelimiter1 = #Delimiter1
	while StartIndex <= CountText do
		local Flag1 = false
		
		if CountDelimiter1 > 0 and string.sub(Text, StartIndex, StartIndex + CountDelimiter1 - 1) == Delimiter1 then
			if Flag then
				appendFrame(T, List, Matches)
				Flag = false
			end
			if not RemoveDelimiter then
				table.insert(List, Delimiter1)
			end
			StartIndex += CountDelimiter1
			Flag1 = true
		elseif RichText and string.sub(Text, StartIndex, StartIndex) == "<" then
			local FoundAt: number? = string.find(Text, ">", StartIndex, true)
			
			if FoundAt then
				local Segment = string.sub(Text, StartIndex, FoundAt)
				table.insert(List, Segment)
				local IsSegmentMatch = string.sub(Segment, 1, 2) == "</"
				local Match: string? = string.match(Segment, if IsSegmentMatch then "^<%s*/%s*([%w]+)" else "^<%s*([%w]+)")
				
				if Match then
					if IsSegmentMatch then
						removeLastMatchingTag(Matches, Match)
					elseif Match ~= "br" and string.match(Segment, "/%s*>$") == nil then
						table.insert(Matches, Match)
					end
				end
				StartIndex = FoundAt + 1
				Flag1 = true
			end
		end
		if Flag1 then continue end
		table.insert(List, (string.sub(Text, StartIndex, StartIndex)))
		Flag = true
		StartIndex += 1
	end
	appendFrame(T, List, Matches)
	return T
end

return function(p2)
	-- upvalues: ReactModule (copy), buildRevealTextFrames (copy), getRevealInterval (copy)
	local Text = p2.text
	local Delimiter = p2.delimiter
	local RemoveDelimiter = p2.removeDelimiter
	local RichText = p2.richText
	local RevealInterval: number = p2.revealInterval
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: buildRevealTextFrames (upval), Text (copy), Delimiter (copy), RichText (copy), RemoveDelimiter (copy)
		return (buildRevealTextFrames(Text, Delimiter, RichText, RemoveDelimiter))
	end, { Text, Delimiter, RichText, RemoveDelimiter })
	local RevealInterval1: number = getRevealInterval(RevealInterval)
	local UseStateResult, UseStateResult2 = ReactModule.useState(if RevealInterval1 == 0 then UseMemoResult[#UseMemoResult] else UseMemoResult[1])
	ReactModule.useEffect(function()
		-- upvalues: RevealInterval1 (copy), UseStateResult2 (copy), UseMemoResult (copy)
		local SpawnedThread = task.spawn(function()
			-- upvalues: RevealInterval1 (upval), UseStateResult2 (upval), UseMemoResult (upval)
			if RevealInterval1 == 0 then
				UseStateResult2(UseMemoResult[#UseMemoResult])
				
				return
			end
			UseStateResult2(UseMemoResult[1])
			
			for i = 2, #UseMemoResult do
				task.wait(RevealInterval1)
				UseStateResult2(UseMemoResult[i])
			end
		end)
		
		return function()
			-- upvalues: SpawnedThread (copy)
			task.cancel(SpawnedThread)
		end
	end, { UseMemoResult, RevealInterval1 })
	
	return UseStateResult
end