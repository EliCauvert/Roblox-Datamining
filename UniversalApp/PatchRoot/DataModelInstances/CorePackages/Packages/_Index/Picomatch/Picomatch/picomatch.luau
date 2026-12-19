local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local RegExpModule = require(Parent1.RegExp)
local ScanModule = require(Parent.scan)
local ParseModule = require(Parent.parse)
local UtilsModule = require(Parent.utils)
local ConstantsModule = require(Parent.constants)

local function _(p1): boolean
	-- upvalues: Array (copy)
	return typeof(p1) == "table" and not Array.isArray(p1)
end

local Callback = nil
local self = setmetatable({}, {
	__call = function(_, Glob, p1, p2)
		-- upvalues: Callback (ref)
		return Callback(Glob, p1, p2)
	end
})

Callback = function(Glob, p1, p2)
	-- upvalues: Array (copy), self (copy), Boolean (copy), Error1 (copy), UtilsModule (copy), Object (copy)
	local P7 = p2 or false
	
	if Array.isArray(Glob) then
		local MapResult = Array.map(Glob, function(p3)
			-- upvalues: self (upval), p1 (copy), P7 (copy)
			return self(p3, p1, P7)
		end)
		local Callback4 = nil
		local config = {
			__call = function(_, p3)
				-- upvalues: Callback4 (ref)
				return Callback4(p3)
			end
		}
		
		Callback4 = function(Glob)
			-- upvalues: MapResult (copy)
			local v1 = nil
			for _, value in ipairs(MapResult) do
				v1 = value(Glob)
				
				if v1 then
					return v1
				end
			end
			return false
		end
		
		return (setmetatable({}, config))
	end
	local JSBoolean = false
	local Callback4 = typeof
	Callback4 = Callback4(Glob)
	
	if Callback4 == "table" then
		Callback4 = Array
		Callback4 = Callback4.isArray
		Callback4 = Callback4(Glob)
		JSBoolean = not Callback4
	end
	if JSBoolean then
		Callback4 = Glob.tokens
		JSBoolean = Boolean.toJSBoolean(Callback4)
		
		if JSBoolean then
			Callback4 = Glob.input
			JSBoolean = Boolean.toJSBoolean(Callback4)
		end
	end
	repeat
		if Glob ~= "" then
			Callback4 = typeof
			Callback4 = Callback4(Glob)
			
			if Callback4 == "string" or JSBoolean then break end
		end
		Callback4 = error
		Callback4(Error1.new("TypeError: Expected pattern to be a non-empty string"))
	until true
	Callback4 = p1 or {}
	local IsWindows = UtilsModule.isWindows(p1)
	local CompileReResult = if JSBoolean then self.compileRe(Glob, p1) else self.makeRe(Glob, p1, false, true)
	local State = CompileReResult.state
	CompileReResult.state = nil
	local SelfResult = nil
	SelfResult = if Boolean.toJSBoolean(Callback4.ignore) then self(Callback4.ignore, Object.assign({}, p1, {
		ignore = Object.None,
		onMatch = Object.None,
		onResult = Object.None
	}), P7) else function(_): boolean
		return false
	end
	local Callback3 = nil
	local self1 = setmetatable({}, {
		__call = function(_, Input, p3)
			-- upvalues: Callback3 (ref)
			return Callback3(Input, p3)
		end
	})
	
	Callback3 = function(Input, p3)
		-- upvalues: self (upval), CompileReResult (copy), p1 (copy), Glob (copy), IsWindows (copy), State (copy), Callback4 (copy), SelfResult (ref)
		local P17 = p3 or false
		local TestResult = self.test(Input, CompileReResult, p1, { glob = Glob, posix = IsWindows })
		local IsMatch = TestResult.isMatch
		local config = {
			glob = Glob,
			state = State,
			regex = CompileReResult,
			posix = IsWindows,
			input = Input,
			output = TestResult.output,
			match = TestResult.match,
			isMatch = IsMatch
		}
		
		if typeof(Callback4.onResult) == "function" then
			Callback4.onResult(config)
		end
		if IsMatch == false then
			config.isMatch = false
			
			return if P17 then config else false
		end
		if SelfResult(Input) then
			if typeof(Callback4.onIgnore) == "function" then
				Callback4.onIgnore(config)
			end
			config.isMatch = false
			
			return if P17 then config else false
		else
			if typeof(Callback4.onMatch) == "function" then
				Callback4.onMatch(config)
			end
			return not P17 or config
		end
	end
	
	if Boolean.toJSBoolean(P7) then
		self1.state = State
	end
	return self1
