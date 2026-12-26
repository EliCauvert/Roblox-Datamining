-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local ConstantsModule = require(script.Parent.constants)

local function isCaptureKey(Value): boolean --[[ Line: 10 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return table.find(ConstantsModule.enter, Value) ~= nil or table.find(ConstantsModule.thumbSwitch, Value) ~= nil
end

return function(p1, Current)
	-- upvalues: ReactModule (copy), UserInputService (copy), ConstantsModule (copy), isCaptureKey (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UserInputService (upval), ConstantsModule (upval), UseRefResult (copy), isCaptureKey (upval)
		if not p1 then return end
		local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: ConstantsModule (upval), UseRefResult (upval), isCaptureKey (upval)
			local KeyCode = Input.KeyCode
			
			if isCaptureKey(KeyCode) then
				UseRefResult.current()
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { p1 })
end