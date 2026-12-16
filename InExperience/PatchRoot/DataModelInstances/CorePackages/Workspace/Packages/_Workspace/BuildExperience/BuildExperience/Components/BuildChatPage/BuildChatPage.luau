local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local BuildChatPageViewModule = require(script.Parent.BuildChatPageView)
local UseBuildChatPageViewModelModule = require(script.Parent.useBuildChatPageViewModel)
local BuildUIChatHostProviderModule = require(BuildExperience.Chat.BuildUIChatHostProvider)
local ChatCardEmphasisProviderModule = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisProvider)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local FFlagBuildChatIXPExposureModule = require(BuildExperience.Flags.FFlagBuildChatIXPExposure)
local FStringBuildChatIXPLayerModule = require(BuildExperience.Flags.FStringBuildChatIXPLayer)

return function(p1)
	-- upvalues: UseBuildChatPageViewModelModule (copy), FFlagBuildChatIXPExposureModule (copy), ReactModule (copy), IXPServiceWrapper (copy), FStringBuildChatIXPLayerModule (copy), FFlagBuildExperienceUseBuildUIModule (copy), ReactUtilsModule (copy), BuildUIChatHostProviderModule (copy), ChatCardEmphasisProviderModule (copy), BuildChatPageViewModule (copy)
	local UseBuildChatPageViewModelModuleResult = UseBuildChatPageViewModelModule(p1)
	
	if FFlagBuildChatIXPExposureModule then
		ReactModule.useEffect(function()
			-- upvalues: IXPServiceWrapper (upval), FStringBuildChatIXPLayerModule (upval)
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringBuildChatIXPLayerModule)
		end, {})
	end
	return if FFlagBuildExperienceUseBuildUIModule then ReactModule.createElement(ReactUtilsModule.ContextStack, {
		providers = {
			ReactModule.createElement(BuildUIChatHostProviderModule),
			ReactModule.createElement(ChatCardEmphasisProviderModule)
		}
	}, ReactModule.createElement(BuildChatPageViewModule, UseBuildChatPageViewModelModuleResult)) else ReactModule.createElement(ChatCardEmphasisProviderModule, nil, ReactModule.createElement(BuildChatPageViewModule, UseBuildChatPageViewModelModuleResult))
end