end

function self.test(Input: string, CompileReResult, p3, p4)
	-- upvalues: Error1 (copy), Boolean (copy), UtilsModule (copy), self (copy)
	local P21 = p4 or {}
	local Glob = P21.glob
	local Posix = P21.posix
	
	if typeof(Input) ~= "string" then
		error(Error1.new("TypeError: Expected input to be a string"))
	end
	if Input == "" then
		return { isMatch = false, output = "" }
	end
	local P20 = p3 or {}
	local Format = if Boolean.toJSBoolean(P20.format) then P20.format elseif Boolean.toJSBoolean(Posix) then UtilsModule.toPosixSlashes else nil
	local IsInputMatch = Input == Glob
	local FormatResult = if IsInputMatch and Boolean.toJSBoolean(Format) then Format(Input) else Input
	
	if IsInputMatch == false then
		FormatResult = if Boolean.toJSBoolean(Format) then Format(Input) else Input
		IsInputMatch = FormatResult == Glob
	end
	if IsInputMatch == false or P20.capture == true then
		IsInputMatch = if P20.matchBase == true or P20.basename == true then self.matchBase(Input, CompileReResult, p3, Posix) else CompileReResult:exec(FormatResult)
	end
	return {
		isMatch = Boolean.toJSBoolean(IsInputMatch),
		match = IsInputMatch,
		output = FormatResult
	}
end

function self:matchBase(_, _, _)
	error("matchBase not implemented")
end

function self.isMatch(p3, p4, p5)
	-- upvalues: self (copy)
	return self(p4, p5)(p3)
end

function self.parse(p3, p4)
	-- upvalues: Array (copy), self (copy), ParseModule (copy), Object (copy)
	return if Array.isArray(p3) then Array.map(p3, function(p5)
		-- upvalues: self (upval), p4 (copy)
		return self.parse(p5, p4)
	end) else ParseModule(p3, Object.assign({}, p4, { fastpaths = false }))
end

function self.scan(p3, p4)
	-- upvalues: ScanModule (copy)
	return ScanModule(p3, p4)
end

function self.compileRe(State, p3, p4, p5)
	-- upvalues: Boolean (copy), self (copy)
	local P37 = p5 or false
	
	if (p4 or false) == true then
		return State.output
	end
	local P35 = p3 or {}
	local Text: string = ("%s(?:%s)%s"):format(if Boolean.toJSBoolean(P35.contains) then "" else "^", tostring(State.output), if Boolean.toJSBoolean(P35.contains) then "" else "$")
	
	if typeof(State) == "table" and State.negated == true then
		Text = ("^(?!%s).*$"):format(Text)
	end
	local Regex = self.toRegex(Text, p3)
	
	if P37 == true then
		Regex.state = State
	end
	return Regex
end

function self.makeRe(Text: string, p3, p4, p5)
	-- upvalues: Boolean (copy), Error1 (copy), ParseModule (copy), self (copy)
	local P38 = p3 or {}
	local P39 = p4 or false
	local P40 = p5 or false
	
	if not Boolean.toJSBoolean(Text) or typeof(Text) ~= "string" then
		error(Error1.new("TypeError: Expected a non-empty string"))
	end
	local config = { negated = false, fastpaths = true }
	
	if P38.fastpaths ~= false and (string.sub(Text, 1, 1) == "." or string.sub(Text, 1, 1) == "*") then
		config.output = ParseModule.fastpaths(Text, P38)
	end
	if not Boolean.toJSBoolean(config.output) then
		config = ParseModule(Text, P38)
	end
	return self.compileRe(config, P38, P39, P40)
end

function self.toRegex(p3, p4)
	-- upvalues: RegExpModule (copy), Boolean (copy)
	local Success, Result = pcall(function()
		-- upvalues: p4 (copy), RegExpModule (upval), p3 (copy), Boolean (upval)
		local P42 = p4 or {}
		
		return RegExpModule(p3, Boolean.toJSBoolean(P42.flags) and P42.flags or (if Boolean.toJSBoolean(P42.nocase) then "i" else ""))
	end)
	
	if Success then
		return Result
	end
	if p4 ~= nil and p4.debug == true then
		error(Result)
	end
	return RegExpModule("$^")
end

self.constants = ConstantsModule

return self