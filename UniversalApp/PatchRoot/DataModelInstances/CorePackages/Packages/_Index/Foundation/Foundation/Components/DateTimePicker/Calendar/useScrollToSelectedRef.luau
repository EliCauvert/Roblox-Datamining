local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Dropdown)

return function(p1, Id)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy)
	local UseRefResult = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (ref)
		if UseRefResult.current then
			for _, Connection in UseRefResult.current do
				Connection:Disconnect()
			end
			UseRefResult.current = nil
		end
	end, {})
	Callback = UseResult
	local UseResult1 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: Callback (ref), p1 (copy), Id (copy), UseRefResult (ref)
		Callback()
		
		if not ScrollFrame then return end
		local function scrollToSelected(): boolean
			-- upvalues: p1 (upval), ScrollFrame (copy), Id (upval)
			local CountP0 = #p1
			local Y: number = ScrollFrame.AbsoluteCanvasSize.Y
			local Y1: number = ScrollFrame.AbsoluteWindowSize.Y
			
			if CountP0 == 0 or Y1 <= 0 or Y <= Y1 then
				return false
			end
			local YRatio = Y / CountP0
			local v1 = 0
			
			for i, value in p1 do
				if value.id == Id then
					v1 = i - 1
					break
				end
			end
			ScrollFrame.CanvasPosition = Vector2.new(0, (math.clamp(v1 * YRatio - Y1 / 2 + YRatio / 2, 0, Y - Y1)))
			
			return true
		end
		
		if not scrollToSelected() then
			local function onSizeChanged()
				-- upvalues: scrollToSelected (copy), Callback (upval)
				if scrollToSelected() then
					Callback()
				end
			end
			
			UseRefResult.current = {
				ScrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(onSizeChanged),
				ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(onSizeChanged)
			}
		end
	end, { p1, Id, Callback })
	local CResultEntry: () -> any = CResult[2]
	local CResultEntry1 = CResult[3]
	
	if CResult[1] ~= UseResult then
		CResultEntry = function()
			-- upvalues: Callback (ref)
			return Callback
		end
		
		CResultEntry1 = { Callback }
		CResult[1] = UseResult
		CResult[2] = CResultEntry
		CResult[3] = CResultEntry1
	end
	ReactModule.useEffect(CResultEntry, CResultEntry1)
	
	return UseResult1
end