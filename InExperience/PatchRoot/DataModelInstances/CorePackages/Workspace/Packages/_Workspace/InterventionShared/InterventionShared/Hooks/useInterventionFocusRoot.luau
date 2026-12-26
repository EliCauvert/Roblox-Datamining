-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local UseMemoFunction = require(Parent.React).useMemo
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local InputHandlersModule = require(Parent.InputHandlers)
local UseFocusedGuiObjectFunction = require(Parent.ReactFocusNavigation).useFocusedGuiObject
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.PageUp] = FocusNavigationEventNameEnum.ScrollUp,
	[Enum.KeyCode.LeftBracket] = FocusNavigationEventNameEnum.ScrollUp,
	[Enum.KeyCode.PageDown] = FocusNavigationEventNameEnum.ScrollDown,
	[Enum.KeyCode.RightBracket] = FocusNavigationEventNameEnum.ScrollDown
}

local function getScrollableAncestor(ScrollingFrame)
	if ScrollingFrame == nil then
		return nil
	elseif ScrollingFrame:IsA("ScrollingFrame") then
		return ScrollingFrame
	else
		return ScrollingFrame:FindFirstAncestorWhichIsA("ScrollingFrame")
	end
end

local function scrollTo(ScrollFrame, Y: number)
	if ScrollFrame ~= nil then
		local YDelta = ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y
		
		if Y > 0 and YDelta - 350 <= ScrollFrame.CanvasPosition.Y then
			ScrollFrame.CanvasPosition = Vector2.new(0, YDelta)
			
			return
		end
		if Y < 0 and ScrollFrame.CanvasPosition.Y <= 350 then
			ScrollFrame.CanvasPosition = Vector2.new(0, 0)
			
			return
		end
		ScrollFrame.CanvasPosition += Vector2.new(0, Y)
	end
end

return function(p1)
	-- upvalues: UseFocusedGuiObjectFunction (copy), UseMemoFunction (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), Map (copy)
	local UseFocusedGuiObjectResult = UseFocusedGuiObjectFunction()
	local UseFocusedGuiObjectResult1 = if UseFocusedGuiObjectResult == nil then nil elseif UseFocusedGuiObjectResult:IsA("ScrollingFrame") then UseFocusedGuiObjectResult else UseFocusedGuiObjectResult:FindFirstAncestorWhichIsA("ScrollingFrame")
	
	return UseFocusRootFunction({
		surfaceIdentifier = p1.surfaceIdentifier,
		isAutoFocusRoot = p1.isAutoFocusRoot == nil or p1.isAutoFocusRoot,
		eventMap = Map,
		eventHandlers = UseMemoFunction(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), UseFocusedGuiObjectResult1 (copy)
			local Map = {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onPress(function(p2)
						p2:cancel()
					end)
				}
			}
			
			if UseFocusedGuiObjectResult1 then
				Map[FocusNavigationEventNameEnum.ScrollDown] = {
					handler = InputHandlersModule.onRelease(function(_)
						-- upvalues: UseFocusedGuiObjectResult1 (upval)
						if UseFocusedGuiObjectResult1 ~= nil then
							local YDelta = UseFocusedGuiObjectResult1.AbsoluteCanvasSize.Y - UseFocusedGuiObjectResult1.AbsoluteWindowSize.Y
							
							if YDelta - 350 <= UseFocusedGuiObjectResult1.CanvasPosition.Y then
								UseFocusedGuiObjectResult1.CanvasPosition = Vector2.new(0, YDelta)
								
								return
							end
							UseFocusedGuiObjectResult1.CanvasPosition += Vector2.new(0, 300)
						end
					end)
				}
				Map[FocusNavigationEventNameEnum.ScrollUp] = {
					handler = InputHandlersModule.onRelease(function(_)
						-- upvalues: UseFocusedGuiObjectResult1 (upval)
						if UseFocusedGuiObjectResult1 ~= nil then
							local _ = UseFocusedGuiObjectResult1.AbsoluteCanvasSize.Y - UseFocusedGuiObjectResult1.AbsoluteWindowSize.Y
							
							if UseFocusedGuiObjectResult1.CanvasPosition.Y <= 350 then
								UseFocusedGuiObjectResult1.CanvasPosition = Vector2.new(0, 0)
								
								return
							end
							UseFocusedGuiObjectResult1.CanvasPosition += Vector2.new(0, -300)
						end
					end)
				}
			end
			return Map
		end, { UseFocusedGuiObjectResult1 })
	})
end