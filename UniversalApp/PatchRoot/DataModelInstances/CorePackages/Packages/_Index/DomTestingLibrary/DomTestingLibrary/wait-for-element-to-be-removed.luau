local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local PromiseModule = require(Parent.Promise)
local IsCallableModule = require(script.Parent.jsHelpers.isCallable)
local WaitForFunction = require(script.Parent["wait-for"]).waitFor

local function _(p1): boolean
	-- upvalues: Boolean (copy), Array (copy)
	local Inverted = not Boolean.toJSBoolean(p1)
	
	if not Inverted then
		if Array.isArray(p1) then
			return not Boolean.toJSBoolean(#p1)
		end
		Inverted = false
	end
	return Inverted
end

local _ = function(p1)
	-- upvalues: Boolean (copy), Array (copy), Error1 (copy)
	if not Boolean.toJSBoolean(p1) or (if Array.isArray(p1) then not Boolean.toJSBoolean(#p1) else false) then
		error(Error1.new("The element(s) given to waitForElementToBeRemoved are already removed. waitForElementToBeRemoved requires that the element(s) exist(s) before waiting for removal."))
	end
end

return {
	waitForElementToBeRemoved = function(Callback, p1)
		-- upvalues: PromiseModule (copy), Error1 (copy), IsCallableModule (copy), Boolean (copy), Array (copy), WaitForFunction (copy)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: Error1 (upval), IsCallableModule (upval), Callback (ref), Boolean (upval), Array (upval), WaitForFunction (upval), p1 (copy)
			local TimedOutInWaitForElementToBeRemoved = Error1.new("Timed out in waitForElementToBeRemoved.")
			
			if not IsCallableModule(Callback) then
				local Callback1 = Callback
				
				if not Boolean.toJSBoolean(Callback1) or (if Array.isArray(Callback1) then not Boolean.toJSBoolean(#Callback1) else false) then
					error(Error1.new("The element(s) given to waitForElementToBeRemoved are already removed. waitForElementToBeRemoved requires that the element(s) exist(s) before waiting for removal."))
				end
				local MapResult = Array.map(if Array.isArray(Callback) then Callback else { Callback }, function(p2)
					local Parent = p2.Parent
					
					if Parent == nil then
						return function()
							return nil
						end
					end
					while Parent.Parent do
						Parent = Parent.Parent
					end
					return function()
						-- upvalues: Parent (ref), p2 (copy)
						return if Parent:IsAncestorOf(p2) then p2 else nil
					end
				end)
				
				Callback = function()
					-- upvalues: Array (upval), MapResult (copy), Boolean (upval)
					return Array.filter(Array.map(MapResult, function(Callback)
						return Callback()
					end), Boolean.toJSBoolean)
				end
			end
			local CallbackResult = Callback()
			
			if not Boolean.toJSBoolean(CallbackResult) or (if Array.isArray(CallbackResult) then not Boolean.toJSBoolean(#CallbackResult) else false) then
				error(Error1.new("The element(s) given to waitForElementToBeRemoved are already removed. waitForElementToBeRemoved requires that the element(s) exist(s) before waiting for removal."))
			end
			return WaitForFunction(function()
				-- upvalues: Callback (upval), Boolean (upval), Array (upval), TimedOutInWaitForElementToBeRemoved (copy)
				local v1 = nil
				local Success, Result = pcall(function()
					-- upvalues: v1 (ref), Callback (upval)
					v1 = Callback()
				end)
				
				if not Success then
					if Result.name == "TestingLibraryElementError" then
						return nil
					end
					error(Result)
				end
				local v2 = v1
				
				if Boolean.toJSBoolean(v2) and not (if Array.isArray(v2) then not Boolean.toJSBoolean(#v2) else false) then
					error(TimedOutInWaitForElementToBeRemoved)
				end
				return nil
			end, p1)
		end)
	end
}