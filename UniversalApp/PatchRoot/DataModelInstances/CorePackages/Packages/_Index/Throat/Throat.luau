local Parent = script.Parent
local PromiseModule = require(Parent.Promise)
local Error1 = require(Parent.JestTypes).Error
local Module = {}
local v1 = nil

local function _(p1): boolean
	return typeof(p1) == "function" or typeof(p1) == "table" and typeof((getmetatable(p1))) == "table" and typeof(getmetatable(p1).__call) == "function"
end

local function throatInternal(Value: number)
	-- upvalues: v1 (ref), PromiseModule (copy), Module (copy)
	local RunDelayed = nil
	local OnFulfill = nil
	local Callback = nil
	local Callback1 = nil
	local NewResult = v1.new()
	local Bits = bit32.bor(Value, 0)
	
	local function run(Callback1, Args)
		-- upvalues: Bits (ref), PromiseModule (upval), OnFulfill (ref), Callback (ref), NewResult (copy), Module (upval), RunDelayed (ref)
		if bit32.bor(Bits, 0) == 0 then
			return PromiseModule.new(function(Resolve)
				-- upvalues: NewResult (upval), Module (upval), Callback1 (copy), Args (copy)
				NewResult:push(Module.new(Resolve, Callback1, Args))
			end):andThen(RunDelayed)
		else
			Bits = bit32.bor(Bits, 0) - 1
			
			return PromiseModule.new(function(Callback: (any) -> ())
				-- upvalues: Callback1 (copy), Args (copy)
				Callback(Callback1(table.unpack(Args)))
			end):andThen(OnFulfill, Callback)
		end
	end
	
	RunDelayed = function(Result)
		-- upvalues: PromiseModule (upval), OnFulfill (ref), Callback (ref)
		local Success, Result1, Result3 = pcall(function()
			-- upvalues: PromiseModule (upval), Result (copy), OnFulfill (upval), Callback (upval)
			return PromiseModule.resolve(Result.fn(table.unpack(Result.args))):andThen(OnFulfill, Callback), true
		end)
		
		if not Success then
			Callback(Result1)
		end
		if not Result3 then return end
		return Result1
	end
	
	OnFulfill = function(Result)
		-- upvalues: Callback1 (ref)
		Callback1()
		
		return Result
	end
	
	Callback = function(p1)
		-- upvalues: Callback1 (ref)
		Callback1()
		error(p1)
	end
	
	Callback1 = function()
		-- upvalues: NewResult (copy), Bits (ref)
		local ShiftResult = NewResult:shift()
		
		if ShiftResult == nil then
			Bits = bit32.bor(Bits, 0) + 1
			
			return
		else
			ShiftResult:resolve(ShiftResult)
		end
	end
	
	return run
end

local _ = function(Value: number, p1)
	-- upvalues: throatInternal (copy)
	local ThroatInternalResult = throatInternal((bit32.bor(Value, 0)))
	
	return function(...)
		-- upvalues: ThroatInternalResult (copy), p1 (copy)
		local list = { ... }
		local t = {}
		
		for i = 0, #list - 1 do
			t[i + 1] = list[i + 1]
		end
		return ThroatInternalResult(p1, t)
	end
end

local _ = function(Value: number)
	-- upvalues: throatInternal (copy), Error1 (copy)
	local ThroatInternalResult = throatInternal((bit32.bor(Value, 0)))
	
	return function(p2, ...)
		-- upvalues: Error1 (upval), ThroatInternalResult (copy)
		local list = { p2, ... }
		
		if typeof(p2) ~= "function" and (typeof(p2) ~= "table" or (typeof((getmetatable(p2))) ~= "table" or typeof(getmetatable(p2).__call) ~= "function")) then
			error(Error1.new("Expected throat fn to be a function but got " .. tostring((typeof(p2)))))
		end
		local t = {}
		
		for i = 1, #list - 1 do
			t[i] = list[i + 1]
		end
		return ThroatInternalResult(p2, t)
	end
