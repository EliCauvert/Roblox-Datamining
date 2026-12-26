-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local HttpService = game:GetService("HttpService")
local Roact = require(script.Parent.Parent.Parent.dependencies).Roact
local MockProvidersModule = require(script.Parent.mockProviders)

return function(p1, p2)
	-- upvalues: HttpService (copy), MockProvidersModule (copy), Roact (copy)
	local p3 = p2 or {}
	local Parent = p3.parent
	
	if Parent == nil then
		Parent = Instance.new("Frame")
		Parent.Name = HttpService:GenerateGUID(false)
	end
	local MountResult = Roact.mount(MockProvidersModule(p1, p3), Parent)
	
	return Parent, function()
		-- upvalues: Roact (upval), MountResult (copy), Parent (ref)
		Roact.unmount(MountResult)
		Parent:Destroy()
	end
end