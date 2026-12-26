-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local GetVideoFillSizeModule = require(script.Parent.getVideoFillSize)
local View = FoundationModule.View

return function(p1)
	-- upvalues: ReactModule (copy), GetVideoFillSizeModule (copy), View (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2 (copy), GetVideoFillSizeModule (upval)
		local Current = UseRefResult.current
		local Current1 = UseRefResult1.current
		
		if Current == nil or Current1 == nil then return end
		local Resolution = Current1.Resolution
		
		if Current.AbsoluteSize.X ~= 0 and Resolution.X ~= 0 and Resolution.Y ~= 0 then
			UseStateResult2(GetVideoFillSizeModule(Current.AbsoluteSize, Resolution))
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), p1 (copy)
		UseResult()
		p1.onLoaded()
	end, { UseResult, p1.onLoaded })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		local Current = UseRefResult1.current
		
		return function()
			-- upvalues: Current (copy)
			if Current ~= nil then
				Current.Video = ""
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy)
		local Current = UseRefResult1.current
		
		if Current == nil then return end
		if not p1.isPlaying then
			Current.Playing = false
			Current.TimePosition = 0
			
			return
		end
		local DelayedThread = nil
		local Play = nil
		
		local function retryIfRefused() --[[ Line: 73 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Current (copy), DelayedThread (ref), Play (ref)
			if not Current.Playing and DelayedThread == nil then
				DelayedThread = task.delay(0.25, Play)
			end
		end
		
		Play = function()
			-- upvalues: DelayedThread (ref), Current (copy), Play (ref), retryIfRefused (copy)
			DelayedThread = nil
			Current.Playing = true
			retryIfRefused()
		end
		
		local Connection = Current:GetPropertyChangedSignal("Playing"):Connect(retryIfRefused)
		DelayedThread = task.defer(Play)
		
		return function()
			-- upvalues: Connection (copy), DelayedThread (ref)
			Connection:Disconnect()
			
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
			end
		end
	end, { p1.isPlaying })
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		onAbsoluteSizeChanged = UseResult,
		ref = UseRefResult
	}, {
		VideoFrame = ReactModule.createElement("VideoFrame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Looped = true,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UseStateResult or UDim2.fromScale(1, 1),
			Visible = UseStateResult ~= nil,
			Video = p1.video,
			Volume = 0,
			ref = UseRefResult1,
			[ReactModule.Change.Resolution] = UseResult,
			[ReactModule.Event.Loaded] = UseResult1
		})
	})
end