local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local DrawnTextWidthModule = require(script.Parent.drawnTextWidth)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TextService = game:GetService("TextService")
local _Font = Font.new("rbxassetid://127896232205472", Enum.FontWeight.Regular)
local _Font1 = Font.fromEnum(Enum.Font.BuilderSans)
local _Font2 = Font.new(_Font1.Family, Enum.FontWeight.Regular, Enum.FontStyle.Italic)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function bounds(Face, Repeated, Size, Width)
	-- upvalues: TextService (copy)
	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = Repeated
	GetTextBoundsParams.Font = Face
	GetTextBoundsParams.Size = Size
	GetTextBoundsParams.Width = Width
	local Success, Result = pcall(function()
		-- upvalues: TextService (upval), GetTextBoundsParams (copy)
		return TextService:GetTextBoundsAsync(GetTextBoundsParams)
	end)
	GetTextBoundsParams:Destroy()
	
	return Success, Result
end

local function spawnBounds(Face, Repeated, Size, Width)
	-- upvalues: bounds (copy)
	local Flag = false
	local v1 = false
	local v2 = nil
	task.spawn(function()
		-- upvalues: v1 (ref), v2 (ref), bounds (upval), Face (copy), Repeated (copy), Size (copy), Width (copy), Flag (ref)
		v1, v17 = bounds(Face, Repeated, Size, Width)
		Flag = true
	end)
	local Flag1: boolean = Flag
	while not Flag do
		task.wait()
	end
	return Flag1, v1, v2
end

local function drawnWidth(Face, Repeated, p1, p2)
	-- upvalues: List (copy), DrawnTextWidthModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	
	return DrawnTextWidthModule(ScreenGui, Face, Repeated, p1, p2)
end

local function _(PreferredTextSize)
	-- upvalues: List (copy)
	local UserGameSettings = UserSettings():GetService("UserGameSettings")
	local PreferredTextSize1 = UserGameSettings.PreferredTextSize
	UserGameSettings.PreferredTextSize = PreferredTextSize
	table.insert(List, function()
		-- upvalues: UserGameSettings (copy), PreferredTextSize1 (copy)
		UserGameSettings.PreferredTextSize = PreferredTextSize1
	end)
end

