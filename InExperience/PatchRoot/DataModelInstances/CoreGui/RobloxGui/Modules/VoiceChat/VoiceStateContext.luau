-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Ended = game:GetEngineFeature("VoiceChatSupported") and Enum.VoiceChatState.Ended or nil
local Data = { voiceEnabled = false, voiceState = Ended }
local ReactModule = require(game:GetService("CorePackages").Packages.React)
local Default = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.VoiceChat.VoiceChatServiceManager).default
local Context = ReactModule.createContext(Data)

return {
	Provider = function(p1)
		-- upvalues: ReactModule (copy), Data (copy), Default (copy), Ended (copy), Context (copy)
		local UseStateResult, UseStateResult2 = ReactModule.useState(Data)
		
		local function updateVoiceState(_, NewState) --[[ Line: 52 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseStateResult (copy), UseStateResult2 (copy)
			if NewState ~= UseStateResult.voiceState then
				UseStateResult2({
					voiceEnabled = NewState ~= Enum.VoiceChatState.Ended,
					voiceState = NewState
				})
			end
		end
		
		ReactModule.useEffect(function()
			-- upvalues: Default (upval), UseStateResult (copy), UseStateResult2 (copy), updateVoiceState (copy), Ended (upval)
			local Flag = true
			local StateChangedConnection = nil
			
			if game:GetEngineFeature("VoiceChatSupported") then
				Default:asyncInit():andThen(function()
					-- upvalues: Flag (ref), Default (upval), UseStateResult (upval), UseStateResult2 (upval), StateChangedConnection (ref), updateVoiceState (upval)
					if Flag then
						Default:SetupParticipantListeners()
						local Service = Default:getService()
						
						if Service then
							local VoiceChatState = Service.VoiceChatState
							updateVoiceState(nil, VoiceChatState)
							StateChangedConnection = Service.StateChanged:Connect(updateVoiceState)
						end
					end
				end):catch(function()
					-- upvalues: Ended (upval), UseStateResult (upval), UseStateResult2 (upval), updateVoiceState (upval)
					updateVoiceState(nil, Ended)
				end)
			end
			return function()
				-- upvalues: Flag (ref), StateChangedConnection (ref)
				Flag = false
				
				if StateChangedConnection then
					StateChangedConnection:Disconnect()
					StateChangedConnection = nil
				end
			end
		end, {})
		
		return ReactModule.createElement(Context.Provider, { value = UseStateResult }, p1.children)
	end,
	Consumer = Context.Consumer,
	Context = Context,
	withVoiceState = function(Render)
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.createElement(Context.Consumer, { render = Render })
	end
}