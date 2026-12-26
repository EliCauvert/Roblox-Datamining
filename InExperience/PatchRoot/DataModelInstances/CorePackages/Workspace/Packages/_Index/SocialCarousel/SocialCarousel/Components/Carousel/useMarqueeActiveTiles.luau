-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 27.5ms ]]

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local MarqueeEligibilityModule = require(script.Parent.marqueeEligibility)
local ScrollPauseModule = require(script.Parent.scrollPause)
local TileVisibilityModule = require(script.Parent.tileVisibility)
local EnumsModule = require(SocialCarousel.Common.Enums)

local function defaultPointerPosition() --[[ Line: 71 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserInputService (copy), GuiService (copy)
	return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end

local function tileIdUnderPointer(Vector, Callback)
	-- upvalues: EnumsModule (copy)
	local Attribute = nil
	for _, Value in ipairs(Callback(Vector.X, Vector.Y)) do
		local Parent = Value
		while Parent ~= nil do
			Attribute = Parent:GetAttribute(EnumsModule.MarqueeFriendIdAttribute)
			
			if typeof(Attribute) == "string" then
				return Attribute
			end
			Parent = Parent.Parent
		end
	end
	return nil
end

local function drawsOnTop(Frame: Frame): boolean
	return if Frame:IsA("GuiObject") and Frame.Visible then Frame.BackgroundTransparency < 0.95 or (if Frame:IsA("ImageLabel") or Frame:IsA("ImageButton") then Frame.Image ~= "" and Frame.ImageTransparency < 0.95 else false) else false
end

local function isCoveredAt(Ancestor, Callback, NewX, p1): boolean
	-- upvalues: drawsOnTop (copy)
	for _, Ancestor1 in Callback(NewX, p1) do
		if Ancestor1 == Ancestor or Ancestor1:IsDescendantOf(Ancestor) then
			return false
		elseif not Ancestor:IsDescendantOf(Ancestor1) and drawsOnTop(Ancestor1) then
			return true
		end
	end
	return false
end

local function indexOfTileId(List, Id)
	for i, Value in ipairs(List) do
		if Value.id == Id then
			return i
		end
	end
	return nil
end

local function lastLocationFor(Tiles, ResolveActiveTileIdResult)
	for _, Tile in ipairs(Tiles) do
		if Tile.id == ResolveActiveTileIdResult then
			local Presence = Tile.presence
			local LastLocation = if Presence == nil then nil else Presence.lastLocation
			
			return if LastLocation == nil or LastLocation == "" then nil else LastLocation
		end
	end
	return nil
end

return {
	useMarqueeActiveTiles = function(p2, Current, p3, p4, p5, Callback)
		-- upvalues: ReactModule (copy), ScrollPauseModule (copy), lastLocationFor (copy), MarqueeEligibilityModule (copy), RunService (copy), UserInputService (copy), TileVisibilityModule (copy), isCoveredAt (copy), GuiService (copy), tileIdUnderPointer (copy), SignalsModule (copy), defaultPointerPosition (copy)
		local v1 = nil
		if Current.restoredTileId == nil or Current.tiles == nil then
			v1 = nil
		else
			local RestoredTileId = Current.restoredTileId
			v1 = nil
			
			for i, Tile in ipairs(Current.tiles) do
				if Tile.id == RestoredTileId then
					v1 = i
					break
				end
			end
		end
		local UseStateResult, UseStateResult2 = ReactModule.useState(if v1 == nil then {} else { [v1] = true })
		local UseStateResult1, UseStateResult2_1 = ReactModule.useState(v1 ~= nil)
		local UseRefResult = ReactModule.useRef(ScrollPauseModule.initialState())
		local UseRefResult1 = ReactModule.useRef({})
		
		if Current.loopsRemainingStore ~= nil then
			UseRefResult1.current = Current.loopsRemainingStore.getLoopsRemaining(false)
		end
		local UseRefResult2 = ReactModule.useRef(Current.restoredTileId)
		local UseRefResult3 = ReactModule.useRef(v1)
		local UseStateResult3, UseStateResult2_2 = ReactModule.useState(0)
		local UseRefResult4 = ReactModule.useRef(0)
		local UseRefResult5 = ReactModule.useRef(Current)
		UseRefResult5.current = Current
		local UseRefResult6 = ReactModule.useRef(function() end)
		local UseRefResult7 = ReactModule.useRef(if Current.restoredTileId == nil then 0 else 1)
		local UseRefResult8 = ReactModule.useRef(Current.restoredTileId ~= nil)
		local UseRefResult9 = ReactModule.useRef(Current.restoredTileId ~= nil)
		local UseRefResult10 = ReactModule.useRef(nil)
		local UseRefResult11 = ReactModule.useRef(false)
		
		local function refUserId(JoinPopoverUserIdRef) --[[ Line: 201 | Recovered 20 calls inlined by the compiler ]]
			return if JoinPopoverUserIdRef == nil then nil else JoinPopoverUserIdRef.current
		end
		
		local function joinCardUserId(p6)
			-- upvalues: refUserId (copy)
			if p6.joinPopoverUserId ~= nil then
				return p6.joinPopoverUserId
			end
			local JoinSheetUserIdRef = p6.joinSheetUserIdRef
			local RefUserIdResult = refUserId(JoinSheetUserIdRef)
			
			if RefUserIdResult == nil then
				local JoinPopoverUserIdRef = p6.joinPopoverUserIdRef
				
				return refUserId(JoinPopoverUserIdRef)
			else
				return RefUserIdResult
			end
		end
		
		local function joinCardIsOpen(p6): boolean
			-- upvalues: refUserId (copy)
			if p6.homeBlurredOrJoinCardOpen == true then
				return true
			end
			local JoinPopoverUserId = nil
			if p6.joinPopoverUserId == nil then
				local JoinSheetUserIdRef = p6.joinSheetUserIdRef
				local RefUserIdResult = refUserId(JoinSheetUserIdRef)
				
				if RefUserIdResult == nil then
					local JoinPopoverUserIdRef = p6.joinPopoverUserIdRef
					JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
				else
					JoinPopoverUserId = RefUserIdResult
				end
			else
				JoinPopoverUserId = p6.joinPopoverUserId
			end
			return JoinPopoverUserId ~= nil
		end
		
		local function cardHoldsTile(p6, JoinPopoverUserId): boolean
			-- upvalues: refUserId (copy)
			local Enabled = nil
			if p6.homeBlurredOrJoinCardOpen == true then
				Enabled = true
			else
				local JoinPopoverUserId1 = nil
				if p6.joinPopoverUserId == nil then
					local JoinSheetUserIdRef = p6.joinSheetUserIdRef
					local RefUserIdResult = refUserId(JoinSheetUserIdRef)
					
					if RefUserIdResult == nil then
						local JoinPopoverUserIdRef = p6.joinPopoverUserIdRef
						JoinPopoverUserId1 = refUserId(JoinPopoverUserIdRef)
					else
						JoinPopoverUserId1 = RefUserIdResult
					end
				else
					JoinPopoverUserId1 = p6.joinPopoverUserId
				end
				Enabled = JoinPopoverUserId1 ~= nil
			end
			if not Enabled then
				return false
			end
			local JoinPopoverUserId2 = nil
			if p6.joinPopoverUserId == nil then
				local JoinSheetUserIdRef = p6.joinSheetUserIdRef
				local RefUserIdResult = refUserId(JoinSheetUserIdRef)
				
				if RefUserIdResult == nil then
					local JoinPopoverUserIdRef = p6.joinPopoverUserIdRef
					JoinPopoverUserId2 = refUserId(JoinPopoverUserIdRef)
				else
					JoinPopoverUserId2 = RefUserIdResult
				end
			else
				JoinPopoverUserId2 = p6.joinPopoverUserId
			end
			return JoinPopoverUserId2 == nil or JoinPopoverUserId2 == JoinPopoverUserId
		end
		
		local function loopsRemainingMap()
			-- upvalues: UseRefResult5 (copy), UseRefResult1 (copy)
			local LoopsRemainingStore = UseRefResult5.current.loopsRemainingStore
			
			if LoopsRemainingStore == nil then
				return UseRefResult1.current
			else
				return LoopsRemainingStore.getLoopsRemaining(false)
			end
		end
		
		local function publishIndex(Current)
			-- upvalues: UseRefResult3 (copy), UseStateResult2 (copy)
			if UseRefResult3.current == Current then return end
			UseRefResult3.current = Current
			
			if Current == nil then
				UseStateResult2({})
			else
				UseStateResult2({ [Current] = true })
			end
		end
		
		local function clearActiveTile() --[[ Line: 257 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseStateResult2 (copy)
			UseRefResult2.current = nil
			
			if UseRefResult3.current ~= nil then
				UseRefResult3.current = nil
				UseStateResult2({})
			end
		end
		
		local UseResult = ReactModule.useCallback(function(p6)
			-- upvalues: UseRefResult9 (copy), UseRefResult5 (copy), lastLocationFor (upval), MarqueeEligibilityModule (upval), UseRefResult1 (copy), UseRefResult (copy), UseRefResult2 (copy), publishIndex (copy), UseRefResult4 (copy), UseStateResult2_2 (copy)
			UseRefResult9.current = false
			local Current = UseRefResult5.current
			
			if Current.idleSequenceEnabled ~= true then return end
			local Tiles = Current.tiles or {}
			local LastLocationForResult = lastLocationFor(Tiles, p6)
			
			if LastLocationForResult == nil then return end
			local LoopsRemainingStore = UseRefResult5.current.loopsRemainingStore
			MarqueeEligibilityModule.recordFinishedLoop(if LoopsRemainingStore == nil then UseRefResult1.current else LoopsRemainingStore.getLoopsRemaining(false), p6, LastLocationForResult)
			local LoopsRemainingStore1 = UseRefResult5.current.loopsRemainingStore
			local Data = {
				interacting = false,
				direction = Current.direction or Enum.TextDirection.LeftToRight,
				reducedMotion = Current.reducedMotion == true,
				loopsRemaining = if LoopsRemainingStore1 == nil then UseRefResult1.current else LoopsRemainingStore1.getLoopsRemaining(false),
				canvasX = UseRefResult.current.canvasX or 0,
				containerWidth = Current.containerWidth,
				tileWidth = Current.tileWidth,
				gap = Current.columnGap
			}
			local ResolveActiveTileIdResult = MarqueeEligibilityModule.resolveActiveTileId(Tiles, Data, p6)
			
			if ResolveActiveTileIdResult ~= p6 then
				ResolveActiveTileIdResult = MarqueeEligibilityModule.nextEligibleAfter(Tiles, p6, Data)
			end
			UseRefResult2.current = ResolveActiveTileIdResult
			local Current1 = nil
			
			if ResolveActiveTileIdResult == nil then
				Current1 = nil
			else
				Current1 = nil
				
				for i, Tile in ipairs(Tiles) do
					if Tile.id == ResolveActiveTileIdResult then
						Current1 = i
						break
					end
				end
			end
			publishIndex(Current1)
			
			if ResolveActiveTileIdResult == nil then return end
			local LastLocationForResult1 = lastLocationFor(Tiles, ResolveActiveTileIdResult)
			
			if LastLocationForResult1 == nil then return end
			local LoopsRemainingStore2 = UseRefResult5.current.loopsRemainingStore
			local CurrentEntry = (if LoopsRemainingStore2 == nil then UseRefResult1.current else LoopsRemainingStore2.getLoopsRemaining(false))[MarqueeEligibilityModule.loopKey(ResolveActiveTileIdResult, LastLocationForResult1)]
			
			if CurrentEntry ~= nil and CurrentEntry < MarqueeEligibilityModule.DEFAULT_LOOPS then
				UseRefResult4.current += 1
				UseStateResult2_2(UseRefResult4.current)
			end
		end, {})
		
		local function tileById(List, Id)
			for _, Value in ipairs(List) do
				if Value.id == Id then
					return Value
				end
			end
			return nil
		end
		
		local UseResult1 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult5 (copy), MarqueeEligibilityModule (upval), UseRefResult10 (copy), UseRefResult2 (copy), UseRefResult3 (copy), publishIndex (copy), UseRefResult4 (copy), UseStateResult2_2 (copy)
			local Current1 = UseRefResult5.current
			
			if Current1.manualMarqueeEnabled ~= true or Current1.reducedMotion == true then return end
			local Tiles = Current1.tiles or {}
			local v2 = nil
			
			for _, Tile in ipairs(Tiles) do
				if Tile.id == Current then
					v2 = Tile
					break
				end
			end
			if v2 == nil or not MarqueeEligibilityModule.isHoverEligible(v2) then return end
			UseRefResult10.current = nil
			
			if UseRefResult2.current == Current and UseRefResult3.current ~= nil then return end
			UseRefResult2.current = Current
			local Current2 = nil
			
			for i, Tile in ipairs(Tiles) do
				if Tile.id == Current then
					Current2 = i
					break
				end
			end
			publishIndex(Current2)
			UseRefResult4.current += 1
			UseStateResult2_2(UseRefResult4.current)
		end, {})
		local UseResult2 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult5 (copy), UseRefResult2 (copy), UseRefResult10 (copy), UseRefResult3 (copy), UseStateResult2 (copy), refUserId (copy)
			local Current1 = UseRefResult5.current
			local Enabled = nil
			
			if Current1.homeBlurredOrJoinCardOpen == true then
				Enabled = true
			else
				local JoinPopoverUserId = nil
				if Current1.joinPopoverUserId == nil then
					local JoinSheetUserIdRef = Current1.joinSheetUserIdRef
					local RefUserIdResult = refUserId(JoinSheetUserIdRef)
					
					if RefUserIdResult == nil then
						local JoinPopoverUserIdRef = Current1.joinPopoverUserIdRef
						JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
					else
						JoinPopoverUserId = RefUserIdResult
					end
				else
					JoinPopoverUserId = Current1.joinPopoverUserId
				end
				Enabled = JoinPopoverUserId ~= nil
			end
			if Enabled then
				if UseRefResult2.current == Current then
					UseRefResult10.current = Current
				end
				return
			elseif Current1.manualMarqueeEnabled ~= true then
				return
			end
			if UseRefResult2.current ~= Current then return end
			UseRefResult2.current = nil
			
			if UseRefResult3.current ~= nil then
				UseRefResult3.current = nil
				UseStateResult2({})
			end
		end, {})
		local UseRefResult12 = ReactModule.useRef({})
		ReactModule.useEffect(function()
			-- upvalues: Current (copy), p2 (copy), p3 (copy), RunService (upval), p4 (copy), UserInputService (upval), p5 (copy), UseRefResult12 (copy), TileVisibilityModule (upval), isCoveredAt (upval), UseRefResult5 (copy), UseRefResult11 (copy), UseRefResult9 (copy), MarqueeEligibilityModule (upval), UseRefResult2 (copy), UseStateResult2_1 (copy), publishIndex (copy), UseRefResult10 (copy), Callback (copy), GuiService (upval), tileIdUnderPointer (upval), UseRefResult3 (copy), UseStateResult2 (copy), UseResult1 (copy), UseRefResult1 (copy), UseRefResult (copy), UseRefResult7 (copy), ScrollPauseModule (upval), UseRefResult8 (copy), UseRefResult6 (copy), refUserId (copy), clearActiveTile (copy), defaultPointerPosition (upval)
			if Current.marqueeEnabled == false then return end
			local Current1 = p2.current
			
			if Current1 == nil then return end
			local p7 = p3 or RunService.Heartbeat
			local p8 = p4 or UserInputService
			local p9 = p5 or function(p10, p11)
				-- upvalues: Current1 (copy)
				local BasePlayerGui = Current1:FindFirstAncestorWhichIsA("BasePlayerGui")
				
				if BasePlayerGui == nil then
					return {}
				else
					return BasePlayerGui:GetGuiObjectsAtPosition(p10, p11)
				end
			end
			local Connection = nil
			local Current2 = UseRefResult12.current
			local Data = { current = next(Current2) ~= nil }
			local startHeartbeat = nil
			local Callback1 = nil
			
			local function stopHeartbeat() --[[ Line: 398 | Recovered 4 calls inlined by the compiler ]]
				-- upvalues: Connection (ref)
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end
			
			local function scrollRange(ScrollFrame): number --[[ Line: 407 | Recovered 1 call inlined by the compiler ]]
				return math.max(ScrollFrame.CanvasSize.Y.Offset + ScrollFrame.CanvasSize.Y.Scale * ScrollFrame.AbsoluteSize.Y, ScrollFrame.AbsoluteCanvasSize.Y) - ScrollFrame.AbsoluteSize.Y
			end
			
			local function verticalPage()
				-- upvalues: Current1 (copy), scrollRange (copy)
				local BestParent = nil
				local A = 0
				local Parent = Current1.Parent
				while Parent ~= nil do
					if Parent:IsA("ScrollingFrame") then
						local ScrollRangeResult = scrollRange(Parent)
						
						if A < ScrollRangeResult then
							BestParent = Parent
							A = ScrollRangeResult
						end
					end
					Parent = Parent.Parent
				end
				return BestParent
			end
			
			local function verticalCanvasY() --[[ Line: 431 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: verticalPage (copy)
				local VerticalPageResult = verticalPage()
				
				return if VerticalPageResult == nil then nil else VerticalPageResult.CanvasPosition.Y
			end
			
			local function rowIsInsidePage()
				-- upvalues: verticalPage (copy), TileVisibilityModule (upval), Current1 (copy)
				local VerticalPageResult = verticalPage()
				
				if VerticalPageResult == nil then
					return true
				else
					return TileVisibilityModule.isAtLeast70PercentVerticallyVisible(Current1.AbsolutePosition.Y, Current1.AbsoluteSize.Y, VerticalPageResult.AbsolutePosition.Y, VerticalPageResult.AbsoluteSize.Y)
				end
			end
			
			local function rowIsVerticallyEligible(): boolean
				-- upvalues: verticalPage (copy), TileVisibilityModule (upval), Current1 (copy), isCoveredAt (upval), p9 (copy)
				local VerticalPageResult = verticalPage()
				
				if VerticalPageResult ~= nil and not TileVisibilityModule.isAtLeast70PercentVerticallyVisible(Current1.AbsolutePosition.Y, Current1.AbsoluteSize.Y, VerticalPageResult.AbsolutePosition.Y, VerticalPageResult.AbsoluteSize.Y) then
					return false
				end
				local VerticalPageResult1 = verticalPage()
				
				if VerticalPageResult1 == nil then
					return true
				end
				local Y = Current1.AbsolutePosition.Y
				local Y1 = Current1.AbsoluteSize.Y
				local Y2 = VerticalPageResult1.AbsolutePosition.Y
				local Y3 = VerticalPageResult1.AbsoluteSize.Y
				local NewX = Current1.AbsolutePosition.X + Current1.AbsoluteSize.X / 2
				local Count = 0
				
				for i = 1, 20 do
					local NewY = Y + (i - 0.5) * Y1 / 20
					
					if Y2 <= NewY and NewY <= Y2 + Y3 and not isCoveredAt(Current1, p9, NewX, NewY) then
						Count += 1
					end
				end
				return TileVisibilityModule.MIN_VISIBLE_FRACTION <= Count / 20
			end
			
			local function publish(CanvasX, NoInteracting)
				-- upvalues: UseRefResult5 (upval), UseRefResult11 (upval), UseRefResult9 (upval), MarqueeEligibilityModule (upval), UseRefResult2 (upval), UseStateResult2_1 (upval), publishIndex (upval), UseRefResult10 (upval), Callback (upval), UserInputService (upval), GuiService (upval), tileIdUnderPointer (upval), p9 (copy), UseRefResult3 (upval), UseStateResult2 (upval), UseResult1 (upval), UseRefResult1 (upval), refUserId (upval), defaultPointerPosition (upval)
				local Current = UseRefResult5.current
				local Current1 = nil
				
				if Current.homeBlurredOrJoinCardOpen == true then
					Current1 = true
				else
					local JoinPopoverUserId = nil
					if Current.joinPopoverUserId == nil then
						local JoinSheetUserIdRef = Current.joinSheetUserIdRef
						local RefUserIdResult = refUserId(JoinSheetUserIdRef)
						
						if RefUserIdResult == nil then
							local JoinPopoverUserIdRef = Current.joinPopoverUserIdRef
							JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
						else
							JoinPopoverUserId = RefUserIdResult
						end
					else
						JoinPopoverUserId = Current.joinPopoverUserId
					end
					Current1 = JoinPopoverUserId ~= nil
				end
				local NoCurrent1: boolean = UseRefResult11.current and not Current1
				UseRefResult11.current = Current1
				local RestoredTileId = Current.restoredTileId
				
				if UseRefResult9.current and RestoredTileId ~= nil then
					local Tiles = Current.tiles or {}
					local v3 = nil
					
					for _, Tile in ipairs(Tiles) do
						if Tile.id == RestoredTileId then
							v3 = Tile
							break
						end
					end
					local Current2 = nil
					if v3 == nil then
						Current2 = nil
					else
						Current2 = nil
						
						for i, Tile in ipairs(Tiles) do
							if Tile.id == RestoredTileId then
								Current2 = i
								break
							end
						end
					end
					if Current2 == nil or not MarqueeEligibilityModule.isHoverEligible(v3) then
						UseRefResult9.current = false
					else
						UseRefResult2.current = RestoredTileId
						
						if Current.homeBlurredOrJoinCardOpen == true then
							UseStateResult2_1(true)
						end
						publishIndex(Current2)
						
						return
					end
				end
				if Current.manualMarqueeEnabled == true then
					if NoCurrent1 then
						UseRefResult10.current = nil
						
						if Current.isDesktop == true then
							local TileIdUnderPointerResult = tileIdUnderPointer(if Callback == nil then defaultPointerPosition() else Callback(), p9)
							
							if TileIdUnderPointerResult == nil then
								UseRefResult2.current = nil
								
								if UseRefResult3.current ~= nil then
									UseRefResult3.current = nil
									UseStateResult2({})
									
									return
								end
								return
							else
								UseResult1(TileIdUnderPointerResult)
								
								if UseRefResult2.current ~= TileIdUnderPointerResult then
									UseRefResult2.current = nil
									
									if UseRefResult3.current == nil then return end
									UseRefResult3.current = nil
									UseStateResult2({})
								end
								return
							end
						end
					end
					local Tiles = Current.tiles or {}
					local Current3 = UseRefResult2.current
					local v4 = nil
					
					if Current3 == nil then
						v4 = nil
					else
						v4 = nil
						
						for _, Tile1 in ipairs(Tiles) do
							if Tile1.id == Current3 then
								v4 = Tile1
								break
							end
						end
					end
					if v4 == nil or Current.reducedMotion == true then
						UseRefResult2.current = nil
						
						if UseRefResult3.current ~= nil then
							UseRefResult3.current = nil
							UseStateResult2({})
							
							return
						end
					elseif MarqueeEligibilityModule.isHoverEligible(v4) then
						local Current4 = nil
						
						for i, Tile2 in ipairs(Tiles) do
							if Tile2.id == Current3 then
								Current4 = i
								break
							end
						end
						publishIndex(Current4)
					else
						UseRefResult2.current = nil
						
						if UseRefResult3.current ~= nil then
							UseRefResult3.current = nil
							UseStateResult2({})
							
							return
						end
					end
				elseif Current.idleSequenceEnabled == true then
					local Tiles = Current.tiles or {}
					local LoopsRemainingStore = UseRefResult5.current.loopsRemainingStore
					local Data = {
						interacting = false,
						direction = Current.direction or Enum.TextDirection.LeftToRight,
						reducedMotion = Current.reducedMotion == true,
						loopsRemaining = if LoopsRemainingStore == nil then UseRefResult1.current else LoopsRemainingStore.getLoopsRemaining(false),
						canvasX = CanvasX,
						containerWidth = Current.containerWidth,
						tileWidth = Current.tileWidth,
						gap = Current.columnGap
					}
					local ResolveActiveTileIdResult = if NoInteracting then MarqueeEligibilityModule.resolveActiveTileId(Tiles, Data, UseRefResult2.current) else MarqueeEligibilityModule.leadingEligible(Tiles, Data)
					UseRefResult2.current = ResolveActiveTileIdResult
					local Current5 = nil
					
					if ResolveActiveTileIdResult == nil then
						Current5 = nil
					else
						Current5 = nil
						
						for i, Tile3 in ipairs(Tiles) do
							if Tile3.id == ResolveActiveTileIdResult then
								Current5 = i
								break
							end
						end
					end
					publishIndex(Current5)
				else
					local Current5 = UseRefResult2.current
					
					if Current5 ~= nil then
						local Enabled = nil
						if Current.homeBlurredOrJoinCardOpen == true then
							Enabled = true
						else
							local JoinPopoverUserId = nil
							if Current.joinPopoverUserId == nil then
								local JoinSheetUserIdRef = Current.joinSheetUserIdRef
								local RefUserIdResult = refUserId(JoinSheetUserIdRef)
								
								if RefUserIdResult == nil then
									local JoinPopoverUserIdRef = Current.joinPopoverUserIdRef
									JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
								else
									JoinPopoverUserId = RefUserIdResult
								end
							else
								JoinPopoverUserId = Current.joinPopoverUserId
							end
							Enabled = JoinPopoverUserId ~= nil
						end
						local Enabled1 = nil
						if Enabled then
							local JoinPopoverUserId = nil
							if Current.joinPopoverUserId == nil then
								local JoinSheetUserIdRef = Current.joinSheetUserIdRef
								local RefUserIdResult = refUserId(JoinSheetUserIdRef)
								
								if RefUserIdResult == nil then
									local JoinPopoverUserIdRef = Current.joinPopoverUserIdRef
									JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
								else
									JoinPopoverUserId = RefUserIdResult
								end
							else
								JoinPopoverUserId = Current.joinPopoverUserId
							end
							Enabled1 = JoinPopoverUserId == nil or JoinPopoverUserId == Current5
						else
							Enabled1 = false
						end
						if Enabled1 then
							local Current6 = nil
							
							for i, Value in ipairs(Current.tiles or {}) do
								if Value.id == Current5 then
									Current6 = i
									break
								end
							end
							if Current6 ~= nil then
								publishIndex(Current6)
								
								return
							end
						end
					end
					UseRefResult10.current = nil
					UseStateResult2_1(false)
					UseRefResult2.current = nil
					
					if UseRefResult3.current ~= nil then
						UseRefResult3.current = nil
						UseStateResult2({})
					end
				end
			end
			
			startHeartbeat = function()
				-- upvalues: Connection (ref), p7 (copy), UseRefResult (upval), UseRefResult7 (upval), Callback1 (ref)
				if not Connection then
					Connection = p7:Connect(function(A: number)
						-- upvalues: UseRefResult (upval), UseRefResult7 (upval), Callback1 (upval)
						local CanvasX = UseRefResult.current.canvasX
						
						if CanvasX ~= nil then
							UseRefResult7.current = math.max(0, UseRefResult7.current - math.max(A, 0))
							Callback1(CanvasX, A)
						end
					end)
				end
			end
			
			Callback1 = function(X, p10, p11, Enabled)
				-- upvalues: UseRefResult (upval), ScrollPauseModule (upval), Data (copy), verticalPage (copy), UseStateResult2_1 (upval), startHeartbeat (ref), rowIsVerticallyEligible (copy), UseRefResult2 (upval), UseRefResult5 (upval), UseRefResult7 (upval), UseRefResult8 (upval), publishIndex (upval), Connection (ref), UseRefResult3 (upval), UseStateResult2 (upval), UseRefResult9 (upval), publish (copy), stopHeartbeat (copy), verticalCanvasY (copy), clearActiveTile (upval), refUserId (upval)
				local Current = UseRefResult.current
				local AdvanceFunction = ScrollPauseModule.advance
				local Current1 = Data.current
				local AdvanceResult = AdvanceFunction(Current, X, p10, Current1, verticalCanvasY())
				UseRefResult.current = AdvanceResult
				
				if AdvanceResult.interacting then
					UseStateResult2_1(true)
					startHeartbeat()
					
					return
				end
				if rowIsVerticallyEligible() then
					local Current3 = UseRefResult8.current
					UseRefResult8.current = false
					UseRefResult7.current = 0
					stopHeartbeat()
					if Current.interacting or p11 or (UseRefResult3.current == nil or Current3) then
						if Current.interacting then
							UseRefResult9.current = false
						end
						UseStateResult2_1(false)
						publish(X, if Enabled == true then not Current.interacting else Current3 and not Current.interacting)
					end
				else
					local Current2 = UseRefResult2.current
					
					if Current2 ~= nil then
						local Current4 = UseRefResult5.current
						local Enabled1 = nil
						
						if Current4.homeBlurredOrJoinCardOpen == true then
							Enabled1 = true
						else
							local JoinPopoverUserId = nil
							if Current4.joinPopoverUserId == nil then
								local JoinSheetUserIdRef = Current4.joinSheetUserIdRef
								local RefUserIdResult = refUserId(JoinSheetUserIdRef)
								
								if RefUserIdResult == nil then
									local JoinPopoverUserIdRef = Current4.joinPopoverUserIdRef
									JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
								else
									JoinPopoverUserId = RefUserIdResult
								end
							else
								JoinPopoverUserId = Current4.joinPopoverUserId
							end
							Enabled1 = JoinPopoverUserId ~= nil
						end
						local Enabled2 = nil
						if Enabled1 then
							local JoinPopoverUserId = nil
							if Current4.joinPopoverUserId == nil then
								local JoinSheetUserIdRef = Current4.joinSheetUserIdRef
								local RefUserIdResult = refUserId(JoinSheetUserIdRef)
								
								if RefUserIdResult == nil then
									local JoinPopoverUserIdRef = Current4.joinPopoverUserIdRef
									JoinPopoverUserId = refUserId(JoinPopoverUserIdRef)
								else
									JoinPopoverUserId = RefUserIdResult
								end
							else
								JoinPopoverUserId = Current4.joinPopoverUserId
							end
							Enabled2 = JoinPopoverUserId == nil or JoinPopoverUserId == Current2
						else
							Enabled2 = false
						end
						if Enabled2 or UseRefResult7.current > 0 then
							UseRefResult8.current = true
							UseStateResult2_1(true)
							local Current5 = nil
							
							for i, Value in ipairs(UseRefResult5.current.tiles or {}) do
								if Value.id == Current2 then
									Current5 = i
									break
								end
							end
							publishIndex(Current5)
							
							if UseRefResult7.current > 0 then
								startHeartbeat()
								
								return
							end
							stopHeartbeat()
							return
						end
					end
					UseRefResult8.current = false
					UseStateResult2_1(false)
					clearActiveTile()
					if UseRefResult7.current > 0 then
						startHeartbeat()
						
						return
					end
					stopHeartbeat()
				end
			end
			
			local function onInputBegan(Input)
				-- upvalues: ScrollPauseModule (upval), verticalPage (copy), Current1 (copy), Current2 (copy), Data (copy), Callback1 (ref)
				if not ScrollPauseModule.isPointerHold(Input.UserInputType) then return end
				local VerticalPageResult = verticalPage()
				
				if ScrollPauseModule.pointerIsInside(if VerticalPageResult == nil then Current1.AbsolutePosition else VerticalPageResult.AbsolutePosition, if VerticalPageResult == nil then Current1.AbsoluteSize else VerticalPageResult.AbsoluteSize, Vector2.new(Input.Position.X, Input.Position.Y)) then
					Current2[Input] = true
					Data.current = true
					Callback1(Current1.CanvasPosition.X, 0)
				end
			end
			
			local function releaseHold(Key)
				-- upvalues: Current2 (copy), Data (copy), Callback1 (ref), Current1 (copy)
				if Key == nil then
					table.clear(Current2)
				else
					if Current2[Key] == nil then return end
					Current2[Key] = nil
				end
				Data.current = next(Current2) ~= nil
				Callback1(Current1.CanvasPosition.X, 0)
			end
			
			local function onCanvasPositionChanged()
				-- upvalues: Callback1 (ref), Current1 (copy)
				Callback1(Current1.CanvasPosition.X, 0)
			end
			
			function UseRefResult6.current()
				-- upvalues: UseRefResult7 (upval), Callback1 (ref), Current1 (copy)
				UseRefResult7.current = 1
				Callback1(Current1.CanvasPosition.X, 0, true)
			end
			
			local Current3 = UseRefResult5.current
			
			if Current3.idleSequenceEnabled == true then
				local ReconcilePresenceFunction: (any, any) -> () = MarqueeEligibilityModule.reconcilePresence
				local LoopsRemainingStore = UseRefResult5.current.loopsRemainingStore
				local Current4 = if LoopsRemainingStore == nil then UseRefResult1.current else LoopsRemainingStore.getLoopsRemaining(false)
				ReconcilePresenceFunction(Current4, Current3.tiles or {})
			end
			Callback1(Current1.CanvasPosition.X, 0, true, true)
			
			if UseRefResult.current.interacting then
				startHeartbeat()
			end
			local v5 = nil
			local Connection1 = nil
			local Connections = {}
			
			local function bindVerticalScroller() --[[ Line: 714 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: verticalPage (copy), v5 (ref), Connection1 (ref), onCanvasPositionChanged (copy)
				local VerticalPageResult = verticalPage()
				
				if VerticalPageResult == v5 then return end
				if Connection1 then
					Connection1:Disconnect()
					Connection1 = nil
				end
				v5 = VerticalPageResult
				
				if VerticalPageResult ~= nil then
					Connection1 = VerticalPageResult:GetPropertyChangedSignal("CanvasPosition"):Connect(onCanvasPositionChanged)
				end
			end
			
			
			
			bindVerticalScroller()
			local Parent = Current1.Parent
			while Parent ~= nil do
				if Parent:IsA("ScrollingFrame") then
					table.insert(Connections, Parent:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
						-- upvalues: v5 (ref), verticalPage (copy), Connection1 (ref), onCanvasPositionChanged (copy), Callback1 (ref), Current1 (copy), bindVerticalScroller (copy)
						local v6 = v5
						bindVerticalScroller()
						if v5 ~= v6 then
							Callback1(Current1.CanvasPosition.X, 0)
						end
					end))
				end
				Parent = Parent.Parent
			end
			local Connection2 = Current1:GetPropertyChangedSignal("CanvasPosition"):Connect(onCanvasPositionChanged)
			local InputBeganConnection = p8.InputBegan:Connect(onInputBegan)
			local InputEndedConnection = p8.InputEnded:Connect(function(Input)
				-- upvalues: Current2 (copy), Data (copy), Callback1 (ref), Current1 (copy)
				if Input == nil then
					table.clear(Current2)
				else
					if Current2[Input] == nil then return end
					Current2[Input] = nil
				end
				Data.current = next(Current2) ~= nil
				Callback1(Current1.CanvasPosition.X, 0)
			end)
			local WindowFocusReleasedConnection = if p8.WindowFocusReleased then p8.WindowFocusReleased:Connect(function()
				-- upvalues: Current2 (copy), Data (copy), Callback1 (ref), Current1 (copy)
				table.clear(Current2)
				Data.current = next(Current2) ~= nil
				Callback1(Current1.CanvasPosition.X, 0)
			end) else nil
			
			return function()
				-- upvalues: UseRefResult6 (upval), Connection (ref), Connection2 (copy), Connection1 (ref), Connections (copy), InputBeganConnection (copy), InputEndedConnection (copy), WindowFocusReleasedConnection (copy), stopHeartbeat (copy)
				function UseRefResult6.current() end
				
				
				stopHeartbeat()
				Connection2:Disconnect()
				
				if Connection1 then
					Connection1:Disconnect()
				end
				for _, Connection3 in Connections do
					Connection3:Disconnect()
				end
				InputBeganConnection:Disconnect()
				InputEndedConnection:Disconnect()
				
				if WindowFocusReleasedConnection then
					WindowFocusReleasedConnection:Disconnect()
				end
			end
		end, {
			p2, p3, p4, p5, Callback, Current.tileCount, Current.containerWidth,
			Current.tileWidth, Current.columnGap, Current.tiles, Current.direction,
			Current.reducedMotion, Current.idleSequenceEnabled,
			Current.manualMarqueeEnabled, Current.joinPopoverUserId,
			Current.loopsRemainingStore, Current.marqueeEnabled
		})
		ReactModule.useEffect(function()
			-- upvalues: Current (copy), SignalsModule (upval), UseRefResult6 (copy)
			if Current.marqueeEnabled == false then return end
			local LoopsRemainingStore = Current.loopsRemainingStore
			local GetHomeFocusVersion = if LoopsRemainingStore == nil then nil else LoopsRemainingStore.getHomeFocusVersion
			
			if GetHomeFocusVersion == nil then return end
			local v6 = nil
			
			return SignalsModule.createEffect(function(p12)
				-- upvalues: GetHomeFocusVersion (copy), v6 (ref), UseRefResult6 (upval)
				local HomeFocusVersion = GetHomeFocusVersion(p12)
				
				if v6 == HomeFocusVersion then return end
				local Enabled = v6 == nil
				v6 = HomeFocusVersion
				
				if not Enabled then
					UseRefResult6.current()
				end
			end)
		end, { Current.loopsRemainingStore, Current.marqueeEnabled })
		
		return {
			activeByIndex = UseStateResult,
			isPaused = UseStateResult1,
			loopsRemainingRef = UseRefResult1,
			onMarqueeFinished = UseResult,
			onManualMarqueeStart = UseResult1,
			onManualMarqueeEnd = UseResult2,
			marqueeRunId = UseStateResult3
		}
	end
}