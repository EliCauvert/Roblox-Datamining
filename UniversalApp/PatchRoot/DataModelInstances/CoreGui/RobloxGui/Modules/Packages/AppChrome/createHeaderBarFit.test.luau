local Parent = script:FindFirstAncestor("AppChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateHeaderBarFitModule = require(script.Parent.createHeaderBarFit)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Metrics = {
	headerRow = {
		frame = function(p1, _, _, p2: number): number
			return p1 - p2 * 2
		end,
		row = function(p1)
			return p1
		end,
		slotGap = function(): number
			return 0
		end,
		contentGap = function(): number
			return 0
		end,
		leadingGap = function(): number
			return 0
		end,
		trailingGap = function(): number
			return 0
		end,
		iconRun = function(p1: number): number
			return p1 * 40
		end,
		iconButton = function(): number
			return 40
		end,
		titleWidth = function(p1): number
			return #p1 * 10
		end,
		slotGeometry = function()
			return {
				gaps = { leading = 8, center = 0, trailing = 0 },
				required = function(p1: number, p2: number, p3: number): number
					return if p2 > 0 then p2 + math.max(p1, p3) * 2 else p1 + p3
				end,
				room = function(p1, p2: number, p3: number): number
					return p1 - math.max(p2, p3) * 2
				end,
				trailingRoom = function(p1: number, p2: number, p3: number): number
					return if p3 > 0 then (p1 - p3) / 2 else p1 - p2
				end
			}
		end
	}
}
local config = {
	search = {
		{ name = "inline", slot = "center", min = 200, max = 400 },
		{ name = "icon", slot = "trailing", min = 40, rank = 10 }
	},
	userInfo = {
		{ name = "full", slot = "trailing", min = 150, max = 240 },
		{
			name = "ellipsized",
			slot = "trailing",
			min = 100,
			max = 240,
			rank = 20
		},
		{ name = "avatar", slot = "trailing", min = 40, rank = 30 },
		{
			name = "hidden",
			slot = "trailing",
			min = 0,
			isHidden = true,
			rank = 40
		}
	}
}

local function mount(p1)
	-- upvalues: SignalsModule (copy), CreateHeaderBarFitModule (copy), Metrics (copy), config (copy)
	local P16 = p1 or {}
	local Actions = P16.actions or { "search" }
	local Games, Games2 = SignalsModule.createSignal("Games")
	local Signal, Signal2 = SignalsModule.createSignal(P16.width or 1000)
	local Signal1, Signal2_1 = SignalsModule.createSignal(Actions)
	local Signal3, Signal2_2 = SignalsModule.createSignal({})
	local HeaderBarFitModule = CreateHeaderBarFitModule({
		bar = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal1 (copy), Games (copy), P16 (copy)
			local Trailing = {}
			
			for _, Id in Signal1(p2) do
				table.insert(Trailing, { kind = "app", id = Id })
			end
			return {
				titleText = Games(p2),
				titleAlignment = P16.alignment or "leading",
				leadingAction = P16.leadingAction or "none",
				composition = if P16.ahead then "discovery" else "none",
				actions = Signal1(p2),
				trailing = Trailing
			}
		end),
		entryWidth = Signal,
		metrics = Metrics,
		widgets = function()
			-- upvalues: config (upval)
			return {
				formsOf = function(p3)
					-- upvalues: config (upval)
					return config[p3]
				end,
				titleWidgetWidth = function(): number
					return 0
				end
			}
		end,
		anchored = Signal3,
		composition = {
			getMaxWidths = function()
				return { detail = 1e999, discovery = 1e999 }
			end,
			getLayout = function()
				return { margin = 0 }
			end,
			getLayoutsAhead = function(p3)
				-- upvalues: P16 (copy), Signal (copy)
				local Ahead = P16.ahead
				
				return if Ahead == nil then { viewportWidth = 0, tiers = {} } else {
					viewportWidth = Signal(p3),
					tiers = {
						{
							width = Ahead.width,
							margin = Ahead.margin,
							maxWidths = { detail = 1e999, discovery = 1e999 }
						}
					}
				}
			end
		}
	})
	
	return {
		fit = HeaderBarFitModule,
		read = function()
			-- upvalues: HeaderBarFitModule (copy)
			return {
				form = HeaderBarFitModule.formOf("search", false),
				width = HeaderBarFitModule.inlineWidth(false),
				title = HeaderBarFitModule.title(false),
				isFieldHidden = if HeaderBarFitModule.isFieldHidden(false) then true else nil
			}
		end,
		setTitle = Games2,
		setWidth = Signal2,
		setActions = Signal2_1,
		hold = function(p3, p4)
			-- upvalues: Signal2_2 (copy)
			Signal2_2(if p3 then { [p4 or "search"] = true } else {})
		end
	}
