--!strict
--[=[
	Provides permissions from a group

	@server
	@class GroupPermissionProvider
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local BasePermissionProvider = require("BasePermissionProvider")
local GroupUtils = require("GroupUtils")
local PermissionLevel = require("PermissionLevel")
local PermissionProviderConstants = require("PermissionProviderConstants")
local PermissionProviderUtils = require("PermissionProviderUtils")
local Promise = require("Promise")

local GroupPermissionProvider = setmetatable({}, BasePermissionProvider)
GroupPermissionProvider.__index = GroupPermissionProvider
GroupPermissionProvider.ClassName = "GroupPermissionProvider"

export type GroupPermissionProvider =
	typeof(setmetatable(
		{} :: {
			_config: PermissionProviderUtils.GroupRankConfig,
			_groupId: number,
			_minAdminRequiredRank: number,
			_minCreatorRequiredRank: number,
			_adminsCache: { [number]: true },
			_creatorCache: { [number]: true },
			_promiseRankPromisesCache: { [number]: Promise.Promise<number> },
		},
		{} :: typeof({ __index = GroupPermissionProvider })
	))
	& BasePermissionProvider.BasePermissionProvider

--[=[
	@param config table
	@return GroupPermissionProvider
]=]
function GroupPermissionProvider.new(config: PermissionProviderUtils.GroupRankConfig): GroupPermissionProvider
	local self = setmetatable(BasePermissionProvider.new(config) :: any, GroupPermissionProvider)

	assert(self._config.type == PermissionProviderConstants.GROUP_RANK_CONFIG_TYPE, "Bad configType")

	self._adminsCache = {} -- [userId] = true
	self._creatorCache = {} -- [userId] = true

	self._promiseRankPromisesCache = {} -- [userId] = promise

	return self
end

--[=[
	Starts the permission provider. Should be done via ServiceBag.
]=]
function GroupPermissionProvider.Start(self: GroupPermissionProvider)
	assert(self._config, "Bad config")

	getmetatable(GroupPermissionProvider).Start(self)

	self._maid:GiveTask(Players.PlayerRemoving:Connect(function(player: Player)
		local userId = player.UserId

		self._adminsCache[userId] = nil
		self._creatorCache[userId] = nil

		local promise = self._promiseRankPromisesCache[userId]
		if promise then
			promise:Reject()
			self._promiseRankPromisesCache[userId] = nil
		end
	end))

	self._maid:GiveTask(Players.PlayerAdded:Connect(function(player)
		self:_handlePlayer(player)
	end))

	for _, player in Players:GetPlayers() do
		self:_handlePlayer(player)
	end

	return self
end

--[=[
	Returns whether the player is at a specific permission level

	@param player Player
	@param permissionLevel PermissionLevel
	@return Promise<boolean>
]=]
function GroupPermissionProvider.PromiseIsPermissionLevel(
	self: GroupPermissionProvider,
	player: Player,
	permissionLevel: PermissionLevel.PermissionLevel
): Promise.Promise<boolean>
	assert(typeof(player) == "Instance" and player:IsA("Player"), "Bad player")
	assert(PermissionLevel:IsValue(permissionLevel))

	if permissionLevel == PermissionLevel.ADMIN then
		return self:_promiseIsAdmin(player)
	elseif permissionLevel == PermissionLevel.CREATOR then
		return self:_promiseIsCreator(player)
	else
		error("Unknown permissionLevel")
	end
end

function GroupPermissionProvider._promiseIsCreator(
	self: GroupPermissionProvider,
	player: Player
): Promise.Promise<boolean>
	assert(typeof(player) == "Instance" and player:IsA("Player"), "Bad player")

	-- Player may have left before we resolved (e.g. end-of-match rewards). Don't repopulate caches.
	if not player:IsDescendantOf(game) then
		return Promise.rejected("Player is not in the game")
	end

	if self._creatorCache[player.UserId] then
		return Promise.resolved(true)
	end

	if self._config.creatorUserIds and table.find(self._config.creatorUserIds, player.UserId) then
		self._creatorCache[player.UserId] = true
		return Promise.resolved(true)
	end

	return self:_promiseRankInGroup(player):Then(function(rank)
		return rank >= self._config.minCreatorRequiredRank
	end)
end

function GroupPermissionProvider._promiseIsAdmin(
	self: GroupPermissionProvider,
	player: Player
): Promise.Promise<boolean>
	assert(typeof(player) == "Instance" and player:IsA("Player"), "Bad player")

	-- Player may have left before we resolved (e.g. end-of-match rewards). Don't repopulate caches.
	if not player:IsDescendantOf(game) then
		return Promise.rejected("Player is not in the game")
	end

	-- really not saving much time.
	if self._creatorCache[player.UserId] then
		return Promise.resolved(true)
	end

	if self._adminsCache[player.UserId] then
		return Promise.resolved(true)
	end

	if self._config.adminUserIds and table.find(self._config.adminUserIds, player.UserId) then
		self._adminsCache[player.UserId] = true
		return Promise.resolved(true)
	end

	-- creators are also admins
	if self._config.creatorUserIds and table.find(self._config.creatorUserIds, player.UserId) then
		self._creatorCache[player.UserId] = true
		return Promise.resolved(true)
	end

	return self:_promiseRankInGroup(player):Then(function(rank)
		return rank >= self._config.minAdminRequiredRank
	end)
end

function GroupPermissionProvider._handlePlayer(self: GroupPermissionProvider, player: Player): ()
	assert(player, "Bad player")

	-- when testing with mock players in studio, their userids are negative
	if RunService:IsStudio() then
		self._creatorCache[player.UserId] = true
		return
	end

	self:_promiseRankInGroup(player):Then(function(rank)
		local isAdmin = rank >= self._config.minAdminRequiredRank
			or (self._config.adminUserIds and table.find(self._config.adminUserIds, player.UserId))
		if isAdmin then
			self._adminsCache[player.UserId] = true
		end

		local isCreator = rank >= self._config.minCreatorRequiredRank
			or (self._config.creatorUserIds and table.find(self._config.creatorUserIds, player.UserId))
		if isCreator then
			self._creatorCache[player.UserId] = true
		end
	end)
end

function GroupPermissionProvider._promiseRankInGroup(
	self: GroupPermissionProvider,
	player: Player
): Promise.Promise<number>
	assert(typeof(player) == "Instance", "Bad player")

	if self._promiseRankPromisesCache[player.UserId] then
		return self._promiseRankPromisesCache[player.UserId]
	end

	self._promiseRankPromisesCache[player.UserId] = GroupUtils.promiseRankInGroup(player, self._config.groupId)
	return self._promiseRankPromisesCache[player.UserId]
end

return GroupPermissionProvider
