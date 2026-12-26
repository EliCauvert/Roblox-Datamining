-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local RoduxModule = require(CorePackages.Packages.Rodux)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local Constants = UIBloxModule.App.Style.Constants
local ColorMode = require(CorePackages.Packages.Foundation).Enums.ColorMode

local function dumpInstanceTree(Child, p1)
	-- upvalues: dumpInstanceTree (copy)
	local p2 = p1 or ""
	
	if Child == nil then
		print(p2 .. "[nil Instance]")
		
		return
	end
	print(p2 .. Child.Name)
	local Text = p2 .. "  "
	
	for _, Child1 in ipairs(Child:GetChildren()) do
		dumpInstanceTree(Child1, Text)
	end
end

return function(Callback, p3, p4, p5, p6)
	-- upvalues: RoduxModule (copy), RoactModule (copy), RoactRoduxModule (copy), AppStyleProvider (copy), ColorMode (copy), Constants (copy), HttpService (copy), CoreGui (copy), dumpInstanceTree (copy)
	local ScreenGui = RoactModule.createElement("ScreenGui", { ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, {
		[tostring(p3)] = RoactModule.createElement(RoactRoduxModule.StoreProvider, {
			store = RoduxModule.Store.new(p4, p5 or {}, { RoduxModule.thunkMiddleware })
		}, {
			AppStyleProvider = RoactModule.createElement(AppStyleProvider, {
				style = {
					themeName = ColorMode.Dark,
					fontName = Constants.FontName.Gotham
				}
			}, {
				Folder = RoactModule.createElement("Folder", {}, { Root = RoactModule.createElement(p3, p6 or {}) })
			})
		})
	})
	local Text = "Test-" .. HttpService:GenerateGUID(false)
	local MountResult = RoactModule.mount(ScreenGui, CoreGui, Text)
	local ClassName: string = ("game.CoreGui.%s.*[ClassName=Folder].*"):format(Text)
	local Success, Result = pcall(function()
		-- upvalues: Callback (copy), ClassName (copy)
		Callback(ClassName)
	end)
	
	if not Success then
		print("Test instance tree:\n")
		dumpInstanceTree(CoreGui:FindFirstChild(Text))
		print()
	end
	RoactModule.unmount(MountResult)
	
	if not Success then
		error(Result)
	end
end