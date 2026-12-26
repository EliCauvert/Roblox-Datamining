-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local function unimplemented(Text) --[[ Line: 13 | Recovered 11 calls inlined by the compiler ]]
	print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
	print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
	print("UNIMPLEMENTED ERROR: " .. tostring(Text))
	error("FIXME (roblox): " .. Text .. " is unimplemented", 2)
end

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local InspectFunction = LuauPolyfillModule.util.inspect
local Console = require(Parent.Shared).console
local Object = LuauPolyfillModule.Object
local SetTimeout = LuauPolyfillModule.setTimeout
local ClearTimeout = LuauPolyfillModule.clearTimeout
local _ = require(script.Parent["ReactRobloxHostTypes.roblox"])
local ReactRobloxComponentTreeModule = require(script.Parent.ReactRobloxComponentTree)
local PrecacheFiberNodeFunction = ReactRobloxComponentTreeModule.precacheFiberNode
local UncacheFiberNodeFunction = ReactRobloxComponentTreeModule.uncacheFiberNode
local UpdateFiberPropsFunction = ReactRobloxComponentTreeModule.updateFiberProps
local ReactRobloxComponentModule = require(script.Parent.ReactRobloxComponent)
local SetInitialPropertiesFunction = ReactRobloxComponentModule.setInitialProperties
local DiffPropertiesFunction = ReactRobloxComponentModule.diffProperties
local UpdatePropertiesFunction = ReactRobloxComponentModule.updateProperties
local CleanupHostComponentFunction = ReactRobloxComponentModule.cleanupHostComponent
local EnableCreateEventHandleAPI = require(Parent.Shared).ReactFeatureFlags.enableCreateEventHandleAPI

