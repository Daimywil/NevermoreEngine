--!nonstrict
--[=[
	@class TeamKillTrackerClient
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local BaseObject = require("BaseObject")

local TeamKillTrackerClient = setmetatable({}, BaseObject)
TeamKillTrackerClient.ClassName = "TeamKillTrackerClient"
TeamKillTrackerClient.__index = TeamKillTrackerClient

function TeamKillTrackerClient.new(tracker)
	local self = setmetatable(BaseObject.new(tracker), TeamKillTrackerClient)

	self.KillsChanged = self._obj.Changed

	return self
end

function TeamKillTrackerClient:GetKillValue()
	return self._obj
end

function TeamKillTrackerClient:GetTeam()
	return self._obj.Parent
end

function TeamKillTrackerClient:GetKills()
	return self._obj.Value
end

return TeamKillTrackerClient
