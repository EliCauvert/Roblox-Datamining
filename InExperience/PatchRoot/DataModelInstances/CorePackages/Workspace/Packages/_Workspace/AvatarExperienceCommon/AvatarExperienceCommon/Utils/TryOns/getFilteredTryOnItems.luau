-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.AvatarExperienceModel)
local GetTryOnItemComparisonDataModule = require(script.Parent.getTryOnItemComparisonData)
local GetShouldReplaceTryOnModule = require(script.Parent.getShouldReplaceTryOn)

function getFilteredTryOnItems(List, p1)
	-- upvalues: GetTryOnItemComparisonDataModule (copy), GetShouldReplaceTryOnModule (copy)
	local T = {}
	local T1 = {}
	local TryOnItemComparisonDataModule = GetTryOnItemComparisonDataModule(p1)
	
	for i, Value in List do
		if GetShouldReplaceTryOnModule(TryOnItemComparisonDataModule, (GetTryOnItemComparisonDataModule(Value))) then
			T1[i] = Value
		else
			T[i] = Value
		end
	end
	return T, T1
end

return getFilteredTryOnItems