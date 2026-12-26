-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent.Parent
local RunService = game:GetService("RunService")
local CryoModule = require(Parent.Cryo)
local TModule = require(Parent.t)
local Module = {}
Module.__index = Module
local TupleResult = TModule.tuple(TModule.callback, TModule.optional(TModule.strictInterface({
	queueTimeLimit = TModule.optional(TModule.numberPositive),
	queueErrorLimit = TModule.optional(TModule.numberPositive),
	queueKeyLimit = TModule.optional(TModule.numberPositive),
	flushImmediately = TModule.optional(TModule.boolean)
})))

function Module.new(_reportMethod, p1)
	-- upvalues: TupleResult (copy), Module (copy)
	assert(TupleResult(_reportMethod, p1))
	local p2 = p1 or {}
	local Data = {
		_totalErrorCount = 0,
		_totalKeyCount = 0,
		_runningTime = 0,
		_renderSteppedConnection = nil,
		_reportMethod = _reportMethod,
		_queueTimeLimit = p2.queueTimeLimit or 30,
		_queueErrorLimit = p2.queueErrorLimit or 30,
		_queueKeyLimit = p2.queueKeyLimit or 10,
		_flushImmediately = p2.flushImmediately == true,
		_errors = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:hasError(p1): boolean
	return type(p1) == "string" and p1 ~= "" and self._errors[p1] ~= nil
end

function Module:addError(p1, Data)
	if type(p1) ~= "string" or p1 == "" then return end
	if self._errors[p1] then
		self._errors[p1].count += 1
	else
		self._errors[p1] = { count = 1, data = Data }
		self._totalKeyCount += 1
	end
	self._totalErrorCount += 1
	
	if self:isReadyToReport() then
		self:reportAllErrors()
	end
end

function Module:isReadyToReport(): boolean
	return self._queueKeyLimit <= self._totalKeyCount or (self._queueErrorLimit <= self._totalErrorCount or self._totalErrorCount > 0 and self._queueTimeLimit <= self._runningTime)
end

function Module:reportAllErrors()
	-- upvalues: CryoModule (copy)
	local JoinResult = CryoModule.Dictionary.join(self._errors, {})
	self._errors = {}
	self._totalErrorCount = 0
	self._totalKeyCount = 0
	self._runningTime = 0
	
	for i, Value in pairs(JoinResult) do
		self._reportMethod(i, Value.data, Value.count)
	end
end

function Module:_onRenderStep(p1)
	self._runningTime += p1
	
	if self:isReadyToReport() then
		self:reportAllErrors()
	end
end

function Module:startTimer()
	-- upvalues: RunService (copy)
	if self._renderSteppedConnection == nil then
		self._runningTime = if self._flushImmediately then self._queueTimeLimit else 0
		self._renderSteppedConnection = RunService.RenderStepped:Connect(function(DeltaTime)
			-- upvalues: self (copy)
			self:_onRenderStep(DeltaTime)
		end)
	end
end

function Module:stopTimer()
	if self._renderSteppedConnection ~= nil then
		self._renderSteppedConnection:Disconnect()
		self._runningTime = 0
		self._renderSteppedConnection = nil
	end
end

return Module