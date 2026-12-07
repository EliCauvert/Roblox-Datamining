local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.ChatUIPrimitives.Typing)
local ExpChatTypingIndicatorsExperimentation = require(Parent.SocialExperiments).ExpChatTypingIndicatorsExperimentation
local _ = require(ExpChat.Stores.GetChatConfigurationStore.createChatConfigurationStore)
local IsBubbleTypingAllowedModule = require(script.Parent.isBubbleTypingAllowed)

local function getCharacterDistance(UserId, ChildName)
	-- upvalues: Players (copy)
	local CurrentCamera = workspace.CurrentCamera
	local Player = Players:GetPlayerByUserId(UserId)
	local Character = Player and Player.Character
	
	if CurrentCamera == nil or Character == nil then
		return nil
	else
		local ChildName1 = if ChildName then Character:FindFirstChild(ChildName, true) else nil
		
		return (CurrentCamera.CFrame.Position - (if ChildName1 and ChildName1:IsA("BasePart") then ChildName1.Position else Character:GetPivot().Position)).Magnitude
	end
end

local function isSameSet(List, List1): boolean
	for i in List do
		if not List1[i] then
			return false
		end
	end
	for i1 in List1 do
		if not List[i1] then
			return false
		end
	end
	return true
end

local function defaultDelay(Delay, p1)
	local DelayedThread = task.delay(Delay, p1)
	
	return function()
		-- upvalues: DelayedThread (copy)
		if coroutine.status(DelayedThread) == "suspended" then
			task.cancel(DelayedThread)
		end
	end
end

return function(p1)
	-- upvalues: getCharacterDistance (copy), defaultDelay (copy), SignalsModule (copy), isSameSet (copy), ExpChatTypingIndicatorsExperimentation (copy), IsBubbleTypingAllowedModule (copy)
	local TypingStore = p1.typingStore
	local GetUserDistance = p1.getUserDistance or getCharacterDistance
	local Delay = if p1.clock then p1.clock.delay else defaultDelay
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: TypingStore (copy)
		local t = {}
		
		for i in TypingStore.getTypers(p2) do
			for _, value in TypingStore.displayedTypers(i)(p2) do
				t[value] = true
			end
		end
		return t
	end, isSameSet)
	local Signal, Signal2 = SignalsModule.createSignal(ExpChatTypingIndicatorsExperimentation.isTypingShown())
	local LogTypingExposureResult = false
	local Callback: (() -> ())? = nil
	
	local function _()
		-- upvalues: Callback (ref)
		if Callback then
			Callback()
			Callback = nil
		end
	end
	
	local _ = function(): boolean
		-- upvalues: Computed (copy), TypingStore (copy)
		for i in Computed(false) do
			if i ~= TypingStore.localUserId then
				return true
			end
		end
		return false
	end
	
	local function isOtherTyperInRange(BubbleChatSettings): boolean
		-- upvalues: Computed (copy), TypingStore (copy), GetUserDistance (copy)
		local MaxDistance = BubbleChatSettings.MaxDistance or 1e999
		
		for i in Computed(false) do
			if i ~= TypingStore.localUserId then
				local UserDistance = GetUserDistance(i, BubbleChatSettings.AdorneeName)
				
				if UserDistance and UserDistance < MaxDistance then
					return true
				end
			end
		end
		return false
	end
	
	local Check = nil
	
	local _ = function()
		-- upvalues: Callback (ref), LogTypingExposureResult (ref), Computed (copy), TypingStore (copy), Delay (copy), Check (ref)
		if Callback == nil and not LogTypingExposureResult then
			local Flag = false
			
			for i in Computed(false) do
				if i ~= TypingStore.localUserId then
					Flag = true
					break
				end
			end
			if Flag then
				Callback = Delay(0.5, function()
					-- upvalues: Callback (upval), Check (upval)
					Callback = nil
					Check()
				end)
			end
		end
	end
	
	Check = function()
		-- upvalues: LogTypingExposureResult (ref), p1 (copy), ExpChatTypingIndicatorsExperimentation (upval), IsBubbleTypingAllowedModule (upval), isOtherTyperInRange (copy), Signal2 (copy), Callback (ref), Computed (copy), TypingStore (copy), Delay (copy), Check (ref)
		if not LogTypingExposureResult then
			local CanLocalUserChat = p1.getCanLocalUserChat()
			local BubbleChatSettings = p1.getBubbleChatSettings()
			
			if ExpChatTypingIndicatorsExperimentation.isTypingEnabled(CanLocalUserChat) and IsBubbleTypingAllowedModule(BubbleChatSettings) and isOtherTyperInRange(BubbleChatSettings) then
				LogTypingExposureResult = ExpChatTypingIndicatorsExperimentation.logTypingExposure(CanLocalUserChat)
			end
		end
		Signal2(ExpChatTypingIndicatorsExperimentation.isTypingShown())
		
		if not LogTypingExposureResult then
			if Callback == nil and not LogTypingExposureResult then
				local Flag = false
				
				for i in Computed(false) do
					if i ~= TypingStore.localUserId then
						Flag = true
						break
					end
				end
				if Flag then
					Callback = Delay(0.5, function()
						-- upvalues: Callback (upval), Check (upval)
						Callback = nil
						Check()
					end)
				end
			end
		elseif Callback then
			Callback()
			Callback = nil
			
			return
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: Computed (copy), Check (ref)
		Computed(p3)
		Check()
	end)
	
	return {
		getTypers = Computed,
		getIsShown = Signal,
		check = Check,
		destroy = function()
			-- upvalues: Effect (copy), Callback (ref)
			Effect()
			
			if Callback then
				Callback()
				Callback = nil
			end
		end
	}
end