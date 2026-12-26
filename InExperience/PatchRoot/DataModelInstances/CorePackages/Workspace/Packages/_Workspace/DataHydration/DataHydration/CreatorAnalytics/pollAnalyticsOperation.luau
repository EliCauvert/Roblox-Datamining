-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local PromiseModule = require(Parent.Promise)
local HttpClientModule = require(Parent.HttpClient)

local function toRejection(p1) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	return if typeof(p1) == "table" and typeof(p1.errorMessage) == "string" then p1 else { errorMessage = tostring(p1) }
end

local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return function(p1)
	-- upvalues: PromiseModule (copy), AsPromiseFunction (copy), FetchFunction (copy), toRejection (copy)
	local Delay = p1.delay or PromiseModule.delay
	
	return PromiseModule.new(function(Callback2, Callback1, Callback: (any) -> ())
		-- upvalues: AsPromiseFunction (upval), FetchFunction (upval), p1 (copy), Delay (copy), toRejection (upval)
		local Flag = false
		local v1 = nil
		local v2 = nil
		Callback(function()
			-- upvalues: Flag (ref), v1 (ref), v2 (ref)
			Flag = true
			
			if v1 ~= nil then
				v1:cancel()
			end
			if v2 ~= nil then
				v2:cancel()
			end
		end)
		
		local function postQuery(A)
			-- upvalues: Flag (ref), AsPromiseFunction (upval), FetchFunction (upval), p1 (upval), v1 (ref), Callback1 (copy), Delay (upval), v2 (ref), postQuery (copy), Callback2 (copy), toRejection (upval)
			if not Flag then
				local AsPromiseResult = AsPromiseFunction(FetchFunction({
					method = "POST",
					network = p1.network,
					url = p1.url,
					body = p1.body,
					analyticsKey = p1.analyticsKey,
					decode = function(p2)
						return p2 and p2.operation or {}
					end
				}))
				v1 = AsPromiseResult
				AsPromiseResult:andThen(function(Result)
					-- upvalues: Flag (upval), A (copy), Callback1 (upval), p1 (upval), Delay (upval), v2 (upval), postQuery (upval), Callback2 (upval), toRejection (upval)
					if Flag then return end
					if Result.done == true then
						if Result.error ~= nil then
							Callback1({
								responseCode = Result.error.code,
								errorMessage = Result.error.message or "analytics operation returned an error"
							})
							
							return
						end
						local Success, Result1 = pcall(p1.mapResult, Result)
						
						if Success then
							Callback2(Result1)
						else
							Callback1(toRejection(Result1))
						end
					elseif A >= 6 then
						Callback1({ errorMessage = p1.timeoutMessage })
					else
						local DelayResult = Delay(2)
						v2 = DelayResult
						DelayResult:andThen(function()
							-- upvalues: postQuery (upval), A (upval)
							postQuery(A + 1)
						end)
					end
				end, function(p2)
					-- upvalues: Callback1 (upval), toRejection (upval)
					Callback1(toRejection(p2))
				end)
			end
		end
		
		postQuery(1)
	end)
end