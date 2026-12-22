local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SignalsModule = require(Parent.Signals)
local HeaderBarModule = require(Parent.FoundationChrome.Components.HeaderBar)

return function(p1)
	-- upvalues: SignalsModule (copy), TypedTutilsModule (copy), HeaderBarModule (copy), Parent (copy)
	local Parent1 = p1.parent
	local Chrome = p1.chrome
	local Shell = p1.shell
	local ContextsFunction = Shell.state.contexts
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: ContextsFunction (copy)
		local Keys = {}
		
		for _, value in ContextsFunction(p2) do
			for _, value1 in value.pageStack do
				table.insert(Keys, value1.key)
			end
		end
		return Keys
	end, TypedTutilsModule.shallowEqual)
	local t = {}
	local _, Children2 = Parent1.createChildren(Computed, {
		identity = function(p3)
			return p3
		end,
		definition = HeaderBarModule.definition,
		inputs = function(HeaderKey)
			-- upvalues: t (copy), Chrome (copy), p1 (copy)
			local Entry = t[HeaderKey]
			
			if Entry then
				return Entry
			else
				local config = {
					chrome = Chrome,
					headerKey = HeaderKey,
					scrollAway = p1.scrollAway,
					focusFrames = p1.focusFrames,
					hasWidgets = p1.hasHeaderBarWidgets
				}
				t[HeaderKey] = config
				
				return config
			end
		end
	})
	Parent1.scope.effect(function(p3)
		-- upvalues: Computed (copy), t (copy)
		local t1 = {}
		
		for i, value in Computed(p3) do
			t1[value] = true
		end
		for i in t do
			if not t1[i] then
				t[i] = nil
			end
		end
	end)
	local Bottom = nil
	local Rail = nil
	
	local function OptionalChild()
		return nil
	end
	
	if p1.navigation then
		local NavigationRailModule = require(Parent.FoundationChrome.Components.NavigationRail)
		
		local function _(p4)
			-- upvalues: Chrome (copy)
			return function(_, p5): boolean
				-- upvalues: Chrome (upval), p4 (copy)
				return Chrome.navPlacement(p5) == p4
			end
		end
		
		local config = {
			chrome = Chrome,
			shell = Shell,
			scrollAway = p1.scrollAway,
			focusFrames = p1.focusFrames
		}
		local v1 = "bottom"
		local _, Children2_1 = Parent1.createChildren(function()
			return { "bottom" }
		end, {
			identity = function(p4)
				return p4
			end,
			definition = require(Parent.FoundationChrome.Components.NavigationBar).definition,
			inputs = function()
				-- upvalues: config (copy)
				return config
			end,
			attached = function(_, p4): boolean
				-- upvalues: Chrome (copy), v1 (copy)
				return Chrome.navPlacement(p4) == v1
			end
		})
		local config1 = {
			chrome = Chrome,
			shell = Shell,
			bumpers = p1.bumpers,
			focusFrames = p1.focusFrames
		}
		local v2 = "rail"
		local _, Children2_2 = Parent1.createChildren(function()
			return { "rail" }
		end, {
			identity = function(p4)
				return p4
			end,
			definition = NavigationRailModule.definition,
			inputs = function()
				-- upvalues: config1 (copy)
				return config1
			end,
			attached = function(_, p4): boolean
				-- upvalues: Chrome (copy), v2 (copy)
				return Chrome.navPlacement(p4) == v2
			end
		})
		OptionalChild = Parent1.createOptionalChild(require(Parent.FoundationChrome.Components.StudioCta).definition, function(p4)
			-- upvalues: Chrome (copy)
			return if Chrome.navigationContributions(p4 or false).hasTrailing then {} else nil
		end)
		Bottom = Children2_1("bottom")
		Rail = Children2_2("rail")
	end
	return {
		headerBarOf = function(p4)
			-- upvalues: Children2 (copy)
			return Children2(p4)
		end,
		navigationBar = Bottom,
		navigationRail = Rail,
		studioCta = OptionalChild
	}
end