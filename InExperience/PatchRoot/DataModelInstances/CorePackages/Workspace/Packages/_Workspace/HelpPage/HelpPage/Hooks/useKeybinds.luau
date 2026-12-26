-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local _ = require(Parent.Configs.ConfigTypes)
local KeybindContextModule = require(Parent.Context.KeybindContext)
local FFlagHelpPageCCLModule = require(Parent.Flags.FFlagHelpPageCCL)
local UseAbilitiesModule = if FFlagHelpPageCCLModule then require(script.Parent.useAbilities) else nil

return function()
	-- upvalues: ReactModule (copy), KeybindContextModule (copy), FFlagHelpPageCCLModule (copy), UseAbilitiesModule (copy)
	local UseContextResult = ReactModule.useContext(KeybindContextModule)
	local UseAbilitiesModuleResult = if FFlagHelpPageCCLModule then UseAbilitiesModule() else nil
	
	if UseAbilitiesModuleResult == nil or UseContextResult.controls == nil then
		return UseContextResult
	end
	local Controls = {}
	
	for i, Control in UseContextResult.controls do
		if i ~= "Jump" then
			Controls[i] = Control
		end
	end
	for i, Value in UseAbilitiesModuleResult do
		Controls[i] = Value
	end
	return {
		abilitiesAvailable = true,
		groups = UseContextResult.groups,
		controls = Controls
	}
end