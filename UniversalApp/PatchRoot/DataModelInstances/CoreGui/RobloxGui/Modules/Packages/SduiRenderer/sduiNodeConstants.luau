local ViewModelParentModule = require(script:FindFirstAncestor("SduiRenderer").Parent.PageRuntime.viewModelParent)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({})
local Frozen3 = table.freeze({})
local Frozen4 = table.freeze({})

return table.freeze({
	EMPTY_NAMES = table.freeze({}),
	NO_NAMES = Frozen,
	NO_NESTED = Frozen1,
	NO_LISTS = Frozen2,
	NO_CHILD_CONFIGS = {
		nested = Frozen1,
		lists = Frozen2,
		nestedProps = Frozen,
		listProps = Frozen
	},
	NO_BINDINGS = table.freeze({}),
	NO_INHERITED = table.freeze({}),
	NO_SLOT_NODES = Frozen3,
	NO_SLOT_LISTS_NODES = Frozen4,
	noComponent = ViewModelParentModule.constantSource(nil),
	noSlots = ViewModelParentModule.constantSource(Frozen3),
	noSlotLists = ViewModelParentModule.constantSource(Frozen4),
	noViewProps = ViewModelParentModule.constantSource(nil)
})