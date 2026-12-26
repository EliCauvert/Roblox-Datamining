-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local FlagsModule = require(Foundation.Utility.Flags)

local function measureAncestorScale(Frame): number
	local ScaledScale = 1
	local Parent = Frame
	while Parent ~= nil do
		local UIScale = Parent:FindFirstChildOfClass("UIScale")
		
		if UIScale ~= nil and UIScale:IsA("UIScale") then
			ScaledScale *= UIScale.Scale
		end
		Parent = Parent.Parent
	end
	return if ScaledScale > 0 then ScaledScale else 1
end

return function(p1, p2)
	-- upvalues: ReactModule (copy), FlagsModule (copy), measureAncestorScale (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.zero)
	local UseRefResult = ReactModule.useRef(nil)
	local Height = 0
	
	local function v13(_) end
	
	local Scale = 1
	
	local function v15(_) end
	
	local UseRefResult1 = { current = 0 }
	
	if FlagsModule.FoundationCardSideMediaAspectRatio then
		Height, v13 = ReactModule.useState(0)
		Scale, v15 = ReactModule.useState(1)
		UseRefResult1 = ReactModule.useRef(0)
		ReactModule.useEffect(function()
			-- upvalues: p2 (copy), v13 (ref), UseRefResult1 (ref)
			if p2 then
				v13(UseRefResult1.current)
			end
		end, { p2 })
	end
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseStateResult2 (copy), FlagsModule (upval), measureAncestorScale (upval), UseRefResult1 (ref), v15 (ref), p2 (copy), v13 (ref)
		local X = Frame.AbsoluteSize.X
		UseStateResult2(function(X1)
			-- upvalues: X (copy)
			return if X1 == X then X1 else X
		end)
		
		if FlagsModule.FoundationCardSideMediaAspectRatio then
			local Y = Frame.AbsoluteSize.Y
			UseRefResult1.current = Y
			v15((measureAncestorScale(Frame)))
			
			if p2 then
				v13(Y)
			end
		end
	end, { p2 })
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseResult (copy), UseBindingResult2 (copy)
		UseResult(Frame)
		UseBindingResult2(Frame.AbsoluteSize)
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), UseBindingResult2 (copy)
		if p1 and UseRefResult.current ~= nil then
			UseBindingResult2(UseRefResult.current.AbsoluteSize)
		end
	end, { p1 })
	
	return {
		width = UseStateResult,
		height = Height,
		scale = Scale,
		bodyAbsoluteSize = UseBindingResult,
		sizeProps = if p1 then { ref = UseRefResult, onAbsoluteSizeChanged = UseResult1 } else { onAbsoluteSizeChanged = UseResult }
	}
end