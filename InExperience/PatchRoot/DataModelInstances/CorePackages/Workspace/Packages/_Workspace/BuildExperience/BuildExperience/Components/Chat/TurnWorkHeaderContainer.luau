local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local FFlagBuildExperienceChatPerfOptModule = require(BuildExperience.Flags.FFlagBuildExperienceChatPerfOpt)
local TurnWorkHeaderModule = require(script.Parent.TurnWorkHeader)
local UseTurnWorkHeaderViewModelModule = require(script.Parent.useTurnWorkHeaderViewModel)

local function TurnWorkHeaderContainer(Frame)
	-- upvalues: UseTurnWorkHeaderViewModelModule (copy), ReactModule (copy), TurnWorkHeaderModule (copy)
	return ReactModule.createElement(TurnWorkHeaderModule, {
		LayoutOrder = Frame.LayoutOrder,
		text = UseTurnWorkHeaderViewModelModule(Frame).text,
		isExpanded = Frame.isExpanded,
		onActivated = Frame.onActivated,
		summaryRef = Frame.summaryRef
	})
end

local function TurnWorkHeaderContainerPerf(Frame)
	-- upvalues: ReactModule (copy), TurnWorkHeaderModule (copy), TurnWorkHeaderContainer (copy)
	local UseRefResult = ReactModule.useRef(Frame.isDone)
	
	if not Frame.isDone then
		UseRefResult.current = false
	end
	return if UseRefResult.current then ReactModule.createElement(TurnWorkHeaderModule, {
		LayoutOrder = Frame.LayoutOrder,
		text = Frame.doneText,
		isExpanded = Frame.isExpanded,
		onActivated = Frame.onActivated,
		summaryRef = Frame.summaryRef
	}) else ReactModule.createElement(TurnWorkHeaderContainer, Frame)
end

return if FFlagBuildExperienceChatPerfOptModule then ReactModule.memo(TurnWorkHeaderContainerPerf) else TurnWorkHeaderContainer