-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local SignalsModule = require(Parent.Signals)
local InExperienceAppChatModalModule = require(Parent.AppChat.InExperienceAppChatModal)
local GetFriendsTabVisibilityStoreModule = require(script.Parent.Parent.GetFriendsTabVisibilityStore)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), GetFriendsTabVisibilityStoreModule (copy), InExperienceAppChatModalModule (copy)
	local Signal, Signal2 = CreateSignalFunction(0)
	local UnreadCount = 0
	local Flag = false
	local Computed = CreateComputedFunction(function(p1)
		-- upvalues: GetFriendsTabVisibilityStoreModule (upval), Signal (copy)
		if GetFriendsTabVisibilityStoreModule(p1).getIsFriendsTabVisible(p1) then
			return Signal(p1)
		else
			return 0
		end
	end)
	
	local function establishBaseline(p1)
		-- upvalues: Flag (ref), UnreadCount (ref), Signal2 (copy)
		Flag = true
		UnreadCount = p1
		Signal2(0)
	end
	
	local function recordCanonicalCount(p1)
		-- upvalues: Flag (ref), GetFriendsTabVisibilityStoreModule (upval), UnreadCount (ref), Signal2 (copy), Signal (copy)
		if Flag and GetFriendsTabVisibilityStoreModule(false).getIsFriendsTabVisible(false) then
			local A = p1 - UnreadCount
			
			if A > 0 then
				Signal2(Signal(false) + A)
			end
		end
		UnreadCount = p1
	end
	
	local function clearDisplayCount() --[[ Line: 75 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal2 (copy)
		Signal2(0)
	end
	
	local Default = InExperienceAppChatModalModule.default
	
	if Default.hasReceivedInitialUnreadCount then
		Flag = true
		UnreadCount = Default.unreadCount or 0
		clearDisplayCount()
	end
	Default.initialUnreadCountSignal.Event:Connect(establishBaseline)
	Default.unreadCountSignal.Event:Connect(recordCanonicalCount)
	
	return {
		getUnreadCountToDisplay = Computed,
		clearDisplayCount = clearDisplayCount
	}
end