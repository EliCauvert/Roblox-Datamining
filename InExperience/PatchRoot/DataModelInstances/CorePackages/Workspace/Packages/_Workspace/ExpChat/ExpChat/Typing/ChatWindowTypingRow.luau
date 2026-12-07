local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local TypingModule = require(Parent.ChatUIPrimitives.Typing)
local ExpChatTypingIndicatorsExperimentation = require(Parent.SocialExperiments).ExpChatTypingIndicatorsExperimentation
local ChatWindowTypingExposureStateModule = require(script.Parent.ChatWindowTypingExposureState)
local GetChatWindowTypingChannelModule = require(script.Parent.getChatWindowTypingChannel)
local MergeBindableScalarModule = require(ExpChat.ChatWindow.Helpers.mergeBindableScalar)

local function getChannel()
	-- upvalues: ExpChatSharedModule (copy), GetChatWindowTypingChannelModule (copy)
	local Store = ExpChatSharedModule.context.store
	
	if Store == nil then
		return nil
	else
		local State = Store:getState()
		
		return if State.ChatVisibility.isChatWindowEnabled.value then GetChatWindowTypingChannelModule(State) else nil
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), getChannel (copy), ExpChatSharedModule (copy), TypingModule (copy), SignalsModule (copy), ChatWindowTypingExposureStateModule (copy), ExpChatTypingIndicatorsExperimentation (copy), SignalsReactModule (copy), MergeBindableScalarModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(getChannel)
	ReactModule.useEffect(function()
		-- upvalues: ExpChatSharedModule (upval), UseStateResult2 (copy), getChannel (upval)
		local Store = ExpChatSharedModule.context.store
		
		if Store == nil then
			return nil
		else
			local function update()
				-- upvalues: UseStateResult2 (upval), getChannel (upval)
				UseStateResult2(getChannel())
			end
			
			UseStateResult2(getChannel())
			local ChangedConnection = Store.changed:connect(update)
			
			return function()
				-- upvalues: ChangedConnection (copy)
				ChangedConnection:disconnect()
			end
		end
	end, {})
	local TypingStore = TypingModule.getTypingStore()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), TypingStore (copy)
		return if UseStateResult then TypingStore.displayedTypers(UseStateResult) else nil
	end, { TypingStore, UseStateResult or false })
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), ChatWindowTypingExposureStateModule (upval), UseMemoResult (copy), ExpChatTypingIndicatorsExperimentation (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: ChatWindowTypingExposureStateModule (upval), UseMemoResult (upval), ExpChatTypingIndicatorsExperimentation (upval)
			ChatWindowTypingExposureStateModule.getHasLogged(p2)
			
			if UseMemoResult then
				UseMemoResult(p2)
			end
			return ExpChatTypingIndicatorsExperimentation.isTypingShown()
		end)
	end, { UseMemoResult or false })))
	TypingModule.Debug.gate("legacyTypingRow", { channel = UseStateResult, isShown = UseSignalStateResult })
	
	if UseStateResult == nil or not UseSignalStateResult then
		return nil
	else
		local ChatWindowSettings = p1.chatWindowSettings or {}
		
		return ReactModule.createElement("CanvasGroup", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			GroupTransparency = p1.textTransparency or 0
		}, {
			Row = ReactModule.createElement(TypingModule.TypingIndicatorRow, {
				store = TypingStore,
				channel = UseStateResult,
				textColor = ChatWindowSettings.TextColor3,
				textStrokeColor = ChatWindowSettings.TextStrokeColor3,
				textStrokeTransparency = if p1.textTransparency and ChatWindowSettings.TextStrokeTransparency ~= nil then MergeBindableScalarModule(ChatWindowSettings.TextStrokeTransparency, p1.textTransparency) else ChatWindowSettings.TextStrokeTransparency
			})
		})
	end
end