-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local BuildChatPageViewModule = require(script.Parent.BuildChatPageView)
local UseBuildChatPageViewModelModule = require(script.Parent.useBuildChatPageViewModel)
local ChatCardEmphasisProviderModule = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisProvider)
local FFlagBuildChatIXPExposureModule = require(BuildExperience.Flags.FFlagBuildChatIXPExposure)
local FStringBuildChatIXPLayerModule = require(BuildExperience.Flags.FStringBuildChatIXPLayer)

return function(p1)
	-- upvalues: UseBuildChatPageViewModelModule (copy), FFlagBuildChatIXPExposureModule (copy), ReactModule (copy), IXPServiceWrapper (copy), FStringBuildChatIXPLayerModule (copy), ChatCardEmphasisProviderModule (copy), BuildChatPageViewModule (copy)
	local UseBuildChatPageViewModelModuleResult = UseBuildChatPageViewModelModule(p1)
	
	if FFlagBuildChatIXPExposureModule then
		ReactModule.useEffect(function()
			-- upvalues: IXPServiceWrapper (upval), FStringBuildChatIXPLayerModule (upval)
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringBuildChatIXPLayerModule)
		end, {})
	end
	return ReactModule.createElement(ChatCardEmphasisProviderModule, nil, ReactModule.createElement(BuildChatPageViewModule, UseBuildChatPageViewModelModuleResult))
end