local Parent = script.Parent.Parent
local Console = require(Parent.LuauPolyfill).console
local PromiseModule = require(Parent.Promise)
local ActFunction = require(script.Parent.jsHelpers["react-dom"]["test-utils"]).act
local HasActFunction = ActFunction ~= nil
local Flag = false
local Enabled = nil

return {
	default = ActFunction,
	asyncAct = function(Callback1)
		-- upvalues: HasActFunction (copy), Enabled (ref), PromiseModule (copy), Console (copy), ActFunction (copy), Flag (ref), ActFunction (copy)
		if HasActFunction ~= true then
			local Promise = nil
			ActFunction(function()
				-- upvalues: Promise (ref), Callback1 (copy)
				Promise = Callback1()
			end)
			
			return Promise:andThen(function()
				-- upvalues: PromiseModule (upval), ActFunction (upval)
				return PromiseModule.resolve():andThen(function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
				end)
			end)
		elseif Enabled == nil then
			return PromiseModule.new(function(Callback2, Callback: (any) -> ())
				-- upvalues: Console (upval), Enabled (upval), ActFunction (upval), Callback1 (copy), Flag (upval), PromiseModule (upval), ActFunction (upval)
				local ErrorFunction = Console.error
				
				function Console.error(...)
					-- upvalues: Enabled (upval), ErrorFunction (copy)
					local Packed = table.pack(...)
					local IsString = typeof(Packed[1]) == "string"
					
					if IsString and string.find(Packed[1], "Do not await the result of calling act(...) with sync logic, it is not a Promise.", 1, true) == 1 then
						Enabled = false
						
						return
					end
					if not IsString or string.find(Packed[1], "Warning: The callback passed to ReactTestUtils.act(...) function must not return anything", 1, true) ~= 1 then
						ErrorFunction(...)
						
						return
					end
				end
				
				local Promise = nil
				local Promise1 = nil
				local Success, Result = pcall(function()
					-- upvalues: Promise1 (ref), ActFunction (upval), Promise (ref), Callback1 (upval)
					Promise1 = ActFunction(function()
						-- upvalues: Promise (upval), Callback1 (upval)
						Promise = Callback1()
						
						return Promise
					end)
				end)
				
				if not Success then
					Console.error = ErrorFunction
					Callback(Result)
					
					return
				end
				Promise1:andThen(function()
					-- upvalues: Console (upval), ErrorFunction (copy), Enabled (upval), Callback2 (copy)
					Console.error = ErrorFunction
					Enabled = true
					Callback2()
				end, function(p1)
					-- upvalues: Console (upval), ErrorFunction (copy), Enabled (upval), Callback (copy)
					Console.error = ErrorFunction
					Enabled = true
					Callback(p1)
				end)
				
				if Enabled == false then
					Console.error = ErrorFunction
					
					if not Flag then
						Console.error("It looks like you're using a version of react-dom that supports the \"act\" function, but not an awaitable version of \"act\" which you will need. Please upgrade to at least react-dom@16.9.0 to remove this warning.")
						Flag = true
					end
					Promise:andThen(function()
						-- upvalues: PromiseModule (upval), ActFunction (upval), Callback2 (copy)
						PromiseModule.resolve():andThen(function()
							-- upvalues: ActFunction (upval), Callback2 (upval)
							ActFunction(function() end)
							Callback2()
						end)
					end, Callback)
				end
			end)
		elseif Enabled == false then
			local Promise = nil
			ActFunction(function()
				-- upvalues: Promise (ref), Callback1 (copy)
				Promise = Callback1()
			end)
			
			return (Promise:andThen(function()
				-- upvalues: PromiseModule (upval), ActFunction (upval)
				return PromiseModule.resolve():andThen(function()
					-- upvalues: ActFunction (upval)
					ActFunction(function() end)
				end)
			end))
		else
			local Promise = ActFunction
			
			return Promise(Callback1)
		end
	end
}