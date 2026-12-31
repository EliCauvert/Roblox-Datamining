local Context = require(script:FindFirstAncestor("Foundation").Parent.React).createContext({ id = nil, ready = true, depth = nil })
Context.displayName = "PluginPopoverParentContext"

return Context