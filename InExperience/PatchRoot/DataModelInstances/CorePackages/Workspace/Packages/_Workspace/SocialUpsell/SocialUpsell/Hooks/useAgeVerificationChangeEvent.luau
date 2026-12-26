-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local ReactModule = require(SocialUpsell.Parent.React)
local GetAgeVerifiedChangedSignalModule = require(SocialUpsell.Signals.GetAgeVerifiedChangedSignal)

return function(p1)
	-- upvalues: ReactModule (copy), GetAgeVerifiedChangedSignalModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: GetAgeVerifiedChangedSignalModule (upval), p1 (copy)
		local AgeVerifiedChangedSignalModule = GetAgeVerifiedChangedSignalModule()
		
		if p1 then
			AgeVerifiedChangedSignalModule:connect(p1)
		end
		return function() end
	end, { p1 })
	
	return nil
end