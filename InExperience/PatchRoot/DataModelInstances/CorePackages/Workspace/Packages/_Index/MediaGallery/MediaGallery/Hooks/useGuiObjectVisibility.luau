-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local RunService = game:GetService("RunService")
local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local ReactModule = require(Parent.React)
local GetIsInstanceVisibleFunction = require(Parent.VideoUtils).getIsInstanceVisible
local MediaGalleryConstantsModule = require(MediaGallery.MediaGalleryConstants)
local VideoVisiblePercent = MediaGalleryConstantsModule.VIDEO_VISIBLE_PERCENT
local VisibilityScanDebounceSec = MediaGalleryConstantsModule.VISIBILITY_SCAN_DEBOUNCE_SEC

return function(p1, p2, Callback, Callback1)
	-- upvalues: ReactModule (copy), GetIsInstanceVisibleFunction (copy), VideoVisiblePercent (copy), RunService (copy), VisibilityScanDebounceSec (copy)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), p1 (copy), GetIsInstanceVisibleFunction (upval), VideoVisiblePercent (upval), UseRefResult (copy), Callback1 (copy), RunService (upval), Callback (copy), VisibilityScanDebounceSec (upval)
		if not p2 or not p1.current then
			return nil
		end
		local Current = p1.current
		local Connections = {}
		local DelayedThread = nil
		local CurrentTime = 0
		
		local function getViewportBounds() --[[ Line: 43 | Recovered 5 calls inlined by the compiler ]]
			local CurrentCamera = workspace.CurrentCamera
			
			return if CurrentCamera then {
				min = Vector2.new(0, 0),
				max = CurrentCamera.ViewportSize
			} else nil
		end
		
		local function isVisible()
			-- upvalues: GetIsInstanceVisibleFunction (upval), Current (copy), VideoVisiblePercent (upval), getViewportBounds (copy)
			local ViewportBounds = getViewportBounds()
			
			if ViewportBounds then
				return GetIsInstanceVisibleFunction(Current, ViewportBounds, VideoVisiblePercent)
			else
				return false
			end
		end
		
		local v1 = nil
		local Callback2 = nil
		
		local function disconnectRenderStep() --[[ Line: 62 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseRefResult (upval), Callback1 (upval)
			if UseRefResult.current then
				UseRefResult.current:Disconnect()
				UseRefResult.current = nil
				
				if Callback1 then
					Callback1()
				end
			end
		end
		
		local function disconnectLayoutSignals()
			-- upvalues: Connections (ref), DelayedThread (ref)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			Connections = {}
			
			if DelayedThread then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end
		
		v1 = function()
			-- upvalues: UseRefResult (upval), disconnectLayoutSignals (copy), RunService (upval), GetIsInstanceVisibleFunction (upval), Current (copy), VideoVisiblePercent (upval), Callback (upval), Callback1 (upval), Callback2 (ref), disconnectRenderStep (copy), getViewportBounds (copy)
			if not UseRefResult.current then
				disconnectLayoutSignals()
				UseRefResult.current = RunService.RenderStepped:Connect(function(DeltaTime)
					-- upvalues: GetIsInstanceVisibleFunction (upval), Current (upval), VideoVisiblePercent (upval), Callback (upval), UseRefResult (upval), Callback1 (upval), Callback2 (upval), disconnectRenderStep (upval), getViewportBounds (upval)
					local ViewportBounds = getViewportBounds()
					
					if not (if ViewportBounds then GetIsInstanceVisibleFunction(Current, ViewportBounds, VideoVisiblePercent) else false) then
						disconnectRenderStep()
						Callback2()
					elseif Callback then
						Callback(DeltaTime)
					end
				end)
			end
		end
		
		Callback2 = function()
			-- upvalues: Connections (ref), DelayedThread (ref), CurrentTime (ref), VisibilityScanDebounceSec (upval), GetIsInstanceVisibleFunction (upval), Current (copy), VideoVisiblePercent (upval), v1 (ref), getViewportBounds (copy)
			if #Connections <= 0 then
				local function onLayoutChange()
					-- upvalues: DelayedThread (upval), CurrentTime (upval), VisibilityScanDebounceSec (upval), GetIsInstanceVisibleFunction (upval), Current (upval), VideoVisiblePercent (upval), v1 (upval), getViewportBounds (upval)
					if DelayedThread then return end
					local Largest = math.max(0, CurrentTime + VisibilityScanDebounceSec - tick())
					
					if Largest > 0 then
						DelayedThread = task.delay(Largest, function()
							-- upvalues: DelayedThread (upval), CurrentTime (upval), GetIsInstanceVisibleFunction (upval), Current (upval), VideoVisiblePercent (upval), v1 (upval), getViewportBounds (upval)
							DelayedThread = nil
							CurrentTime = tick()
							local ViewportBounds = getViewportBounds()
							
							if if ViewportBounds then GetIsInstanceVisibleFunction(Current, ViewportBounds, VideoVisiblePercent) else false then
								v1()
							end
						end)
						
						return
					end
					CurrentTime = tick()
					local ViewportBounds = getViewportBounds()
					
					if if ViewportBounds then GetIsInstanceVisibleFunction(Current, ViewportBounds, VideoVisiblePercent) else false then
						v1()
					end
				end
				
				Connections = {
					Current:GetPropertyChangedSignal("AbsolutePosition"):Connect(onLayoutChange),
					Current:GetPropertyChangedSignal("AbsoluteSize"):Connect(onLayoutChange)
				}
			end
		end
		
		
		local ViewportBounds = getViewportBounds()
		
		if if ViewportBounds then GetIsInstanceVisibleFunction(Current, ViewportBounds, VideoVisiblePercent) else false then
			v1()
		else
			Callback2()
		end
		return function()
			-- upvalues: disconnectLayoutSignals (copy), UseRefResult (upval), Callback1 (upval), disconnectRenderStep (copy)
			disconnectLayoutSignals()
			disconnectRenderStep()
		end
	end, { p2, p1, Callback, Callback1 })
end