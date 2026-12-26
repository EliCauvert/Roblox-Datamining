-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local PromiseModule = require(Parent.Promise)
local HttpClientModule = require(Parent.HttpClient)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return function(p1)
	-- upvalues: PromiseModule (copy), FetchFunction (copy), AsPromiseFunction (copy)
	local Delay = p1.delay or PromiseModule.delay
	
	local function postQuery(A)
		-- upvalues: FetchFunction (upval), p1 (copy), AsPromiseFunction (upval), PromiseModule (upval), Delay (copy), postQuery (copy)
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			network = p1.network,
			url = p1.url,
			body = p1.body,
			analyticsKey = p1.analyticsKey,
			decode = function(p2)
				return p2 and p2.operation or {}
			end
		}))):andThen(function(Result)
			-- upvalues: A (copy), PromiseModule (upval), p1 (upval), Delay (upval), postQuery (upval)
			if Result.done == true then
				if Result.error == nil then
					return PromiseModule.resolve(p1.mapResult(Result))
				else
					return PromiseModule.reject({
						responseCode = Result.error.code,
						errorMessage = Result.error.message
					})
				end
			elseif A >= 6 then
				return PromiseModule.reject({ errorMessage = p1.timeoutMessage })
			else
				return Delay(2):andThen(function()
					-- upvalues: postQuery (upval), A (upval)
					return postQuery(A + 1)
				end)
			end
		end)
	end
	
	return postQuery(1)
end