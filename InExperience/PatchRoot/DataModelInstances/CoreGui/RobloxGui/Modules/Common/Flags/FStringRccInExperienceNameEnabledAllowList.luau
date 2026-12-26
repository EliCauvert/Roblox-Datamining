-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RccInExperienceNameSettingsEnabledAllowList = game:DefineFastString("RccInExperienceNameSettingsEnabledAllowList", "")
local T = nil

return {
	isAllowListedUserId = function(p1): boolean
		-- upvalues: T (ref), RccInExperienceNameSettingsEnabledAllowList (copy)
		local Text = tostring(p1)
		
		if T == nil then
			T = {}
			
			for i in string.gmatch(RccInExperienceNameSettingsEnabledAllowList, "[^,]+") do
				T[i] = true
			end
		end
		return T[Text] == true
	end
}