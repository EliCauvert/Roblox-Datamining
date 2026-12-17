local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)

local function _()
	return DateTime.now().UnixTimestampMillis
end

return function()
	-- upvalues: CreatorAgentChatModule (copy), SignalsReactModule (copy), ReactModule (copy)
	local PromoStore = CreatorAgentChatModule.getPromoStore(false)
	local Active = PromoStore.getActive()
	local UseSignalStateResult = SignalsReactModule.useSignalState(Active.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(Active.status)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(PromoStore.getAccountGeneration)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	ReactModule.useEffect(function()
		-- upvalues: PromoStore (copy), UseSignalStateResult1 (copy), UseStateResult2 (copy)
		PromoStore.getAndFetchActive()
		
		if UseSignalStateResult1 == "Failed" then
			local DelayedThread = task.delay(60, function()
				-- upvalues: PromoStore (upval), UseStateResult2 (upval)
				PromoStore.refreshActive()
				UseStateResult2(function(p1: number): number
					return p1 + 1
				end)
			end)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		else
			return nil
		end
	end, {
		PromoStore,
		UseSignalStateResult1,
		UseSignalStateResult2,
		UseStateResult
	})
	local Promo = if UseSignalStateResult1 == "Ready" and UseSignalStateResult ~= nil then UseSignalStateResult.promo else nil
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local IsLive = CreatorAgentChatModule.promoTiming.isLive(Promo, DateTime.now().UnixTimestampMillis)
	ReactModule.useEffect(function()
		-- upvalues: CreatorAgentChatModule (upval), Promo (copy), IsLive (copy), UseStateResult2_1 (copy)
		local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
		
		if CreatorAgentChatModule.promoTiming.isLive(Promo, UnixTimestampMillis) ~= IsLive then
			UseStateResult2_1(function(p1: number): number
				return p1 + 1
			end)
			
			return nil
		end
		local MillisUntilChangeResult: number = CreatorAgentChatModule.promoTiming.millisUntilChange(Promo, UnixTimestampMillis)
		
		if MillisUntilChangeResult == nil then
			return nil
		else
			local DelayedThread = task.delay(MillisUntilChangeResult / 1000, function()
				-- upvalues: UseStateResult2_1 (upval)
				UseStateResult2_1(function(p1: number): number
					return p1 + 1
				end)
			end)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		end
	end, { Promo, IsLive, UseStateResult1 })
	
	return {
		promo = if IsLive then Promo else nil,
		isResolved = UseSignalStateResult1 == "Ready" or UseSignalStateResult1 == "Failed",
		markSeen = PromoStore.markSeen,
		accountGeneration = UseSignalStateResult2
	}
end