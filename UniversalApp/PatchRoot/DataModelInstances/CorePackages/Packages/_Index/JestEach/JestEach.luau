local Parent = script.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local _ = require(Parent.JestTypes)
local DefaultFunction = require(script.bind).default

local function install(p1, p2, ...)
	-- upvalues: Array (copy), Boolean (copy), Error1 (copy), DefaultFunction (copy)
	local List = if select("#", ...) > 0 then { ... } else {}
	local JSBoolean = Array.isArray(p2) and Boolean.toJSBoolean(p2.raw)
	
	if #List ~= 0 and not JSBoolean then
		error(Error1.new("`.each` must only be called with an Array or Tagged Template Literal."))
	end
	local self = setmetatable({}, {
		__call = function(_, p3, p4, p5)
			-- upvalues: DefaultFunction (upval), p1 (copy), p2 (copy), List (copy)
			return DefaultFunction(p1.test)(p2, table.unpack(List))(p3, p4, p5)
		end
	})
	self.skip = DefaultFunction(if p1.test then p1.test.skip else nil)(p2, table.unpack(List))
	self.only = DefaultFunction(if p1.test then p1.test.only else nil)(p2, table.unpack(List))
	local self1 = setmetatable({}, {
		__call = function(_, p3, p4, p5)
			-- upvalues: DefaultFunction (upval), p1 (copy), p2 (copy), List (copy)
			return DefaultFunction(p1.it)(p2, table.unpack(List))(p3, p4, p5)
		end
	})
	self1.skip = DefaultFunction(if p1.it then p1.it.skip else nil)(p2, table.unpack(List))
	self1.only = DefaultFunction(if p1.it then p1.it.only else nil)(p2, table.unpack(List))
	local Xit = DefaultFunction(p1.xit)(p2, table.unpack(List))
	local Fit = DefaultFunction(p1.fit)(p2, table.unpack(List))
	local Xtest = DefaultFunction(p1.xtest)(p2, table.unpack(List))
	local self2 = setmetatable({}, {
		__call = function(_, p3, p4, p5)
			-- upvalues: DefaultFunction (upval), p1 (copy), p2 (copy), List (copy)
			return DefaultFunction(p1.describe, false)(p2, table.unpack(List))(p3, p4, p5)
		end
	})
	self2.skip = DefaultFunction(if p1.describe then p1.describe.skip else nil, false)(p2, table.unpack(List))
	self2.only = DefaultFunction(if p1.describe then p1.describe.only else nil, false)(p2, table.unpack(List))
	
	return {
		describe = self2,
		fdescribe = DefaultFunction(p1.fdescribe, false)(p2, table.unpack(List)),
		fit = Fit,
		it = self1,
		test = self,
		xdescribe = DefaultFunction(p1.xdescribe, false)(p2, table.unpack(List)),
		xit = Xit,
		xtest = Xtest,
		describeSKIP = DefaultFunction(p1.describeSKIP, false)(p2, table.unpack(List)),
		describeFOCUS = DefaultFunction(p1.describeFOCUS, false)(p2, table.unpack(List)),
		itSKIP = DefaultFunction(p1.itSKIP)(p2, table.unpack(List)),
		itFOCUS = DefaultFunction(p1.itFOCUS)(p2, table.unpack(List)),
		testSKIP = DefaultFunction(p1.testSKIP)(p2, table.unpack(List)),
		testFOCUS = DefaultFunction(p1.testFOCUS)(p2, table.unpack(List))
	}
end

local function maybeHandleTemplateString(Text: string)
	if typeof(Text) ~= "string" then
		return Text
	end
	local List = {}
	local List1 = {}
	local StartIndex = 1
	local EndIndex = 1
	local Flag = false
	
	for i = 1, #Text do
		local Segment = string.sub(Text, i, i)
		local Segment1 = if i < #Text then string.sub(Text, i + 1, i + 1) else nil
		
		if i == #Text then
			if Flag then
				error("expression not closed")
			end
			table.insert(List, (string.sub(Text, StartIndex)))
		else
			if Flag or Segment ~= "$" then
				if Flag and Segment == "}" then
					local Segment2 = string.sub(Text, EndIndex + 3, i - 1)
					table.insert(List, (string.sub(Text, StartIndex, EndIndex)))
					table.insert(List1, Segment2)
					StartIndex = i + 1
					Flag = false
				end
			elseif Segment1 == "{" then
				Flag = true
				EndIndex = i - 1
			end
		end
	end
	return (setmetatable(List, { __index = { raw = Text } }))
end

return {
	bind = DefaultFunction,
	default = function(p1)
		-- upvalues: Array (copy), Object (copy), install (copy), maybeHandleTemplateString (copy)
		local T = if p1 == nil then {} else p1
		Array.forEach(Object.keys(T), function(Key)
			-- upvalues: T (copy)
			local Entry = T[Key]
			T[Key] = if typeof(Entry) == "function" then setmetatable({}, {
				__call = function(_, ...)
					-- upvalues: Entry (copy)
					return Entry(...)
				end
			}) else Entry
		end)
		
		return (setmetatable({
			withGlobal = function(p2)
				-- upvalues: install (upval), maybeHandleTemplateString (upval)
				return function(p3, ...)
					-- upvalues: install (upval), p2 (copy), maybeHandleTemplateString (upval)
					return install(p2, maybeHandleTemplateString(p3), ...)
				end
			end
		}, {
			__call = function(_, p2, ...)
				-- upvalues: install (upval), T (copy), maybeHandleTemplateString (upval)
				return install(T, maybeHandleTemplateString(p2), ...)
			end
		}))
	end,
	NIL = require(script.nilPlaceholder)
}