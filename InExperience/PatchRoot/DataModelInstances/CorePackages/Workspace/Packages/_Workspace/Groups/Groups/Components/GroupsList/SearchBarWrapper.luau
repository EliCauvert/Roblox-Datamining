-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local TextInput = FoundationModule.TextInput
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: ReactModule (copy), TextInput (copy), FFlagLuaAppAddTestIdsForArrow (copy), IconName (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState("")
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		if UseRefResult.current then
			task.cancel(UseRefResult.current)
			UseRefResult.current = nil
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), UseResult (copy), UseRefResult (copy), p1 (copy)
		UseStateResult2(p2)
		UseResult()
		UseRefResult.current = task.delay(0.4, function()
			-- upvalues: p1 (upval), p2 (copy)
			if p1.onTextChanged then
				p1.onTextChanged(p2)
			end
		end)
	end, { p1.onTextChanged, UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), UseStateResult2 (copy), p1 (copy)
		UseResult()
		UseStateResult2("")
		
		if p1.onTextChanged then
			p1.onTextChanged("")
		end
	end, { p1.onTextChanged, UseResult })
	
	return ReactModule.createElement(TextInput, {
		label = "",
		leadingIcon = "icons/common/search",
		testId = if FFlagLuaAppAddTestIdsForArrow then "--communities-list-input-search" else nil,
		text = UseStateResult,
		width = UDim.new(1, 0),
		placeholder = p1.placeholderText or "",
		onChanged = UseResult1,
		iconTrailing = if UseStateResult == "" then nil else { name = IconName.CircleX, onActivated = UseResult2 }
	})
end