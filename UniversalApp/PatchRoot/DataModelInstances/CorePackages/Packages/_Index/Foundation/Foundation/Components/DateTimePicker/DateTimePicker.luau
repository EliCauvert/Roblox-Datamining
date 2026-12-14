local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimePickerBetaModule = require(script.Parent.DateTimePickerBeta)
local _ = require(script.Parent.DateTimePickerProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-date-time-picker",
	variant = require(Foundation.Enums.DateTimePickerVariant).Single
}

local function DateTimePicker(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), DateTimePicker (copy), ReactModule (copy), DateTimePickerBetaModule (copy), WithDefaultsModule (copy), config (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(2, DateTimePicker)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = ReactModule.createElement(DateTimePickerBetaModule, (WithDefaultsModule(p1, config)))
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(DateTimePicker, true)

return ReactModule.memo(DateTimePicker)