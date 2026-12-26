-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local SignalsModule = require(Parent1.Signals)
local PeopleUtilityModule = require(Parent.PeopleUtility)
local ButtonVariant = require(Parent1.Foundation).Enums.ButtonVariant
local PeopleBlockStatusStoreModule = require(script.Parent.PeopleBlockStatusStore)

local function createFriendStatusStore()
	-- upvalues: Players (copy), SignalsModule (copy), PeopleUtilityModule (copy), PeopleBlockStatusStoreModule (copy), ButtonVariant (copy)
	local LocalPlayer = Players.LocalPlayer
	local T = {}
	local FriendStatusChangedConnection = nil
	
	local function getCurrentFriendStatus(UserId) --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: LocalPlayer (copy), Players (upval)
		if UserId and LocalPlayer then
			local Success, Result = pcall(function()
				-- upvalues: Players (upval), UserId (copy), LocalPlayer (upval)
				local Player = Players:GetPlayerByUserId(UserId)
				
				if Player then
					return LocalPlayer:GetFriendStatus(Player)
				else
					return Enum.FriendStatus.Unknown
				end
			end)
			
			return Success and Result or Enum.FriendStatus.Unknown
		else
			return Enum.FriendStatus.Unknown
		end
	end
	
	local function getFriendStatusSignal(UserId)
		-- upvalues: SignalsModule (upval), T (ref), LocalPlayer (copy), Players (upval), getCurrentFriendStatus (copy)
		if not UserId then
			return SignalsModule.createSignal(Enum.FriendStatus.Unknown)
		end
		if T[UserId] then
			return T[UserId].getter
		end
		local CurrentFriendStatus = getCurrentFriendStatus(UserId)
		local Signal, Signal2 = SignalsModule.createSignal(CurrentFriendStatus)
		T[UserId] = { getter = Signal, setter = Signal2 }
		
		return Signal
	end
	
	local function onFriendStatusChanged(Player: Player, FriendStatus)
		-- upvalues: T (ref)
		if T[Player.UserId] then
			T[Player.UserId].setter(FriendStatus)
		end
	end
	
	local function getShouldShowFriendButton(p1, p2)
		-- upvalues: SignalsModule (upval), PeopleUtilityModule (upval), PeopleBlockStatusStoreModule (upval)
		return SignalsModule.createComputed(function(p3): boolean
			-- upvalues: PeopleUtilityModule (upval), p2 (copy), p1 (copy), PeopleBlockStatusStoreModule (upval)
			return if PeopleUtilityModule.showPersonButtons(p2, p1) and p1 then not PeopleBlockStatusStoreModule.getPlayerBlockStatus(p1)(p3) else false
		end)
	end
	
	local function getFriendButtonText(p1, p2)
		-- upvalues: SignalsModule (upval), getFriendStatusSignal (copy)
		if p1 then
			return SignalsModule.createComputed(function(p3)
				-- upvalues: getFriendStatusSignal (upval), p1 (copy), p2 (copy)
				local FriendStatus = getFriendStatusSignal(p1)(p3)
				
				return if FriendStatus == Enum.FriendStatus.Friend then p2.isFriend elseif FriendStatus == Enum.FriendStatus.FriendRequestSent then p2.requestSent else p2.addPerson
			end)
		else
			return SignalsModule.createSignal(p2.addPerson)
		end
	end
	
	local function getFriendButtonVariant(p1)
		-- upvalues: SignalsModule (upval), ButtonVariant (upval), getFriendStatusSignal (copy)
		if p1 then
			return SignalsModule.createComputed(function(p2)
				-- upvalues: getFriendStatusSignal (upval), p1 (copy), ButtonVariant (upval)
				local FriendStatus = getFriendStatusSignal(p1)(p2)
				
				return if FriendStatus == Enum.FriendStatus.Friend or FriendStatus == Enum.FriendStatus.FriendRequestSent then ButtonVariant.Text else ButtonVariant.Subtle
			end)
		else
			return SignalsModule.createSignal(ButtonVariant.Subtle)
		end
	end
	
	local function getFriendStatus(p1)
		-- upvalues: SignalsModule (upval), getFriendStatusSignal (copy)
		if p1 then
			return SignalsModule.createComputed(function(p2): boolean
				-- upvalues: getFriendStatusSignal (upval), p1 (copy)
				return getFriendStatusSignal(p1)(p2) == Enum.FriendStatus.Friend
			end)
		else
			return SignalsModule.createSignal(false)
		end
	end
	
	local function getIsFriendButtonDisabled(p1)
		-- upvalues: SignalsModule (upval), getFriendStatusSignal (copy)
		if p1 then
			return SignalsModule.createComputed(function(p2): boolean
				-- upvalues: getFriendStatusSignal (upval), p1 (copy)
				local FriendStatus = getFriendStatusSignal(p1)(p2)
				
				return FriendStatus == Enum.FriendStatus.Friend or FriendStatus == Enum.FriendStatus.FriendRequestSent
			end)
		else
			return SignalsModule.createSignal(false)
		end
	end
	
	local function getIsFriendButtonGrayedOut(p1)
		-- upvalues: SignalsModule (upval), getFriendStatusSignal (copy)
		if p1 then
			return SignalsModule.createComputed(function(p2): boolean
				-- upvalues: getFriendStatusSignal (upval), p1 (copy)
				return getFriendStatusSignal(p1)(p2) == Enum.FriendStatus.FriendRequestSent
			end)
		else
			return SignalsModule.createSignal(false)
		end
	end
	
	local function sendFriendRequest(Player)
		-- upvalues: LocalPlayer (copy)
		if Player and LocalPlayer then
			LocalPlayer:RequestFriendship(Player)
		end
	end
	
	local function initializeFriendStatusListener() --[[ Line: 192 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: LocalPlayer (copy), FriendStatusChangedConnection (ref), onFriendStatusChanged (copy)
		if LocalPlayer then
			FriendStatusChangedConnection = LocalPlayer.FriendStatusChanged:Connect(onFriendStatusChanged)
		end
	end
	
	local function cleanup()
		-- upvalues: FriendStatusChangedConnection (ref), T (ref)
		if FriendStatusChangedConnection then
			FriendStatusChangedConnection:Disconnect()
			FriendStatusChangedConnection = nil
		end
		T = {}
	end
	
	
	initializeFriendStatusListener()
	return {
		getShouldShowFriendButton = getShouldShowFriendButton,
		getFriendButtonText = getFriendButtonText,
		getFriendButtonVariant = getFriendButtonVariant,
		getFriendStatus = getFriendStatus,
		getIsFriendButtonDisabled = getIsFriendButtonDisabled,
		getIsFriendButtonGrayedOut = getIsFriendButtonGrayedOut,
		sendFriendRequest = sendFriendRequest,
		cleanup = cleanup
	}
end

return (createFriendStatusStore())