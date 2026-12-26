-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetSduiApiStoreModule = require(SduiSharedUtilities.getSduiApiStore)

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), GetSduiApiStoreModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState((ReactModule.useCallback(function(p4)
		-- upvalues: p2 (copy), p1 (copy), GetSduiApiStoreModule (upval), p3 (copy)
		local Text = if p2 then `{p1}_{p2}` else nil
		local EntrySurfacing = GetSduiApiStoreModule().getEntrySurfacing(p1, Text, p4)
		
		return EntrySurfacing and EntrySurfacing[p3]
	end, { p1, p2, p3 })))
end