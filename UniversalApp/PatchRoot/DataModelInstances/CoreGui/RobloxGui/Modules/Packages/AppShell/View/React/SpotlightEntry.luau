local Parent = script:FindFirstAncestor("AppShell").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local TraversalModule = require(Parent.AppFocus.traversal)
local SignalsReactModule = require(Parent.SignalsReact)
local TransientBodyModule = require(script.Parent.TransientBody)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local Isolated = TraversalModule.isolated
local config = { dampingRatio = 0.9, frequency = 6 }
local config1 = { dampingRatio = 1, frequency = 4 }

local function _(p1: number, p2): number
	return p1 + (1 - p1) * p2
end

local _ = function(p1: number, p2: number): number
	local v1 = 1 - p2
	
	return if v1 <= 0 then 0 else math.clamp(1 - (p1 - p2) / (v1 * 0.3), 0, 1)
end

local _ = function(p1)
	local _Rect = p1.rect
	
	return if _Rect then _Rect.y - p1.card.top else 0
end

local _ = function(p1)
	local _Rect = p1.rect
	
	return if _Rect then _Rect.x - p1.card.left else 0
end

local _ = function(p1)
	local _Rect = p1.rect
	
	return if _Rect then _Rect.width + p1.card.left + p1.card.right else 0
end

