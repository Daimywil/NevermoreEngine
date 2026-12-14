--!nonstrict
--[=[
	@class SpawnBinderGroupsServer
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local BinderGroup = require("BinderGroup")
local t = require("t")

return require("BinderGroupProvider").new(function(self, _serviceBag)
	-- SpawnProvider
	-- self:Add("SpawnProviders", BinderGroup.new(
	-- 	{
	-- 	},
	-- 	t.interface({
	-- 		GetSpawnPosition = t.callback;
	-- 	})
	-- ))

	-- Item / asset spawning
	self:Add(
		"Spawners",
		BinderGroup.new(
			{},
			t.interface({
				SpawnUpdate = t.callback,
				Regenerate = t.callback,
			})
		)
	)
end)
