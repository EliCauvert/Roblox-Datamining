-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SduiCoreSystem)
local SendSduiFeedItemImpressionsModule = require(SduiSharedContent.Components.sendSduiFeedItemImpressions)

local function overlaps(AbsolutePosition, Vector, Vector1, Vector2): boolean --[[ Line: 31 | Recovered 1 call inlined by the compiler ]]
	return Vector2.X > 0 and (Vector2.Y > 0 and (Vector1.X < Vector.X and (Vector1.Y < Vector.Y and AbsolutePosition.X < Vector1.X + Vector2.X))) and AbsolutePosition.Y < Vector1.Y + Vector2.Y
end

local function isFeedOnScreen(Frame: Frame): boolean
	-- upvalues: overlaps (copy)
	if Frame == nil then
		return false
	end
	local AbsoluteSize = Frame.AbsoluteSize
	
	if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
		return false
	end
	local AbsolutePosition = Frame.AbsolutePosition
	local NewAbsolutePosition = AbsolutePosition + AbsoluteSize
	
	if not Frame.Visible then
		return false
	end
	local Frame1 = nil
	local Parent = Frame.Parent
	while Parent ~= nil do
		if Parent:IsA("GuiObject") then
			if not Parent.Visible then
				return false
			end
			if Parent:IsA("CanvasGroup") and Parent.GroupTransparency >= 1 then
				return false
			end
			if Parent.ClipsDescendants then
				local AbsolutePosition1 = Parent.AbsolutePosition
				local AbsoluteSize1 = Parent.AbsoluteSize
				
				if not (AbsoluteSize1.X > 0 and (AbsoluteSize1.Y > 0 and (AbsolutePosition1.X < NewAbsolutePosition.X and (AbsolutePosition1.Y < NewAbsolutePosition.Y and (AbsolutePosition.X < AbsolutePosition1.X + AbsoluteSize1.X and AbsolutePosition.Y < AbsolutePosition1.Y + AbsoluteSize1.Y))))) then
					return false
				end
			end
		elseif Parent:IsA("LayerCollector") then
			if not Parent.Enabled then
				return false
			end
			Frame1 = Parent
			break
		end
		Parent = Parent.Parent
	end
	if Frame1 == nil then
		return false
	end
	local AbsoluteSize2 = Frame1.AbsoluteSize
	
	if AbsoluteSize2.X <= 0 or AbsoluteSize2.Y <= 0 then
		return false
	else
		local AbsolutePosition2 = Frame1.AbsolutePosition
		
		return overlaps(AbsolutePosition, NewAbsolutePosition, AbsolutePosition2, AbsoluteSize2)
	end
end

return function(Current)
	-- upvalues: ReactModule (copy), isFeedOnScreen (copy), SendSduiFeedItemImpressionsModule (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef({})
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(true)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult4 (copy)
		local Current = UseRefResult4.current
		
		if Current ~= nil then
			UseRefResult4.current = nil
			task.cancel(Current)
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult (copy), UseRefResult1 (copy), UseResult (copy), isFeedOnScreen (upval), UseRefResult4 (copy), UseRefResult6 (copy), UseRefResult5 (copy), SendSduiFeedItemImpressionsModule (upval)
		local Current = UseRefResult2.current
		local Current1 = UseRefResult.current
		
		if Current == nil or UseRefResult1.current[Current] or Current1.feedItems[Current] == nil then
			UseRefResult2.current = nil
			UseResult()
			
			return
		end
		if isFeedOnScreen(Current1.scrollingFrame) then
			UseRefResult2.current = nil
			UseResult()
			UseRefResult1.current[Current] = true
			local SduiContext = Current1.sduiContext
			SendSduiFeedItemImpressionsModule(SduiContext, Current1.feedItems, { Current }, SduiContext.configKey or SduiContext.appPage)
		elseif UseRefResult4.current == nil then
			UseRefResult4.current = task.delay(0.25, function()
				-- upvalues: UseRefResult4 (upval), UseRefResult6 (upval), UseRefResult5 (upval)
				UseRefResult4.current = nil
				local CurrentFunction: () -> () = UseRefResult6.current
				
				if UseRefResult5.current and CurrentFunction then
					CurrentFunction()
				end
			end)
		end
	end, { UseResult })
	UseRefResult6.current = UseResult1
	local UseRefResult7 = ReactModule.useRef(Current.sduiContext.dataUpdatedTimestamp)
	local UseResult2 = ReactModule.useCallback(function(): boolean
		-- upvalues: UseRefResult (copy), UseRefResult7 (copy), UseRefResult1 (copy)
		local DataUpdatedTimestamp = UseRefResult.current.sduiContext.dataUpdatedTimestamp
		
		if UseRefResult7.current == DataUpdatedTimestamp then
			return false
		else
			UseRefResult7.current = DataUpdatedTimestamp
			UseRefResult1.current = {}
			
			return true
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseResult2 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseResult1 (copy)
		if UseResult2() then
			UseRefResult2.current = UseRefResult3.current
			UseResult1()
		end
	end, {
		Current.sduiContext.dataUpdatedTimestamp,
		UseResult2,
		UseResult1
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult5 (copy), UseResult (copy)
		UseRefResult5.current = true
		
		return function()
			-- upvalues: UseRefResult5 (upval), UseResult (upval)
			UseRefResult5.current = false
			UseResult()
		end
	end, { UseResult })
	
	return ReactModule.useCallback(function(Current)
		-- upvalues: UseResult2 (copy), UseRefResult3 (copy), UseRefResult2 (copy), UseResult1 (copy)
		UseResult2()
		UseRefResult3.current = Current
		UseRefResult2.current = Current
		UseResult1()
	end, { UseResult1, UseResult2 })
end