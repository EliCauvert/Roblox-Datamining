-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

if require(script.Parent.Parent.SafeFlags).createGetFFlag("ReactIsolatedGlobalsEnabled")() then
	local function loadFromGlobal(p1, p2) --[[ Line: 49 | Recovered 5 calls inlined by the compiler ]]
		local Entry = _G[p1]
		
		return if Entry == nil then p2 else Entry
	end
	
	local Dev = _G.__DEV__
	local Dev1 = Dev ~= nil and Dev
	local Profile = _G.__PROFILE__
	local Profile1 = Profile ~= nil and Profile
	local Experimental = _G.__EXPERIMENTAL__
	local Experimental1 = Experimental ~= nil and Experimental
	local Debug = _G.__DEBUG__
	local Debug1 = Debug ~= nil and Debug
	local Yolo = _G.__YOLO__
	local Yolo1 = Yolo ~= nil and Yolo
	local DisableAllWarningsExceptPropValidation = _G.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__
	local DisableAllWarningsExceptPropValidation1 = DisableAllWarningsExceptPropValidation ~= nil and DisableAllWarningsExceptPropValidation
	local ReactDevtoolsGlobalHook = loadFromGlobal("__REACT_DEVTOOLS_GLOBAL_HOOK__", nil)
	local ReactDevtoolsAttach = loadFromGlobal("__REACT_DEVTOOLS_ATTACH__", nil)
	local ReactDevtoolsAppendComponentStack = _G.__REACT_DEVTOOLS_APPEND_COMPONENT_STACK__
	local ReactDevtoolsAppendComponentStack1 = ReactDevtoolsAppendComponentStack ~= nil and ReactDevtoolsAppendComponentStack
	local ReactDevtoolsBreakOnConsoleErrors = _G.__REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__
	local ReactDevtoolsBreakOnConsoleErrors1 = ReactDevtoolsBreakOnConsoleErrors ~= nil and ReactDevtoolsBreakOnConsoleErrors
	local ReactDevtoolsComponentFilters = loadFromGlobal("__REACT_DEVTOOLS_COMPONENT_FILTERS__", nil)
	local Localstorage = loadFromGlobal("__LOCALSTORAGE__", nil)
	local Sessionstorage = loadFromGlobal("__SESSIONSTORAGE__", nil)
	local CompatWarnings = _G.__COMPAT_WARNINGS__
	local CompatWarnings1 = CompatWarnings ~= nil and CompatWarnings
	local TestezRunningTest = _G.__TESTEZ_RUNNING_TEST__
	local TestezRunningTest1 = TestezRunningTest ~= nil and TestezRunningTest
	local Roact17MockScheduler = _G.__ROACT_17_MOCK_SCHEDULER__
	local Roact17MockScheduler1 = Roact17MockScheduler ~= nil and Roact17MockScheduler
	local Roact17InlineAct = _G.__ROACT_17_INLINE_ACT__
	
	return {
		__DEV__ = Dev1,
		__PROFILE__ = Profile1,
		__EXPERIMENTAL__ = Experimental1,
		__DEBUG__ = Debug1,
		__YOLO__ = Yolo1,
		__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ = DisableAllWarningsExceptPropValidation1,
		__REACT_DEVTOOLS_GLOBAL_HOOK__ = ReactDevtoolsGlobalHook,
		__REACT_DEVTOOLS_ATTACH__ = ReactDevtoolsAttach,
		__REACT_DEVTOOLS_APPEND_COMPONENT_STACK__ = ReactDevtoolsAppendComponentStack1,
		__REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__ = ReactDevtoolsBreakOnConsoleErrors1,
		__REACT_DEVTOOLS_COMPONENT_FILTERS__ = ReactDevtoolsComponentFilters,
		__LOCALSTORAGE__ = Localstorage,
		__SESSIONSTORAGE__ = Sessionstorage,
		__COMPAT_WARNINGS__ = CompatWarnings1,
		__TESTEZ_RUNNING_TEST__ = TestezRunningTest1,
		__ROACT_17_MOCK_SCHEDULER__ = Roact17MockScheduler1,
		__ROACT_17_INLINE_ACT__ = Roact17InlineAct ~= nil and Roact17InlineAct
	}
else
	return _G
end