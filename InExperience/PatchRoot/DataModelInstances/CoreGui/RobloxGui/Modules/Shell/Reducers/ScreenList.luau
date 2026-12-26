-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Actions = game:GetService("CoreGui").RobloxGui.Modules.Shell.Actions
local InsertScreenModule = require(Actions.InsertScreen)
local RemoveScreenModule = require(Actions.RemoveScreen)
local Immutable = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Immutable

return function(p1, p2)
	-- upvalues: InsertScreenModule (copy), Immutable (copy), RemoveScreenModule (copy)
	local p3 = p1 or {}
	assert(p3, "")
	
	if p2.type == InsertScreenModule.name then
		local AppendResult = Immutable.Append(p3, p2.item)
		table.sort(AppendResult, function(A, B): boolean
			return if A.priority == B.priority then B.createdAt < A.createdAt else B.priority < A.priority
		end)
		
		return AppendResult
	elseif p2.type == RemoveScreenModule.name then
		return Immutable.RemoveValueFromList(p3, p2.item)
	else
		return p3
	end
end