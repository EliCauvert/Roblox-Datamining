-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local RunService = game:GetService("RunService")
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local SignalsModule = require(Parent.Signals)
local GetFriendsChatNavigationStoreModule = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local IsFocusRequestFreshModule = require(FriendsChat.Focus.isFocusRequestFresh)
local UseClearFocusOnReusedRowModule = require(script.Parent.useClearFocusOnReusedRow)
local FocusNavigationContext = ReactFocusNavigationModule.FocusNavigationContext

return function(Current, Callback)
	-- upvalues: ReactModule (copy), FocusNavigationContext (copy), UseClearFocusOnReusedRowModule (copy), GetFriendsChatNavigationStoreModule (copy), SignalsModule (copy), IsFocusRequestFreshModule (copy), RunService (copy)
	local UseContextResult = ReactModule.useContext(FocusNavigationContext)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(Current)
	UseRefResult1.current = Current
	local UseRefResult2 = ReactModule.useRef(nil)
	UseClearFocusOnReusedRowModule(UseRefResult, UseRefResult2)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy)
		local Current = UseRefResult.current
		local Current1 = UseRefResult1.current
		
		if Current == nil or Current1 == nil then
			return nil
		else
			return Current.findRow(Current1)
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: GetFriendsChatNavigationStoreModule (upval), UseContextResult (copy), SignalsModule (upval), UseRefResult3 (copy), IsFocusRequestFreshModule (upval), UseResult (copy), Callback (copy), RunService (upval)
		local FriendsChatNavigationStoreModule = GetFriendsChatNavigationStoreModule(false)
		
		local function getFocused() --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseContextResult (upval)
			return if UseContextResult == nil then nil else UseContextResult.focusedGuiObject:getValue()
		end
		
		local HeartbeatConnection = nil
		
		local function stopWaiting() --[[ Line: 61 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: HeartbeatConnection (ref)
			if HeartbeatConnection ~= nil then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: HeartbeatConnection (ref), FriendsChatNavigationStoreModule (copy), UseRefResult3 (upval), UseContextResult (upval), IsFocusRequestFreshModule (upval), UseResult (upval), Callback (upval), RunService (upval), stopWaiting (copy), getFocused (copy)
			stopWaiting()
			local ConversationListFocusRequestTime = FriendsChatNavigationStoreModule.getConversationListFocusRequestTime(p1)
			
			if ConversationListFocusRequestTime == nil then return end
			local Current = UseRefResult3.current
			local Focused = nil
			
			if Current == nil or Current.requestTime ~= ConversationListFocusRequestTime then
				Focused = getFocused()
				UseRefResult3.current = {
					requestTime = ConversationListFocusRequestTime,
					focused = Focused
				}
			else
				Focused = Current.focused
			end
			local function tryConsume(): boolean
				-- upvalues: UseContextResult (upval), IsFocusRequestFreshModule (upval), ConversationListFocusRequestTime (copy), Focused (ref), UseResult (upval), Callback (upval), FriendsChatNavigationStoreModule (upval), getFocused (upval)
				local Focused1 = getFocused()
				local NoFocused: boolean = IsFocusRequestFreshModule(ConversationListFocusRequestTime, os.clock(), 5) and (Focused1 == nil or Focused1 == Focused)
				local UseResultResult = if NoFocused then UseResult() else nil
				
				if NoFocused and UseResultResult == nil then
					return false
				end
				if UseResultResult ~= nil then
					Callback(UseResultResult)
				end
				FriendsChatNavigationStoreModule.clearConversationListFocusRequest()
				
				return true
			end
			
			if not tryConsume() then
				HeartbeatConnection = RunService.Heartbeat:Connect(function()
					-- upvalues: tryConsume (copy), HeartbeatConnection (upval)
					if tryConsume() and HeartbeatConnection ~= nil then
						HeartbeatConnection:Disconnect()
						HeartbeatConnection = nil
					end
				end)
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), HeartbeatConnection (ref), stopWaiting (copy)
			Effect()
			stopWaiting()
		end
	end, { UseContextResult, UseResult, Callback })
	
	return UseRefResult, (ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult2 (copy), UseResult (copy)
		local Current = UseRefResult.current
		
		if Current == nil then
			return {}
		else
			local Current1 = UseRefResult2.current
			local Row = (if Current1 == nil then nil else Current.findRow(Current1)) or UseResult()
			
			return if Row == nil then {} else { Row }
		end
	end, { UseResult }))
end