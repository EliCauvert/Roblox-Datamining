-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local ReactModule = require(Parent.React)
local GetVoiceStoreModule = require(ExpChat.Stores.GetVoiceStore)
local _ = require(ExpChat.Stores.GetVoiceStore.createVoiceStore)
local VoiceStoreModule = GetVoiceStoreModule(false)
local Signal = SignalsModule.createSignal(nil)

return function(p1)
	-- upvalues: VoiceStoreModule (copy), UseSignalStateFunction (copy), Signal (copy), ReactModule (copy)
	return function(Tbl)
		-- upvalues: VoiceStoreModule (upval), UseSignalStateFunction (upval), Signal (upval), ReactModule (upval), p1 (copy)
		local UserId = Tbl.userId
		local OrCreateVoiceState = (if UserId then VoiceStoreModule.getOrCreateVoiceState(UserId) else nil) or Signal
		local Copy = table.clone(Tbl)
		Copy.voiceState = UseSignalStateFunction(OrCreateVoiceState)
		
		return ReactModule.createElement(p1, Copy)
	end
end