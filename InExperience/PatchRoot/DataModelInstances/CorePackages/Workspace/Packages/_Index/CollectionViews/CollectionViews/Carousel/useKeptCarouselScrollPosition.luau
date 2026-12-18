local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local ReactModule = require(Parent.React)
local KeptItemState = require(Parent.RoactUtils).KeptItemState
local RestoredCarouselScrollPositionModule = require(CollectionViews.Carousel.RestoredCarouselScrollPosition)

local function createKeptPositions()
	return {}
end

return function(p1, OnRestore)
	-- upvalues: ReactModule (copy), KeptItemState (copy), RestoredCarouselScrollPositionModule (copy), createKeptPositions (copy)
	local UseContextResult = ReactModule.useContext(KeptItemState.Context)
	local UseContextResult1 = ReactModule.useContext(KeptItemState.DataContext)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = { identity = UseContextResult1, onRestore = OnRestore }
	end
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), UseContextResult1 (copy), OnRestore (copy)
		local Current = UseRefResult.current
		Current.identity = UseContextResult1
		Current.onRestore = OnRestore
	end)
	ReactModule.useLayoutEffect(function()
		-- upvalues: p1 (copy), UseContextResult (copy), KeptItemState (upval), RestoredCarouselScrollPositionModule (upval), createKeptPositions (upval), UseRefResult (copy)
		local Current = p1.current
		
		if UseContextResult == nil or Current == nil then
			return nil
		end
		local ItemPath = KeptItemState.getItemPath(Current)
		
		if ItemPath == nil then
			return nil
		end
		local Current1 = KeptItemState.getSlot(UseContextResult, RestoredCarouselScrollPositionModule.KEPT_SLOT, createKeptPositions).current
		local Identity = UseRefResult.current.identity
		local CurrentEntry = Current1[ItemPath]
		local Position = if CurrentEntry == nil or CurrentEntry.identity ~= Identity then nil else CurrentEntry.position
		local X = nil
		local v1 = nil
		local X1 = Current.AbsoluteCanvasSize.X
		local Tbl = {}
		local DelayedThread = nil
		
		local function stopRestoring()
			-- upvalues: Position (ref), Tbl (ref), DelayedThread (ref)
			Position = nil
			
			for _, Connection in Tbl do
				Connection:Disconnect()
			end
			table.clear(Tbl)
			
			if DelayedThread ~= nil and coroutine.running() ~= DelayedThread then
				task.cancel(DelayedThread)
			end
			DelayedThread = nil
		end
		
		local function _()
			-- upvalues: DelayedThread (ref), stopRestoring (copy)
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
			end
			DelayedThread = task.delay(2, stopRestoring)
		end
		
		local _ = function(p2)
			-- upvalues: UseRefResult (upval)
			local OnRestoreFunction: (any) -> () = UseRefResult.current.onRestore
			
			if OnRestoreFunction ~= nil then
				OnRestoreFunction(p2)
			end
		end
		
		local function stepTowardTarget()
			-- upvalues: Position (ref), UseRefResult (upval), Identity (copy), stopRestoring (copy), Current (copy), RestoredCarouselScrollPositionModule (upval), X (ref), DelayedThread (ref)
			local Vector = Position
			
			if Vector == nil then return end
			if UseRefResult.current.identity ~= Identity then
				stopRestoring()
				
				return
			end
			if Current.AbsoluteWindowSize.X <= 0 then return end
			local ClampedValue = math.clamp(Vector.X, 0, RestoredCarouselScrollPositionModule.getMaxScroll(Current))
			
			if RestoredCarouselScrollPositionModule.POSITION_TOLERANCE <= math.abs(ClampedValue - Current.CanvasPosition.X) then
				X = ClampedValue
				local OnRestoreFunction: (any) -> () = UseRefResult.current.onRestore
				
				if OnRestoreFunction ~= nil then
					OnRestoreFunction(ClampedValue)
				end
				Current.CanvasPosition = Vector2.new(ClampedValue, Vector.Y)
			end
			if Vector.X - ClampedValue < RestoredCarouselScrollPositionModule.POSITION_TOLERANCE then
				stopRestoring()
				
				return
			end
			if DelayedThread == nil then
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
				end
				DelayedThread = task.delay(2, stopRestoring)
			end
		end
		
		local function onCanvasSizeChanged()
			-- upvalues: Current (copy), X1 (ref), DelayedThread (ref), stopRestoring (copy), stepTowardTarget (copy)
			local X = Current.AbsoluteCanvasSize.X
			
			if X1 < X and DelayedThread ~= nil then
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
				end
				DelayedThread = task.delay(2, stopRestoring)
			end
			X1 = X
			stepTowardTarget()
		end
		
		local function onCanvasPositionChanged()
			-- upvalues: Current (copy), X (ref), RestoredCarouselScrollPositionModule (upval), UseRefResult (upval), stopRestoring (copy), v1 (ref)
			if Current.AbsoluteWindowSize.X <= 0 then return end
			local CanvasPosition = Current.CanvasPosition
			
			if X ~= nil and math.abs(CanvasPosition.X - X) < RestoredCarouselScrollPositionModule.POSITION_TOLERANCE then return end
			if X == nil or not RestoredCarouselScrollPositionModule.isPulledBackToEnd(Current, X) then
				stopRestoring()
				X = nil
				v1 = CanvasPosition
				
				return
			end
			X = CanvasPosition.X
			local X1 = CanvasPosition.X
			local OnRestoreFunction: (any) -> () = UseRefResult.current.onRestore
			
			if OnRestoreFunction ~= nil then
				OnRestoreFunction(X1)
			end
		end
		
		stepTowardTarget()
		
		if Position ~= nil then
			Tbl = {
				Current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(stepTowardTarget),
				Current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(onCanvasSizeChanged)
			}
		end
		local Connection = Current:GetPropertyChangedSignal("CanvasPosition"):Connect(onCanvasPositionChanged)
		
		return function()
			-- upvalues: stopRestoring (copy), Connection (copy), KeptItemState (upval), UseContextResult (upval), Current1 (copy), ItemPath (copy), UseRefResult (upval), v1 (ref), Current (copy), RestoredCarouselScrollPositionModule (upval), Identity (copy), CurrentEntry (copy), X (ref)
			stopRestoring()
			Connection:Disconnect()
			
			if not KeptItemState.isRecycleUnmount(UseContextResult) then
				Current1[ItemPath] = nil
				
				return
			end
			local Identity1 = UseRefResult.current.identity
			local Vector = v1
			
			if Vector ~= nil then
				local Largest = math.max(0, Vector.X)
				
				if Current.AbsoluteWindowSize.X > 0 then
					Largest = math.min(Largest, RestoredCarouselScrollPositionModule.getMaxScroll(Current))
				end
				Current1[ItemPath] = {
					identity = Identity1,
					position = Vector2.new(Largest, Vector.Y)
				}
				
				return
			elseif Identity1 ~= Identity and CurrentEntry ~= nil and X ~= nil then
				Current1[ItemPath] = { identity = Identity1, position = CurrentEntry.position }
			end
		end
	end, { UseContextResult, p1 })
end