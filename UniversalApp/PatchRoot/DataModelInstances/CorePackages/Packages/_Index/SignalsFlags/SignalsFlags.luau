local _, Result = xpcall(function()
	return game:DefineFastFlag("SignalsSchedulerResetStateAfterErrors", false)
end, function(): boolean
	return true
end)
local _, Result1 = xpcall(function()
	return game:DefineFastFlag("SignalsEffectCleanup", false)
end, function(): boolean
	return true
end)
local _, Result2 = xpcall(function()
	return game:DefineFastFlag("SignalsCompactSignal", false)
end, function(): boolean
	return true
end)
local _, Result3 = xpcall(function()
	return game:DefineFastFlag("SignalsCompactComputed", false)
end, function(): boolean
	return true
end)
local _, Result4 = xpcall(function()
	return game:DefineFastFlag("SignalsCompactEffect", false)
end, function(): boolean
	return true
end)

return {
	SignalsSchedulerResetStateAfterErrors = Result,
	SignalsEffectCleanup = Result1,
	SignalsCompactSignal = Result2,
	SignalsCompactComputed = Result3,
	SignalsCompactEffect = Result4
}