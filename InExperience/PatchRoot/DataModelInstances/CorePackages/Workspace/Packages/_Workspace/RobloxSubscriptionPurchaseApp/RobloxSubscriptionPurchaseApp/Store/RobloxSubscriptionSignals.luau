local Players = game:GetService("Players")
local SignalsModule = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent.Signals)
local AXSubscriptionSignalsPlayersServiceOverride = game:DefineFastFlag("AXSubscriptionSignalsPlayersServiceOverride", false)
local RobloxSubscriptionGainRequiresSameUser = game:DefineFastFlag("RobloxSubscriptionGainRequiresSameUser", false)
local v1 = nil
local PlayersServiceForTesting = nil

local function _()
	-- upvalues: AXSubscriptionSignalsPlayersServiceOverride (copy), PlayersServiceForTesting (ref), Players (copy)
	return if AXSubscriptionSignalsPlayersServiceOverride and PlayersServiceForTesting ~= nil then PlayersServiceForTesting else Players
end

local function v7()
	-- upvalues: AXSubscriptionSignalsPlayersServiceOverride (copy), PlayersServiceForTesting (ref), Players (copy), SignalsModule (copy), RobloxSubscriptionGainRequiresSameUser (copy)
	local LocalPlayer = (if AXSubscriptionSignalsPlayersServiceOverride and PlayersServiceForTesting ~= nil then PlayersServiceForTesting else Players).LocalPlayer
	local Signal, Signal2 = SignalsModule.createSignal(LocalPlayer.HasRobloxSubscription == true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Signal4, Signal2_3 = SignalsModule.createSignal(false)
	local UserId = if RobloxSubscriptionGainRequiresSameUser then LocalPlayer.UserId else nil
	local Connection = if RobloxSubscriptionGainRequiresSameUser then LocalPlayer:GetPropertyChangedSignal("UserId"):Connect(function()
		-- upvalues: UserId (ref), LocalPlayer (copy)
		task.defer(function()
			-- upvalues: UserId (upval), LocalPlayer (upval)
			UserId = LocalPlayer.UserId
		end)
	end) else nil
	local Connection1 = LocalPlayer:GetPropertyChangedSignal("HasRobloxSubscription"):Connect(function()
		-- upvalues: LocalPlayer (copy), Signal (copy), Signal2 (copy), RobloxSubscriptionGainRequiresSameUser (upval), UserId (ref), Signal2_1 (copy)
		local IsHasRobloxSubscription = LocalPlayer.HasRobloxSubscription == true
		local SignalResult = Signal()
		Signal2(IsHasRobloxSubscription)
		
		if RobloxSubscriptionGainRequiresSameUser then
			local UserId1 = LocalPlayer.UserId
			local IsUserIdMatch = UserId1 == UserId
			UserId = UserId1
			
			if IsHasRobloxSubscription and not SignalResult and IsUserIdMatch then
				Signal2_1(true)
				
				return
			end
		elseif IsHasRobloxSubscription and not SignalResult then
			Signal2_1(true)
		end
	end)
	
	return {
		getHasRobloxSubscription = Signal,
		getGainedRobloxSubscriptionThisSession = Signal1,
		getHasRobloxSubscriptionUpgradedThisSession = Signal3,
		setHasRobloxSubscriptionUpgradedThisSession = Signal2_2,
		getExistingSubscriptionUpgradedThisSession = Signal4,
		setExistingSubscriptionUpgradedThisSession = Signal2_3,
		setHasRobloxSubscriptionForTesting = Signal2,
		setGainedRobloxSubscriptionThisSessionForTesting = Signal2_1,
		cleanup = function()
			-- upvalues: Connection1 (copy), Connection (copy)
			if Connection1 then
				Connection1:Disconnect()
			end
			if Connection then
				Connection:Disconnect()
			end
		end
	}
end

return {
	get = function()
		-- upvalues: v1 (ref), SignalsModule (copy), v7 (copy)
		if v1 == nil then
			v1 = SignalsModule.createComputed(v7)(false)
		end
		return v1
	end,
	setPlayersServiceForTesting = function(Value)
		-- upvalues: AXSubscriptionSignalsPlayersServiceOverride (copy), PlayersServiceForTesting (ref)
		if AXSubscriptionSignalsPlayersServiceOverride then
			PlayersServiceForTesting = Value
		end
	end,
	cleanup = function()
		-- upvalues: v1 (ref), PlayersServiceForTesting (ref)
		v1 = nil
		PlayersServiceForTesting = nil
	end
}