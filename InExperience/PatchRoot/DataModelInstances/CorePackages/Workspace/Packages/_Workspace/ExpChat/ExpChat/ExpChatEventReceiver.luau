-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Chat = game:GetService("Chat")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local ReactModule = require(Parent.React)
local SocialUpsellEventReceiver = require(Parent.SocialUpsell).SocialUpsellEventReceiver

return function()
	-- upvalues: ReactModule (copy), Chat (copy), SocialUpsellEventReceiver (copy)
	return ReactModule.createElement(SocialUpsellEventReceiver, {
		onAgeVerifiedChange = ReactModule.useCallback(function()
			-- upvalues: Chat (upval)
			if game:GetEngineFeature("ChatReconcileAccess") then
				Chat:ReconcileCommunicationAccess()
			end
		end, {})
	})
end