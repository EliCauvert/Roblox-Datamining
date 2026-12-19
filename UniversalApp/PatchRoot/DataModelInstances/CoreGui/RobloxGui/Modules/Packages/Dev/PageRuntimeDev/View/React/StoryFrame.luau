local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)

local function installFakeHost(): boolean
	-- upvalues: RuntimeHostModule (copy), CreateFakeHostModule (copy), CreateTestDisplayStoreModule (copy)
	local PeekRuntimeHostResult = RuntimeHostModule.peekRuntimeHost()
	
	if PeekRuntimeHostResult == nil or not pcall(PeekRuntimeHostResult.getDisplayStore) then
		RuntimeHostModule.setRuntimeHost(CreateFakeHostModule({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		}))
	end
	return true
end

return function(p1)
	-- upvalues: TypedReactModule (copy), installFakeHost (copy), FoundationModule (copy)
	TypedReactModule.useMemo(installFakeHost, {})
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(nil)
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Overlay = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 1000,
			Size = UDim2.fromScale(1, 1),
			ref = UseStateResult2
		}),
		Provider = if UseStateResult == nil then nil else TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = UseStateResult }, {
			StoryFrame = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY,
				Size = UDim2.new()
			}, p1.children)
		})
	})
end