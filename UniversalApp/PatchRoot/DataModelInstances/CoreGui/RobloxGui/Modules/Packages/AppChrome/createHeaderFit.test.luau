local JestGlobalsModule = require(script:FindFirstAncestor("AppChrome").Parent.Dev.JestGlobals)
local CreateHeaderFitModule = require(script.Parent.createHeaderFit)
local PredictHeaderWidthsModule = require(script.Parent.predictHeaderWidths)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(p1: number): number
	return if p1 > 0 then p1 + 8 else 0
end

local config = {
	gaps = { leading = 8, center = 0, trailing = 4 },
	required = function(p1: number, p2: number, p3: number): number
		return if p2 > 0 then p2 + math.max(if p1 > 0 then p1 + 8 else 0, if p3 > 0 then p3 + 8 else 0) * 2 else (if p1 > 0 then p1 + 8 else 0) + p3
	end,
	room = function(p1, p2: number, p3: number): number
		return p1 - math.max(if p2 > 0 then p2 + 8 else 0, if p3 > 0 then p3 + 8 else 0) * 2
	end,
	trailingRoom = function(p1: number, p2: number, p3: number): number
		return if p3 > 0 then (p1 - p3) / 2 - 8 else p1 - (if p2 > 0 then p2 + 8 else 0)
	end
}

local function icon(Id, Slot, Min)
	return {
		id = Id,
		forms = { { name = "icon", slot = Slot, min = Min } }
	}
end

local function homeBar(p1, p2)
	-- upvalues: icon (copy)
	local List = {
		icon("navigationDrawer", "leading", 40),
		icon("robloxLogo", "leading", 104),
		{
			id = "search",
			forms = {
				{ name = "inline", slot = "center", min = 78, max = 400 },
				{ name = "icon", slot = "trailing", min = 40, rank = 10 }
			}
		}
	}
	
	if p2 then
		table.insert(List, {
			id = "userInfo",
			forms = {
				{ name = "full", slot = "trailing", min = 166, max = 240 },
				{
					name = "ellipsized",
					slot = "trailing",
					min = 92,
					max = 240,
					rank = 20
				},
				{ name = "avatar", slot = "trailing", min = 36, rank = 30 },
				{
					name = "hidden",
					slot = "trailing",
					min = 0,
					isHidden = true,
					rank = 40
				}
			}
		})
	end
	table.insert(List, (icon("buyRobux", "trailing", 40)))
	table.insert(List, (icon("notifications", "trailing", 40)))
	
	if p1 then
		table.insert(List, (icon("splitPane", "trailing", 45)))
	end
	return List
end

local _ = function(p1)
	-- upvalues: CreateHeaderFitModule (copy), config (copy)
	return CreateHeaderFitModule(p1, config, function(p2)
		error(p2)
	end)
end

local function formName(p1, Id, p2)
	for i, item in p1.items do
		if item.id == Id then
			return item.forms[p1.formAt(i, p2)].name
		end
	end
	return nil
end

local function widthsAt(p3, p4)
	-- upvalues: PredictHeaderWidthsModule (copy), config (copy)
	local PredictHeaderWidthsModuleResult = PredictHeaderWidthsModule(p3, p3.resolve(p4), p4, config)
	local t = {}
	
	for i, item in p3.items do
		t[item.id] = PredictHeaderWidthsModuleResult[i]
	end
	return t
end