end

DescribeFunction("header fit inline search", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("fills the center room up to its maximum, down to its floor, then steps to the icon", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 400, title = "Games" })
		MountResult.setWidth(350)
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 250, title = "Games" })
		MountResult.setWidth(300)
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 200, title = "Games" })
		MountResult.setWidth(299)
		ExpectFunction(MountResult.read()).toEqual({ form = "icon", width = 0, title = "Games" })
	end)
	ItFunction("publishes a drawn action's frame as its anchor, with the center room while it is inline", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		ExpectFunction(MountResult.fit.actionAnchor("search", false)).toBeNil()
		local Frame = Instance.new("Frame")
		MountResult.fit.setActionFrame("search", Frame)
		ExpectFunction(MountResult.fit.actionAnchor("search", false)).toEqual({ isInline = true, room = 900, frame = Frame })
		MountResult.setWidth(299)
		ExpectFunction(MountResult.fit.actionAnchor("search", false)).toEqual({ isInline = false, room = 0, frame = Frame })
		MountResult.fit.setActionFrame("search", nil)
		ExpectFunction(MountResult.fit.actionAnchor("search", false)).toBeNil()
		Frame:Destroy()
	end)
end)
DescribeFunction("header fit counts only what the bar draws", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("leaves an action that is not in the live bar out of the fit, and no other action takes its form", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ actions = { "userInfo" } })
		ExpectFunction(MountResult.read()).toEqual({ form = "hidden", width = 0, title = "Games" })
		MountResult.fit.setActionFrame("search", Instance.new("Frame"))
		ExpectFunction(MountResult.fit.actionAnchor("search", false)).toBeNil()
	end)
	ItFunction("draws search inline beside the title alone where the badge, when drawn, would not leave it room", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ width = 450, actions = { "search", "userInfo" } })
		ExpectFunction(MountResult.fit.formOf("search", false)).toBe("icon")
		MountResult.setActions({ "search" })
		ExpectFunction(MountResult.fit.formOf("search", false)).toBe("inline")
		MountResult.setActions({ "search", "userInfo" })
		MountResult.setWidth(500)
		ExpectFunction(MountResult.fit.formOf("search", false)).toBe("inline")
	end)
end)
DescribeFunction("header fit as projected ahead", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("keeps the narrower form where a wider Breakpoint's margin narrows the row again", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		ExpectFunction(mount({
			width = 520,
			actions = { "search", "userInfo" },
			ahead = { width = 600, margin = 60 }
		}).fit.formOf("search", false)).toBe("icon")
		ExpectFunction(mount({ width = 520, actions = { "search", "userInfo" } }).fit.formOf("search", false)).toBe("inline")
	end)
end)
DescribeFunction("header fit Trailing widths", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("publishes no per-action Trailing widths: the badge's drawn width is its item's", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		ExpectFunction(mount({ actions = { "search", "userInfo" } }).fit.trailingWidths).toBeNil()
	end)
	ItFunction("lists what the bar draws in order, each at its form, a hidden form absent", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ actions = { "search", "userInfo" } })
		
		local function summary()
			-- upvalues: MountResult (copy)
			local List = {}
			
			for _, value in MountResult.fit.items(false) do
				table.insert(List, `{value.id}:{value.kind}:{value.slot}:{value.form}`)
			end
			return List
		end
		
		ExpectFunction((summary())).toEqual({
			"title:title:leading:leading",
			"search:action:center:inline",
			"userInfo:action:trailing:full"
		})
		MountResult.setWidth(130)
		ExpectFunction((summary())).toEqual({
			"title:title:leading:leading",
			"search:action:trailing:icon",
			"userInfo:action:trailing:avatar"
		})
		MountResult.setWidth(60)
		ExpectFunction((summary())).toEqual({
			"title:title:leading:leading",
			"search:action:trailing:icon"
		})
	end)