local function SpotlightPanel(p1)
	-- upvalues: TypedReactModule (copy), SignalsReactModule (copy), ReactOtterModule (copy), UseMeasureBeforeShowModule (copy), config (copy), SignalsModule (copy), UseTokensFunction (copy), FoundationModule (copy), TransientBodyModule (copy), Isolated (copy)
	local Layout = p1.layout
	local Entry = p1.entry
	local Reveal = p1.reveal
	local MotionFunction = p1.motion
	local MaxHeightFunction = p1.maxHeight
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding((TypedReactModule.useMemo(function()
		-- upvalues: Layout (copy), Entry (copy)
		return Layout.entryWidthOf(Entry)
	end, { Layout, Entry })))
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(false)
	local UseRefResult = TypedReactModule.useRef(false)
	local UseRefResult1 = TypedReactModule.useRef(0)
	local UseRefResult2 = TypedReactModule.useRef(nil)
	local UseRefResult3 = TypedReactModule.useRef(false)
	local UseRefResult4 = TypedReactModule.useRef(0)
	local UseRefResult5 = TypedReactModule.useRef(nil)
	local UseRefResult6 = TypedReactModule.useRef(true)
	local Loading = TypedReactModule.useRef("Loading")
	
	local function _(p2): boolean
		-- upvalues: p1 (copy)
		local ScrollSourceOfResult = p1.layout.scrollSourceOf(p1.entry.key, p2)
		local GetLoadStatus = if ScrollSourceOfResult == nil then nil else ScrollSourceOfResult.getLoadStatus
		
		return GetLoadStatus ~= nil and GetLoadStatus(p2) == "Loading"
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		local ScrollSourceOfResult = p1.layout.scrollSourceOf(p1.entry.key, p2)
		local GetReplacesBody = if ScrollSourceOfResult == nil then nil else ScrollSourceOfResult.getReplacesBody
		
		return GetReplacesBody ~= nil and GetReplacesBody(p2)
	end
	
	local function goalOf(p2): number?
		-- upvalues: Reveal (copy), UseRefResult5 (copy), p1 (copy)
		local ExtentHeightResult: number = Reveal.extentHeight(p2)
		
		if ExtentHeightResult == nil then
			return nil
		end
		local Current: number = UseRefResult5.current
		
		if Current ~= nil then
			local ScrollSourceOfResult = p1.layout.scrollSourceOf(p1.entry.key, p2)
			local GetLoadStatus = if ScrollSourceOfResult == nil then nil else ScrollSourceOfResult.getLoadStatus
			
			if GetLoadStatus ~= nil and GetLoadStatus(p2) == "Loading" then
				return (math.min(Current, p1.maxHeight(p2)))
			end
			UseRefResult5.current = nil
		end
		return (math.min(ExtentHeightResult, p1.maxHeight(p2)))
	end
	
	local UseBindingResult1, UseBindingResult2_1 = TypedReactModule.useBinding(p1.startHeight)
	local UseMotorResult = ReactOtterModule.useMotor(p1.startHeight, UseBindingResult2_1, function()
		-- upvalues: UseRefResult (copy), goalOf (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult3 (copy), Loading (copy), UseRefResult6 (copy), p1 (copy), MotionFunction (copy)
		if not UseRefResult.current then return end
		local GoalOfResult = goalOf(false)
		
		if GoalOfResult ~= nil and GoalOfResult ~= UseRefResult1.current and UseRefResult2.current ~= nil then
			UseRefResult2.current(GoalOfResult)
			
			return
		end
		UseRefResult3.current = true
		
		if Loading.current == "LaidOut" then
			UseRefResult6.current = false
		end
		local ScrollSourceOfResult = p1.layout.scrollSourceOf(p1.entry.key, false)
		local GetReplacesBody = if ScrollSourceOfResult == nil then nil else ScrollSourceOfResult.getReplacesBody
		
		if GetReplacesBody == nil or not GetReplacesBody(false) then
			p1.layout.setSpotlightRestHeight(p1.entry.name, UseRefResult1.current)
		end
		MotionFunction("panel", false)
	end)
	local Geometry = p1.geometry
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: Geometry (copy)
		return Geometry:map(function(p2): UDim2
			if p2.rect then
				local _Rect = p2.rect
				local _Rect1 = p2.rect
				
				return (UDim2.fromOffset(if _Rect then _Rect.x - p2.card.left else 0, if _Rect1 then _Rect1.y - p2.card.top else 0))
			else
				return (UDim2.new())
			end
		end)
	end, { Geometry })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: Geometry (copy)
		return Geometry:map(function(p2)
			local NewFunction = Vector2.new
			local _Rect = p2.rect
			local NewWidth = if _Rect then _Rect.width + p2.card.left + p2.card.right else 0
			local Largest = nil
			
			if p2.rect then
				local _Rect1 = p2.rect
				Largest = math.max(0, p2.window.Y - (if _Rect1 then _Rect1.y - p2.card.top else 0))
			else
				Largest = p2.window.Y
			end
			return NewFunction(NewWidth, Largest)
		end)
	end, { Geometry })
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult1 (copy)
		return { MaxSize = UseMemoResult1, MinSize = Vector2.zero }
	end, { UseMemoResult1 })
	local UseMemoResult3 = TypedReactModule.useMemo(function()
		-- upvalues: Geometry (copy)
		return Geometry:map(function(p2): UDim2
			local _Rect = p2.rect
			
			return UDim2.fromOffset(if _Rect then _Rect.width + p2.card.left + p2.card.right else 0, 0)
		end)
	end, { Geometry })
	local UseMemoResult4 = TypedReactModule.useMemo(function()
		-- upvalues: Geometry (copy)
		return Geometry:map(function(p2): UDim2
			return UDim2.new(1, 0, 0, p2.card.bodyTop)
		end)
	end, { Geometry })
	local UseMemoResult5 = TypedReactModule.useMemo(function()
		-- upvalues: Geometry (copy)
		return Geometry:map(function(p2): UDim2
			return UDim2.new(1, 0, 0, p2.card.dividerHeight)
		end)
	end, { Geometry })
	local UseMemoResult6 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), Geometry (copy)
		return TypedReactModule.joinBindings({ width = UseSignalBindingResult, geometry = Geometry }):map(function(p2): UDim2
			return UDim2.new(0, p2.width, 1, -p2.geometry.card.bodyTop)
		end)
	end, { UseSignalBindingResult, Geometry })
	local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(Reveal)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(Reveal.isShown)
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(Reveal.extentHeight)
	local UseMemoResult7 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult1 (copy), UseBindingResult (copy)
		return TypedReactModule.joinBindings({
			shown = UseSignalBindingResult1,
			isLayoutOwned = UseBindingResult
		}):map(function(p2): boolean
			return p2.shown and not p2.isLayoutOwned
		end)
	end, { UseSignalBindingResult1, UseBindingResult })
	local UseMemoResult8 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), Geometry (copy), UseBindingResult1 (copy), UseMemoResult7 (copy), UseBindingResult (copy), UseSignalBindingResult2 (copy), p1 (copy), UseRefResult4 (copy)
		return TypedReactModule.joinBindings({
			geometry = Geometry,
			height = UseBindingResult1,
			isSpringOwned = UseMemoResult7,
			isLayoutOwned = UseBindingResult,
			extentHeight = UseSignalBindingResult2,
			windowCap = p1.maxHeightBinding,
			progress = p1.progress
		}):map(function(p2): UDim2
			-- upvalues: p1 (upval), UseRefResult4 (upval)
			local Geometry = p2.geometry
			local WindowCap: number = p2.windowCap
			local NewHeight = if Geometry.rect then Geometry.rect.height + Geometry.card.top else 0
			
			if p1.isClosing then
				local GeometryRect = Geometry.rect
				
				return UDim2.fromOffset(if GeometryRect then GeometryRect.width + Geometry.card.left + Geometry.card.right else 0, (math.round((math.max(NewHeight + math.max(UseRefResult4.current - (Geometry.card.bodyTop - Geometry.card.dividerHeight), 0) * math.clamp(p2.progress, 0, 1), NewHeight)))))
			else
				local Rounded = math.round((math.min(math.max(if p2.isSpringOwned then p2.height elseif p2.isLayoutOwned then math.max(p2.extentHeight or 0, Geometry.card.bodyTop) else WindowCap, NewHeight), WindowCap)))
				UseRefResult4.current = Rounded
				local GeometryRect = Geometry.rect
				
				return UDim2.fromOffset(if GeometryRect then GeometryRect.width + Geometry.card.left + Geometry.card.right else 0, Rounded)
			end
		end)
	end, {
		Geometry, UseBindingResult1, UseMemoResult7, UseBindingResult,
		UseSignalBindingResult2, p1.maxHeightBinding, p1.progress, p1.isClosing
	})
	TypedReactModule.useEffect(function()
		-- upvalues: Reveal (copy), UseRefResult (copy), UseBindingResult2 (copy), UseRefResult1 (copy), UseRefResult6 (copy), UseMotorResult (copy), ReactOtterModule (upval), config (upval), UseBindingResult2_1 (copy), UseRefResult2 (copy), SignalsModule (upval), p1 (copy), UseRefResult5 (copy), goalOf (copy), MaxHeightFunction (copy), Loading (copy), UseRefResult3 (copy), MotionFunction (copy)
		if Reveal.isShown(false) then
			UseRefResult.current = true
			UseBindingResult2(true)
			
			return function() end
		else
			function UseRefResult2.current(Current)
				-- upvalues: UseRefResult1 (upval), UseRefResult6 (upval), UseMotorResult (upval), ReactOtterModule (upval), config (upval), UseBindingResult2_1 (upval)
				UseRefResult1.current = Current
				
				if UseRefResult6.current then
					UseMotorResult(ReactOtterModule.spring(Current, config))
					
					return
				else
					UseBindingResult2_1(Current)
					UseMotorResult(ReactOtterModule.instant(Current))
				end
			end
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: Reveal (upval), UseRefResult (upval), p1 (upval), UseRefResult5 (upval), goalOf (upval), MaxHeightFunction (upval), Loading (upval), UseRefResult1 (upval), UseRefResult3 (upval), UseRefResult6 (upval), MotionFunction (upval), UseMotorResult (upval), ReactOtterModule (upval), config (upval), UseBindingResult2_1 (upval), UseBindingResult2 (upval)
				if not Reveal.isShown(p2) then return end
				local ExtentHeightResult: number = Reveal.extentHeight(p2)
				
				if ExtentHeightResult == nil then return end
				if not UseRefResult.current then
					local SpotlightRestHeightOfResult = p1.layout.spotlightRestHeightOf(p1.entry.name)
					
					if SpotlightRestHeightOfResult ~= nil then
						local ScrollSourceOfResult = p1.layout.scrollSourceOf(p1.entry.key, p2)
						local GetLoadStatus = if ScrollSourceOfResult == nil then nil else ScrollSourceOfResult.getLoadStatus
						
						if GetLoadStatus ~= nil and GetLoadStatus(p2) == "Loading" then
							UseRefResult5.current = SpotlightRestHeightOfResult
						end
					end
				end
				local HasCurrent = UseRefResult5.current ~= nil
				local GoalOfResult = goalOf(p2) or math.min(ExtentHeightResult, MaxHeightFunction(p2))
				local ScrollSourceOfResult = p1.layout.scrollSourceOf(p1.entry.key, p2)
				local GetLoadStatus = if ScrollSourceOfResult == nil then nil else ScrollSourceOfResult.getLoadStatus
				local IsLoading: boolean = GetLoadStatus ~= nil and GetLoadStatus(p2) == "Loading"
				
				if UseRefResult.current then
					if IsLoading then
						Loading.current = "Loading"
					elseif Loading.current == "Loading" then
						Loading.current = if HasCurrent and GoalOfResult ~= UseRefResult1.current then "LaidOut" else "LeftLoading"
					elseif Loading.current == "LeftLoading" and GoalOfResult ~= UseRefResult1.current then
						Loading.current = "LaidOut"
					end
				else
					Loading.current = if IsLoading then "Loading" else "LaidOut"
				end
				if UseRefResult.current then
					if GoalOfResult == UseRefResult1.current then return end
					if UseRefResult3.current and UseRefResult6.current then
						UseRefResult3.current = false
						MotionFunction("panel", true)
					end
					UseRefResult1.current = GoalOfResult
					
					if UseRefResult6.current then
						UseMotorResult(ReactOtterModule.spring(GoalOfResult, config))
						
						return
					else
						UseBindingResult2_1(GoalOfResult)
						UseMotorResult(ReactOtterModule.instant(GoalOfResult))
						
						return
					end
				else
					UseRefResult.current = true
					
					if ExtentHeightResult == 0 and UseRefResult5.current == nil then
						UseBindingResult2(true)
						
						return
					end
					MotionFunction("panel", true)
					UseRefResult1.current = GoalOfResult
					
					if UseRefResult6.current then
						UseMotorResult(ReactOtterModule.spring(GoalOfResult, config))
						
						return
					else
						UseBindingResult2_1(GoalOfResult)
						UseMotorResult(ReactOtterModule.instant(GoalOfResult))
					end
				end
			end)
		end
	end, {
		Reveal, MotionFunction, UseMotorResult, UseBindingResult2, MaxHeightFunction,
		UseRefResult, UseRefResult1, UseRefResult2
	})
	local SurfaceRef = p1.surfaceRef
	local Ref = UseMeasureBeforeShowModuleResult.ref
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: Reveal (copy)
		Reveal.attachExtent(p2)
	end, { Reveal })
	TypedReactModule.useEffect(function()
		-- upvalues: p1 (copy), Reveal (copy)
		if p1.isClosing then
			Reveal.attach(nil)
		end
	end, { p1.isClosing, Reveal })
	local UseTokensResult = UseTokensFunction()
	local Surface100 = UseTokensResult.Color.Surface.Surface_100
	local Default = UseTokensResult.Color.Stroke.Default
	local CardFade = p1.cardFade
	
	return TypedReactModule.createElement(FoundationModule.View, {
		ZIndex = 2,
		ref = SurfaceRef,
		Size = UDim2.fromScale(1, 1),
		selectionGroup = not p1.isClosing and Isolated
	}, {
		Panel = TypedReactModule.createElement(FoundationModule.View, {
			ZIndex = 1,
			ref = Ref,
			Position = UseMemoResult,
			Size = UseMemoResult3,
			AutomaticSize = Enum.AutomaticSize.Y,
			Visible = UseMeasureBeforeShowModuleResult.visible
		}, {
			Shadow = TypedReactModule.createElement(FoundationModule.View, {
				tag = "radius-large",
				ZIndex = 1,
				testId = "SpotlightCardShadow",
				Size = UDim2.fromScale(1, 1)
			}, (TypedReactModule.useMemo(function()
				-- upvalues: CardFade (copy), UseTokensResult (copy), TypedReactModule (upval)
				local MapResult = CardFade:map(function(p2: number): number
					return p2 * 0.07999999999999996 + 0.92
				end)
				local Size = UseTokensResult.Size
				local list = {
					{ spread = -1, offset = Size.Size_50, blur = Size.Size_100 },
					{
						spread = -1,
						offset = Size.Size_250,
						blur = Size.Size_500
					},
					{
						spread = -1,
						offset = Size.Size_400,
						blur = Size.Size_800
					},
					{
						spread = -2,
						offset = Size.Size_1200,
						blur = Size.Size_1400
					}
				}
				local UIShadows = {}
				
				for i, value in list do
					UIShadows[`Layer{i}`] = TypedReactModule.createElement("UIShadow", {
						BlurRadius = UDim.new(0, value.blur),
						Color = UseTokensResult.Color.Common.Shadow.Color3,
						Offset = UDim2.fromOffset(0, value.offset),
						Spread = UDim2.fromOffset(value.spread, value.spread),
						Transparency = MapResult,
						ZIndex = -i
					})
				end
				return UIShadows
			end, { CardFade, UseTokensResult }))),
			Panel = TypedReactModule.createElement(FoundationModule.View, {
				tag = "col radius-large clip",
				ZIndex = 2,
				testId = "SpotlightSurface",
				ref = UseResult,
				backgroundStyle = TypedReactModule.useMemo(function()
					-- upvalues: CardFade (copy), Surface100 (copy)
					return CardFade:map(function(p2)
						-- upvalues: Surface100 (upval)
						local Transparency: number = Surface100.Transparency
						
						return {
							Color3 = Surface100.Color3,
							Transparency = Transparency + (1 - Transparency) * p2
						}
					end)
				end, { CardFade, Surface100 }),
				stroke = TypedReactModule.useMemo(function()
					-- upvalues: Default (copy), CardFade (copy)
					return {
						Thickness = 1,
						Color = Default.Color3,
						Transparency = CardFade:map(function(p2): number
							-- upvalues: Default (upval)
							local Transparency: number = Default.Transparency
							
							return Transparency + (1 - Transparency) * p2
						end)
					}
				end, { CardFade, Default }),
				Active = not p1.isClosing,
				Size = UseMemoResult8,
				AutomaticSize = Enum.AutomaticSize.None,
				sizeConstraint = UseMemoResult2
			}, {
				FieldRow = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 1,
					Size = UseMemoResult4
				}, {
					Divider = if p1.isClosing then nil else TypedReactModule.createElement(FoundationModule.View, {
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(0, 1),
						Position = UDim2.fromScale(0, 1),
						Size = UseMemoResult5
					}, {
						Line = TypedReactModule.createElement(FoundationModule.Divider, {})
					})
				}),
				Holder = if p1.isClosing then nil else TypedReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 2,
					Position = UDim2.fromScale(0.5, 0),
					AnchorPoint = Vector2.new(0.5, 0),
					Size = UseMemoResult6,
					AutomaticSize = Enum.AutomaticSize.None
				}, {
					Body = TypedReactModule.createElement(TransientBodyModule.TransientBody, {
						scrollingFrame = nil,
						doesFillLayer = true,
						layout = Layout,
						renderEntry = p1.renderEntry,
						entry = Entry
					})
				})
			})
		}),
		Field = p1.field
	})
