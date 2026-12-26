-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local PromiseModule = require(InExperienceShop.Parent.Promise)
local FFlagEnableShopDebugLoggingModule = require(InExperienceShop.Flags.FFlagEnableShopDebugLogging)

return {
	log = function(p1)
		-- upvalues: FFlagEnableShopDebugLoggingModule (copy)
		if FFlagEnableShopDebugLoggingModule then
			print("[ShopDebug]", p1)
		end
	end,
	logLazy = function(Callback)
		-- upvalues: FFlagEnableShopDebugLoggingModule (copy)
		if FFlagEnableShopDebugLoggingModule then
			print("[ShopDebug]", Callback())
		end
	end,
	startTimer = function(): number?
		-- upvalues: FFlagEnableShopDebugLoggingModule (copy)
		if FFlagEnableShopDebugLoggingModule then
			return os.clock()
		else
			return nil
		end
	end,
	logElapsed = function(p1, p2)
		-- upvalues: FFlagEnableShopDebugLoggingModule (copy)
		if FFlagEnableShopDebugLoggingModule and p2 ~= nil then
			print("[ShopDebug]", p1, string.format("(%.3fs)", os.clock() - p2))
		end
	end,
	logElapsedLazy = function(Callback, p1)
		-- upvalues: FFlagEnableShopDebugLoggingModule (copy)
		if FFlagEnableShopDebugLoggingModule and p1 ~= nil then
			print("[ShopDebug]", Callback(), string.format("(%.3fs)", os.clock() - p1))
		end
	end,
	tracePromise = function(Promise, p1)
		-- upvalues: FFlagEnableShopDebugLoggingModule (copy), PromiseModule (copy)
		if not FFlagEnableShopDebugLoggingModule then
			return Promise
		end
		local Promise1 = Promise
		
		if p1.onSuccess then
			local OnSuccessFunction = p1.onSuccess
			Promise1 = Promise1:andThen(function(Result)
				-- upvalues: OnSuccessFunction (copy)
				OnSuccessFunction(Result)
				
				return Result
			end)
		end
		if p1.onError then
			local OnErrorFunction = p1.onError
			Promise1 = Promise1:catch(function(Err)
				-- upvalues: OnErrorFunction (copy), PromiseModule (upval)
				OnErrorFunction(Err)
				
				return PromiseModule.reject(Err)
			end)
		end
		return Promise1
	end
}