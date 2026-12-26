-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local KeycodeMappingsModule = require(script.Parent.KeycodeMappings)
local PlatformModule = require(script.Parent.Platform)
local GetInputPlatformModule = require(script.Parent.getInputPlatform)

return function(p1)
	-- upvalues: GetInputPlatformModule (copy), KeycodeMappingsModule (copy), PlatformModule (copy)
	local Name = p1.Name
	local KeycodeMappingsModuleEntry = KeycodeMappingsModule[GetInputPlatformModule()][Name]
	
	if KeycodeMappingsModuleEntry then
		return KeycodeMappingsModuleEntry
	else
		assert(KeycodeMappingsModule[PlatformModule.Default][Name], `{Name} has no associated BuilderIcon`)
		
		return KeycodeMappingsModule[PlatformModule.Default][Name]
	end
end