local Repeated = string.rep("a long tooltip line ", 8)
DescribeFunction("text measure engine probes (non-legacy faces)", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), spawnBounds (copy), ExpectFunction (copy), bounds (copy), _Font (copy), _Font2 (copy), List (copy), drawnWidth (copy), Repeated (copy), _Font1 (copy)
	DescribeFunction("P1: GetTextBoundsAsync on a loaded face", function()
		-- upvalues: ItFunction (upval), spawnBounds (upval), ExpectFunction (upval), bounds (upval)
		ItFunction("returns before the thread that called it first yields; a never-loaded face yields once, a failed one too", function()
			-- upvalues: spawnBounds (upval), ExpectFunction (upval)
			local _Font = Font.new("rbxassetid://127896232205472", Enum.FontWeight.Bold)
			spawnBounds(_Font, "Notifications and games", 16, 0)
			local NotificationsAndGames, NotificationsAndGames2 = spawnBounds(_Font, "Notifications and games", 16, 0)
			ExpectFunction(NotificationsAndGames).toBe(true)
			ExpectFunction(NotificationsAndGames2).toBe(true)
			local _Font1 = Font.new("rbxasset://fonts/families/NoSuchProbeFamily.json")
			ExpectFunction((spawnBounds(_Font1, "Notifications and games", 16, 0))).toBe(false)
			ExpectFunction((spawnBounds(_Font1, "Notifications and games", 16, 0))).toBe(true)
		end)
		ItFunction("does not error where a yield would fail (a callback a C function calls)", function()
			-- upvalues: spawnBounds (upval), bounds (upval), ExpectFunction (upval)
			local _Font = Font.new("rbxassetid://127896232205472", Enum.FontWeight.Bold)
			spawnBounds(_Font, "Notifications and games", 16, 0)
			local v3 = nil
			local v4 = nil
			ExpectFunction((pcall(function()
				-- upvalues: v3 (ref), v4 (ref), bounds (upval), _Font (copy)
				local _ = string.gsub("a", "a", function(): string
					-- upvalues: v3 (upval), v4 (upval), bounds (upval), _Font (upval)
					v3, v28 = bounds(_Font, "Notifications and games", 16, 0)
					
					return "b"
				end)
			end))).toBe(true)
			ExpectFunction(v3).toBe(true)
			ExpectFunction((typeof(v4))).toBe("Vector2")
		end)
	end)
	DescribeFunction("P2: the bounds are the width a label draws", function()
		-- upvalues: _Font (upval), _Font2 (upval), ItFunction (upval), List (upval), spawnBounds (upval), bounds (upval), ExpectFunction (upval), drawnWidth (upval), Repeated (upval)
		for _, PreferredTextSize in {
			Enum.PreferredTextSize.Medium,
			Enum.PreferredTextSize.Largest
		} do
			for _, value in {
				{ name = "Classic", face = _Font },
				{ name = "Italic", face = _Font2 }
			} do
				local Name = value.name
				local Face = value.face
				ItFunction(`one line, {Name} at {PreferredTextSize.Name}: X is the drawn width, the offset included`, function()
					-- upvalues: PreferredTextSize (copy), List (upval), spawnBounds (upval), Face (copy), bounds (upval), ExpectFunction (upval), drawnWidth (upval)
					local UserGameSettings = UserSettings():GetService("UserGameSettings")
					local PreferredTextSize1 = UserGameSettings.PreferredTextSize
					UserGameSettings.PreferredTextSize = PreferredTextSize
					table.insert(List, function()
						-- upvalues: UserGameSettings (copy), PreferredTextSize1 (copy)
						UserGameSettings.PreferredTextSize = PreferredTextSize1
					end)
					spawnBounds(Face, "Notifications and games", 16, 0)
					local NotificationsAndGames, NotificationsAndGames2 = bounds(Face, "Notifications and games", 16, 0)
					ExpectFunction(NotificationsAndGames).toBe(true)
					ExpectFunction(NotificationsAndGames2.X).toBe(drawnWidth(Face, "Notifications and games", 16, nil))
				end)
				ItFunction(`wrapped at 300, {Name} at {PreferredTextSize.Name}: X is the widest line, within 1 px of the drawn width`, function()
					-- upvalues: PreferredTextSize (copy), List (upval), spawnBounds (upval), Face (copy), Repeated (upval), bounds (upval), ExpectFunction (upval), drawnWidth (upval)
					local UserGameSettings = UserSettings():GetService("UserGameSettings")
					local PreferredTextSize1 = UserGameSettings.PreferredTextSize
					UserGameSettings.PreferredTextSize = PreferredTextSize
					table.insert(List, function()
						-- upvalues: UserGameSettings (copy), PreferredTextSize1 (copy)
						UserGameSettings.PreferredTextSize = PreferredTextSize1
					end)
					spawnBounds(Face, Repeated, 16, 300)
					local BoundsResult, BoundsResult2 = bounds(Face, Repeated, 16, 300)
					ExpectFunction(BoundsResult).toBe(true)
					ExpectFunction((math.abs(BoundsResult2.X - drawnWidth(Face, Repeated, 16, 300)))).toBeLessThanOrEqual(1)
				end)
			end
		end
		ItFunction("Width 0 is no wrap, as math.huge is for textWidth's callers", function()
			-- upvalues: spawnBounds (upval), _Font (upval), Repeated (upval), bounds (upval), ExpectFunction (upval)
			spawnBounds(_Font, Repeated, 16, 0)
			local _, BoundsResult2 = bounds(_Font, Repeated, 16, 0)
			local _, BoundsResult2_1 = bounds(_Font, Repeated, 16, 300)
			ExpectFunction(BoundsResult2.Y).toBe(16)
			ExpectFunction(BoundsResult2_1.X).toBeLessThanOrEqual(300)
			ExpectFunction(BoundsResult2_1.Y).toBeGreaterThan(16)
		end)
	end)
	DescribeFunction("P3: a face that fails to load", function()
		-- upvalues: ItFunction (upval), spawnBounds (upval), ExpectFunction (upval)
		ItFunction("errors on every call after its first, so a pcall sees it", function()
			-- upvalues: spawnBounds (upval), ExpectFunction (upval)
			local _Font = Font.new("rbxasset://fonts/families/NoSuchProbeFamilyTwo.json")
			local _, NotificationsAndGames2 = spawnBounds(_Font, "Notifications and games", 16, 0)
			local _, NotificationsAndGames2_1 = spawnBounds(_Font, "Notifications and games", 16, 0)
			ExpectFunction(NotificationsAndGames2).toBe(false)
			ExpectFunction(NotificationsAndGames2_1).toBe(false)
		end)
	end)
	DescribeFunction("P4: the Classic asset", function()
		-- upvalues: ItFunction (upval), spawnBounds (upval), _Font (upval), Repeated (upval), bounds (upval), _Font1 (upval), ExpectFunction (upval)
		ItFunction("loads under robloxdev-cli and is Comic Neue, not BuilderSans or a fallback", function()
			-- upvalues: spawnBounds (upval), _Font (upval), Repeated (upval), bounds (upval), _Font1 (upval), ExpectFunction (upval)
			spawnBounds(_Font, Repeated, 16, 0)
			local BoundsResult, BoundsResult2 = bounds(_Font, Repeated, 16, 0)
			local _, BoundsResult2_1 = bounds(_Font1, Repeated, 16, 0)
			ExpectFunction(BoundsResult).toBe(true)
			ExpectFunction(BoundsResult2.X).never.toBe(BoundsResult2_1.X)
		end)
	end)
end)