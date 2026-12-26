-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local InputHandlersModule = require(Parent.InputHandlers)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local FFlagFixDoubleBackNav = require(Parent.SharedFlags).FFlagFixDoubleBackNav
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CanGoBackFunction = require(Parent.Navigation).canGoBack
local FocusNavigationEventNameEnumModule = require(FocusNavigationUtils.FocusNavigationEventNameEnum)
local UseFocusRegistryEntryFunction = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry).useFocusRegistryEntry
local FocusNavigableSurfaceIdentifierEnumModule = require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)
local UseDescendantHasFocusModule = require(FocusNavigationUtils.useDescendantHasFocus)
local UseRegistryEntryFunction = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry).useRegistryEntry
local FocusNavigationDefaultEventMapModule = require(FocusNavigationUtils.FocusNavigationDefaultEventMap)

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

function useDefaultFocusNavigationBindings(p1)
	-- upvalues: UseNavigationFunction (copy), UseRegistryEntryFunction (copy), FocusNavigableSurfaceIdentifierEnumModule (copy), UseFocusRegistryEntryFunction (copy), UseDescendantHasFocusModule (copy), UseSelectorFunction (copy), ReactFocusNavigationModule (copy), FocusNavigationDefaultEventMapModule (copy), ReactModule (copy), FocusNavigationEventNameEnumModule (copy), InputHandlersModule (copy), CanGoBackFunction (copy), FFlagFixDoubleBackNav (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseRegistryEntryResult = UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnumModule.SearchBar)
	local UseFocusRegistryEntryResult = UseFocusRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnumModule.SearchBar)
	local UseFocusRegistryEntryResult1 = UseFocusRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnumModule.NavBar)
	local UseDescendantHasFocusModuleResult = UseDescendantHasFocusModule((UseRegistryEntryFunction(FocusNavigableSurfaceIdentifierEnumModule.NavBar)))
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.TabBarVisible
	end)
	local UseFocusedGuiObjectResult = ReactFocusNavigationModule.useFocusedGuiObject()
	local UseFocusedGuiObjectResult1 = if UseFocusedGuiObjectResult == nil then nil elseif UseFocusedGuiObjectResult:IsA("ScrollingFrame") then UseFocusedGuiObjectResult else UseFocusedGuiObjectResult:FindFirstAncestorWhichIsA("ScrollingFrame")
	local HasUseFocusedGuiObjectResult = UseFocusedGuiObjectResult1 ~= nil
	local UseEventMapResult = ReactFocusNavigationModule.useEventMap(FocusNavigationDefaultEventMapModule, p1)
	
	return (ReactFocusNavigationModule.useEventHandlerMap(ReactModule.useMemo(function()
		-- upvalues: UseDescendantHasFocusModuleResult (copy), FocusNavigationEventNameEnumModule (upval), InputHandlersModule (upval), CanGoBackFunction (upval), UseNavigationResult (copy), UseSelectorResult (copy), UseFocusRegistryEntryResult1 (copy), FFlagFixDoubleBackNav (upval), UseFocusRegistryEntryResult (copy), UseRegistryEntryResult (copy), HasUseFocusedGuiObjectResult (copy), UseFocusedGuiObjectResult1 (copy)
		local T = {}
		
		if not UseDescendantHasFocusModuleResult then
			T[FocusNavigationEventNameEnumModule.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p2)
					-- upvalues: CanGoBackFunction (upval), UseNavigationResult (upval), UseSelectorResult (upval), UseFocusRegistryEntryResult1 (upval), FFlagFixDoubleBackNav (upval)
					if CanGoBackFunction(UseNavigationResult) then
						UseNavigationResult.goBack(false)
					else
						if not UseSelectorResult then return end
						UseFocusRegistryEntryResult1()
					end
					if FFlagFixDoubleBackNav then
						p2.cancelled = true
					end
				end)
			}
		end
		if UseFocusRegistryEntryResult and UseRegistryEntryResult ~= nil then
			T[FocusNavigationEventNameEnumModule.Search] = {
				handler = InputHandlersModule.onRelease(function(_)
					-- upvalues: UseFocusRegistryEntryResult (upval), UseRegistryEntryResult (upval)
					UseFocusRegistryEntryResult()
					
					if UseRegistryEntryResult ~= nil then
						local UseRegistryEntryResult1 = if UseRegistryEntryResult:IsA("TextBox") then UseRegistryEntryResult else UseRegistryEntryResult:FindFirstChildWhichIsA("TextBox", true)
						
						if UseRegistryEntryResult1 then
							UseRegistryEntryResult1:CaptureFocus()
						end
					end
				end)
			}
		end
		if HasUseFocusedGuiObjectResult then
			T[FocusNavigationEventNameEnumModule.ScrollDown] = {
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
			T[FocusNavigationEventNameEnumModule.ScrollUp] = {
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
		return T
	end, {
		UseNavigationResult, UseRegistryEntryResult, UseFocusRegistryEntryResult,
		UseFocusRegistryEntryResult1, UseDescendantHasFocusModuleResult,
		UseSelectorResult, HasUseFocusedGuiObjectResult
	}), UseEventMapResult))
end

return useDefaultFocusNavigationBindings