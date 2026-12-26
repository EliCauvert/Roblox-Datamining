-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local CreateComposerDictationTelemetryModule = require(script.Parent.createComposerDictationTelemetry)
local DictationDraftStateModule = require(script.Parent.dictationDraftState)

return function(Surface, Current, p1)
	-- upvalues: ReactModule (copy), CreateComposerDictationTelemetryModule (copy), DictationDraftStateModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p2)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(p2)
	end, {})
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	
	return {
		isBusy = UseStateResult,
		notice = UseStateResult1,
		onBusyChanged = UseResult,
		onNoticeChanged = UseResult1,
		telemetry = ReactModule.useMemo(function()
			-- upvalues: CreateComposerDictationTelemetryModule (upval), Surface (copy), p1 (copy), DictationDraftStateModule (upval), UseRefResult (copy)
			return CreateComposerDictationTelemetryModule({
				surface = Surface,
				draft = if p1 == nil then nil else DictationDraftStateModule.get(p1),
				getGranularity = function()
					-- upvalues: UseRefResult (upval)
					local CurrentFunction = UseRefResult.current
					
					return if CurrentFunction == nil then {} else CurrentFunction()
				end
			})
		end, { Surface, p1 })
	}
end