end

local _ = function(p2, p3, p4)
	return p2 + (p3 - p2) * p4
end

local function fieldRectAt(Rects, IsSpotlightContained, Progress)
	local Wide = if IsSpotlightContained then Rects.wide else Rects.fullScreen
	
	if Wide == nil then
		return nil
	else
		local Start = Rects.start or Wide
		local X = Start.x
		local Rounded = math.round(X + (Wide.x - X) * Progress)
		local Y = Start.y
		local Rounded1 = math.round(Y + (Wide.y - Y) * Progress)
		local NewX = Start.x + Start.width
		local RoundedDelta = math.round(NewX + (Wide.x + Wide.width - NewX) * Progress) - Rounded
		local NewY = Start.y + Start.height
		
		return {
			x = Rounded,
			y = Rounded1,
			width = RoundedDelta,
			height = math.round(NewY + (Wide.y + Wide.height - NewY) * Progress) - Rounded1
		}
	end
end

return function(p2)
	-- upvalues: UseTokensFunction (copy), UseFocusFrameRefModule (copy), TypedReactModule (copy), ReportShellErrorModule (copy), SignalsReactModule (copy), ReactOtterModule (copy), fieldRectAt (copy), config1 (copy), SpotlightPanel (copy), FoundationModule (copy), Isolated (copy), TransientBodyModule (copy)
	local Layout = p2.layout
	local Entry = p2.surface.entry
	local Key = Entry.key
	local Name = Entry.name
	local IsIsClosing = p2.isClosing == true
	local TransientPresentation = Layout.transientPresentation
	local FocusFrames = Layout.focusFrames
	local Backdrop = UseTokensFunction().Color.Common.Backdrop
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p3)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setEntry(Key, p3)
	end, { FocusFrames, Key }))
	local UseFocusFrameRefModuleResult1 = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p3)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setScreenDefault(Key, p3)
	end, { FocusFrames, Key }))
	local UseResult = TypedReactModule.useCallback(function()
		-- upvalues: Layout (copy), Key (copy), ReportShellErrorModule (upval), Name (copy)
		local BackHandler = Layout.shell.state.getBackHandler(Key)
		
		if BackHandler == nil or BackHandler() ~= true then
			local DismissHandler = Layout.shell.state.getDismissHandler(Key)
			
			if DismissHandler ~= nil then
				local Success, Result = pcall(DismissHandler)
				
				if not Success then
					ReportShellErrorModule(Result, { source = "AppShell", handler = "dismiss", route = Name })
				end
			end
			Layout.shell.commands.dismissByUser(Key)
		end
	end, { Layout, Key })
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Layout.appArea)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(Layout.guiSize)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult (copy)
		return UseSignalBindingResult:map(function(p3): Vector2
			return Vector2.new(p3.width, p3.height)
		end)
	end, { UseSignalBindingResult })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy)
		return TypedReactModule.joinBindings({
			area = UseSignalBindingResult,
			gui = UseSignalBindingResult1
		})
	end, { UseSignalBindingResult, UseSignalBindingResult1 })
	local IsSpotlightContained = SignalsReactModule.useSignalState((TypedReactModule.useMemo(function()
		-- upvalues: Layout (copy), Name (copy), Entry (copy)
		return Layout.presentationOf(Name, Entry.element)
	end, { Layout, Name, Entry.element }))) == "spotlightContained"
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: TransientPresentation (copy), Key (copy), Name (copy)
		return TransientPresentation.spotlight(Key, Name).reveal
	end, { TransientPresentation, Key, Name })
	local UseRefResult = TypedReactModule.useRef({ panel = false, field = false, reported = false })
	local UseResult1 = TypedReactModule.useCallback(function(Key, p3)
		-- upvalues: UseRefResult (copy), UseMemoResult2 (copy)
		local Current = UseRefResult.current
		Current[Key] = p3
		
		if p3 then
			if not Current.reported then
				Current.reported = true
				UseMemoResult2.extentMotion(true)
				
				return
			end
		elseif Current.reported and not Current.panel and not Current.field then
			Current.reported = false
			UseMemoResult2.extentMotion(false)
		end
	end, { UseMemoResult2 })
	local FieldFunction = p2.field
	local UseMemoResult3 = TypedReactModule.useMemo(function()
		-- upvalues: Layout (copy), Entry (copy)
		return Layout.spotlightGeometryOf(Entry)
	end, { Layout, Entry })
	local FieldRectsFunction = UseMemoResult3.fieldRects
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(FieldRectsFunction)
	local v1 = Layout.spotlightAnchorPlaceOf(Name)(false)
	local UseRefResult1 = TypedReactModule.useRef(0)
	local UseRefResult2 = TypedReactModule.useRef(false)
	local UseRefResult3 = TypedReactModule.useRef(nil)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, function()
		-- upvalues: UseRefResult3 (copy)
		local CurrentFunction: () -> () = UseRefResult3.current
		
		if CurrentFunction ~= nil then
			CurrentFunction()
		end
	end)
	local SpotlightClosedFunction = TransientPresentation.spotlightClosed
	
	function UseRefResult3.current()
		-- upvalues: UseRefResult1 (copy), UseResult1 (copy), IsIsClosing (copy), SpotlightClosedFunction (copy), Key (copy)
		if UseRefResult1.current == 1 then
			UseResult1("field", false)
			
			return
		end
		if IsIsClosing then
			SpotlightClosedFunction(Key)
		end
	end
	
	local UseMemoResult4 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult2 (copy), UseAnimatedBindingResult (copy), fieldRectAt (upval), IsSpotlightContained (copy)
		return TypedReactModule.joinBindings({
			rects = UseSignalBindingResult2,
			progress = UseAnimatedBindingResult
		}):map(function(p3)
			-- upvalues: fieldRectAt (upval), IsSpotlightContained (upval)
			return (fieldRectAt(p3.rects, IsSpotlightContained, p3.progress))
		end)
	end, {
		UseSignalBindingResult2,
		UseAnimatedBindingResult,
		IsSpotlightContained
	})
	local SpotlightDividerHeightResult = Layout.spotlightDividerHeight(false)
	local UseMemoResult5 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult2 (copy), UseAnimatedBindingResult (copy), IsSpotlightContained (copy), fieldRectAt (upval), Layout (copy), SpotlightDividerHeightResult (copy)
		return TypedReactModule.joinBindings({
			rects = UseSignalBindingResult2,
			progress = UseAnimatedBindingResult
		}):map(function(p3)
			-- upvalues: IsSpotlightContained (upval), fieldRectAt (upval), Layout (upval), SpotlightDividerHeightResult (upval)
			local CardInsets = p3.rects.cardInsets
			local Wide = p3.rects.wide
			
			if not IsSpotlightContained or CardInsets == nil or Wide == nil then
				return {
					left = 0,
					top = 0,
					right = 0,
					bodyTop = 0,
					dividerHeight = 0
				}
			end
			local Progress = p3.progress
			local FieldRectAtResult = fieldRectAt(p3.rects, IsSpotlightContained, Progress)
			
			if FieldRectAtResult == nil then
				return {
					left = 0,
					top = 0,
					right = 0,
					bodyTop = 0,
					dividerHeight = 0
				}
			else
				local Start = p3.rects.start or Wide
				local X = Start.x
				local XDelta = FieldRectAtResult.x - math.round(X + (Wide.x - X) * Progress - CardInsets.left * Progress)
				local Y = Start.y
				local NewX = Start.x + Start.width
				
				return {
					left = XDelta,
					top = FieldRectAtResult.y - math.round(Y + (Wide.y - Y) * Progress - CardInsets.top * Progress),
					right = math.round(NewX + (Wide.x + Wide.width - NewX) * Progress + CardInsets.right * Progress) - (FieldRectAtResult.x + FieldRectAtResult.width),
					bodyTop = Layout.spotlightBodyTopOf(p3.rects, SpotlightDividerHeightResult) or 0,
					dividerHeight = SpotlightDividerHeightResult
				}
			end
		end)
	end, {
		UseSignalBindingResult2,
		UseAnimatedBindingResult,
		IsSpotlightContained,
		SpotlightDividerHeightResult
	})
	local Wide = FieldRectsFunction(false).wide
	local Height = if IsSpotlightContained and Wide ~= nil then Wide.height else 0
	local PanelMaxHeight = UseMemoResult3.panelMaxHeight
	local UseSignalBindingResult3 = SignalsReactModule.useSignalBinding(PanelMaxHeight)
	local UseMemoResult6 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseMemoResult4 (copy), UseMemoResult (copy), UseMemoResult5 (copy)
		return TypedReactModule.joinBindings({
			rect = UseMemoResult4,
			window = UseMemoResult,
			card = UseMemoResult5
		})
	end, { UseMemoResult4, UseMemoResult, UseMemoResult5 })
	local UseMemoResult7 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult4 (copy)
		return UseMemoResult4:map(function(Vector): UDim2
			return if Vector then UDim2.fromOffset(Vector.x, Vector.y) else UDim2.new()
		end)
	end, { UseMemoResult4 })
	local UseMemoResult8 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult4 (copy)
		return UseMemoResult4:map(function(p3): UDim2
			return if p3 then UDim2.fromOffset(p3.width, p3.height) else UDim2.new()
		end)
	end, { UseMemoResult4 })
	local UseMemoResult9 = TypedReactModule.useMemo(function()
		-- upvalues: UseMemoResult4 (copy)
		return UseMemoResult4:map(function(p3): boolean
			return p3 ~= nil
		end)
	end, { UseMemoResult4 })
	local NoIsInline: boolean = v1 ~= nil and not v1.isInline
	local UseMemoResult10 = TypedReactModule.useMemo(function()
		-- upvalues: NoIsInline (copy), UseAnimatedBindingResult (copy), TypedReactModule (upval), UseSignalBindingResult2 (copy), UseMemoResult4 (copy)
		if NoIsInline then
			local MapResult = UseAnimatedBindingResult:map(function(p3: number): number
				return (math.clamp(1 - p3 / 0.2, 0, 1))
			end)
			
			return {
				fieldTransparency = MapResult,
				iconTransparency = MapResult:map(function(p3: number): number
					return 1 - p3
				end),
				iconPosition = TypedReactModule.joinBindings({ rects = UseSignalBindingResult2, field = UseMemoResult4 }):map(function(p3): UDim2
					local Button = p3.rects.button
					local Field = p3.field
					
					return if Button == nil or Field == nil then UDim2.new() else UDim2.fromOffset(Button.x - Field.x, Button.y - Field.y)
				end),
				iconSize = UseSignalBindingResult2:map(function(p3): UDim2
					local Button = p3.button
					
					return if Button == nil then UDim2.new() else UDim2.fromOffset(Button.width, Button.height)
				end)
			}
		else
			return nil
		end
	end, {
		NoIsInline,
		UseAnimatedBindingResult,
		UseSignalBindingResult2,
		UseMemoResult4
	})
	local UseSignalBindingResult4 = SignalsReactModule.useSignalBinding(UseMemoResult2.isShown)
	local UseRefResult4 = TypedReactModule.useRef(nil)
	local UseMemoResult11 = TypedReactModule.useMemo(function()
		-- upvalues: IsIsClosing (copy), UseAnimatedBindingResult (copy), UseRefResult4 (copy), TypedReactModule (upval), UseSignalBindingResult4 (copy)
		local Value = if IsIsClosing then UseAnimatedBindingResult:getValue() else 1
		local Current: number = UseRefResult4.current
		local ClampedValue = nil
		
		if Current == nil then
			ClampedValue = 1
		else
			local v2 = 1 - Current
			ClampedValue = if v2 <= 0 then 0 else math.clamp(1 - (Value - Current) / (v2 * 0.3), 0, 1)
		end
		return if IsIsClosing then UseAnimatedBindingResult:map(function(p3): number
			-- upvalues: Value (copy), ClampedValue (copy)
			return ClampedValue + (1 - ClampedValue) * (if Value > 0 then math.clamp(1 - p3 / Value, 0, 1) else 1)
		end) else TypedReactModule.joinBindings({
			value = UseAnimatedBindingResult,
			visible = UseSignalBindingResult4
		}):map(function(p3): number
			-- upvalues: UseRefResult4 (upval)
			if not p3.visible then
				return 1
			end
			if UseRefResult4.current == nil then
				UseRefResult4.current = p3.value
			end
			local Value: number = p3.value
			local Current: number = UseRefResult4.current
			local v3 = 1 - Current
			
			return if v3 <= 0 then 0 else math.clamp(1 - (Value - Current) / (v3 * 0.3), 0, 1)
		end)
	end, {
		UseAnimatedBindingResult,
		IsIsClosing,
		UseSignalBindingResult4
	})
	TypedReactModule.useEffect(function()
		-- upvalues: IsIsClosing (copy), UseRefResult2 (copy), SpotlightClosedFunction (copy), Key (copy), UseRefResult1 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), config1 (upval), FieldFunction (copy), IsSpotlightContained (copy), UseResult1 (copy)
		if IsIsClosing then
			if UseRefResult2.current then
				UseRefResult1.current = 0
				UseAnimatedBindingResult2(ReactOtterModule.spring(0, config1))
				
				return nil
			else
				SpotlightClosedFunction(Key)
				
				return nil
			end
		elseif FieldFunction == nil and not IsSpotlightContained then
			return nil
		elseif UseRefResult2.current then
			return nil
		else
			UseRefResult2.current = true
			UseRefResult1.current = 1
			UseResult1("field", true)
			UseAnimatedBindingResult2(ReactOtterModule.spring(1, config1))
			
			return nil
		end
	end, {
		IsIsClosing, FieldFunction, IsSpotlightContained, Key, UseResult1,
		UseAnimatedBindingResult2, SpotlightClosedFunction
	})
	local Frame = if FieldFunction then TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UseMemoResult7,
		Size = UseMemoResult8,
		Visible = UseMemoResult9,
		Interactable = not IsIsClosing,
		ZIndex = 3,
		[TypedReactModule.Tag] = "data-testid=SpotlightField"
	}, {
		Field = FieldFunction({
			entryKey = Key,
			focusRef = if IsIsClosing then nil else UseFocusFrameRefModuleResult1,
			isClosing = IsIsClosing,
			iconCrossFade = UseMemoResult10,
			contained = IsSpotlightContained
		})
	}) else nil
	local UseResult2 = TypedReactModule.useCallback(function(p3)
		-- upvalues: UseFocusFrameRefModuleResult (copy), UseMemoResult2 (copy)
		UseFocusFrameRefModuleResult(p3)
		UseMemoResult2.attach(p3)
	end, { UseFocusFrameRefModuleResult, UseMemoResult2 })
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 3,
		[TypedReactModule.Tag] = if IsIsClosing then `data-testid=SpotlightClosing-{Entry.name}` else `data-testid=Spotlight-{Entry.name}`
	}, {
		Scrim = if IsIsClosing then nil else TypedReactModule.createElement("TextButton", {
			AutoButtonColor = false,
			BackgroundColor3 = Backdrop.Color3,
			BackgroundTransparency = if IsSpotlightContained then 1 else Backdrop.Transparency,
			BorderSizePixel = 0,
			Selectable = false,
			Position = UseMemoResult1:map(function(p3): UDim2
				return UDim2.fromOffset(-p3.area.x, -p3.area.y)
			end),
			Size = UseMemoResult1:map(function(p3): UDim2
				return UDim2.fromOffset(p3.gui.X, p3.gui.Y)
			end),
			Text = "",
			TextTransparency = 1,
			ZIndex = 1,
			[TypedReactModule.Event.Activated] = UseResult,
			[TypedReactModule.Tag] = "data-testid=SpotlightScrim--close-affordance"
		}),
		Surface = if IsSpotlightContained then TypedReactModule.createElement(SpotlightPanel, {
			layout = Layout,
			renderEntry = p2.renderEntry,
			entry = Entry,
			reveal = UseMemoResult2,
			surfaceRef = UseFocusFrameRefModuleResult,
			geometry = UseMemoResult6,
			startHeight = Height,
			maxHeight = PanelMaxHeight,
			maxHeightBinding = UseSignalBindingResult3,
			motion = UseResult1,
			field = Frame,
			isClosing = IsIsClosing,
			progress = UseAnimatedBindingResult,
			cardFade = UseMemoResult11
		}) else TypedReactModule.createElement(FoundationModule.View, {
			ZIndex = 2,
			ref = UseResult2,
			tag = if IsIsClosing then nil else "bg-surface-0",
			Active = not IsIsClosing,
			selectionGroup = not IsIsClosing and Isolated,
			Size = UDim2.fromScale(1, 1),
			testId = if IsIsClosing then nil else "SpotlightSurface"
		}, {
			Body = if IsIsClosing then nil else TypedReactModule.createElement(TransientBodyModule.TransientBody, {
				scrollingFrame = nil,
				doesFillLayer = true,
				layout = Layout,
				renderEntry = p2.renderEntry,
				entry = Entry
			}),
			Field = Frame
		})
	})
end