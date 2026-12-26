-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local UseAnimateScrollViewToSelectionFunction = require(Parent.AppBlox).useAnimateScrollViewToSelection
local ReactModule = require(Parent.React)
local SduiComponentType = require(Parent.SduiCoreSystem).SduiComponentType
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local UiStatus = SduiSharedUtilitiesModule.UiStatus
local UseComponentConfigFunction = SduiSharedUtilitiesModule.useComponentConfig
local UseUiStatusFunction = SduiSharedUtilitiesModule.useUiStatus

local function SelectionScroll(p1)
	-- upvalues: UseAnimateScrollViewToSelectionFunction (copy)
	UseAnimateScrollViewToSelectionFunction(p1.scrollingFrameRef, 0.4)
	
	return nil
end

return function(p1)
	-- upvalues: UseUiStatusFunction (copy), UseComponentConfigFunction (copy), UiStatus (copy), SduiComponentType (copy), ReactModule (copy), SelectionScroll (copy)
	local UseUiStatusResult = UseUiStatusFunction(p1.configKey)
	local UseComponentConfigResult = UseComponentConfigFunction(p1.configKey, p1.identifier)
	
	if UseUiStatusResult ~= UiStatus.Loading and (UseUiStatusResult ~= UiStatus.Error and (UseComponentConfigResult ~= nil and UseComponentConfigResult.componentType == SduiComponentType.VerticalFeed)) then
		return nil
	else
		return ReactModule.createElement(SelectionScroll, { scrollingFrameRef = p1.scrollingFrameRef })
	end
end