local ToastRodux = script:FindFirstAncestor("ToastRodux")
local SharedFlagsModule = require(ToastRodux.Parent.SharedFlags)
local RemoveCurrentToastMessageModule = require(ToastRodux.Actions.RemoveCurrentToastMessage)
local SetCurrentToastMessageModule = require(ToastRodux.Actions.SetCurrentToastMessage)
local self = setmetatable({}, { __mode = "k" })

return function(ToastMessage, p1)
	-- upvalues: self (copy), RemoveCurrentToastMessageModule (copy), SharedFlagsModule (copy), SetCurrentToastMessageModule (copy)
	return function(Key)
		-- upvalues: p1 (copy), self (upval), ToastMessage (copy), RemoveCurrentToastMessageModule (upval), SharedFlagsModule (upval), SetCurrentToastMessageModule (upval)
		if p1 then
			local SelfEntry = self[Key]
			
			if SelfEntry ~= nil then
				SelfEntry.toastMessage = ToastMessage
				
				return
			end
			local CurrentToastMessage = Key:getState().CurrentToastMessages.currentToastMessage
			
			if CurrentToastMessage ~= nil and CurrentToastMessage.toastMessage == ToastMessage.toastMessage and CurrentToastMessage.isLocalized == ToastMessage.isLocalized then
				Key:dispatch(RemoveCurrentToastMessageModule())
				local config = { toastMessage = ToastMessage }
				self[Key] = config
				task.delay(math.max(0, SharedFlagsModule.FIntMomentsLinkCopiedReplaceGapMs) / 1000, function()
					-- upvalues: self (upval), Key (copy), SetCurrentToastMessageModule (upval), config (copy)
					self[Key] = nil
					Key:dispatch(SetCurrentToastMessageModule(config.toastMessage))
				end)
				
				return
			end
		end
		Key:dispatch(SetCurrentToastMessageModule(ToastMessage))
	end
end