DescribeFunction("createHeaderFit", function()
	-- upvalues: ItFunction (copy), homeBar (copy), CreateHeaderFitModule (copy), config (copy), ExpectFunction (copy), formName (copy)
	ItFunction("is monotone in the row, fits each resolved row, and steps in rank order, counting only drawn items", function()
		-- upvalues: homeBar (upval), CreateHeaderFitModule (upval), config (upval), ExpectFunction (upval), formName (upval)
		for _, value in { false, true } do
			local HeaderFitModule = CreateHeaderFitModule(homeBar(value, true), config, function(p5)
				error(p5)
			end)
			local v1 = 1e999
			
			for i = 200, 1600 do
				local ResolveResult = HeaderFitModule.resolve(i)
				ExpectFunction(ResolveResult <= v1).toBe(true)
				v1 = ResolveResult
				
				if ResolveResult < HeaderFitModule.stepCount then
					ExpectFunction(HeaderFitModule.thresholds[ResolveResult + 1] <= i).toBe(true)
				end
			end
			local List = {}
			
			for i1 = 1, HeaderFitModule.stepCount do
				for _, value1 in { "search", "userInfo" } do
					local FormNameResult = formName(HeaderFitModule, value1, i1)
					
					if FormNameResult ~= formName(HeaderFitModule, value1, i1 - 1) then
						table.insert(List, `{value1}:{FormNameResult}`)
					end
				end
			end
			ExpectFunction(List).toEqual({
				"search:icon",
				"userInfo:ellipsized",
				"userInfo:avatar",
				"userInfo:hidden"
			})
		end
		local HeaderFitModule = CreateHeaderFitModule(homeBar(true, true), config, function(p5)
			error(p5)
		end)
		local HeaderFitModule1 = CreateHeaderFitModule(homeBar(false, true), config, function(p5)
			error(p5)
		end)
		
		for i2 = 0, HeaderFitModule1.stepCount do
			ExpectFunction(HeaderFitModule1.thresholds[i2 + 1] < HeaderFitModule.thresholds[i2 + 1]).toBe(true)
		end
		local HeaderFitModule2 = CreateHeaderFitModule(homeBar(false, false), config, function(p5)
			error(p5)
		end)
		ExpectFunction(HeaderFitModule1.thresholds[HeaderFitModule1.stepCount + 1]).toBe(HeaderFitModule2.thresholds[HeaderFitModule2.stepCount + 1])
	end)
end)
DescribeFunction("predictHeaderWidths", function()
	-- upvalues: ItFunction (copy), homeBar (copy), CreateHeaderFitModule (copy), config (copy), ExpectFunction (copy), widthsAt (copy), PredictHeaderWidthsModule (copy), icon (copy), formName (copy)
	ItFunction("fills the center room up to the maximum, then shrinks Trailing's elastic item once the fill is at its floor", function()
		-- upvalues: homeBar (upval), CreateHeaderFitModule (upval), config (upval), ExpectFunction (upval), widthsAt (upval), PredictHeaderWidthsModule (upval)
		local HeaderFitModule = CreateHeaderFitModule(homeBar(false, true), config, function(p5)
			error(p5)
		end)
		ExpectFunction((widthsAt(HeaderFitModule, 1600))).toEqual({
			navigationDrawer = 40,
			robloxLogo = 104,
			search = 400,
			userInfo = 240,
			buyRobux = 40,
			notifications = 40
		})
		ExpectFunction(widthsAt(HeaderFitModule, 800).search).toBe(128)
		ExpectFunction(widthsAt(HeaderFitModule, 800).userInfo).toBe(240)
		local WidthsAtResult = widthsAt(HeaderFitModule, 700)
		ExpectFunction({ WidthsAtResult.search, WidthsAtResult.userInfo }).toEqual({ 78, 215 })
		local HeaderFitModule1 = CreateHeaderFitModule(homeBar(false, true), config, function(p5)
			error(p5)
		end)
		local PredictHeaderWidthsModuleResult = PredictHeaderWidthsModule(HeaderFitModule1, HeaderFitModule1.stepCount, 200, config)
		
		for i, item in HeaderFitModule1.items do
			if item.id == "userInfo" then
				ExpectFunction(PredictHeaderWidthsModuleResult[i]).toBe(0)
			end
		end
	end)
	ItFunction("caps a centered title at its room, and draws it whole where it fits", function()
		-- upvalues: icon (upval), CreateHeaderFitModule (upval), config (upval), ExpectFunction (upval), widthsAt (upval)
		local HeaderFitModule = CreateHeaderFitModule({
			icon("back", "leading", 40),
			{
				id = "title",
				forms = {
					{ name = "centered", slot = "center", min = 0, max = 300 }
				}
			},
			icon("buyRobux", "trailing", 40),
			(icon("notifications", "trailing", 40))
		}, config, function(p5)
			error(p5)
		end)
		ExpectFunction(widthsAt(HeaderFitModule, 400).title).toBe(216)
		ExpectFunction(widthsAt(HeaderFitModule, 800).title).toBe(300)
		ExpectFunction(widthsAt(HeaderFitModule, 150).title).toBe(0)
	end)
	ItFunction("draws a Trailing form whose maximum is under its counted floor at that maximum, counting the floor", function()
		-- upvalues: icon (upval), CreateHeaderFitModule (upval), config (upval), ExpectFunction (upval), widthsAt (upval)
		local HeaderFitModule = CreateHeaderFitModule({
			{
				id = "userInfo",
				forms = {
					{ name = "full", slot = "trailing", min = 166, max = 120 }
				}
			},
			(icon("notifications", "trailing", 40))
		}, config, function(p5)
			error(p5)
		end)
		ExpectFunction(HeaderFitModule.thresholds[1]).toBe(CreateHeaderFitModule({
			icon("userInfo", "trailing", 166),
			(icon("notifications", "trailing", 40))
		}, config, function(p5)
			error(p5)
		end).thresholds[1])
		ExpectFunction(widthsAt(HeaderFitModule, 1600).userInfo).toBe(120)
		ExpectFunction(widthsAt(HeaderFitModule, 100).userInfo).toBe(120)
	end)
	ItFunction("steps a form with no rank right after the last step so far, not before every other item", function()
		-- upvalues: CreateHeaderFitModule (upval), config (upval), ExpectFunction (upval), formName (upval)
		local List = {}
		local HeaderFitModule = CreateHeaderFitModule({
			{
				id = "ranked",
				forms = {
					{ name = "wide", slot = "trailing", min = 100 },
					{ name = "small", slot = "trailing", min = 40, rank = 10 }
				}
			},
			{
				id = "unranked",
				forms = {
					{ name = "wide", slot = "trailing", min = 100 },
					{ name = "small", slot = "trailing", min = 40 }
				}
			}
		}, config, function(p5)
			-- upvalues: List (copy)
			table.insert(List, p5)
		end)
		ExpectFunction(#List).toBe(1)
		ExpectFunction((formName(HeaderFitModule, "ranked", 1))).toBe("small")
		ExpectFunction((formName(HeaderFitModule, "unranked", 1))).toBe("wide")
		ExpectFunction((formName(HeaderFitModule, "unranked", 2))).toBe("small")
	end)
end)