-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local Module = {}
local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local InvariantModule = require(Parent.jsutils.invariant)
local InvariantError = InvariantModule.InvariantError
local Invariant = InvariantModule.invariant
local Observable = require(Parent.utilities).Observable
local _ = require(script.Parent.types)
local UtilsModule = require(script.Parent.Parent.utils)
local ValidateOperationFunction = UtilsModule.validateOperation
local CreateOperationFunction = UtilsModule.createOperation
local TransformOperationFunction = UtilsModule.transformOperation
local Module1 = {}
Module1.__index = Module1

local function passthrough(_, p1, Callback)
	-- upvalues: Boolean (copy), Observable (copy)
	if Boolean.toJSBoolean(Callback) then
		return (Callback(p1))
	else
		return Observable.of()
	end
end

local function toLink(Request)
	-- upvalues: Module1 (copy)
	if typeof(Request) == "function" then
		return Module1.new(Request)
	else
		return Request
	end
end

local function isTerminating(p1): boolean
	local DebugInfo, _ = debug.info(p1.request, "a")
	
	return DebugInfo <= 2
end

local Meta = setmetatable({}, { __index = Error1 })
Meta.__index = Meta

function Meta.new(p1, Link)
	-- upvalues: Error1 (copy), Meta (copy)
	local NewError = Error1.new(p1)
	NewError.link = Link
	
	return (setmetatable(NewError, Meta))
end

function Module1.empty()
	-- upvalues: Module1 (copy), Observable (copy)
	return Module1.new(function(_)
		-- upvalues: Observable (upval)
		return Observable.of()
	end)
end

function Module1.from(p1)
	-- upvalues: Module1 (copy), Array (copy), toLink (copy)
	if #p1 == 0 then
		return Module1.empty()
	else
		return (Array.reduce(Array.map(p1, toLink, nil), function(p2, p3)
			return p2:concat(p3)
		end))
	end
end

function Module1.split_(Callback, Request, Request1)
	-- upvalues: Module1 (copy), Boolean (copy), passthrough (copy), Observable (copy)
	local NewModule = if typeof(Request) == "function" then Module1.new(Request) else Request
	local _ = nil
	local NewModule2 = nil
	
	if Boolean.toJSBoolean(Request1) and Request1 ~= nil then
		NewModule2 = if typeof(Request1) == "function" then Module1.new(Request1) else Request1
	else
		local NewModule1 = Module1.new(passthrough)
		NewModule2 = if typeof(NewModule1) == "function" then Module1.new(NewModule1) else NewModule1
	end
	local DebugInfo, _ = debug.info(NewModule.request, "a")
	
	if DebugInfo <= 2 then
		local DebugInfo1, _ = debug.info(NewModule2.request, "a")
		
		if DebugInfo1 <= 2 then
			return Module1.new(function(_, p1)
				-- upvalues: Callback (copy), NewModule (copy), Boolean (upval), Observable (upval), NewModule2 (ref)
				if Callback(p1) then
					local RequestResult = NewModule:request(p1)
					
					return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
				else
					local RequestResult = NewModule2:request(p1)
					
					return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
				end
			end)
		end
	end
	return Module1.new(function(_, p1, p2)
		-- upvalues: Callback (copy), NewModule (copy), Boolean (upval), Observable (upval), NewModule2 (ref)
		if Callback(p1) then
			local RequestResult = NewModule:request(p1, p2)
			
			return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
		else
			local RequestResult = NewModule2:request(p1, p2)
			
			return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
		end
	end)
end

function Module1:execute(p1)
	-- upvalues: CreateOperationFunction (copy), TransformOperationFunction (copy), ValidateOperationFunction (copy), Boolean (copy), Observable (copy)
	local RequestResult = self:request(CreateOperationFunction(p1.context, TransformOperationFunction(ValidateOperationFunction(p1))))
	
	return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
end

function Module1.concat_(Request, Request1)
	-- upvalues: Module1 (copy), Invariant (copy), Meta (copy), Boolean (copy), Observable (copy)
	local NewModule = if typeof(Request) == "function" then Module1.new(Request) else Request
	local DebugInfo, _ = debug.info(NewModule.request, "a")
	
	if DebugInfo <= 2 then
		Invariant.warn(Meta.new("You are calling concat on a terminating link, which will have no effect", NewModule))
		
		return NewModule
	end
	local NewModule1 = if typeof(Request1) == "function" then Module1.new(Request1) else Request1
	local DebugInfo1, _ = debug.info(NewModule1.request, "a")
	
	if DebugInfo1 <= 2 then
		return Module1.new(function(_, p1)
			-- upvalues: NewModule (copy), NewModule1 (copy), Boolean (upval), Observable (upval)
			local RequestResult = NewModule:request(p1, function(p2)
				-- upvalues: NewModule1 (upval), Boolean (upval), Observable (upval)
				local RequestResult = NewModule1:request(p2)
				
				return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
			end)
			
			return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
		end)
	else
		return Module1.new(function(_, p1, p2)
			-- upvalues: NewModule (copy), NewModule1 (copy), Boolean (upval), Observable (upval)
			local RequestResult = NewModule:request(p1, function(p3)
				-- upvalues: NewModule1 (upval), p2 (copy), Boolean (upval), Observable (upval)
				local RequestResult = NewModule1:request(p3, p2)
				
				return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
			end)
			
			return Boolean.toJSBoolean(RequestResult) and RequestResult or Observable.of()
		end)
	end
end

function Module1.new(Request)
	-- upvalues: Boolean (copy), Module1 (copy)
	local T = {}
	
	if Boolean.toJSBoolean(Request) then
		T.request = Request
	end
	return (setmetatable(T, Module1))
end

function Module1:split(p1, p2, p3)
	-- upvalues: Module1 (copy), Boolean (copy), passthrough (copy)
	return self:concat(Module1.split_(p1, p2, Boolean.toJSBoolean(p3) and p3 or Module1.new(passthrough)))
end

function Module1.concat(p1, Split_Result)
	-- upvalues: Module1 (copy)
	return Module1.concat_(p1, Split_Result)
end

function Module1:request(_, _)
	-- upvalues: InvariantError (copy)
	error(InvariantError.new("request is not implemented"))
end

function Module1:onError(p1, p2): boolean?
	-- upvalues: Boolean (copy)
	if not Boolean.toJSBoolean(p2) or p2 == nil or not Boolean.toJSBoolean(p2.error) then
		error(p1)
		
		return
	end
	p2:error(p1)
	
	return false
end

function Module1:setOnError(OnError)
	self.onError = OnError
	
	return self
end

Module.ApolloLink = Module1

return Module