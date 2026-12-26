-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.Types)

local function noop() end

local Signal = SignalsModule.createSignal(1)
local Idle = SignalsModule.createSignal("Idle")
local Signal1 = SignalsModule.createSignal(false)
local Context = ReactModule.createContext({
	analytics = nil,
	store = require(script.Parent.createPagerStore)(),
	getActiveIndex = Signal,
	getScrollState = Idle,
	scrollToIndex = noop,
	next = noop,
	previous = noop,
	removeItem = noop
})
local Context1 = ReactModule.createContext({
	index = 0,
	item = nil,
	getIsActive = Signal1,
	getIsVisible = Signal1
})

return {
	VerticalPagerContext = Context,
	PagerItemContext = Context1,
	useVerticalPager = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return (ReactModule.useContext(Context))
	end,
	usePagerItem = function()
		-- upvalues: ReactModule (copy), Context1 (copy)
		return (ReactModule.useContext(Context1))
	end,
	useIsPagerItemActive = function()
		-- upvalues: ReactModule (copy), Context1 (copy), SignalsReactModule (copy)
		return SignalsReactModule.useSignalState(ReactModule.useContext(Context1).getIsActive)
	end
}