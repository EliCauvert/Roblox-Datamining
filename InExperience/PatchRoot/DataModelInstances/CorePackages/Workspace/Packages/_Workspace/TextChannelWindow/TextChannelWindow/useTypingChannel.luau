local IXPService = game:GetService("IXPService")
local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local TypingModule = require(Parent.ChatUIPrimitives.Typing)
local ExpChatTypingIndicatorsExperimentation = require(Parent.SocialExperiments).ExpChatTypingIndicatorsExperimentation

local function _(List, p1): boolean
	for _, value in List do
		if value ~= p1 then
			return true
		end
	end
	return false
end

return function(p2)
	-- upvalues: ReactModule (copy), ExpChatTypingIndicatorsExperimentation (copy), SignalsModule (copy), IXPService (copy), TypingModule (copy)
	local Channel = p2.channel
	local IsRendering = p2.isRendering
	local CanLocalUserChat = p2.canLocalUserChat
	local Store = p2.store
	local UseStateResult, UseStateResult2 = ReactModule.useState(ExpChatTypingIndicatorsExperimentation.isTypingShown)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), Channel (copy), IsRendering (copy), ExpChatTypingIndicatorsExperimentation (upval), CanLocalUserChat (copy), Store (copy), UseStateResult2 (copy), SignalsModule (upval), IXPService (upval)
		if UseStateResult or Channel == nil or not IsRendering or not ExpChatTypingIndicatorsExperimentation.isTypingEnabled(CanLocalUserChat) then
			return nil
		else
			local DisplayedTypersResult = Store.displayedTypers(Channel)
			local Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: DisplayedTypersResult (copy), Store (upval), ExpChatTypingIndicatorsExperimentation (upval), CanLocalUserChat (upval), UseStateResult2 (upval)
				DisplayedTypersResult(p3)
				local LocalUserId = Store.localUserId
				local Flag = false
				
				for _, value in DisplayedTypersResult(false) do
					if value ~= LocalUserId then
						Flag = true
						break
					end
				end
				if Flag then
					ExpChatTypingIndicatorsExperimentation.logTypingExposure(CanLocalUserChat)
				end
				if ExpChatTypingIndicatorsExperimentation.isTypingShown() then
					UseStateResult2(true)
				end
			end)
			local OnUserLayerLoadingStatusChangedConnection = IXPService.OnUserLayerLoadingStatusChanged:Connect(function()
				-- upvalues: DisplayedTypersResult (copy), Store (upval), ExpChatTypingIndicatorsExperimentation (upval), CanLocalUserChat (upval), UseStateResult2 (upval)
				local LocalUserId = Store.localUserId
				local Flag = false
				
				for _, value in DisplayedTypersResult(false) do
					if value ~= LocalUserId then
						Flag = true
						break
					end
				end
				if Flag then
					ExpChatTypingIndicatorsExperimentation.logTypingExposure(CanLocalUserChat)
				end
				if ExpChatTypingIndicatorsExperimentation.isTypingShown() then
					UseStateResult2(true)
				end
			end)
			
			return function()
				-- upvalues: Effect (copy), OnUserLayerLoadingStatusChangedConnection (copy)
				Effect()
				OnUserLayerLoadingStatusChangedConnection:Disconnect()
			end
		end
	end, {
		UseStateResult,
		Channel,
		IsRendering,
		CanLocalUserChat,
		Store
	})
	local IsTypingEnabled = ExpChatTypingIndicatorsExperimentation.isTypingEnabled(CanLocalUserChat)
	TypingModule.Debug.gate("tcwTypingChannel", {
		channel = Channel,
		isRendering = IsRendering,
		canLocalUserChat = CanLocalUserChat,
		isEnabled = IsTypingEnabled,
		isShown = UseStateResult
	})
	
	return if UseStateResult and IsTypingEnabled then Channel else nil
end