-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local Error = require(Parent.LuauPolyfill).Error
local PromiseModule = require(Parent.Promise)
local Response = require(script.Parent.Response).Response
local Request = require(script.Parent.Request).Request

local function parseResponse(p1)
	-- upvalues: Response (copy)
	return Response.new(p1.Body, {
		status = p1.StatusCode,
		statusText = p1.StatusMessage,
		headers = p1.Headers
	})
end

return function(HttpService)
	-- upvalues: PromiseModule (copy), Request (copy), Error (copy), Response (copy)
	return function(p1, p2)
		-- upvalues: PromiseModule (upval), Request (upval), Error (upval), HttpService (copy), Response (upval)
		return PromiseModule.new(function(Callback1, Callback: (any) -> ())
			-- upvalues: Request (upval), p1 (copy), p2 (copy), Error (upval), HttpService (upval), Response (upval)
			local Success, Result = pcall(function()
				-- upvalues: Request (upval), p1 (upval), p2 (upval)
				return Request.new(p1, p2)
			end)
			
			if Success then
				HttpService:RequestInternal({
					Url = Result.url,
					Method = Result.method,
					Body = Result.body,
					Headers = Result.headers.headerList,
					CachePolicy = Result.cache
				}):Start(function(p3, p4)
					-- upvalues: Result (copy), Callback (copy), Error (upval), Response (upval), Callback1 (copy)
					if p3 then
						Callback1((Response.new(p4.Body, {
							status = p4.StatusCode,
							statusText = p4.StatusMessage,
							headers = p4.Headers
						})))
					else
						Result.signal:fire()
						Callback(Error.new(p4.ErrorMessage))
					end
				end)
			else
				Callback(Error.new(Result))
			end
		end)
	end
end