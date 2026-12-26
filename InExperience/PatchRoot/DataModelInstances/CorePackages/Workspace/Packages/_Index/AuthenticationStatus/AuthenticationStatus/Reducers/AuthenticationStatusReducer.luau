-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AuthenticationStatus = script:FindFirstAncestor("AuthenticationStatus")
local Parent = AuthenticationStatus.Parent
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local SetAuthenticationStatusModule = require(AuthenticationStatus.Actions.SetAuthenticationStatus)
local CryoModule = require(Parent.Cryo)

return function(p1, p2)
	-- upvalues: LoginStatus (copy), SetAuthenticationStatusModule (copy), CryoModule (copy)
	local p3 = p1 or { status = LoginStatus.UNKNOWN }
	
	if p2.type == SetAuthenticationStatusModule.name then
		p3 = CryoModule.Dictionary.join(p3, { status = p2.status })
	end
	return p3
end