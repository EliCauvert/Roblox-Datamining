return {
	{
		name = "restoreMemory",
		module = require(script.restoreMemory)
	},
	{
		name = "contentTargets",
		module = require(script.contentTargets)
	},
	{ name = "shellBack", module = require(script.shellBack) },
	{ name = "shellScope", module = require(script.shellScope) },
	{
		name = "bumperBindings",
		module = require(script.bumperBindings)
	},
	{
		name = "transientScopes",
		module = require(script.transientScopes)
	},
	{
		name = "drawerScope",
		module = require(script.drawerScope)
	},
	{
		name = "appLayerScopes",
		module = require(script.appLayerScopes)
	},
	{
		name = "tetheredScope",
		module = require(script.tetheredScope)
	},
	{
		name = "deeperRouteClear",
		module = require(script.deeperRouteClear)
	},
	{
		name = "notificationFocusMode",
		module = require(script.notificationFocusMode)
	},
	{
		name = "companionScope",
		module = require(script.companionScope)
	}
}