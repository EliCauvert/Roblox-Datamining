local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ContentModule = require(script.Parent.Content)
local ContentPluginModule = require(script.Parent.ContentPlugin)
local IsPluginSecurityModule = require(Foundation.Utility.isPluginSecurity)
local UsePluginModule = require(Foundation.Providers.Plugin.usePlugin)

local function PopoverContentProxy(Tbl, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), PopoverContentProxy (copy), UsePluginModule (copy), IsPluginSecurityModule (copy), ReactModule (copy), ContentPluginModule (copy), ContentModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(8, PopoverContentProxy)
	local _, UsePluginModuleResult2 = UsePluginModule()
	local CgResultEntry = CgResult[3]
	local CgResultEntry1 = CgResult[4]
	
	if CgResult[1] ~= Tbl or CgResult[2] ~= Ref then
		if Ref then
			CgResultEntry = table.clone(Tbl)
			CgResultEntry.ref = Ref
			CgResultEntry1 = CgResultEntry
		else
			CgResultEntry1 = Tbl
		end
		CgResult[1] = Tbl
		CgResult[2] = Ref
		CgResult[3] = CgResultEntry
		CgResult[4] = CgResultEntry1
	end
	if IsPluginSecurityModule() and UsePluginModuleResult2 then
		local CgResultEntry2 = CgResult[8]
		
		if CgResult[7] ~= CgResultEntry1 then
			CgResultEntry2 = ReactModule.createElement(ContentPluginModule, CgResultEntry1)
			CgResult[7] = CgResultEntry1
			CgResult[8] = CgResultEntry2
		end
		return CgResultEntry2
	else
		local CgResultEntry2 = CgResult[6]
		
		if CgResult[5] ~= CgResultEntry1 then
			CgResultEntry2 = ReactModule.createElement(ContentModule, CgResultEntry1)
			CgResult[5] = CgResultEntry1
			CgResult[6] = CgResultEntry2
		end
		return CgResultEntry2
	end
end

return ReactModule.forwardRef(PopoverContentProxy)