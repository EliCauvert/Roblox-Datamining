local Parent = script.Parent.Parent
local _dispatchDescribe = nil
local _ = require(Parent.JestTypes)
local BindFunction = require(Parent.JestEach).bind
local JestUtilModule = require(Parent.JestUtil)
local ErrorWithStack = JestUtilModule.ErrorWithStack
local ConvertDescriptorToStringFunction = JestUtilModule.convertDescriptorToString
local IsPromiseFunction = JestUtilModule.isPromise
local DispatchSyncFunction = require(script.state).dispatchSync
local StateModule = require(script.state)
local CircusModule = {
	setState = StateModule.setState,
	getState = StateModule.getState,
	resetState = StateModule.resetState,
	run = require(script.run).default
}
local _ = require(Parent.LuauPolyfill)
local v1 = nil
v1 = setmetatable({}, {
	__call = function(_, p1, p2)
		-- upvalues: _dispatchDescribe (ref), v1 (ref)
		return _dispatchDescribe(p2, p1, v1)
	end
})
local Only = nil
Only = setmetatable({}, {
	__call = function(_, p1, p2)
		-- upvalues: _dispatchDescribe (ref), Only (ref)
		return _dispatchDescribe(p2, p1, Only, "only")
	end
})
local Skip = nil
Skip = setmetatable({}, {
	__call = function(_, p1, p2)
		-- upvalues: _dispatchDescribe (ref), Skip (ref)
		return _dispatchDescribe(p2, p1, Skip, "skip")
	end
})
v1.each = BindFunction(v1, false)
Only.each = BindFunction(Only, false)
Skip.each = BindFunction(Skip, false)
v1.only = Only
v1.skip = Skip
local Describe = v1

_dispatchDescribe = function(Callback, BlockName, p1, Mode)
	-- upvalues: ErrorWithStack (copy), ConvertDescriptorToStringFunction (copy), DispatchSyncFunction (copy), IsPromiseFunction (copy)
	local NewErrorWithStack = ErrorWithStack.new(nil, p1)
	
	if Callback == nil then
		NewErrorWithStack.message = "Missing second argument. It must be a callback function."
		error(NewErrorWithStack)
	end
	if typeof(Callback) ~= "function" then
		NewErrorWithStack.message = ("Invalid second argument, %s. It must be a callback function."):format(Callback)
		error(NewErrorWithStack)
	end
	local _, Result, Result3 = xpcall(function()
		-- upvalues: BlockName (ref), ConvertDescriptorToStringFunction (upval)
		BlockName = ConvertDescriptorToStringFunction(BlockName)
	end, function(Err)
		-- upvalues: NewErrorWithStack (copy)
		NewErrorWithStack.message = Err.message
		error(NewErrorWithStack)
	end)
	
	if Result3 then
		return Result
	end
	DispatchSyncFunction({
		name = "start_describe_definition",
		asyncError = NewErrorWithStack,
		blockName = BlockName,
		mode = Mode
	})
	local CallbackResult = Callback()
	
	if IsPromiseFunction(CallbackResult) then
		error(ErrorWithStack.new("Returning a Promise from \"describe\" is not supported. Tests must be defined synchronously.", p1))
	elseif CallbackResult ~= nil then
		error(ErrorWithStack.new("A \"describe\" callback must not return a value.", p1))
	end
	DispatchSyncFunction({
		name = "finish_describe_definition",
		blockName = BlockName,
		mode = Mode
	})
end

local function _addHook(Fn, HookType, AfterAll, Timeout)
	-- upvalues: ErrorWithStack (copy), DispatchSyncFunction (copy)
	local NewErrorWithStack = ErrorWithStack.new(nil, AfterAll)
	
	if typeof(Fn) ~= "function" then
		NewErrorWithStack.message = "Invalid first argument. It must be a callback function."
		error(NewErrorWithStack)
	end
	DispatchSyncFunction({
		name = "add_hook",
		asyncError = NewErrorWithStack,
		fn = Fn,
		hookType = HookType,
		timeout = Timeout
	})
end

local _ = nil

local function beforeEach(Fn, Timeout)
	-- upvalues: _addHook (copy), beforeEach (ref)
	return _addHook(Fn, "beforeEach", beforeEach, Timeout)
end

local _ = nil

local function beforeAll(Fn, Timeout)
	-- upvalues: _addHook (copy), beforeAll (ref)
	return _addHook(Fn, "beforeAll", beforeAll, Timeout)
end

local _ = nil

