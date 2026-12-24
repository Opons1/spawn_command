local storage = core.get_mod_storage()
local spawnstring = storage:get_string("pos")
local spawn

if spawnstring == "" then
    spawn = {x = 0, y = 0, z = 0}
    storage:set_string("pos", core.pos_to_string(spawn))
else
    spawn = core.string_to_pos(spawnstring)
end

--teleport to spawn
core.register_chatcommand("spawn", {
    description = "Teleports you to server spawn.",
    func = function(name)
        local player = core.get_player_by_name(name)

        if player then
            player:set_pos(spawn)
            return true, "Teleported to spawn."
        end

        return false, "Player not found."
    end,
})
--sets spawn to current pos
core.register_chatcommand("setspawn", {
    description = "Sets the server spawn to your current position.",
    privs = {server = true},
    func = function(name)
        local player = core.get_player_by_name(name)

        if not player then
            return false, "Player not found."
        end

        spawn = vector.round(player:get_pos())
        storage:set_string("pos", core.pos_to_string(spawn))

        return true, "Server spawn has been updated!"
    end,
})