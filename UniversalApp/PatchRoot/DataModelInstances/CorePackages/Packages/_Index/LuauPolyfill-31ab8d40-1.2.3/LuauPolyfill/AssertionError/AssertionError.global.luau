-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.3ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CollectionsModule = require(Parent1.Collections)
local Array = CollectionsModule.Array
local Object = CollectionsModule.Object
local BooleanModule = require(Parent1.Boolean)
local StringModule = require(Parent1.String)
local _ = require(Parent1.ES7Types)
local InspectFunction = CollectionsModule.inspect
local ErrorModule = require(Parent.Error)
local InstanceOfModule = require(Parent1.InstanceOf)
local Data = {
	stderr = {
		isTTY = false,
		columns = 0,
		hasColors = function(...): boolean
			return true
		end
	}
}

function ErrorCaptureStackTrace(p1, ...)
	-- upvalues: ErrorModule (copy)
	ErrorModule.captureStackTrace(p1, ...)
end

local function removeColors(p1)
	return p1
end

local Str = ""
local Str1 = ""
local Str2 = ""
local Str3 = ""
local NotConfig = {
	deepStrictEqual = "Expected values to be strictly deep-equal:",
	strictEqual = "Expected values to be strictly equal:",
	strictEqualObject = "Expected \"actual\" to be reference-equal to \"expected\":",
	deepEqual = "Expected values to be loosely deep-equal:",
	notDeepStrictEqual = "Expected \"actual\" not to be strictly deep-equal to:",
	notStrictEqual = "Expected \"actual\" to be strictly unequal to:",
	notStrictEqualObject = "Expected \"actual\" not to be reference-equal to \"expected\":",
	notDeepEqual = "Expected \"actual\" not to be loosely deep-equal to:",
	notIdentical = "Values have same structure but are not reference-equal:",
	notDeepEqualUnequal = "Expected values not to be loosely deep-equal:"
}

local function copyError(p1)
	-- upvalues: Object (copy)
	local T = {}
	
	for _, Value in Object.keys(p1) do
		T[Value] = p1[Value]
	end
	T.message = p1.message
	
	return T
end

local function inspectValue(p2)
	-- upvalues: InspectFunction (copy)
	return InspectFunction(p2, {
		compact = false,
		customInspect = false,
		depth = 1000,
		maxArrayLength = math.huge,
		showHidden = false,
		showProxy = false,
		sorted = true,
		getters = true
	})
end

