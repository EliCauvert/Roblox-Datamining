-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local DefaultSquadContractModule = require(script.Parent.DefaultSquadContract)
local _ = require(script.Parent.SquadContractType)
local CryoModule = require(Parent.Cryo)

return function(p1)
	-- upvalues: CryoModule (copy), DefaultSquadContractModule (copy)
	return CryoModule.Dictionary.union(DefaultSquadContractModule, p1)
end