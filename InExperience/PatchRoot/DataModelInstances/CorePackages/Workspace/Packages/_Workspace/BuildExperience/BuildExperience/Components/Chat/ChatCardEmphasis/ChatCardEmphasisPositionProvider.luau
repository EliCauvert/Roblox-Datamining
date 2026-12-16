local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local ChatCardEmphasisPositionContextModule = require(script.Parent.ChatCardEmphasisPositionContext)

return if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatUI.ChatCardEmphasis.ChatCardEmphasisPositionProvider else function(p1)
	-- upvalues: ReactModule (copy), ChatCardEmphasisPositionContextModule (copy)
	local UseContextResult = ReactModule.useContext(ChatCardEmphasisPositionContextModule)
	
	return ReactModule.createElement(ChatCardEmphasisPositionContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: p1 (copy), UseContextResult (copy)
			return {
				messageOrder = p1.messageOrder or (if UseContextResult then UseContextResult.messageOrder else 0),
				segmentOrder = p1.segmentOrder or (if UseContextResult then UseContextResult.segmentOrder else 0),
				childOrder = p1.childOrder or 0
			}
		end, {
			UseContextResult,
			p1.messageOrder,
			p1.segmentOrder,
			p1.childOrder
		})
	}, p1.children)
end