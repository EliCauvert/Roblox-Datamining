-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local Providers = p1.providers or {}
	local Data = {
		PageWrapper = ReactModule.createElement("Folder", {}, p1.children)
	}
	
	for i = #Providers, 1, -1 do
		local Provider = Providers[i]
		Data = {
			ProviderChildren = ReactModule.createElement(Provider.class, Provider.props, Data)
		}
	end
	return ReactModule.createElement("Folder", nil, Data)
end