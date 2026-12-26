-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local ScrollFrameUtilsModule = require(script.Parent.scrollFrameUtils)
local UseThumbstickScrollModule = require(script.Parent.useThumbstickScroll)
local T = {}
local T1 = {}
local Map = {
	[Enum.KeyCode.PageUp] = FocusNavigationEventNameEnum.ScrollUp,
	[Enum.KeyCode.LeftBracket] = FocusNavigationEventNameEnum.ScrollUp,
	[Enum.KeyCode.PageDown] = FocusNavigationEventNameEnum.ScrollDown,
	[Enum.KeyCode.RightBracket] = FocusNavigationEventNameEnum.ScrollDown
}

local function scrollFocusedContainer(p1, p2)
	-- upvalues: ScrollFrameUtilsModule (copy), GuiService (copy)
	if p2 ~= nil then
		ScrollFrameUtilsModule.scrollByIncrement(ScrollFrameUtilsModule.resolveScrollTarget(GuiService.SelectedCoreObject, p2), p1)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), Map (copy), T (copy), T1 (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), ScrollFrameUtilsModule (copy), GuiService (copy), ReactFocusNavigationModule (copy), UseThumbstickScrollModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local v1 = p1 == nil or p1.includeDiscreteScroll == nil or p1.includeDiscreteScroll
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: v1 (copy), Map (upval), T (upval)
		return if v1 then Map else T
	end, { v1 })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: v1 (copy), T1 (upval), FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), ScrollFrameUtilsModule (upval), UseRefResult (copy), GuiService (upval)
		return if v1 then {
			[FocusNavigationEventNameEnum.ScrollDown] = {
				handler = InputHandlersModule.onRelease(function(_)
					-- upvalues: ScrollFrameUtilsModule (upval), UseRefResult (upval), GuiService (upval)
					local ScrollIncrement = ScrollFrameUtilsModule.SCROLL_INCREMENT
					local Current = UseRefResult.current
					
					if Current ~= nil then
						ScrollFrameUtilsModule.scrollByIncrement(ScrollFrameUtilsModule.resolveScrollTarget(GuiService.SelectedCoreObject, Current), ScrollIncrement)
					end
				end)
			},
			[FocusNavigationEventNameEnum.ScrollUp] = {
				handler = InputHandlersModule.onRelease(function(_)
					-- upvalues: ScrollFrameUtilsModule (upval), UseRefResult (upval), GuiService (upval)
					local Negated = -ScrollFrameUtilsModule.SCROLL_INCREMENT
					local Current = UseRefResult.current
					
					if Current ~= nil then
						ScrollFrameUtilsModule.scrollByIncrement(ScrollFrameUtilsModule.resolveScrollTarget(GuiService.SelectedCoreObject, Current), Negated)
					end
				end)
			}
		} else T1
	end, { v1 })
	local UseEventHandlerMapResult = ReactFocusNavigationModule.useEventHandlerMap(UseMemoResult1, (ReactFocusNavigationModule.useEventMap(UseMemoResult, UseRefResult)))
	UseThumbstickScrollModule({ enabled = true, containerRef = UseRefResult })
	
	return UseEventHandlerMapResult
end