end

local function throat(Value: number, p2: number)
	-- upvalues: Error1 (copy), throatInternal (copy)
	if typeof(Value) == "function" or typeof(Value) == "table" and (typeof((getmetatable(Value))) == "table" and typeof(getmetatable(Value).__call) == "function") then
		local v2: number = p2
		p2 = Value
		Value = v2
	end
	if typeof(Value) ~= "number" then
		error(Error1.new("Expected throat size to be a number but got " .. tostring((typeof(Value)))))
	end
	if p2 ~= nil and (typeof(p2) ~= "function" and (typeof(p2) ~= "table" or (typeof((getmetatable(p2))) ~= "table" or typeof(getmetatable(p2).__call) ~= "function"))) then
		error(Error1.new("Expected throat fn to be a function but got " .. tostring((typeof(p2)))))
	end
	if p2 == nil or typeof(p2) ~= "function" and (typeof(p2) ~= "table" or (typeof((getmetatable(p2))) ~= "table" or typeof(getmetatable(p2).__call) ~= "function")) then
		local ThroatInternalResult = throatInternal((bit32.bor(bit32.bor(Value, 0), 0)))
		
		return function(p3, ...)
			-- upvalues: Error1 (upval), ThroatInternalResult (copy)
			local list = { p3, ... }
			
			if typeof(p3) ~= "function" and (typeof(p3) ~= "table" or (typeof((getmetatable(p3))) ~= "table" or typeof(getmetatable(p3).__call) ~= "function")) then
				error(Error1.new("Expected throat fn to be a function but got " .. tostring((typeof(p3)))))
			end
			local t = {}
			
			for i = 1, #list - 1 do
				t[i] = list[i + 1]
			end
			return ThroatInternalResult(p3, t)
		end
	else
		local ThroatInternalResult1 = throatInternal((bit32.bor(bit32.bor(Value, 0), 0)))
		
		return function(...)
			-- upvalues: ThroatInternalResult1 (copy), p2 (copy)
			local list = { ... }
			local t = {}
			
			for i = 0, #list - 1 do
				t[i + 1] = list[i + 1]
			end
			return ThroatInternalResult1(p2, t)
		end
	end
end

Module.__index = Module

function Module.new(Resolve, Fn, Args)
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	self.resolve = Resolve
	self.fn = Fn
	self.args = Args
	
	return self
end

local Module1 = {}
Module1.__index = Module1

function Module1.new()
	-- upvalues: Module1 (copy)
	local self = setmetatable({}, Module1)
	self._s1 = {}
	self._s2 = {}
	self._pushBlock = {}
	self._shiftBlock = self._pushBlock
	self._pushIndex = 0
	self._shiftIndex = 0
	
	return self
end

function Module1:push(NewResult)
	if self._pushIndex == 64 then
		self._pushIndex = 0
		self._pushBlock = {}
		self._s1[#self._s1 + 1] = self._pushBlock
	end
	self._pushBlock[self._pushIndex + 1] = NewResult
	self._pushIndex += 1
end

function Module1:shift()
	if self._shiftIndex == 64 then
		self._shiftIndex = 0
		local S2 = self._s2
		
		if #S2 == 0 then
			local S1 = self._s1
			
			if #S1 == 0 then
				return nil
			end
			self._s1 = S2
			local _s2 = {}
			
			for i = #S1, 1, -1 do
				_s2[#S1 - i + 1] = S1[i]
			end
			self._s2 = _s2
			S2 = self._s2
		end
		self._shiftBlock = table.remove(S2)
	end
	if self._pushBlock == self._shiftBlock and self._pushIndex == self._shiftIndex then
		return nil
	else
		local ShiftBlockEntry = self._shiftBlock[self._shiftIndex + 1]
		self._shiftBlock[self._shiftIndex + 1] = nil
		self._shiftIndex += 1
		
		return ShiftBlockEntry
	end
end

v1 = Module1

return throat