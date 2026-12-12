local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local Scene3DSnapshotLabelModule = require(Parent.Components.Common.Scene3DSnapshotLabel)
local _ = require(Parent.Types)
local UseHasScene3DSnapshotModule = require(Parent.Hooks.useHasScene3DSnapshot)

return function(p1)
	-- upvalues: UseHasScene3DSnapshotModule (copy), ReactModule (copy), Scene3DSnapshotLabelModule (copy)
	return if UseHasScene3DSnapshotModule(p1.capture) then ReactModule.createElement(Scene3DSnapshotLabelModule, { isCompact = true }) else nil
end