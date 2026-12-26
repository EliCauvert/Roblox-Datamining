-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ContentModule = require(script.Parent.Content)
local ContentPluginModule = require(script.Parent.ContentPlugin)
local IsPluginSecurityModule = require(Foundation.Utility.isPluginSecurity)
local UsePluginModule = require(Foundation.Providers.Plugin.usePlugin)

return ReactModule.forwardRef(function(Tbl, Ref)
	-- upvalues: UsePluginModule (copy), IsPluginSecurityModule (copy), ReactModule (copy), ContentPluginModule (copy), ContentModule (copy)
	local _, UsePluginModuleResult2 = UsePluginModule()
	local Tbl1 = Tbl
	
	if Ref then
		Tbl1 = table.clone(Tbl)
		Tbl1.ref = Ref
	end
	if IsPluginSecurityModule() and UsePluginModuleResult2 then
		return ReactModule.createElement(ContentPluginModule, Tbl1)
	else
		return ReactModule.createElement(ContentModule, Tbl1)
	end
end)