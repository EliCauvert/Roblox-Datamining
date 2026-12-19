local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Error = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local JestMatcherUtilsModule = require(Parent.JestMatcherUtils)
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local MatcherHintFunction = JestMatcherUtilsModule.matcherHint
local PluralizeFunction = JestMatcherUtilsModule.pluralize
local JestMatchersObjectModule = require(script.Parent.jestMatchersObject)
local GetStateFunction = JestMatchersObjectModule.getState
local SetStateFunction = JestMatchersObjectModule.setState
local _ = require(script.Parent.types)

local function _()
	-- upvalues: SetStateFunction (copy), Object (copy)
	SetStateFunction({
		assertionCalls = 0,
		isExpectingAssertions = false,
		expectedAssertionsNumber = Object.None
	})
end

return {
	default = function()
		-- upvalues: GetStateFunction (copy), SetStateFunction (copy), Object (copy), EXPECTEDCOLORFunction (copy), PluralizeFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), Boolean (copy), Error (copy)
		local List = {}
		local State = GetStateFunction()
		local AssertionCalls = State.assertionCalls
		local ExpectedAssertionsNumber = State.expectedAssertionsNumber
		local ExpectedAssertionsNumberError = State.expectedAssertionsNumberError
		local IsExpectingAssertions = State.isExpectingAssertions
		local IsExpectingAssertionsError = State.isExpectingAssertionsError
		SetStateFunction({
			assertionCalls = 0,
			isExpectingAssertions = false,
			expectedAssertionsNumber = Object.None
		})
		
		if typeof(ExpectedAssertionsNumber) == "number" and AssertionCalls ~= ExpectedAssertionsNumber then
			ExpectedAssertionsNumberError.message = MatcherHintFunction(".assertions", "", tostring(ExpectedAssertionsNumber), { isDirectExpectCall = true }) .. "\n\n" .. ("Expected %s to be called but received "):format((tostring((EXPECTEDCOLORFunction(PluralizeFunction("assertion", ExpectedAssertionsNumber)))))) .. tostring(RECEIVEDCOLORFunction(PluralizeFunction("assertion call", Boolean.toJSBoolean(AssertionCalls) and AssertionCalls or 0))) .. "."
			
			if typeof(Error.__recalculateStacktrace) == "function" then
				Error.__recalculateStacktrace(ExpectedAssertionsNumberError)
			end
			table.insert(List, {
				actual = tostring(AssertionCalls),
				error = ExpectedAssertionsNumberError,
				expected = tostring(ExpectedAssertionsNumber)
			})
		end
		if IsExpectingAssertions and AssertionCalls == 0 then
			IsExpectingAssertionsError.message = tostring(MatcherHintFunction(".hasAssertions", "", "", { isDirectExpectCall = true })) .. "\n\n" .. ("Expected %s to be called but %s."):format(tostring((EXPECTEDCOLORFunction("at least one assertion"))), (tostring((RECEIVEDCOLORFunction("received none")))))
			
			if typeof(Error.__recalculateStacktrace) == "function" then
				Error.__recalculateStacktrace(IsExpectingAssertionsError)
			end
			table.insert(List, {
				actual = "none",
				expected = "at least one",
				error = IsExpectingAssertionsError
			})
		end
		return List
	end
}