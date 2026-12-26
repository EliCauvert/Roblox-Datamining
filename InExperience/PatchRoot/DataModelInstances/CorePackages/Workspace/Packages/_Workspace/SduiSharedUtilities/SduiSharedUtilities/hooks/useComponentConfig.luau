-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local GetSduiApiStoreModule = require(SduiSharedUtilities.getSduiApiStore)
local FFlagSduiSignalStateNoStaleRead = require(Parent.SharedFlags).FFlagSduiSignalStateNoStaleRead

return function(p1, p2)
	-- upvalues: ReactModule (copy), GetSduiApiStoreModule (copy), FFlagSduiSignalStateNoStaleRead (copy), SduiCoreSystemModule (copy), SignalsReactModule (copy)
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: p2 (copy), p1 (copy), GetSduiApiStoreModule (upval)
		local Text = if p2 then `{p1}_{p2}` else nil
		
		return GetSduiApiStoreModule().getRootConfig(p1, p3, Text)
	end, { p1, p2 })
	
	if FFlagSduiSignalStateNoStaleRead then
		return SduiCoreSystemModule.useCurrentSignalState(UseResult)
	else
		return SignalsReactModule.useSignalState(UseResult)
	end
end