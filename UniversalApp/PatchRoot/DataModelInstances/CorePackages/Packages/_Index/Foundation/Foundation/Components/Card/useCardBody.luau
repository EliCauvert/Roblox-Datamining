local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local FlagsModule = require(Foundation.Utility.Flags)
local MeasureAncestorScaleModule = require(Foundation.Utility.measureAncestorScale)

return function(p1, p2)
	-- upvalues: ReactModule (copy), FlagsModule (copy), MeasureAncestorScaleModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.zero)
	local UseRefResult = ReactModule.useRef(nil)
	local Height = 0
	
	local function v10(_) end
	
	local Scale = 1
	
	local function v12(_) end
	
	local UseRefResult1 = { current = 0 }
	
	if FlagsModule.FoundationCardSideMediaAspectRatio then
		Height, v10 = ReactModule.useState(0)
		Scale, v12 = ReactModule.useState(1)
		UseRefResult1 = ReactModule.useRef(0)
		ReactModule.useEffect(function()
			-- upvalues: p2 (copy), v10 (ref), UseRefResult1 (ref)
			if p2 then
				v10(UseRefResult1.current)
			end
		end, { p2 })
	end
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseStateResult2 (copy), FlagsModule (upval), MeasureAncestorScaleModule (upval), UseRefResult1 (ref), v12 (ref), p2 (copy), v10 (ref)
		local X = Frame.AbsoluteSize.X
		UseStateResult2(function(X1)
			-- upvalues: X (copy)
			return if X1 == X then X1 else X
		end)
		
		if FlagsModule.FoundationCardSideMediaAspectRatio then
			local Y = Frame.AbsoluteSize.Y
			UseRefResult1.current = Y
			v12((MeasureAncestorScaleModule(Frame)))
			
			if p2 then
				v10(Y)
			end
		end
	end, { p2 })
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseResult (copy), UseBindingResult2 (copy)
		UseResult(Frame)
		UseBindingResult2(Frame.AbsoluteSize)
	end, { UseResult })
	
	if FlagsModule.FoundationCardBannerRefresh then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), UseResult (copy), p1 (copy), UseBindingResult2 (copy)
			local Current = UseRefResult.current
			
			if Current ~= nil then
				UseResult(Current)
				
				if p1 then
					UseBindingResult2(Current.AbsoluteSize)
				end
			end
		end, { p1, UseResult })
	else
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseRefResult (copy), UseBindingResult2 (copy)
			if p1 and UseRefResult.current ~= nil then
				UseBindingResult2(UseRefResult.current.AbsoluteSize)
			end
		end, { p1 })
	end
	return {
		width = UseStateResult,
		height = Height,
		scale = Scale,
		bodyAbsoluteSize = UseBindingResult,
		sizeProps = {
			ref = if FlagsModule.FoundationCardBannerRefresh then UseRefResult elseif p1 then UseRefResult else nil,
			onAbsoluteSizeChanged = if p1 then UseResult1 else UseResult
		}
	}
end