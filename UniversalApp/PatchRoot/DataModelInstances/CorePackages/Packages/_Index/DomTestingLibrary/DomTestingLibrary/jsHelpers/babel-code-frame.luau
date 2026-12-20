local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local String1 = LuauPolyfillModule.String
local Console = LuauPolyfillModule.console

local function v8(...)
	-- upvalues: Parent (copy)
	return require(Parent.Chalk)
end

local Flag = false

local function _(p1)
	return {
		gutter = p1.grey,
		marker = p1.red.bold,
		message = p1.red.bold
	}
end

local list = {
	"\r\n",
	"\n",
	"\r",
	"\2028",
	"\2029"
}

local function getMarkerLines(p1, SplitResult, p2)
	-- upvalues: Object (copy)
	local AssignResult = Object.assign({}, { column = 1, line = 0 }, p1.start)
	local AssignResult1 = Object.assign({}, AssignResult, p1["end"])
	local T = if p2 then p2 else {}
	local LinesAbove = if T.linesAbove == nil then 2 else T.linesAbove
	local LinesBelow = if T.linesBelow == nil then 3 else T.linesBelow
	local Line: number = AssignResult.line
	local Column: number = AssignResult.column
	local Line1: number = AssignResult1.line
	local Column1: number = AssignResult1.column
	local Largest = math.max(Line - LinesAbove, 1)
	local Smallest = math.min(if #SplitResult == 0 then 1 else #SplitResult, Line1 + LinesBelow)
	
	if Line == 0 then
		Largest = 1
	end
	if Line1 == 0 then
		Smallest = if #SplitResult == 0 then 1 else #SplitResult
	end
	local LineDelta = Line1 - Line
	local MarkerLines = {}
	
	if LineDelta > 0 then
		for i = 0, LineDelta do
			local NewI = i + Line
			
			if Column <= 1 then
				MarkerLines[NewI] = true
				continue
			end
			if i == 0 then
				MarkerLines[NewI] = { Column, #SplitResult[NewI] - Column + 1 }
			elseif i == LineDelta then
				MarkerLines[NewI] = { 1, Column1 }
			else
				MarkerLines[NewI] = { 1, #SplitResult[NewI] }
			end
		end
	elseif Column == Column1 then
		if Column > 1 then
			MarkerLines[Line] = { Column, 1 }
		else
			MarkerLines[Line] = true
		end
	else
		MarkerLines[Line] = { Column, Column1 - Column }
	end
	return {
		start = Largest,
		["end"] = Smallest,
		markerLines = MarkerLines
	}
end

local function codeFrameColumns(p3, p4, p5)
	-- upvalues: v8 (copy), String1 (copy), list (copy), getMarkerLines (copy), Boolean (copy), Array (copy)
	local T = if p5 then p5 else {}
	local v1 = v8(T)
	local config = {
		gutter = v1.grey,
		marker = v1.red.bold,
		message = v1.red.bold
	}
	
	local function _(_, p6)
		return p6
	end
	
	local MarkerLines = getMarkerLines(p4, String1.split(p3, list), T)
	local Start = MarkerLines.start
	local End: number = MarkerLines["end"]
	local MarkerLines1 = MarkerLines.markerLines
	local IsNumber = if Boolean.toJSBoolean(p4.start) then typeof(p4.start.column) == "number" else p4.start
	local Count = #tostring(End)
	local v2 = Array.join(Array.map(Array.slice(String1.split(p3, list, End), Start, End + 1), function(Text: string, p6)
		-- upvalues: Start (copy), Count (copy), MarkerLines1 (copy), Boolean (upval), Array (upval), config (copy), T (copy)
		local StartDelta = Start + p6 - 1
		local Text1: string = (" %s |"):format((string.sub((" %s"):format((tostring(StartDelta))), -Count)))
		local MarkerLine = MarkerLines1[StartDelta]
		local Inverted = not Boolean.toJSBoolean(MarkerLines1[StartDelta + 1])
		
		if not Boolean.toJSBoolean(MarkerLine) then
			local _ = config.gutter
			
			return (" %s%s"):format(Text1, if #Text > 0 then (" %s"):format(Text) else "")
		end
		local JoinResult = ""
		
		if Array.isArray(MarkerLine) then
			local _ = config.gutter
			local _ = config.marker
			JoinResult = Array.join({
				"\n ",
				({ Text1:gsub("%d", " ") })[1],
				" ",
				string.sub(Text, 1, (math.max(MarkerLine[1] - 1, 0))):gsub("[^\t]", " "),
				("^"):rep(if MarkerLine[2] > 1 then MarkerLine[2] else 1)
			}, "")
			
			if Inverted and Boolean.toJSBoolean(T.message) then
				local _ = config.message
				JoinResult ..= " " .. T.message
			end
		end
		local _ = config.marker
		local _ = config.gutter
		
		return Array.join({
			">",
			Text1,
			if #Text > 0 then (" %s"):format(Text) else "",
			JoinResult
		}, "")
	end), "\n")
	
	if Boolean.toJSBoolean(T.message) and not IsNumber then
		v2 = ("%s%s\n%s"):format((" "):rep(Count + 1), tostring(T.message), v2)
	end
	return v2
end

return {
	codeFrameColumns = codeFrameColumns,
	default = function(p3, Line, p4, p5)
		-- upvalues: Flag (ref), Error (copy), Console (copy), codeFrameColumns (copy)
		if p5 == nil then
			p5 = {}
		end
		if not Flag then
			Flag = true
			Error.new("Passing lineNumber and colNumber is deprecated to @babel/code-frame. Please use `codeFrameColumns`.").name = "DeprecationWarning"
			Console.warn(Error.new("Passing lineNumber and colNumber is deprecated to @babel/code-frame. Please use `codeFrameColumns`."))
		end
		return codeFrameColumns(p3, { start = { column = math.max(p4 or 1, 1), line = Line } }, p5)
	end
}