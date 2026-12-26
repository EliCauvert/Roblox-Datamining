-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.DataHydration)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local _ = require(script.Parent.Types)
local ActionFactoriesModule = require(script.Parent.actionFactories)

return function(p1, p2)
	-- upvalues: ActionFactoriesModule (copy), ButtonVariant (copy)
	local List = {}
	
	if p1 == nil or p1.actions == nil then
		return List
	end
	local Flag = false
	
	for _, Action in p1.actions do
		local ActionFactoriesModuleEntry = ActionFactoriesModule[Action.type]
		
		if ActionFactoriesModuleEntry ~= nil then
			local ActionFactoriesModuleEntryResult = ActionFactoriesModuleEntry(p2)
			
			if ActionFactoriesModuleEntryResult ~= nil then
				if ActionFactoriesModuleEntryResult.render == nil then
					if Flag then
						if ActionFactoriesModuleEntryResult.variant ~= ButtonVariant.Utility then
							ActionFactoriesModuleEntryResult.variant = ButtonVariant.Standard
						end
					else
						ActionFactoriesModuleEntryResult.variant = ActionFactoriesModuleEntryResult.variant or ButtonVariant.Emphasis
					end
					Flag = true
				end
				table.insert(List, ActionFactoriesModuleEntryResult)
			end
		end
	end
	return List
end