local function afterEach(Fn, Timeout)
	-- upvalues: _addHook (copy), afterEach (ref)
	return _addHook(Fn, "afterEach", afterEach, Timeout)
end

local _ = nil

local function afterAll(Fn, Timeout)
	-- upvalues: _addHook (copy), afterAll (ref)
	return _addHook(Fn, "afterAll", afterAll, Timeout)
end

local _addTest = nil
local v2 = nil
v2 = setmetatable({}, {
	__call = function(_, TestName, Fn, Timeout)
		-- upvalues: _addTest (ref), v2 (ref)
		return _addTest(TestName, nil, Fn, v2, Timeout)
	end
})
local Skip1 = nil
Skip1 = setmetatable({}, {
	__call = function(_, TestName, Fn, Timeout)
		-- upvalues: _addTest (ref), Skip1 (ref)
		return _addTest(TestName, "skip", Fn, Skip1, Timeout)
	end
})
local self = setmetatable({}, {
	__call = function(_, TestName, Fn, Timeout)
		-- upvalues: _addTest (ref), v2 (ref)
		return _addTest(TestName, "only", Fn, v2.only, Timeout)
	end
})

local function _(Mode)
	-- upvalues: _addTest (ref)
	local function failing(TestName, Fn, Timeout)
		-- upvalues: _addTest (upval), Mode (copy), failing (copy)
		return _addTest(TestName, Mode, Fn, failing, Timeout, true)
	end
	
	return failing
end

function v2.todo(TestName, ...)
	-- upvalues: ErrorWithStack (copy), v2 (ref), _addTest (ref)
	if #{ ... } > 0 or typeof(TestName) ~= "string" then
		error(ErrorWithStack.new("Todo must be called with only a description.", v2.todo))
	end
	return _addTest(TestName, "todo", function() end, v2.todo)
end

_addTest = function(TestName, Mode, Fn, Only, Timeout, p1)
	-- upvalues: ErrorWithStack (copy), ConvertDescriptorToStringFunction (copy), DispatchSyncFunction (copy)
	local NewResult = ErrorWithStack.new(nil, Only)
	local Flag = false
	local _, Result, Result3 = xpcall(function()
		-- upvalues: TestName (ref), ConvertDescriptorToStringFunction (upval)
		TestName = ConvertDescriptorToStringFunction(TestName)
	end, function(Err)
		-- upvalues: NewResult (copy), Flag (ref)
		NewResult.message = Err.message
		Flag = true
	end)
	
	if Result3 then
		return Result
	end
	if Flag then
		error(NewResult)
	end
	if Fn == nil then
		NewResult.message = "Missing second argument. It must be a callback function. Perhaps you want to use `test.todo` for a test placeholder."
		error(NewResult)
	end
	if typeof(Fn) ~= "function" then
		NewResult.message = ("Invalid second argument, %s. It must be a callback function."):format((tostring(Fn)))
		error(NewResult)
	end
	return DispatchSyncFunction({
		name = "add_test",
		asyncError = NewResult,
		fn = Fn,
		failing = p1 ~= nil and p1,
		mode = Mode,
		testName = TestName,
		timeout = Timeout
	})
end

v2.each = BindFunction(v2)
self.each = BindFunction(self)
Skip1.each = BindFunction(Skip1)
local Mode = "only"

local function failing(TestName, Fn, Timeout)
	-- upvalues: _addTest (ref), Mode (copy), failing (copy)
	return _addTest(TestName, Mode, Fn, failing, Timeout, true)
end

self.failing = failing
local Mode1 = "skip"

local function failing1(TestName, Fn, Timeout)
	-- upvalues: _addTest (ref), Mode1 (copy), failing1 (copy)
	return _addTest(TestName, Mode1, Fn, failing1, Timeout, true)
end

Skip1.failing = failing1
local Mode2 = nil

local function failing2(TestName, Fn, Timeout)
	-- upvalues: _addTest (ref), Mode2 (copy), failing2 (copy)
	return _addTest(TestName, Mode2, Fn, failing2, Timeout, true)
end

v2.failing = failing2
v2.only = self
v2.skip = Skip1
local It = v2
CircusModule.afterAll = afterAll
CircusModule.afterEach = afterEach
CircusModule.beforeAll = beforeAll
CircusModule.beforeEach = beforeEach
CircusModule.describe = Describe
CircusModule.it = It
CircusModule.test = It
CircusModule.default = {
	afterAll = afterAll,
	afterEach = afterEach,
	beforeAll = beforeAll,
	beforeEach = beforeEach,
	describe = Describe,
	it = It,
	test = It
}

return CircusModule