local Parent = script.Parent
local PromiseModule = require(Parent.Promise)
local ThroatModule = require(Parent.Throat)
local _ = require(Parent.JestTestResult)
local Error1 = require(Parent.JestTypes).Error
local RunTestModule = require(script.runTest)
local _ = require(script.types)
local Module = nil
local JestRunnerModule = {}
JestRunnerModule.__index = JestRunnerModule

function JestRunnerModule.new(_globalConfig, p1)
	-- upvalues: JestRunnerModule (copy)
	local self = setmetatable({}, JestRunnerModule)
	self._globalConfig = _globalConfig
	self._context = p1 or {}
	self._loadedModuleFns = {}
	
	return self
end

function JestRunnerModule.runTests(p1, p2, p3, p4, p5, p6, p7)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p7 (copy), p1 (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), p6 (copy)
		return if p7.serial then p1:_createInBandTestRun(p2, p3, p4, p5, p6):expect() else p1:_createParallelTestRun(p2, p3, p4, p5, p6):expect()
	end)
end

function JestRunnerModule._createInBandTestRun(p1, p2, p3, Callback, Callback1, Callback2)
	-- upvalues: PromiseModule (copy), ThroatModule (copy), Module (ref), RunTestModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: ThroatModule (upval), PromiseModule (upval), p2 (copy), p3 (copy), Module (upval), Callback (copy), RunTestModule (upval), p1 (copy), Callback1 (copy), Callback2 (copy)
		local ThroatModuleResult = ThroatModule(1)
		local ResolveResult = PromiseModule.resolve()
		
		for _, value in p2 do
			ResolveResult = ThroatModuleResult(function()
				-- upvalues: ResolveResult (copy), PromiseModule (upval), p3 (upval), Module (upval), Callback (upval), value (copy), RunTestModule (upval), p1 (upval), Callback1 (upval), Callback2 (upval)
				return ResolveResult:andThen(function()
					-- upvalues: PromiseModule (upval), p3 (upval), Module (upval), Callback (upval), value (upval), RunTestModule (upval), p1 (upval)
					return PromiseModule.resolve():andThen(function()
						-- upvalues: p3 (upval), Module (upval), Callback (upval), value (upval), RunTestModule (upval), p1 (upval)
						if p3:isInterrupted() then
							error(Module.new())
						end
						if Callback ~= nil then
							Callback(value):expect()
						end
						return RunTestModule(value.script, p1._globalConfig, value.context.config, nil, p1._context, p1._loadedModuleFns)
					end)
				end):andThen(function(Result)
					-- upvalues: Callback1 (upval), value (upval), PromiseModule (upval)
					return if Callback1 == nil then PromiseModule.resolve() else Callback1(value, Result)
				end):catch(function(Err)
					-- upvalues: Callback2 (upval), value (upval), PromiseModule (upval)
					return if Callback2 == nil then PromiseModule.resolve() else Callback2(value, Err)
				end)
			end)
		end
		return ResolveResult
	end)
end

function JestRunnerModule._createParallelTestRun(p4, p5, p6, p7, p8, p9)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p4 (copy), p5 (copy), p6 (copy), p7 (copy), p8 (copy), p9 (copy)
		warn("Parallel tests run not implemented yet\nRunning tests in band instead")
		
		return p4:_createInBandTestRun(p5, p6, p7, p8, p9)
	end)
end

function JestRunnerModule.cleanup(p4)
	for _, loadedModuleFn in p4._loadedModuleFns do
		local Callback: () -> () = loadedModuleFn[3]
		
		if Callback ~= nil then
			Callback()
		end
	end
end

Module = setmetatable({}, { __index = Error1 })
Module.__index = Module

function Module.new(p5)
	-- upvalues: Error1 (copy), Module (ref)
	local self = setmetatable(Error1.new(p5), Module)
	self.name = "CancelRun"
	
	return self
end

return JestRunnerModule