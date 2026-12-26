-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local PromiseModule = require(InExperienceShop.Parent.Promise)
local GetProductInfoModule = require(script.Parent.getProductInfo)
local ShopDebugLoggerModule = require(InExperienceShop.Internal.ShopDebugLogger)

return function(List)
	-- upvalues: ShopDebugLoggerModule (copy), GetProductInfoModule (copy), PromiseModule (copy)
	ShopDebugLoggerModule.logLazy(function(): string
		-- upvalues: List (copy)
		return "multiGetProductInfo: start batchSize=" .. #List
	end)
	local StartTimerResult = ShopDebugLoggerModule.startTimer()
	local Buffer = table.create(#List)
	
	for i, Request in ipairs(List) do
		Buffer[i] = GetProductInfoModule(Request.id, Request.infoType):andThen(function(Result)
			-- upvalues: Request (copy)
			return { ok = true, request = Request, value = Result }
		end):catch(function(Err)
			-- upvalues: Request (copy)
			return { ok = false, request = Request, err = Err }
		end)
	end
	return ShopDebugLoggerModule.tracePromise(PromiseModule.all(Buffer), {
		onSuccess = function(List)
			-- upvalues: ShopDebugLoggerModule (upval), StartTimerResult (copy)
			local Count = 0
			local Count1 = 0
			
			for _, Value in ipairs(List) do
				if Value.ok then
					Count += 1
				else
					Count1 += 1
				end
			end
			ShopDebugLoggerModule.logElapsedLazy(function(): string
				-- upvalues: Count (ref), Count1 (ref)
				return "multiGetProductInfo: done succeeded=" .. Count .. " failed=" .. Count1
			end, StartTimerResult)
		end
	})
end