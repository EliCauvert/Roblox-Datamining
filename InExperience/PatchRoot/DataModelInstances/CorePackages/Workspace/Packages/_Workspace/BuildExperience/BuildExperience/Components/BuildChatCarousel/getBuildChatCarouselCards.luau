local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.BuildChatCarouselTypes)
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local View = FoundationModule.View

local function renderIntroCard()
	-- upvalues: ReactModule (copy), View (copy), BuildEmptyStateModule (copy)
	return ReactModule.createElement(View, { tag = "col align-x-center align-y-center size-full" }, {
		EmptyState = ReactModule.createElement(BuildEmptyStateModule)
	})
end

local function renderPlaceholderCard()
	-- upvalues: ReactModule (copy), View (copy)
	return ReactModule.createElement(View, { tag = "size-full bg-surface-100" })
end

return function()
	-- upvalues: renderIntroCard (copy), renderPlaceholderCard (copy)
	local List = {
		{
			key = "intro",
			render = renderIntroCard,
			onSelected = function(Callback: (any) -> ())
				Callback("")
			end
		}
	}
	
	for i = 1, 4 do
		table.insert(List, { key = `placeholder{i}`, render = renderPlaceholderCard })
	end
	return List
end