-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceManageDevProductModule1 = SharedFlagsModule.FFlagBuildExperienceManageMonetizationTool and FFlagBuildExperienceManageDevProductModule
local List = {}
local ToolsByKind = {}
local LocalToolDefinition = nil

if FFlagBuildExperienceManageDevProductModule1 then
	local StudioManageMonetizationTool = CreatorAgentChatModule.StudioManageMonetizationTool
	local Data = {
		developerProduct = true,
		gamePass = SharedFlagsModule.FFlagBuildExperienceManageGamePass,
		subscription = SharedFlagsModule.FFlagBuildExperienceManageSubscription
	}
	
	for _, Kind in StudioManageMonetizationTool.KINDS do
		if Data[Kind] then
			table.insert(List, Kind)
			ToolsByKind[Kind] = StudioManageMonetizationTool.forKind(Kind, Data)
		end
	end
	LocalToolDefinition = StudioManageMonetizationTool.createLocalToolDefinition(List)
end
return {
	isEnabled = FFlagBuildExperienceManageDevProductModule1,
	toolsByKind = ToolsByKind,
	localToolDefinition = LocalToolDefinition
}