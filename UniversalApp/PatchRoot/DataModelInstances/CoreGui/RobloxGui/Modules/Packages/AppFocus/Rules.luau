local RetryModule = require(script.retry)
local FocusRequestModule = require(script.focusRequest)
local RemovedSelectionModule = require(script.removedSelection)
local LateDefaultModule = require(script.lateDefault)

return {
	{
		name = "retry",
		apply = RetryModule.apply,
		settle = RetryModule.settle,
		start = RetryModule.start
	},
	{
		name = "focusRequest",
		apply = FocusRequestModule.apply,
		start = FocusRequestModule.start
	},
	{
		name = "precedence",
		apply = require(script.precedence).apply
	},
	{
		name = "returnToOrigin",
		apply = require(script.returnToOrigin).apply
	},
	{
		name = "removedSelection",
		apply = RemovedSelectionModule.apply,
		settle = RemovedSelectionModule.settle,
		start = RemovedSelectionModule.start
	},
	{
		name = "autoFocusGate",
		apply = require(script.autoFocusGate).apply
	},
	{
		name = "onTargetsChange",
		apply = require(script.onTargetsChange).apply
	},
	{
		name = "lateDefault",
		apply = LateDefaultModule.apply,
		settle = LateDefaultModule.settle,
		start = LateDefaultModule.start
	},
	{
		name = "pointerDismiss",
		start = require(script.pointerDismiss).start
	},
	{ name = "playerGuiHandOff" },
	{ name = "back", start = require(script.back).start }
}