-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local UseAdditionalAuditContentFunction = require(AuthCommon.Stores.AuditContentContext.AuditContentContext).useAdditionalAuditContent
local GetFFlagEnableAuditSystemModule = require(AuthCommon.Flags.GetFFlagEnableAuditSystem)

return function(p1)
	-- upvalues: GetFFlagEnableAuditSystemModule (copy), UseAdditionalAuditContentFunction (copy)
	if GetFFlagEnableAuditSystemModule() then
		UseAdditionalAuditContentFunction(p1.contentKey, p1.value)
		
		return nil
	else
		return nil
	end
end