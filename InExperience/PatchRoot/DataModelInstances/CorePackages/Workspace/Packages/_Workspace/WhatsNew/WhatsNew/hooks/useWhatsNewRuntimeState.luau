-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local SignalsReactModule = require(WhatsNew.Parent.SignalsReact)
local _ = require(WhatsNew.Types)
local GetWhatsNewStoreModule = require(WhatsNew.store.GetWhatsNewStore)

return function()
	-- upvalues: GetWhatsNewStoreModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState(GetWhatsNewStoreModule().getRuntimeStateSignal)
end