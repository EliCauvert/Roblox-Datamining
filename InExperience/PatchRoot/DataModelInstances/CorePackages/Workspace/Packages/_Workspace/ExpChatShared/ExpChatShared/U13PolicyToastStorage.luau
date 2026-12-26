-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PerUserAppStorageModule = require(script.Parent.perUserAppStorage)

return {
	hasBeenShown = function(): boolean
		-- upvalues: PerUserAppStorageModule (copy)
		return PerUserAppStorageModule.getEntry("ExpChatDictationU13PolicyToast").shown == true
	end,
	markShown = function()
		-- upvalues: PerUserAppStorageModule (copy)
		PerUserAppStorageModule.updateEntry("ExpChatDictationU13PolicyToast", function(p1)
			if p1.shown == true then
				return nil
			else
				p1.shown = true
				
				return p1
			end
		end)
	end
}