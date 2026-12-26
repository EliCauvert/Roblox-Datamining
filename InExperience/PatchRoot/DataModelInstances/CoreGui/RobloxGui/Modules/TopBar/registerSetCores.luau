-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local StarterGui = game:GetService("StarterGui")
local FFlagTopBarSignalizeSetCores = require(game:GetService("CorePackages").Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarSignalizeSetCores
local SetTopBarEnabledModule = require(script.Parent.Actions.SetTopBarEnabled)

local function registerSetCores(p1)
	-- upvalues: StarterGui (copy), SetTopBarEnabledModule (copy)
	StarterGui:RegisterSetCore("TopbarEnabled", function(Enabled: boolean)
		-- upvalues: p1 (copy), SetTopBarEnabledModule (upval)
		if type(Enabled) == "boolean" then
			p1:dispatch(SetTopBarEnabledModule(Enabled))
		else
			error("SetCore TopbarEnabled argument must be a boolean", 2)
		end
	end)
	StarterGui:RegisterGetCore("TopbarEnabled", function()
		-- upvalues: p1 (copy)
		return p1:getState().displayOptions.topbarEnabled
	end)
end

return if FFlagTopBarSignalizeSetCores then nil else registerSetCores