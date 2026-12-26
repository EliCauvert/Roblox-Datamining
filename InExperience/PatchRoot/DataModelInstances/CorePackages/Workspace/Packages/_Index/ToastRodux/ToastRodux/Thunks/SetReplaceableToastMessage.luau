-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ToastRodux = script:FindFirstAncestor("ToastRodux")
local SharedFlagsModule = require(ToastRodux.Parent.SharedFlags)
local RemoveCurrentToastMessageModule = require(ToastRodux.Actions.RemoveCurrentToastMessage)
local SetCurrentToastMessageModule = require(ToastRodux.Actions.SetCurrentToastMessage)
local Meta = setmetatable({}, { __mode = "k" })

return function(ToastMessage, p1)
	-- upvalues: Meta (copy), RemoveCurrentToastMessageModule (copy), SharedFlagsModule (copy), SetCurrentToastMessageModule (copy)
	return function(Key)
		-- upvalues: p1 (copy), Meta (upval), ToastMessage (copy), RemoveCurrentToastMessageModule (upval), SharedFlagsModule (upval), SetCurrentToastMessageModule (upval)
		if p1 then
			local Entry = Meta[Key]
			
			if Entry ~= nil then
				Entry.toastMessage = ToastMessage
				
				return
			end
			local CurrentToastMessage = Key:getState().CurrentToastMessages.currentToastMessage
			
			if CurrentToastMessage ~= nil and CurrentToastMessage.toastMessage == ToastMessage.toastMessage and CurrentToastMessage.isLocalized == ToastMessage.isLocalized then
				Key:dispatch(RemoveCurrentToastMessageModule())
				local Data = { toastMessage = ToastMessage }
				Meta[Key] = Data
				task.delay(math.max(0, SharedFlagsModule.FIntMomentsLinkCopiedReplaceGapMs) / 1000, function()
					-- upvalues: Meta (upval), Key (copy), SetCurrentToastMessageModule (upval), Data (copy)
					Meta[Key] = nil
					Key:dispatch(SetCurrentToastMessageModule(Data.toastMessage))
				end)
				
				return
			end
		end
		Key:dispatch(SetCurrentToastMessageModule(ToastMessage))
	end
end