-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local _ = require(Parent.Types.ReducerTypes)
local Flags = { prefillDiscoverabilitySetting = false }

return function(p1)
	-- upvalues: RoduxModule (copy), Flags (copy)
	return RoduxModule.createReducer(Flags, {
		[p1.networkingUserSettings.GetUserSettingsMetadata.Succeeded.name] = function(_, p2)
			return {
				prefillDiscoverabilitySetting = p2.responseBody and p2.responseBody.prefillDiscoverabilitySetting
			}
		end
	})
end