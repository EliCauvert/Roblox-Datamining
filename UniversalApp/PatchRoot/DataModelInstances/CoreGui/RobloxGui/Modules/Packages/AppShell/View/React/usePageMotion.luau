local Parent = script:FindFirstAncestor("AppShell").Parent
local GetReducedMotionModule = require(Parent.Adaptivity.Display.getReducedMotion)
local PageMotionKindModule = require(Parent.AppShell.pageMotionKind)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local PageMotionTokensModule = require(script.Parent.pageMotionTokens)
local _UDim2 = UDim2.fromOffset(0, 0)

local function _(p1, p2): number
	local GoalDelta = p1.goal - p1.from
	local ClampedValue: number = if GoalDelta > 0 then math.clamp((p2 - p1.from) / GoalDelta, 0, 1) else 1
	p1.isRunning = ClampedValue < 1
	
	return ClampedValue
end

local function usePane(UseMemoResult)
	-- upvalues: TypedReactModule (copy), ReactOtterModule (copy), _UDim2 (copy)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(1)
	local Current = TypedReactModule.useRef({
		entryKey = "",
		headerKey = "",
		kind = "none",
		contentCover = nil,
		contentCornerSync = nil,
		value = 0,
		move = { from = 0, goal = 0, isRunning = false },
		content = { from = 0, goal = 0, isRunning = false }
	}).current
	
	local function transparencyAt(p1)
		-- upvalues: UseMemoResult (copy)
		return UseMemoResult.coverTransparency + (1 - UseMemoResult.coverTransparency) * p1
	end
	
	local UseResult = TypedReactModule.useCallback(function()
		-- upvalues: Current (copy)
		Current.content.isRunning = false
		local ContentCover = Current.contentCover
		local ContentCornerSync = Current.contentCornerSync
		Current.contentCover = nil
		Current.contentCornerSync = nil
		
		if ContentCornerSync ~= nil then
			ContentCornerSync:Disconnect()
		end
		if ContentCover ~= nil then
			ContentCover:Destroy()
		end
	end, { Current })
	local UseResult1 = TypedReactModule.useCallback(function(Value)
		-- upvalues: Current (copy), UseBindingResult2 (copy), UseMemoResult (copy), UseResult (copy)
		Current.value = Value
		
		if Current.move.isRunning then
			local Move = Current.move
			local GoalDelta = Move.goal - Move.from
			local ClampedValue: number = if GoalDelta > 0 then math.clamp((Value - Move.from) / GoalDelta, 0, 1) else 1
			Move.isRunning = ClampedValue < 1
			UseBindingResult2(ClampedValue)
		end
		local ContentCover = Current.contentCover
		
		if Current.content.isRunning and ContentCover ~= nil then
			local Content = Current.content
			local GoalDelta = Content.goal - Content.from
			local ClampedValue: number = if GoalDelta > 0 then math.clamp((Value - Content.from) / GoalDelta, 0, 1) else 1
			Content.isRunning = ClampedValue < 1
			ContentCover.BackgroundTransparency = UseMemoResult.coverTransparency + (1 - UseMemoResult.coverTransparency) * ClampedValue
			
			if ClampedValue >= 1 then
				UseResult()
			end
		end
	end, { Current, UseBindingResult2, UseResult, UseMemoResult })
	TypedReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, { UseResult })
	local UseMotorResult = ReactOtterModule.useMotor(0, UseResult1)
	local UseResult2 = TypedReactModule.useCallback(function(p1)
		-- upvalues: Current (copy), UseMotorResult (copy), ReactOtterModule (upval), UseMemoResult (copy)
		p1.from = Current.value
		p1.goal = Current.value + 1
		p1.isRunning = true
		UseMotorResult(ReactOtterModule.ease(p1.goal, {
			duration = UseMemoResult.duration,
			easingStyle = UseMemoResult.easing
		}))
	end, { Current, UseMotorResult, UseMemoResult })
	
	local function _()
		-- upvalues: Current (copy), UseMemoResult (copy)
		return Current.kind == "fade" or Current.kind ~= "none" and UseMemoResult.isSequentialCovered
	end
	
	local _ = function(): boolean
		-- upvalues: Current (copy)
		return Current.kind == "forward" or Current.kind == "backward"
	end
	
	return TypedReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), Current (copy), _UDim2 (upval), UseMemoResult (copy), transparencyAt (copy)
		return {
			position = function(EntryKey)
				-- upvalues: UseBindingResult (upval), Current (upval), _UDim2 (upval), UseMemoResult (upval)
				return UseBindingResult:map(function(p1: number)
					-- upvalues: EntryKey (copy), Current (upval), _UDim2 (upval), UseMemoResult (upval)
					if p1 >= 1 or EntryKey ~= Current.entryKey then
						return _UDim2
					else
						local ScaledSlideOffset = (1 - p1) * UseMemoResult.slideOffset
						
						return if Current.kind == "forward" then UDim2.fromOffset(ScaledSlideOffset, 0) elseif Current.kind == "backward" then UDim2.fromOffset(-ScaledSlideOffset, 0) else _UDim2
					end
				end)
			end,
			coverVisible = function(HeaderKey)
				-- upvalues: UseBindingResult (upval), Current (upval), UseMemoResult (upval)
				return UseBindingResult:map(function(p1: number)
					-- upvalues: HeaderKey (copy), Current (upval), UseMemoResult (upval)
					return p1 < 1 and HeaderKey == Current.headerKey and (Current.kind == "fade" or Current.kind ~= "none" and UseMemoResult.isSequentialCovered)
				end)
			end,
			clipsToPane = function(HeaderKey)
				-- upvalues: UseBindingResult (upval), Current (upval)
				return UseBindingResult:map(function(p1: number): boolean
					-- upvalues: HeaderKey (copy), Current (upval)
					return p1 < 1 and HeaderKey == Current.headerKey and (Current.kind == "forward" or Current.kind == "backward")
				end)
			end,
			coverTransparency = UseBindingResult:map(transparencyAt),
			coverColor = UseMemoResult.coverColor
		}
	end, { UseBindingResult, Current, UseMemoResult }), TypedReactModule.useCallback(function(EntryKey, HeaderKey, Kind)
		-- upvalues: Current (copy), UseResult (copy), UseBindingResult2 (copy), UseResult2 (copy)
		Current.entryKey = EntryKey
		Current.headerKey = HeaderKey
		Current.kind = Kind
		UseResult()
		
		if Kind == "none" then
			Current.move.isRunning = false
			UseBindingResult2(1)
			
			return
		else
			UseBindingResult2(0)
			UseResult2(Current.move)
		end
	end, { Current, UseBindingResult2, UseResult, UseResult2 }), (TypedReactModule.useCallback(function(p1)
		-- upvalues: UseResult (copy), UseMemoResult (copy), Current (copy), UseResult2 (copy)
		UseResult()
		local Parent = p1.Parent
		
		if Parent == nil then return end
		local Largest = 1
		local ZIndexDelta: number? = nil
		
		for _, Gui in Parent:GetChildren() do
			if Gui:IsA("GuiObject") and Gui.Name == "Header" then
				ZIndexDelta = Gui.ZIndex - 1
			elseif Gui:IsA("GuiObject") and Gui.Name ~= "Cover" then
				Largest = math.max(Largest, Gui.ZIndex + 1)
			end
		end
		local ContentCover = Instance.new("Frame")
		ContentCover.Name = "ContentCover"
		ContentCover.BackgroundColor3 = UseMemoResult.coverColor
		ContentCover.BackgroundTransparency = UseMemoResult.coverTransparency + (1 - UseMemoResult.coverTransparency) * 0
		ContentCover.BorderSizePixel = 0
		ContentCover.Interactable = false
		ContentCover.Size = UDim2.fromScale(1, 1)
		ContentCover.ZIndex = ZIndexDelta or Largest
		local UICorner = Parent:FindFirstChildOfClass("UICorner")
		
		if UICorner ~= nil then
			local Corner = Instance.new("UICorner")
			Corner.CornerRadius = UICorner.CornerRadius
			Corner.Parent = ContentCover
			Current.contentCornerSync = UICorner:GetPropertyChangedSignal("CornerRadius"):Connect(function()
				-- upvalues: Corner (copy), UICorner (copy)
				Corner.CornerRadius = UICorner.CornerRadius
			end)
		end
		ContentCover.Parent = Parent
		Current.contentCover = ContentCover
		UseResult2(Current.content)
	end, { Current, UseResult, UseResult2, UseMemoResult }))
