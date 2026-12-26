-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local GetFFlagDebugUGCValidationPrintNewStructureResultsModule = require(Parent.flags.getFFlagDebugUGCValidationPrintNewStructureResults)
local GetFFlagUGCValidationLogFailureInfoModule = require(Parent.flags.getFFlagUGCValidationLogFailureInfo)
local UGCValidationLogFailureLength = game:DefineFastInt("UGCValidationLogFailureLength", 100)

local function getRelativePath(RootInstance, Object): string
	if Object == nil or Object == RootInstance then
		return ""
	else
		local Text = RootInstance:GetFullName() .. "."
		local FullName: string = Object:GetFullName()
		assert(string.sub(FullName, 1, #Text) == Text, `instance {FullName} is not a descendant of root {RootInstance:GetFullName()}`)
		
		return (string.sub(FullName, #Text + 1))
	end
end

local Module = {}
Module.__index = Module

function Module.new(_testEnum, p1)
	-- upvalues: Module (copy), ValidationEnumsModule (copy)
	local Meta = setmetatable({}, Module)
	Meta._testEnum = _testEnum
	Meta._status = ValidationEnumsModule.Status.CANNOT_START
	Meta._telemetryContext = ""
	Meta._currentInstance = nil
	assert(p1, "ValidationReporter.new requires sharedData")
	Meta._rootInstance = p1.rootInstance
	Meta._failures = {}
	Meta._warnings = {}
	
	return Meta
end

function Module:begin()
	-- upvalues: ValidationEnumsModule (copy)
	self._startTime = os.clock()
	self._status = ValidationEnumsModule.Status.IN_PROGRESS
end

function Module:setReportingInstance(_currentInstance)
	self._currentInstance = _currentInstance
end

function Module:setReportingRoot(_rootInstance)
	self._rootInstance = _rootInstance
end

function Module:setTelemetryContext(_telemetryContext)
	self._telemetryContext = _telemetryContext
end

function Module:fail(FailureStringKey, p1, p2)
	-- upvalues: ValidationEnumsModule (copy), getRelativePath (copy)
	self._status = ValidationEnumsModule.Status.FAIL
	table.insert(self._failures, {
		failureStringKey = FailureStringKey,
		failureStringParams = p1 or {},
		instancePath = getRelativePath(self._rootInstance, p2 or self._currentInstance)
	})
end

function Module:warn(FailureStringKey, p1, p2)
	-- upvalues: getRelativePath (copy)
	table.insert(self._warnings, {
		failureStringKey = FailureStringKey,
		failureStringParams = p1 or {},
		instancePath = getRelativePath(self._rootInstance, p2 or self._currentInstance)
	})
end

function Module:forceError(Message)
	error({ __forceError = true, message = Message })
end

function Module:fetchError(Message)
	error({ __fetchError = true, message = Message })
end

function Module:err(_telemetryContext)
	-- upvalues: GetFFlagDebugUGCValidationPrintNewStructureResultsModule (copy), ValidationEnumsModule (copy)
	if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() then
		print("Reporting:", self._testEnum, "has error:", _telemetryContext)
	end
	self._status = ValidationEnumsModule.Status.ERROR
	self._telemetryContext = _telemetryContext
	self._failures = {}
	self._warnings = {}
end

function Module:complete()
	-- upvalues: ValidationEnumsModule (copy), GetFFlagDebugUGCValidationPrintNewStructureResultsModule (copy), GetFFlagUGCValidationLogFailureInfoModule (copy), UGCValidationLogFailureLength (copy)
	local ScaledClockTime: number = if self._startTime then 1000 * (os.clock() - self._startTime) else 0
	
	if self._status == ValidationEnumsModule.Status.IN_PROGRESS then
		self._status = ValidationEnumsModule.Status.PASS
	end
	if GetFFlagDebugUGCValidationPrintNewStructureResultsModule() and self._status ~= ValidationEnumsModule.Status.PASS then
		print("Reporting:", self._testEnum, "has status", self._status, "in", ScaledClockTime)
	end
	if GetFFlagUGCValidationLogFailureInfoModule() and self._status == ValidationEnumsModule.Status.FAIL then
		for _, Failure in self._failures do
			self._telemetryContext ..= Failure.failureStringKey .. ";"
			
			if Failure.failureStringParams then
				for _, FailureStringParam in Failure.failureStringParams do
					self._telemetryContext ..= tostring(FailureStringParam) .. ";"
				end
			end
		end
		self._telemetryContext = string.sub(self._telemetryContext, 1, UGCValidationLogFailureLength)
	end
	return {
		validationEnum = self._testEnum,
		status = self._status,
		failures = self._failures,
		warnings = self._warnings,
		duration = ScaledClockTime,
		telemetryContext = self._telemetryContext
	}
end

return Module