local Signal, Signal2 = require(script:FindFirstAncestor("ExpChat").Parent.Signals).createSignal(false)

return { getHasLogged = Signal, setHasLogged = Signal2 }