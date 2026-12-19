local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local LogModule = require(Squads.Log)
local SubscribeModule = require(Parent.Realtime.subscribe)
local SquadsRequestsModule = require(Squads.Generated.SquadsRequests)
local SignalsModule = require(Parent.Signals)
local CreateGateModule = require(Squads.createGate)
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local list = {
	"WhoCanPartyWithMe",
	"WhoCanUsePartyVoiceWithMe",
	"WhoCanUsePartyChatWithMe"
}

return function(p1)
	-- upvalues: SquadsRequestsModule (copy), LogModule (copy), GetInputStoreModule (copy), SignalsModule (copy), SubscribeModule (copy), list (copy), CreateGateModule (copy), DelayWhileActiveModule (copy)
	local Host = p1.host
	local Chat = p1.chat
	
	local function fetchMetadata()
		-- upvalues: Chat (copy), SquadsRequestsModule (upval), LogModule (upval)
		local IdentityCheckResult = Chat.identityCheck()
		SquadsRequestsModule.GetChatMetadata():andThen(function(Result)
			-- upvalues: IdentityCheckResult (copy), Chat (upval)
			if IdentityCheckResult() then
				Chat.applyMetadata({
					isChatEnabled = type(Result) == "table" and Result.isChatEnabled == true
				})
				
				return
			end
		end):catch(function(Err)
			-- upvalues: LogModule (upval)
			LogModule.warning(`FetchChatData failed: {tostring(if type(Err) == "table" then Err.errorMessage else Err)}`)
		end)
	end
	
	local function mount()
		-- upvalues: Chat (copy), p1 (copy), GetInputStoreModule (upval), SignalsModule (upval), fetchMetadata (copy), SubscribeModule (upval), list (upval)
		local List = {}
		local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
		
		if ThirdPartyUserService == nil or not ThirdPartyUserService:IsChatRestrictionSupported() then
			Chat.applyThirdPartyStatus("NotRestricted")
		else
			local GetPreferredInput = p1.getPreferredInput or GetInputStoreModule().getPreferredInput
			local Connection = ThirdPartyUserService:GetPropertyChangedSignal("FriendCommunicationRestrictionStatus"):Connect(function()
				-- upvalues: ThirdPartyUserService (copy), GetPreferredInput (copy), Chat (upval)
				local Name = ThirdPartyUserService.FriendCommunicationRestrictionStatus.Name
				
				if Name == "Unknown" and GetPreferredInput(false) ~= "Directional" then
					Name = "NotRestricted"
				end
				Chat.applyThirdPartyStatus(Name)
			end)
			table.insert(List, function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end)
			table.insert(List, SignalsModule.createEffect(function(p2)
				-- upvalues: GetPreferredInput (copy), ThirdPartyUserService (copy), Chat (upval)
				GetPreferredInput(p2)
				local Name = ThirdPartyUserService.FriendCommunicationRestrictionStatus.Name
				
				if Name == "Unknown" and GetPreferredInput(false) ~= "Directional" then
					Name = "NotRestricted"
				end
				Chat.applyThirdPartyStatus(Name)
			end))
		end
		fetchMetadata()
		table.insert(List, SubscribeModule("UserSettingsChanged", {
			onEvent = function(p2)
				-- upvalues: list (upval), fetchMetadata (upval)
				local SettingsChanged = if type(p2) == "table" then p2.SettingsChanged else nil
				
				if type(SettingsChanged) ~= "table" then return end
				for _, value in list do
					if table.find(SettingsChanged, value) ~= nil then
						fetchMetadata()
						break
					end
				end
			end,
			onResync = function(p3)
				-- upvalues: fetchMetadata (upval)
				if p3 == "resumed" then
					fetchMetadata()
				end
			end
		}))
		
		return function()
			-- upvalues: List (copy)
			for i = #List, 1, -1 do
				List[i]()
			end
		end
	end
	
	return {
		start = function()
			-- upvalues: CreateGateModule (upval), Host (copy), mount (copy), SignalsModule (upval), DelayWhileActiveModule (upval)
			local GateModule = CreateGateModule(Host)
			local Callback1 = nil
			local v1 = nil
			local Callback = nil
			local v2 = nil
			
			local function _(p3)
				-- upvalues: v1 (ref), Callback1 (ref), mount (upval)
				v1 = p3
				Callback1 = mount()
			end
			
			local Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: GateModule (copy), Host (upval), v2 (ref), Callback (ref), Callback1 (ref), v1 (ref), mount (upval), DelayWhileActiveModule (upval)
				local GateModuleResult = GateModule(p3)
				local UserIdResult = Host.identity.userId(p3)
				local IsNotUserIdResultMatch = UserIdResult ~= v2
				v2 = UserIdResult
				
				if Callback then
					Callback()
					Callback = nil
				end
				if Callback1 ~= nil and (not GateModuleResult or UserIdResult ~= v1) then
					Callback1()
					Callback1 = nil
				end
				if not GateModuleResult or Callback1 ~= nil then return end
				if v1 == nil or v1 == UserIdResult and not IsNotUserIdResultMatch then
					v1 = UserIdResult
					Callback1 = mount()
					
					return
				else
					Callback = DelayWhileActiveModule(0, function()
						-- upvalues: Callback (upval), UserIdResult (copy), v1 (upval), Callback1 (upval), mount (upval)
						Callback = nil
						v1 = UserIdResult
						Callback1 = mount()
					end)
				end
			end)
			
			return function()
				-- upvalues: Effect (copy), Callback (ref), Callback1 (ref)
				Effect()
				
				if Callback then
					Callback()
					Callback = nil
				end
				if Callback1 ~= nil then
					Callback1()
					Callback1 = nil
				end
			end
		end
	}
end