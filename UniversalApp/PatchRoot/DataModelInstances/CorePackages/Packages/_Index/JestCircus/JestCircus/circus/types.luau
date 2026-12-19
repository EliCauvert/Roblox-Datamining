local Parent = script.Parent.Parent.Parent
local SymbolModule = require(Parent.Symbol)
local _ = require(Parent.JestTypes)
local _ = require(Parent.Expect)

return {
	STATE_SYM = SymbolModule("JEST_STATE_SYMBOL"),
	RETRY_TIMES = SymbolModule.for_("RETRY_TIMES"),
	LOG_ERRORS_BEFORE_RETRY = SymbolModule.for_("LOG_ERRORS_BEFORE_RETRY"),
	WAIT_BEFORE_RETRY = SymbolModule.for_("WAIT_BEFORE_RETRY"),
	RETRY_IMMEDIATELY = SymbolModule.for_("RETRY_IMMEDIATELY"),
	TEST_TIMEOUT_SYMBOL = SymbolModule.for_("TEST_TIMEOUT_SYMBOL")
}