-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local UserInputService = game:GetService("UserInputService")

local function isPointerPress(Input): boolean
	return Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1
end

return function(Current)
	-- upvalues: ReactModule (copy), UserInputService (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(Current)
	UseRefResult2.current = Current
	
	local function progressAt(Position): number --[[ Line: 31 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		return if Current == nil or Current.AbsoluteSize.X <= 0 then 0 else math.clamp((Position.X - Current.AbsolutePosition.X) / Current.AbsoluteSize.X, 0, 1)
	end
	
	local function stop() --[[ Line: 39 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: UseRefResult1 (copy)
		local Current = UseRefResult1.current
		
		if Current == nil then return end
		UseRefResult1.current = nil
		
		for _, Connection in Current.connections do
			Connection:Disconnect()
		end
	end
	
	local function finish() --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy), stop (copy)
		if UseRefResult1.current == nil then return end
		stop()
		local OnScrubEndedFunction: () -> () = UseRefResult2.current.onScrubEnded
		
		if OnScrubEndedFunction ~= nil then
			OnScrubEndedFunction()
		end
	end
	
	local UseResult = ReactModule.useCallback(function(_, Input)
		-- upvalues: UseRefResult2 (copy), UseRefResult1 (copy), UserInputService (upval), UseRefResult (copy), finish (copy), stop (copy), progressAt (copy)
		local Current = UseRefResult2.current
		
		if Current.onScrub == nil or Input.UserInputType ~= Enum.UserInputType.Touch and Input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		finish()
		local IsUserInputTypeMatch = Input.UserInputType == Enum.UserInputType.Touch
		
		local function isSamePointer(Input1, p1): boolean
			-- upvalues: IsUserInputTypeMatch (copy), Input (copy)
			return if IsUserInputTypeMatch then Input1 == Input else Input1.UserInputType == (if p1 then Enum.UserInputType.MouseMovement else Enum.UserInputType.MouseButton1)
		end
		
		UseRefResult1.current = {
			connections = {
				UserInputService.InputChanged:Connect(function(Input1)
					-- upvalues: UseRefResult2 (upval), IsUserInputTypeMatch (copy), Input (copy), UseRefResult (upval), progressAt (upval)
					local OnScrubFunction: (any) -> () = UseRefResult2.current.onScrub
					
					if OnScrubFunction ~= nil and (if IsUserInputTypeMatch then Input1 == Input else Input1.UserInputType == Enum.UserInputType.MouseMovement) then
						local Position = Input1.Position
						OnScrubFunction(progressAt(Position))
					end
				end),
				UserInputService.InputEnded:Connect(function(Input1)
					-- upvalues: IsUserInputTypeMatch (copy), Input (copy), UseRefResult2 (upval), UseRefResult (upval), UseRefResult1 (upval), stop (upval), progressAt (upval)
					if not (if IsUserInputTypeMatch then Input1 == Input else Input1.UserInputType == Enum.UserInputType.MouseButton1) then return end
					local OnScrubFunction: (any) -> () = UseRefResult2.current.onScrub
					
					if OnScrubFunction ~= nil then
						local Position = Input1.Position
						OnScrubFunction(progressAt(Position))
					end
					if UseRefResult1.current == nil then return end
					stop()
					local OnScrubEndedFunction: () -> () = UseRefResult2.current.onScrubEnded
					
					if OnScrubEndedFunction ~= nil then
						OnScrubEndedFunction()
					end
				end),
				UserInputService.WindowFocusReleased:Connect(finish)
			}
		}
		
		if Current.onScrubStarted ~= nil then
			Current.onScrubStarted()
		end
		local Position = Input.Position
		Current.onScrub(progressAt(Position))
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval)
			local Current = UseRefResult1.current
			
			if Current == nil then return end
			UseRefResult1.current = nil
			
			for _, Connection in Current.connections do
				Connection:Disconnect()
			end
		end
	end, {})
	
	return UseRefResult, UseResult
end