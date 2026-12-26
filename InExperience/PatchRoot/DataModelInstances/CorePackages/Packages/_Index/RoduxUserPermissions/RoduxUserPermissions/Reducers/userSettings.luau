-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local _ = require(Parent.Types.ReducerTypes)
local Config = { canUploadContacts = nil }

return function(p1)
	-- upvalues: RoduxModule (copy), Config (copy)
	local NetworkingUserSettings = p1.networkingUserSettings
	
	return RoduxModule.createReducer(Config, {
		[NetworkingUserSettings.GetUserSettings.Succeeded.name] = function(_, p2)
			return {
				canUploadContacts = p2.responseBody and p2.responseBody.canUploadContacts
			}
		end,
		[NetworkingUserSettings.UpdateUserSettings.Succeeded.name] = function(p2, p3)
			return if p3.postBody and p3.postBody.canUploadContacts ~= nil then { canUploadContacts = p3.postBody.canUploadContacts } else p2
		end
	})
end