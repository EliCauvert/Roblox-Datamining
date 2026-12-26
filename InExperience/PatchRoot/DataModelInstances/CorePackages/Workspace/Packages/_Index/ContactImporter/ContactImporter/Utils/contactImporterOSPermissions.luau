-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ConstantsModule = require(script.Parent.Parent.Parent.ContactImporter.Common.Constants)
local EngineFeature = game:GetEngineFeature(ConstantsModule.UNIVERSAL_APP_CONTACT_IMPORTER_STORAGE_KEYS)

return {
	getLastOSPermissionSettings = function(_, p1): boolean
		-- upvalues: EngineFeature (copy), ConstantsModule (copy)
		if EngineFeature then
			local Success, Result = pcall(function()
				-- upvalues: p1 (copy), ConstantsModule (upval)
				return p1:GetItem(ConstantsModule.LOCAL_STORAGE_KEY_LAST_CONTACTS_OS_PERMISSIONS)
			end)
			
			return if Success then Result == "true" else false
		else
			return true
		end
	end,
	updateOSPermissionSettings = function(_, p1, p2)
		-- upvalues: EngineFeature (copy), ConstantsModule (copy)
		if EngineFeature then
			pcall(function()
				-- upvalues: p1 (copy), ConstantsModule (upval), p2 (copy)
				p1:SetItem(ConstantsModule.LOCAL_STORAGE_KEY_LAST_CONTACTS_OS_PERMISSIONS, (tostring(p2)))
				p1:Flush()
			end)
		end
	end
}