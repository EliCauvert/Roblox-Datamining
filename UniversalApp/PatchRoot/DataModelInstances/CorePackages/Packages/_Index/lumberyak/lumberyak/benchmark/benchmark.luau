-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local LoggerModule = require(game.LoadedCode.Packages.Lumberyak.Logger)

local function timeit(Callback, Callback1: (any) -> ()): number
	local CallbackResult = Callback()
	local CurrentTime = tick()
	
	for _ = 1, 2000000 do
		Callback1(CallbackResult)
	end
	return (tick() - CurrentTime) / 2000000
end

local function callSimple(p1)
	p1:info("foo")
end

local function callInterp(p1)
	p1:info("foo {}", 2)
end

local function simple()
	-- upvalues: LoggerModule (copy)
	local NewNumber = 0
	local Data = {
		maxLevel = LoggerModule.Levels.Info,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local NewLogger = LoggerModule.new()
	NewLogger:setContext({ number = 1 })
	NewLogger:addSink(Data)
	
	return NewLogger
end

local function empty()
	return { info = function() end }
end

local function off()
	-- upvalues: LoggerModule (copy)
	local NewNumber = 0
	local Data = {
		maxLevel = LoggerModule.Levels.Error,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local NewLogger = LoggerModule.new()
	NewLogger:setContext({ number = 1 })
	NewLogger:addSink(Data)
	
	return NewLogger
end

local function short()
	-- upvalues: LoggerModule (copy)
	local NewNumber = 0
	local Data = {
		maxLevel = LoggerModule.Levels.Info,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local NewLogger = LoggerModule.new()
	local NewResult = NewLogger:new()
	NewLogger:setContext({ number = 1 })
	NewLogger:addSink(Data)
	
	return NewResult
end

local function long()
	-- upvalues: LoggerModule (copy)
	local NewNumber = 0
	local Data = {
		maxLevel = LoggerModule.Levels.Info,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local NewLogger = LoggerModule.new()
	NewLogger:setContext({ number = 1 })
	NewLogger:addSink(Data)
	
	return (NewLogger:new():new():new():new())
end

local function many()
	-- upvalues: LoggerModule (copy)
	local NewNumber = 0
	local Data = {
		maxLevel = LoggerModule.Levels.Error,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local Data1 = {
		maxLevel = LoggerModule.Levels.Warning,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local Data2 = {
		maxLevel = LoggerModule.Levels.Info,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local Data3 = {
		maxLevel = LoggerModule.Levels.Debug,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local Data4 = {
		maxLevel = LoggerModule.Levels.Trace,
		log = function(_, _, p1)
			-- upvalues: NewNumber (ref)
			NewNumber += p1.number
		end
	}
	local NewLogger = LoggerModule.new()
	NewLogger:setContext({ number = 1 })
	NewLogger:addSink(Data)
	NewLogger:addSink(Data1)
	NewLogger:addSink(Data2)
	NewLogger:addSink(Data3)
	NewLogger:addSink(Data4)
	
	return NewLogger
end

local TimeitResult: number = timeit(empty, callSimple)
local TimeitResult1: number = timeit(empty, callInterp)
local Map = {
	["Log level off"] = off,
	["Simple logger"] = simple,
	["Short chain"] = short,
	["Long chain"] = long,
	["Many sinks"] = many
}

local function fmt(Text, Text1, p1) --[[ Line: 148 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TimeitResult (copy)
	print(string.format("%-40s %0.3e [%0.4fx]", Text .. " - " .. Text1, p1, p1 / TimeitResult))
end

print(string.format("%-40s %0.3e [%0.4fx]", "Empty function - Simple", TimeitResult, TimeitResult / TimeitResult))
print(string.format("%-40s %0.3e [%0.4fx]", "Empty function - Interpolation", TimeitResult1, TimeitResult1 / TimeitResult))

for i, Value in pairs(Map) do
	fmt(i, "Simple", (timeit(Value, callSimple)))
	fmt(i, "Interpolation", (timeit(Value, callInterp)))
end