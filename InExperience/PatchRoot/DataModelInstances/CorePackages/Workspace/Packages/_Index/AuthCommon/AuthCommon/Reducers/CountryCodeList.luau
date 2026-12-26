-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SetCountryCodeListModule = require(script:FindFirstAncestor("AuthCommon").Actions.SetCountryCodeList)

return function(p1, p2)
	-- upvalues: SetCountryCodeListModule (copy)
	local p3 = p1 or {}
	assert(p3, "")
	
	if p2.type == SetCountryCodeListModule.name then
		p3 = p2.countryCodeList
	end
	return p3
end