-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local GuiService = game:GetService("GuiService")
local Roact = require(Parent.PurchasePromptDeps).Roact
local RetryAfterUpsellModule = require(PurchasePrompt.Thunks.retryAfterUpsell)
local ConnectToStoreModule = require(PurchasePrompt.connectToStore)
local ExternalEventConnectionModule = require(script.Parent.ExternalEventConnection)

return (ConnectToStoreModule(nil, function(Callback)
	-- upvalues: RetryAfterUpsellModule (copy)
	return {
		onBrowserWindowClosed = function()
			-- upvalues: Callback (copy), RetryAfterUpsellModule (upval)
			Callback(RetryAfterUpsellModule())
		end
	}
end)(function(p1)
	-- upvalues: Roact (copy), ExternalEventConnectionModule (copy), GuiService (copy)
	return Roact.createElement(ExternalEventConnectionModule, {
		event = GuiService.BrowserWindowClosed,
		callback = p1.onBrowserWindowClosed
	})
end))