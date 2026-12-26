-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConstantsModule = require(script.Parent.Constants)

return function(Response)
	-- upvalues: ConstantsModule (copy)
	return if typeof(Response) == "table" and (Response.credentialType == nil and Response.errorCode == nil and (typeof(Response.id) == "string" and typeof(Response.response) == "table")) then {
		credentialType = ConstantsModule.CredentialsTypes.FIDO2,
		response = Response
	} else Response
end