-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local CryoModule = require(CorePackages.Packages.Cryo)
local SignalsModule = require(CorePackages.Packages.Signals)
local UseSignalStateFunction = require(CorePackages.Packages.SignalsReact).useSignalState
local Parent = script.Parent
local GetIECPublishPromptStoreModule = require(Parent.Stores.GetIECPublishPromptStore)
local _ = require(Parent.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)

local function IECPromptWrapper(p1)
	-- upvalues: UseSignalStateFunction (copy), ReactModule (copy), CryoModule (copy)
	return ReactModule.createElement(p1.component, CryoModule.Dictionary.union(p1.componentProps, (UseSignalStateFunction(p1.getMappedProps))))
end

local function renderConnection(p1)
	-- upvalues: ReactModule (copy), IECPromptWrapper (copy)
	return ReactModule.createElement(IECPromptWrapper, {
		component = p1.component,
		getMappedProps = p1.getMappedProps,
		componentProps = p1.props
	})
end

return function(Callback)
	-- upvalues: ReactModule (copy), renderConnection (copy), SignalsModule (copy), GetIECPublishPromptStoreModule (copy), CryoModule (copy)
	return function(Component)
		-- upvalues: ReactModule (upval), renderConnection (upval), SignalsModule (upval), GetIECPublishPromptStoreModule (upval), Callback (copy), CryoModule (upval)
		local ExtendResult = ReactModule.PureComponent:extend("IECPromptWrapper(" .. tostring(Component) .. ")")
		ExtendResult.component = Component
		ExtendResult.render = renderConnection
		ExtendResult.getMappedProps = SignalsModule.createComputed(function(p1)
			-- upvalues: GetIECPublishPromptStoreModule (upval), Callback (upval)
			return Callback(GetIECPublishPromptStoreModule(false), p1)
		end, CryoModule.Dictionary.equals)
		
		return ExtendResult
	end
end