-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local FoundationModule = require(Parent.Foundation)
local FoundationImagesModule = require(Parent.FoundationImages)
local ReactModule = require(Parent.React)
local ConstantsModule = require(Reactions.Constants)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RhodiumModule = require(Parent.Dev.Rhodium)
local FoundationProvider = FoundationModule.FoundationProvider
local Module = {
	withFoundation = function(p1, OverlayGui, Preferences)
		-- upvalues: ReactModule (copy), FoundationProvider (copy), FoundationModule (copy)
		return ReactModule.createElement(FoundationProvider, {
			theme = FoundationModule.Enums.Theme.Dark,
			overlayGui = OverlayGui,
			preferences = Preferences
		}, p1)
	end
}

function Module.render(Subject, Container, Preferences)
	-- upvalues: ReactRobloxModule (copy), ReactTestingLibraryModule (copy), Module (copy)
	local RenderResult = nil
	ReactRobloxModule.act(function()
		-- upvalues: RenderResult (ref), ReactTestingLibraryModule (upval), Module (upval), Subject (copy), Container (copy), Preferences (copy)
		RenderResult = ReactTestingLibraryModule.render(Module.withFoundation({ Subject = Subject }, Container, Preferences), if Container then { container = Container } else nil)
	end)
	
	return RenderResult
end

local function TokenProbe(p1)
	-- upvalues: FoundationModule (copy)
	p1.onTokens((FoundationModule.Hooks.useTokens()))
	
	return nil
end

function Module.getTokens()
	-- upvalues: Module (copy), ReactModule (copy), TokenProbe (copy)
	local v1 = nil
	Module.runWhileMounted(Module.withFoundation({
		Probe = ReactModule.createElement(TokenProbe, {
			onTokens = function(UseTokensResult)
				-- upvalues: v1 (ref)
				v1 = UseTokensResult
			end
		})
	}), function() end)
	assert(v1 ~= nil, "expected FoundationProvider to provide tokens")
	
	return v1
end

function Module.createOverlayGui()
	local TestOverlay = Instance.new("ScreenGui")
	TestOverlay.Name = "TestOverlay"
	TestOverlay.Parent = game:GetService("CoreGui")
	
	return TestOverlay
end

function Module.getExpectedReactionSprite(p1)
	-- upvalues: ConstantsModule (copy), FoundationImagesModule (copy)
	local Image = FoundationImagesModule.Images[ConstantsModule.ReactionIconMappings[p1]]
	
	return {
		Image = Image.Image,
		ImageRectOffset = Image.ImageRectOffset
	}
end

function Module.getReactionSprite(ExpectedReactionSprite)
	return {
		Image = ExpectedReactionSprite.Image,
		ImageRectOffset = ExpectedReactionSprite.ImageRectOffset
	}
end

function Module.runWhileMounted(Container, p1)
	-- upvalues: ReactRobloxModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Root = ReactRobloxModule.createRoot(ScreenGui)
	ReactRobloxModule.act(function()
		-- upvalues: Root (copy), Container (copy)
		Root:render(Container)
	end)
	local Success, Result = pcall(p1, ScreenGui)
	Root:unmount()
	ScreenGui:Destroy()
	
	if not Success then
		error(Result)
	end
end

function Module.findFirstInstance(Object, List)
	local Flag = nil
	for _, Descendant in Object:GetDescendants() do
		Flag = true
		
		for i, Value in List do
			local Success, Result = pcall(function()
				-- upvalues: Descendant (copy), i (copy)
				return Descendant[i]
			end)
			
			if not Success or Result ~= Value then
				Flag = false
				break
			end
		end
		if Flag then
			return Descendant
		end
	end
	return nil
end

function Module.countChildren(p1, Name, Callback): number
	-- upvalues: Module (copy)
	local FirstInstance = Module.findFirstInstance(p1, { Name = Name })
	
	if not FirstInstance then
		return 0
	end
	local Count = 0
	
	for _, Child in FirstInstance:GetChildren() do
		if Callback == nil or Callback(Child) then
			Count += 1
		end
	end
	return Count
end

function Module.clickInstance(p2)
	-- upvalues: RhodiumModule (copy)
	RhodiumModule.Element.new(p2):click()
	task.wait()
end

return Module