-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local InsertService = game:GetService("InsertService")
local Modules = game:GetService("CoreGui"):WaitForChild("RobloxGui", math.huge).Modules

local function getRelativePathArray(Modules, p1)
	local Names = {}
	while p1 ~= Modules do
		if p1 == nil then
			return nil
		end
		table.insert(Names, 1, p1.Name)
		p1 = p1.Parent
	end
	return Names
end

local function isByteCodeMode(): boolean --[[ Line: 45 | Recovered 1 call inlined by the compiler ]]
	return script.Source == ""
end

return {
	getSourceForServerScript = function(p2)
		-- upvalues: Modules (copy), getRelativePathArray (copy)
		if p2.Source ~= "" then
			return p2.Source
		end
		local SourceCode = Modules.SourceCode
		local RelativePathArray = getRelativePathArray(Modules, p2)
		
		if RelativePathArray == nil then
			error("Instance is not a descendant of the byte code root")
		end
		local Child = SourceCode
		
		for i = 1, #RelativePathArray do
			Child = Child:FindFirstChild(RelativePathArray[i])
		end
		if Child == nil then
			error("No source found for instance")
		end
		return Child.Source
	end,
	initSourceCodeFolder = function()
		-- upvalues: InsertService (copy), Modules (copy), isByteCodeMode (copy)
		if isByteCodeMode() then
			local ServerCoreScriptsRbxm = InsertService:LoadLocalAsset("rbxasset://models/ServerCoreScripts.rbxm")
			local SourceCode = Instance.new("Folder")
			SourceCode.Name = "SourceCode"
			SourceCode.Parent = Modules
			local Common = ServerCoreScriptsRbxm.Common
			ServerCoreScriptsRbxm.Server.Parent = SourceCode
			Common.Parent = SourceCode
		end
	end
}