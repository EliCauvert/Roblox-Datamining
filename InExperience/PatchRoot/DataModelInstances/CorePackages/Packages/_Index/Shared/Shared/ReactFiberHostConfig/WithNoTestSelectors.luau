-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InvariantModule = require(script.Parent.Parent.invariant)

local function shim(...)
	-- upvalues: InvariantModule (copy)
	InvariantModule(false, "The current renderer does not support test selectors. This error is likely caused by a bug in React. Please file an issue.")
end

return {
	supportsTestSelectors = false,
	findFiberRoot = shim,
	getBoundingRect = shim,
	getTextContent = shim,
	isHiddenSubtree = shim,
	matchAccessibilityRole = shim,
	setFocusIfFocusable = shim,
	setupIntersectionObserver = shim
}