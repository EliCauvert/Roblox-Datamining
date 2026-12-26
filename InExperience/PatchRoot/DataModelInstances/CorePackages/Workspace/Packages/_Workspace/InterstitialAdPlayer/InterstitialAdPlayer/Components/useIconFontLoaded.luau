-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local FFlagLuaAppInterstitialAdBadgeAfterFontsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdBadgeAfterFonts)
local List = {
	Enum.FontWeight.Regular,
	Enum.FontWeight.Medium,
	Enum.FontWeight.Bold
}

return function(p1)
	-- upvalues: ReactModule (copy), BuilderIconsModule (copy), FFlagLuaAppInterstitialAdBadgeAfterFontsModule (copy), List (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: BuilderIconsModule (upval), FFlagLuaAppInterstitialAdBadgeAfterFontsModule (upval), List (upval), UseStateResult2 (copy), p1 (copy)
		local Labels = {}
		
		for _, Value in BuilderIconsModule.IconVariant do
			local Label = Instance.new("TextLabel")
			Label.FontFace = BuilderIconsModule.Font[Value]
			Label.Text = "x"
			table.insert(Labels, Label)
		end
		if FFlagLuaAppInterstitialAdBadgeAfterFontsModule then
			for _, Value1 in List do
				local Label = Instance.new("TextLabel")
				Label.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Value1)
				Label.Text = "x"
				table.insert(Labels, Label)
			end
		end
		local Flag = true
		
		local function stopWaiting() --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if Flag then
				UseStateResult2(true)
			end
		end
		
		task.spawn(function()
			-- upvalues: p1 (upval), Labels (copy), Flag (ref), UseStateResult2 (upval), stopWaiting (copy)
			pcall(p1, Labels)
			
			for _, Label in Labels do
				Label:Destroy()
			end
			stopWaiting()
		end)
		local DelayedThread = task.delay(2, stopWaiting)
		
		return function()
			-- upvalues: Flag (ref), DelayedThread (copy)
			Flag = false
			task.cancel(DelayedThread)
		end
	end, { p1 })
	
	return UseStateResult
end