end)
DescribeFunction("header fit form names", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("names the form each item draws, and none that is hidden", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ actions = { "search", "userInfo" } })
		ExpectFunction(MountResult.fit.formOf("search", false)).toBe("inline")
		ExpectFunction(MountResult.fit.formOf("userInfo", false)).toBe("full")
		MountResult.setWidth(300)
		ExpectFunction(MountResult.fit.formOf("search", false)).toBe("icon")
		ExpectFunction(MountResult.fit.formOf("userInfo", false)).toBe("full")
		MountResult.setWidth(200)
		ExpectFunction(MountResult.fit.formOf("userInfo", false)).toBe("ellipsized")
		MountResult.setWidth(130)
		ExpectFunction(MountResult.fit.formOf("userInfo", false)).toBe("avatar")
		MountResult.setWidth(129)
		ExpectFunction(MountResult.fit.formOf("userInfo", false)).toBe("hidden")
		ExpectFunction(MountResult.fit.widths(false).userInfo).toBeNil()
	end)
	ItFunction("names the inline action", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ actions = { "search", "userInfo" } })
		ExpectFunction(MountResult.fit.inlineAction(false)).toBe("search")
		MountResult.setWidth(300)
		ExpectFunction(MountResult.fit.inlineAction(false)).toBeNil()
	end)
end)
DescribeFunction("header fit centered title", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("leaves the center room to an inline search, not to the title it shares the center with", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ alignment = "center" })
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 400, title = "Games" })
		MountResult.setWidth(350)
		ExpectFunction(MountResult.read().width).toBe(350)
	end)
	ItFunction("caps the title at its natural width, cut to the center room, never negative", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ alignment = "center", actions = {} })
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(50)
		MountResult.setActions({ "userInfo" })
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(50)
		MountResult.setWidth(320)
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(0)
		MountResult.setActions({})
		MountResult.setWidth(30)
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(30)
	end)
	ItFunction("caps a leading title at its natural width, cut to the room beside the drawn actions, never negative", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(50)
		MountResult.setWidth(60)
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(20)
		MountResult.setWidth(30)
		ExpectFunction(MountResult.fit.titleCap(false)).toBe(0)
		local MountResult1 = mount({ leadingAction = "close", width = 150 })
		ExpectFunction(MountResult1.fit.titleCap(false)).toBe(50)
		MountResult1.setWidth(130)
		ExpectFunction(MountResult1.fit.titleCap(false)).toBe(42)
		MountResult1.setWidth(110)
		ExpectFunction(MountResult1.fit.titleCap(false)).toBe(22)
		MountResult1.setWidth(70)
		ExpectFunction(MountResult1.fit.titleCap(false)).toBe(0)
	end)
end)
DescribeFunction("header fit under an open Spotlight", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy)
	ItFunction("hides only the bar's own field and keeps the title, Leading and the inline width", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount({ leadingAction = "back" })
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 400, title = "Games" })
		MountResult.hold(true)
		ExpectFunction(MountResult.read()).toEqual({
			form = "inline",
			width = 400,
			title = "Games",
			isFieldHidden = true
		})
		MountResult.hold(false)
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 400, title = "Games" })
	end)
	ItFunction("follows a retitle live: the form and width re-derive while it is open", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		MountResult.hold(true)
		MountResult.setTitle(string.rep("x", 35))
		ExpectFunction(MountResult.read()).toEqual({
			form = "inline",
			width = 300,
			isFieldHidden = true,
			title = string.rep("x", 35)
		})
		MountResult.setWidth(899)
		ExpectFunction(MountResult.read()).toEqual({ form = "icon", width = 0, title = string.rep("x", 35) })
	end)
	ItFunction("leaves the inline field drawn while an entry is anchored on a different action", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		MountResult.hold(true, "notifications")
		ExpectFunction(MountResult.read()).toEqual({ form = "inline", width = 400, title = "Games" })
	end)
	ItFunction("holds the anchored action's icon while it is open, and only while it is an icon", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		MountResult.hold(true)
		ExpectFunction(MountResult.fit.iconHeld(false)).toEqual({})
		MountResult.setWidth(299)
		ExpectFunction(MountResult.fit.iconHeld(false)).toEqual({ search = 40 })
		MountResult.hold(false)
		ExpectFunction(MountResult.fit.iconHeld(false)).toEqual({})
	end)
end)