local function recursivelyUncacheFiberNode(Object) --[[ Line: 206 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UncacheFiberNodeFunction (copy)
	if typeof(Object) ~= "Instance" then return end
	UncacheFiberNodeFunction(Object)
	
	for _, Descendant in Object:GetDescendants() do
		UncacheFiberNodeFunction(Descendant)
	end
end

local Module = {}
Object.assign(Module, require(Parent.Shared).ReactFiberHostConfig.WithNoPersistence)

function Module.getRootHostContext(p1)
	return p1.ClassName
end

function Module.getChildHostContext(p1, _, _)
	return p1
end

function Module.getPublicInstance(p1)
	return p1
end

function Module:prepareForCommit()
	-- upvalues: EnableCreateEventHandleAPI (copy), unimplemented (copy)
	if EnableCreateEventHandleAPI then
		unimplemented("enableCreateEventHandleAPI")
	end
	return nil
end

function Module.beforeActiveInstanceBlur()
	-- upvalues: EnableCreateEventHandleAPI (copy), unimplemented (copy)
	if EnableCreateEventHandleAPI then
		unimplemented("enableCreateEventHandleAPI")
	end
end

function Module.afterActiveInstanceBlur()
	-- upvalues: EnableCreateEventHandleAPI (copy), unimplemented (copy)
	if EnableCreateEventHandleAPI then
		unimplemented("enableCreateEventHandleAPI")
	end
end

function Module:resetAfterCommit() end

function Module.createInstance(p1, p2, _, _, p3)
	-- upvalues: PrecacheFiberNodeFunction (copy), UpdateFiberPropsFunction (copy)
	local NewInstance = Instance.new(p1)
	
	if p3.key then
		NewInstance.Name = p3.key
	else
		local Return = p3.return_
		while Return do
			if not Return.key then
				Return = Return.return_
				continue
			end
			NewInstance.Name = Return.key
			break
		end
	end
	PrecacheFiberNodeFunction(p3, NewInstance)
	UpdateFiberPropsFunction(NewInstance, p2)
	
	return NewInstance
end

function Module.appendInitialChild(Parent, p4)
	p4.Parent = Parent
end

function Module.finalizeInitialChildren(p4, p5, p6, p7, _): boolean
	-- upvalues: SetInitialPropertiesFunction (copy)
	SetInitialPropertiesFunction(p4, p5, p6, p7)
	
	return false
end

function Module.prepareUpdate(p4, p5, p6, p7, p8, _)
	-- upvalues: DiffPropertiesFunction (copy)
	return DiffPropertiesFunction(p4, p5, p6, p7, p8)
end

function Module:shouldSetTextContent(_): boolean
	return false
end

function Module:createTextInstance(_, _, _)
	-- upvalues: unimplemented (copy)
	unimplemented("createTextInstance")
	
	return nil
end

Module.isPrimaryRenderer = true
Module.warnsIfNotActing = true
Module.scheduleTimeout = SetTimeout
Module.cancelTimeout = ClearTimeout
Module.noTimeout = -1
Module.supportsMutation = true
Module.supportsChildOrdering = false

function Module:commitMount(_, _, _)
	-- upvalues: unimplemented (copy)
	unimplemented("commitMount")
end

function Module.commitUpdate(p4, p5, _, p6, p7, _)
	-- upvalues: UpdateFiberPropsFunction (copy), UpdatePropertiesFunction (copy)
	UpdateFiberPropsFunction(p4, p7)
	UpdatePropertiesFunction(p4, p5, p6)
end

local function checkTags(Object)
	-- upvalues: Console (copy), InspectFunction (copy), CollectionService (copy)
	if typeof(Object) ~= "Instance" then
		Console.warn("Could not check tags on non-instance %s.", InspectFunction(Object))
		
		return
	end
	if not Object:IsDescendantOf(game) and #CollectionService:GetTags(Object) > 0 then
		Console.warn("Tags applied to orphaned %s \"%s\" cannot be accessed via CollectionService:GetTagged. If you're relying on tag behavior in a unit test, consider mounting your test root into the DataModel.", Object.ClassName, Object.Name)
	end
end

function Module.appendChild(Parent, p4)
	-- upvalues: ReactGlobalsModule (copy), checkTags (copy)
	p4.Parent = Parent
	
	if ReactGlobalsModule.__DEV__ then
		checkTags(p4)
	end
end

function Module.appendChildToContainer(Parent, p4)
	-- upvalues: Module (copy)
	Module.appendChild(Parent, p4)
end

function Module.insertBefore(Parent, p4, _)
	-- upvalues: ReactGlobalsModule (copy), checkTags (copy)
	p4.Parent = Parent
	
	if ReactGlobalsModule.__DEV__ then
		checkTags(p4)
	end
end

function Module.insertInContainerBefore(Parent, p4, p5)
	-- upvalues: Module (copy)
	Module.insertBefore(Parent, p4, p5)
end

function Module:removeChild(Object)
	-- upvalues: UncacheFiberNodeFunction (copy), CleanupHostComponentFunction (copy), recursivelyUncacheFiberNode (copy)
	recursivelyUncacheFiberNode(Object)
	CleanupHostComponentFunction(Object)
	Object.Parent = nil
	Object:Destroy()
end

function Module.removeChildFromContainer(p4, p5)
	-- upvalues: Module (copy)
	Module.removeChild(p4, p5)
end

function Module:clearSuspenseBoundary(_)
	-- upvalues: unimplemented (copy)
	unimplemented("clearSuspenseBoundary")
end

function Module:clearSuspenseBoundaryFromContainer(_)
	-- upvalues: unimplemented (copy)
	unimplemented("clearSuspenseBoundaryFromContainer")
end

function Module:hideInstance()
	-- upvalues: unimplemented (copy)
	unimplemented("hideInstance")
end

function Module:hideTextInstance()
	-- upvalues: unimplemented (copy)
	unimplemented("hideTextInstance")
end

function Module:unhideInstance(_)
	-- upvalues: unimplemented (copy)
	unimplemented("unhideInstance")
end

function Module:unhideTextInstance(_)
	-- upvalues: unimplemented (copy)
	unimplemented("unhideTextInstance")
end

function Module.clearContainer(Object)
	-- upvalues: Module (copy)
	for _, Child in Object:GetChildren() do
		Module.removeChild(Object, Child)
	end
end

function Module:preparePortalMount() end

return Module