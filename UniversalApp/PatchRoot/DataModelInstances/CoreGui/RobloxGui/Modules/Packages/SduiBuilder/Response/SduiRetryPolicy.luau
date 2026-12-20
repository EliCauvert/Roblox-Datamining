local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local TypedCryoModule = require(Parent.TypedCryo.TypedCryo)
local Frozen = table.freeze({
	[Enum.HttpError.ConnectFail] = true,
	[Enum.HttpError.DnsResolve] = true,
	[Enum.HttpError.NetFail] = true
})

local function _()
	-- upvalues: HostFlagsModule (copy)
	return HostFlagsModule().FIntSduiRetryBudgetSec + HostFlagsModule().FIntSduiFetchTimeoutHeadroomSec
end

local function getDefaultRetryOptions()
	-- upvalues: HostFlagsModule (copy), Frozen (copy)
	return {
		maxRetryCount = HostFlagsModule().FIntSduiMaxRetryCount,
		retryJitterMinMs = HostFlagsModule().FIntSduiRetryJitterMinMs,
		retryJitterMaxMs = HostFlagsModule().FIntSduiRetryJitterMaxMs,
		retryOnHttpErrors = Frozen,
		retryBudgetSec = HostFlagsModule().FIntSduiRetryBudgetSec,
		deadlineSec = HostFlagsModule().FIntSduiRetryBudgetSec + HostFlagsModule().FIntSduiFetchTimeoutHeadroomSec
	}
end

return table.freeze({
	resolve = function(p1)
		-- upvalues: getDefaultRetryOptions (copy), TypedCryoModule (copy), HostFlagsModule (copy)
		if p1 == nil then
			return (getDefaultRetryOptions())
		elseif p1.mode == "none" then
			return nil
		else
			local JoinResult = TypedCryoModule.Dictionary.join(getDefaultRetryOptions(), p1.overrides)
			local RetryBudgetSec: number = JoinResult.retryBudgetSec
			JoinResult.retryBudgetSec = if RetryBudgetSec == nil then HostFlagsModule().FIntSduiRetryBudgetSec else math.min(RetryBudgetSec, HostFlagsModule().FIntSduiRetryBudgetSec)
			
			return JoinResult
		end
	end,
	getFetchTimeoutSec = function(): number
		-- upvalues: HostFlagsModule (copy)
		return HostFlagsModule().FIntSduiRetryBudgetSec + HostFlagsModule().FIntSduiFetchTimeoutHeadroomSec + 5
	end,
	getRequestPriority = function()
		-- upvalues: HostFlagsModule (copy)
		return HostFlagsModule().FIntSduiPageRequestPriority
	end
})