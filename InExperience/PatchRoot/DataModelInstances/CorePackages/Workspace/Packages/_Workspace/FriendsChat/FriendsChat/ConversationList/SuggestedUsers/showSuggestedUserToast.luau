-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NotificationModalsManagerModule = require(script:FindFirstAncestor("FriendsChat").Parent.NotificationModalsManager)

return function(ToastTitle, p1)
	-- upvalues: NotificationModalsManagerModule (copy)
	if p1 then
		NotificationModalsManagerModule.SetUIBloxToast({
			toastTitle = ToastTitle,
			sequenceNumber = DateTime.now().UnixTimestampMillis
		})
	end
end