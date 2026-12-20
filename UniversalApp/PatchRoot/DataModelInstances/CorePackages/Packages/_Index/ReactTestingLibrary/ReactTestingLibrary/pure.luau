local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Console = LuauPolyfillModule.console
local PromiseModule = require(Parent.Promise)
local ReactRobloxModule = require(Parent.ReactRoblox)
local PureModule = {}
local ReactModule = require(Parent.React)
local DomTestingLibraryModule = require(Parent.DomTestingLibrary)
local GetQueriesForElementFunction = DomTestingLibraryModule.getQueriesForElement
local PrettyDOMFunction = DomTestingLibraryModule.prettyDOM
local ActCompatModule = require(script.Parent["act-compat"])
local DefaultFunction = ActCompatModule.default
local AsyncActFunction = ActCompatModule.asyncAct
local FireEvent = require(script.Parent["fire-event"]).fireEvent
DomTestingLibraryModule.configure({
	asyncWrapper = function(Callback)
		-- upvalues: PromiseModule (copy), AsyncActFunction (copy)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: AsyncActFunction (upval), PromiseModule (upval), Callback (copy)
			local v1 = nil
			AsyncActFunction(function()
				-- upvalues: PromiseModule (upval), v1 (ref), Callback (upval)
				return PromiseModule.resolve():andThen(function()
					-- upvalues: v1 (upval), Callback (upval)
					v1 = Callback():expect()
				end)
			end):expect()
			
			return v1
		end)
	end,
	eventWrapper = function(Callback)
		-- upvalues: DefaultFunction (copy)
		local v1 = nil
		DefaultFunction(function()
			-- upvalues: v1 (ref), Callback (copy)
			v1 = Callback()
		end)
		
		return v1
	end
})
local LegacyRoots = {}

local function render(Element, p1)
	-- upvalues: DomTestingLibraryModule (copy), LegacyRoots (copy), ReactRobloxModule (copy), ReactModule (copy), DefaultFunction (copy), Error1 (copy), Object (copy), Array (copy), Console (copy), PrettyDOMFunction (copy), render (copy), GetQueriesForElementFunction (copy)
	local T = if p1 == nil then {} else p1
	local Container = T.container
	local Container1 = if T.baseElement == nil then T.container else T.baseElement
	local Queries = T.queries
	local Hydrate = T.hydrate ~= nil and T.hydrate
	local Wrapper = T.wrapper
	
	if not Container1 then
		Container1 = DomTestingLibraryModule.document
	end
	if not Container then
		Container = Instance.new("Folder")
		Container.Parent = Container1
	end
	local LegacyRoot = nil
	
	if LegacyRoots[Container] then
		LegacyRoot = LegacyRoots[Container]
	else
		LegacyRoot = ReactRobloxModule.createLegacyRoot(Container)
		LegacyRoots[Container] = LegacyRoot
	end
	local function _(p2)
		-- upvalues: Wrapper (copy), ReactModule (upval)
		return if Wrapper then ReactModule.createElement(Wrapper, nil, p2) else p2
	end
	
	DefaultFunction(function()
		-- upvalues: Hydrate (copy), Error1 (upval), LegacyRoot (ref), Element (copy), Wrapper (copy), ReactModule (upval)
		if Hydrate then
			error(Error1.new("hydrate not supported"))
			
			return
		else
			LegacyRoot:render(if Wrapper then ReactModule.createElement(Wrapper, nil, Element) else Element)
		end
	end)
	
	return Object.assign({}, {
		container = Container,
		baseElement = Container1,
		debug = function(Container, p2, p3)
			-- upvalues: Container1 (ref), Array (upval), Console (upval), PrettyDOMFunction (upval)
			if Container == nil then
				Container = Container1
			end
			return if Array.isArray(Container) then Array.forEach(Container, function(p4)
				-- upvalues: Console (upval), PrettyDOMFunction (upval), p2 (copy), p3 (copy)
				return Console.log(PrettyDOMFunction(p4, p2, p3))
			end) else Console.log(PrettyDOMFunction(Container, p2, p3))
		end,
		unmount = function()
			-- upvalues: DefaultFunction (upval), LegacyRoot (ref)
			DefaultFunction(function()
				-- upvalues: LegacyRoot (upval)
				LegacyRoot:unmount()
			end)
		end,
		rerender = function(p2)
			-- upvalues: render (upval), Wrapper (copy), ReactModule (upval), Container (ref), Container1 (ref)
			render(if Wrapper then ReactModule.createElement(Wrapper, nil, p2) else p2, { container = Container, baseElement = Container1 })
		end,
		asFragment = function()
			warn("asFragment not supported")
		end
	}, GetQueriesForElementFunction(Container1, Queries))
end

local function cleanup()
	-- upvalues: LegacyRoots (copy), DefaultFunction (copy), DomTestingLibraryModule (copy)
	for i, legacyRoot in LegacyRoots do
		DefaultFunction(function()
			-- upvalues: legacyRoot (copy)
			legacyRoot:unmount()
		end)
		
		if i.Parent == DomTestingLibraryModule.document then
			i.Parent = nil
		end
	end
	table.clear(LegacyRoots)
end

Object.assign(PureModule, require(Parent.DomTestingLibrary))
PureModule.render = render
PureModule.cleanup = cleanup
PureModule.act = DefaultFunction
PureModule.fireEvent = FireEvent

return PureModule