local function createErrDiff(Actual, Expected, Operator: string): string
	-- upvalues: InspectFunction (copy), StringModule (copy), BooleanModule (copy), NotConfig (copy), Data (copy), Str (ref), Str3 (ref), Array (copy), Str1 (ref), Str2 (ref)
	local Text = ""
	local Text1 = ""
	local Text2 = ""
	local Flag = false
	local InspectResult = InspectFunction(Actual, {
		compact = false,
		customInspect = false,
		depth = 1000,
		maxArrayLength = math.huge,
		showHidden = false,
		showProxy = false,
		sorted = true,
		getters = true
	})
	local List1 = StringModule.split(InspectResult, "\n")
	local List = StringModule.split(InspectFunction(Expected, {
		compact = false,
		customInspect = false,
		depth = 1000,
		maxArrayLength = math.huge,
		showHidden = false,
		showProxy = false,
		sorted = true,
		getters = true
	}), "\n")
	local Count = 0
	local Str4 = ""
	
	if Operator == "strictEqual" and (typeof(Actual) == "table" and Actual ~= nil and typeof(Expected) == "table" and Expected ~= nil or typeof(Actual) == "function" and typeof(Expected) == "function") then
		Operator = "strictEqualObject"
	end
	if #List1 == 1 and #List == 1 and List1[1] ~= List[1] then
		local Item2: string = List1[1]
		local Item3 = if BooleanModule.toJSBoolean(false) then List[1] else List[1]
		local NewLength = string.len(Item2) + string.len(Item3)
		
		if NewLength <= 12 then
			if (typeof(Actual) ~= "table" or Actual == nil) and (typeof(Expected) ~= "table" or Expected == nil) and (Actual ~= 0 or Expected ~= 0) then
				return ("%s\n\n"):format(NotConfig[Operator]) .. ("%s !== %s\n"):format(List1[1], List[1])
			end
		elseif Operator ~= "strictEqualObject" and NewLength < (if Data.stderr.isTTY then Data.stderr.columns else 80) then
			while string.sub(Item2, Count + 1, Count + 1) == string.sub(Item3, Count + 1, Count + 1) do
				Count += 1
			end
			if Count > 2 then
				Str4 = ("\n  %s^"):format(string.rep(" ", Count))
				Count = 0
			end
		end
	end
	local Item = List1[#List1]
	local Item1 = List[#List]
	while Item == Item1 do
		local Count1: number = Count
		Count += 1
		
		if Count1 < 3 then
			Text2 = ("\n  %s%s"):format(Item, Text2)
		else
			Text = Item
		end
		table.remove(List1)
		table.remove(List)
		
		if #List1 == 0 or #List == 0 then break end
		Item = List1[#List1]
		Item1 = List[#List]
	end
	local Largest = math.max(#List1, #List)
	
	if Largest == 0 then
		local List2 = StringModule.split(InspectResult, "\n")
		
		if #List2 > 50 then
			List2[47] = ("%s...%s"):format(Str, Str3)
			while #List2 > 47 do
				table.remove(List2)
			end
		end
		return ("%s\n\n"):format("Values have same structure but are not reference-equal:") .. ("%s\n"):format(Array.join(List2, "\n"))
	else
		if Count >= 5 then
			Text2 = ("\n%s...%s%s"):format(Str, Str3, Text2)
			Flag = true
		end
		if Text ~= "" then
			Text2 = ("\n  %s%s"):format(Text, Text2)
			Text = ""
		end
		local A = 0
		local Count2 = 0
		local Text3 = NotConfig[Operator] .. ("\n%s+ actual%s %s- expected%s"):format(Str1, Str3, Str2, Str3)
		local Message: string = (" %s...%s Lines skipped"):format(Str, Str3)
		local List3 = List1
		local Text4: string = ("%s+%s"):format(Str1, Str3)
		local CountList = #List
		
		if #List1 < Largest then
			List3 = List
			Text4 = ("%s-%s"):format(Str2, Str3)
			CountList = #List1
		end
		for i = 1, Largest do
			if CountList < i then
				if Count2 > 2 then
					if Count2 > 3 then
						if Count2 > 4 then
							if Count2 == 5 then
								Text1 ..= ("\n  %s"):format(List3[i - 3])
								A += 1
							else
								Text1 ..= ("\n%s...%s"):format(Str, Str3)
								Flag = true
							end
						end
						Text1 ..= ("\n  %s"):format(List3[i - 2])
						A += 1
					end
					Text1 ..= ("\n  %s"):format(List3[i - 1])
					A += 1
				end
				Count2 = 0
				
				if List3 == List1 then
					Text1 ..= ("\n%s %s"):format(Text4, List3[i])
				else
					Text ..= ("\n%s %s"):format(Text4, List3[i])
				end
				A += 1
			else
				local Item4 = List[i]
				local Item41 = List1[i]
				local Inverted: boolean = Item41 ~= Item4 and (not BooleanModule.toJSBoolean(StringModule.endsWith(Item41, ",")) or StringModule.slice(Item41, 0, -1) ~= Item4)
				
				if Inverted and StringModule.endsWith(Item4, ",") and StringModule.slice(Item4, 0, -1) == Item41 then
					Inverted = false
					Item41 ..= ","
				end
				if Inverted then
					if Count2 > 2 then
						if Count2 > 3 then
							if Count2 > 4 then
								if Count2 == 5 then
									Text1 ..= ("\n  %s"):format(List1[i - 3])
									A += 1
								else
									Text1 ..= ("\n%s...%s"):format(Str, Str3)
									Flag = true
								end
							end
							Text1 ..= ("\n  %s"):format(List1[i - 2])
							A += 1
						end
						Text1 ..= ("\n  %s"):format(List1[i - 1])
						A += 1
					end
					Count2 = 0
					Text1 ..= ("\n%s+%s %s"):format(Str1, Str3, Item41)
					Text ..= ("\n%s-%s %s"):format(Str2, Str3, Item4)
					A += 2
				else
					Text1 ..= Text
					Text = ""
					Count2 += 1
					
					if Count2 <= 2 then
						Text1 ..= ("\n  %s"):format(Item41)
						A += 1
					end
				end
			end
			if A > 50 and i < Largest - 2 then
				return ("%s%s\n%s\n%s...%s%s\n"):format(Text3, Message, Text1, Str, Str3, Text) .. ("%s...%s"):format(Str, Str3)
			end
		end
		return ("%s%s\n%s%s%s%s"):format(Text3, if Flag then Message else "", Text1, Text, Text2, Str4)
	end
end

local Meta = setmetatable({}, { __index = ErrorModule })
Meta.__index = Meta

function Meta:__tostring()
	return self:toString()
end

function Meta.new(p2)
	-- upvalues: ErrorModule (copy), Meta (copy), Data (copy), Str (ref), Str1 (ref), Str3 (ref), Str2 (ref), Array (copy), Object (copy), InstanceOfModule (copy), createErrDiff (copy), NotConfig (copy), StringModule (copy), InspectFunction (copy), BooleanModule (copy)
	local Message = p2.message
	local Operator = p2.operator
	local StackStartFn = p2.stackStartFn
	local Actual = p2.actual
	local Expected = p2.expected
	local Meta1 = nil
	
	if Message == nil then
		if Data.stderr.isTTY then
			if Data.stderr:hasColors() then
				Str = "\27[34m"
				Str1 = "\27[32m"
				Str3 = "\27[39m"
				Str2 = "\27[31m"
			else
				Str = ""
				Str1 = ""
				Str3 = ""
				Str2 = ""
			end
		end
		if typeof(Actual) == "table" and Actual ~= nil and typeof(Expected) == "table" and Expected ~= nil and Array.indexOf(Object.keys(Actual), "stack") ~= -1 and InstanceOfModule(Actual, ErrorModule) and Array.indexOf(Object.keys(Expected), "stack") ~= -1 and InstanceOfModule(Expected, ErrorModule) then
			local Actual1 = Actual
			Actual = {}
			
			for _, Value in Object.keys(Actual1) do
				Actual[Value] = Actual1[Value]
			end
			Actual.message = Actual1.message
			local Expected1 = Expected
			Expected = {}
			
			for _, Value1 in Object.keys(Expected1) do
				Expected[Value1] = Expected1[Value1]
			end
			Expected.message = Expected1.message
		end
		if Operator == "deepStrictEqual" or Operator == "strictEqual" then
			Meta1 = setmetatable(ErrorModule.new(createErrDiff(Actual, Expected, Operator)), Meta)
		elseif Operator == "notDeepStrictEqual" or Operator == "notStrictEqual" then
			local NotSetting = NotConfig[Operator]
			local List = StringModule.split(InspectFunction(Actual, {
				compact = false,
				customInspect = false,
				depth = 1000,
				maxArrayLength = math.huge,
				showHidden = false,
				showProxy = false,
				sorted = true,
				getters = true
			}), "\n")
			
			if Operator == "notStrictEqual" and (typeof(Actual) == "table" and Actual ~= nil or typeof(Actual) == "function") then
				NotSetting = "Expected \"actual\" not to be reference-equal to \"expected\":"
			end
			if #List > 50 then
				List[47] = ("%s...%s"):format(Str, Str3)
				while #List > 47 do
					table.remove(List)
				end
			end
			Meta1 = if #List == 1 then setmetatable(ErrorModule.new(("%s%s%s"):format(NotSetting, if string.len(List[1]) > 5 then "\n\n" else " ", List[1])), Meta) else setmetatable(ErrorModule.new(("%s\n\n%s\n"):format(NotSetting, Array.join(List, "\n"))), Meta)
		else
			local Message1 = InspectFunction(Actual, {
				compact = false,
				customInspect = false,
				depth = 1000,
				maxArrayLength = math.huge,
				showHidden = false,
				showProxy = false,
				sorted = true,
				getters = true
			})
			local Text = InspectFunction(Expected, {
				compact = false,
				customInspect = false,
				depth = 1000,
				maxArrayLength = math.huge,
				showHidden = false,
				showProxy = false,
				sorted = true,
				getters = true
			})
			local NotSetting1 = NotConfig[tostring(Operator)]
			
			if Operator == "notDeepEqual" and Message1 == Text then
				local Text1: string = ("%s\n\n%s"):format(NotSetting1, Message1)
				
				if string.len(Text1) > 1024 then
					Text1 = ("%s..."):format(StringModule.slice(Text1, 0, 1021))
				end
				Meta1 = setmetatable(ErrorModule.new(Text1), Meta)
			else
				if string.len(Message1) > 512 then
					Message1 = ("%s..."):format(StringModule.slice(Message1, 0, 509))
				end
				if string.len(Text) > 512 then
					Text = ("%s..."):format(StringModule.slice(Text, 0, 509))
				end
				if Operator == "deepEqual" then
					Message1 = ("%s\n\n%s\n\nshould loosely deep-equal\n\n"):format(NotSetting1, Message1)
				else
					local NotSetting = NotConfig[("%sUnequal"):format((tostring(Operator)))]
					
					if BooleanModule.toJSBoolean(NotSetting) then
						Message1 = ("%s\n\n%s\n\nshould not loosely deep-equal\n\n"):format(NotSetting, Message1)
					else
						Text = (" %s %s"):format(tostring(Operator), Text)
					end
				end
				Meta1 = setmetatable(ErrorModule.new(("%s%s"):format(Message1, Text)), Meta)
			end
		end
	else
		Meta1 = setmetatable(ErrorModule.new((tostring(Message))), Meta)
	end
	Meta1.generatedMessage = not BooleanModule.toJSBoolean(Message)
	Meta1.name = "AssertionError [ERR_ASSERTION]"
	Meta1.code = "ERR_ASSERTION"
	Meta1.actual = Actual
	Meta1.expected = Expected
	Meta1.operator = Operator
	ErrorCaptureStackTrace(Meta1, StackStartFn or Meta.new)
	Meta1.name = "AssertionError"
	
	return Meta1
end

function Meta:toString(): string
	return ("%s [%s]: %s"):format(self.name, self.code, self.message)
end

Meta.name = "AssertionError"

return { AssertionError = Meta }