end

local _ = function(List)
	local v1 = nil
	
	for _, value in List do
		if value.isOutgoing then
			return nil, true
		elseif value.visible then
			v1 = value
		end
	end
	return v1, false
end

return function(p1, p2)
	-- upvalues: TypedReactModule (copy), PageMotionTokensModule (copy), usePane (copy), GetReducedMotionModule (copy), PageMotionKindModule (copy), SignalsModule (copy)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: PageMotionTokensModule (upval), p2 (copy)
		return PageMotionTokensModule(p2)
	end, { p2 })
	local UsePaneResult, UsePaneResult2, UsePaneResult3 = usePane(UseMemoResult)
	local UsePaneResult1, UsePaneResult2_1, UsePaneResult3_1 = usePane(UseMemoResult)
	TypedReactModule.useEffect(function()
		-- upvalues: p1 (copy), GetReducedMotionModule (upval), UsePaneResult2 (copy), UsePaneResult3 (copy), UsePaneResult2_1 (copy), UsePaneResult3_1 (copy), PageMotionKindModule (upval), SignalsModule (upval)
		local Shell = p1.shell
		local ReducedMotionModule = GetReducedMotionModule()
		local SurfacesResult = p1.surfaces(false)
		local ContextsResult = Shell.state.contexts(false)
		local config = { isContentPending = false }
		local v2 = nil
		local Shown = nil
		
		for _, value in SurfacesResult.main do
			if value.isOutgoing then
				Shown = nil
			else
				if value.visible then
					v2 = value
					continue
				end
				continue
			end
			config.shown = Shown
			config.contexts = ContextsResult
			config.start = UsePaneResult2
			config.startContent = UsePaneResult3
			local config1 = { isContentPending = false }
			local v3 = nil
			local Shown1 = nil
			
			for _, value1 in SurfacesResult.support do
				if value1.isOutgoing then
					Shown1 = nil
				else
					if value1.visible then
						v3 = value1
						continue
					end
					continue
				end
				config1.shown = Shown1
				config1.contexts = ContextsResult
				config1.start = UsePaneResult2_1
				config1.startContent = UsePaneResult3_1
				local ViewportSize = p1.display.getViewportSize(false)
				
				local function reveal(p3, Main, Contexts, IsResizing)
					-- upvalues: p1 (upval), PageMotionKindModule (upval), Shell (copy), ReducedMotionModule (copy)
					local v4 = nil
					local Shown = nil
					local Flag = nil
					
					for _, value in Main do
						if value.isOutgoing then
							Shown = nil
							Flag = true
						else
							if value.visible then
								v4 = value
								continue
							end
							continue
						end
						if Flag then return end
						local Shown1 = p3.shown
						
						if (Shown and Shown.entry.key) ~= (Shown1 and Shown1.entry.key) then
							local IsNotContextsMatch = Contexts ~= p3.contexts
							p3.shown = Shown
							p3.contexts = Contexts
							p3.isContentPending = false
							
							if Shown ~= nil then
								local None = if Shown1 == nil then "none" else PageMotionKindModule({
									motion = Shell.state.lastMotion(),
									isNavigation = IsNotContextsMatch,
									isResizing = IsResizing,
									isReducedMotion = ReducedMotionModule(false),
									isWideLayout = p1.isWideLayout(false)
								})
								p3.start(Shown.entry.key, Shown.headerKey, None)
								p3.isContentPending = None ~= "none" and not Shown.isShown
								
								return
							end
							return
						elseif p3.isContentPending and Shown ~= nil and Shown.isShown then
							p3.isContentPending = false
							local EntriesResultEntry = p1.focusFrames.entries(false)[Shown.entry.key]
							
							if EntriesResultEntry ~= nil then
								p3.startContent(EntriesResultEntry)
							end
						end
						return
					end
					Shown = v4
					Flag = false
				end
				
				return SignalsModule.createEffect(function(p4)
					-- upvalues: p1 (upval), Shell (copy), ViewportSize (ref), reveal (copy), config (copy), config1 (copy)
					local SurfacesResult = p1.surfaces(p4)
					local ViewportSize1 = p1.display.getViewportSize(p4)
					local ContextsResult = Shell.state.contexts(false)
					local IsNotViewportSizeMatch = ViewportSize1 ~= ViewportSize
					ViewportSize = ViewportSize1
					reveal(config, SurfacesResult.main, ContextsResult, IsNotViewportSizeMatch)
					reveal(config1, SurfacesResult.support, ContextsResult, IsNotViewportSizeMatch)
				end)
			end
			Shown1 = v3
		end
		Shown = v2
	end, {
		p1,
		UsePaneResult2,
		UsePaneResult2_1,
		UsePaneResult3,
		UsePaneResult3_1
	})
	
	return TypedReactModule.useMemo(function()
		-- upvalues: UsePaneResult (copy), UsePaneResult1 (copy)
		return { main = UsePaneResult, support = UsePaneResult1 }
	end, { UsePaneResult, UsePaneResult1 })
end