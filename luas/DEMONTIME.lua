-- Femboy Corporation Supremacy over everyone
local base64 = require("neverlose/base64")
local clipboard = require("neverlose/clipboard")


function table.contains(t, value)
    if type(t) ~= "table" then
        return false
    end

    for i = 1, #t do
        if t[i] == value then
            return true, i
        end
    end

    return false
end





local refs = {
    hitboxes = ui.find("Aimbot", "Ragebot", "Selection", "Hitboxes"),
    multipoint = {
        head_scale = ui.find("Aimbot", "Ragebot", "Selection", "Multipoint", "Head Scale")
    },
    min_damage = ui.find("Aimbot", "Ragebot", "Selection", "Min. Damage"),
    auto_scope = ui.find("Aimbot", "Ragebot", "Accuracy", "Auto Scope"),
    dt = {
        switch = ui.find("Aimbot", "Ragebot", "Main", "Double Tap"),
        lag_options = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options"),
        fakelag_limit = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Fake Lag Limit"),
        immediate_teleport = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Immediate Teleport")
    },
    peek = {
        switch = ui.find("Aimbot", "Ragebot", "Main", "Peek Assist"),
        autostop = ui.find("Aimbot", "Ragebot", "Main", "Peek Assist", "Auto Stop"),
        retreat_mode = ui.find("Aimbot", "Ragebot", "Main", "Peek Assist", "Retreat Mode"),
        max_distance = ui.find("Aimbot", "Ragebot", "Main", "Peek Assist", "Max Distance")
    },
    body_aim = ui.find("Aimbot", "Ragebot", "Safety", "Body Aim")
}

local ssg_refs = {
    safepoints = ui.find("Aimbot", "Ragebot", "Safety", "SSG-08", "Safe Points"),
    min_damage = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Min. Damage"),
    hitchance = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Hit Chance"),
    delay_shot = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Min. Damage", "Delay Shot"),
    autostop = ui.find("Aimbot", "Ragebot", "Accuracy", "SSG-08", "Auto Stop", "Options"),
    head_scale = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Multipoint", "Head Scale"),
    body_scale = ui.find("Aimbot", "Ragebot", "Selection", "SSG-08", "Multipoint", "Body Scale")
}

local weapon_min_damage_paths = {
    CWeaponSSG08 = {"Aimbot", "Ragebot", "Selection", "SSG-08", "Min. Damage"},
    CWeaponAWP = {"Aimbot", "Ragebot", "Selection", "AWP", "Min. Damage"},
    CWeaponTaser = {"Aimbot", "Ragebot", "Selection", "Zeus x27", "Min. Damage"}
}

local function get_weapon_min_damage_ref(classname)
    local path = weapon_min_damage_paths[classname]
    if not path then
        return nil
    end

    local ok, ref = pcall(ui.find, table.unpack(path))
    return ok and ref or nil
end





ui.sidebar("DEMONTIME", "😈😈‼️👿🎮")

local navigation_group = ui.create("DEMONTIME", "navigation", 1)
local tabs = navigation_group:list("tabs", {"combat 👿👿", "preset 💾"})

local peek_group = ui.create("DEMONTIME", "peek 👿👿👿", 1)
local peek_enabled = peek_group:switch("demontime peek 🔥🔥🔥")
local teleport_enabled = peek_group:switch("teleportation 🌀")
local teleport_group = teleport_enabled:create()
local teleport_range = teleport_group:slider("teleport range 📏", 100, 150, 100, 1, "u")
local teleport_recharge = teleport_group:slider("recharge delay ⏳", 32, 128, 64, 1, "t")
local teleport_recharge_mode = teleport_group:combo(
    "recharge mode 🧠",
    "safe recharge 🐢🛡️",
    "AGGRESSIVE 💀💀"
)
local movement_adaptation = peek_group:slider("movement adaptation 🏃", 0, 200, 135, 1, "%")

local aerobic_group = ui.create("DEMONTIME", "aerobic 🚀🚀", 2)
local aerobic_enabled = aerobic_group:switch("aerobic peek 💨💨💨")
local aerobic_options = aerobic_enabled:create()
local jump_height = aerobic_options:slider("jump height 🦘", 50, 200, 111, 1, "u")
local crouch_jump_height = aerobic_options:slider("crouch jump height 🐸", 50, 200, 112, 1, "u")
local aerobic_hitchance = aerobic_options:slider("override hitchance 🎯", 0, 100, 44, 1, "%")
local aerobic_head_scale = aerobic_options:slider("override head scale 🧠", 1, 100, 60, 1, "%")
local aerobic_body_scale = aerobic_options:slider("override body scale 💪", 1, 100, 80, 1, "%")
local disable_delay_shot = aerobic_options:switch("disable delay shot ⚡", true)
local aerobic_autostop = aerobic_options:selectable(
    "autostop 🛑",
    "early",
    "move between shots",
    "in air",
    "full stop"
)
aerobic_autostop:set({"move between shots", "in air"})
local airborne_enemy = aerobic_options:switch("airborne enemy 🪂", false)
local aerobic_recharge = aerobic_options:slider("recharge delay ⏳", 0, 200, 64, 1, "t")

local additions_group = ui.create("DEMONTIME", "additions 💀💀", 2)
local additions = additions_group:selectable(
    "additions 😈",
    "ignore crouching 🧎",
    "ignore awp 🔫",
    "ignore unsafe edge 🚧",
    "ignore autosniper 🎯",
    "force safe point 🛡️",
    "all hitboxes 💀"
)

local presets_group = ui.create("DEMONTIME", "presets 💾💾", 1)
local preset_list = presets_group:list("presets", {"no presets"})
local preset_name_input = presets_group:input(string.format("%s  name", ui.get_icon("pen")), "")
local save_button = presets_group:button(ui.get_icon("floppy-disk"), nil, true)
local load_button = presets_group:button(ui.get_icon("upload"), nil, true)
local export_button = presets_group:button(ui.get_icon("file-export"), nil, true)
local import_button = presets_group:button(ui.get_icon("file-import"), nil, true)
local delete_button = presets_group:button("\007ed8179ff" .. ui.get_icon("trash") .. "\r", nil, true)
local confirm_delete = presets_group:button(ui.get_icon("check"), nil, true)
local cancel_delete = presets_group:button(ui.get_icon("xmark"), nil, true)

save_button:tooltip("save / create preset")
load_button:tooltip("load selected preset")
export_button:tooltip("export to clipboard")
import_button:tooltip("import from clipboard")
delete_button:tooltip("delete selected")
confirm_delete:tooltip("confirm delete")
cancel_delete:tooltip("cancel")
confirm_delete:visibility(false)
cancel_delete:visibility(false)





local addition_options = {
    "ignore crouching 🧎",
    "ignore awp 🔫",
    "ignore unsafe edge 🚧",
    "ignore autosniper 🎯",
    "force safe point 🛡️",
    "all hitboxes 💀"
}

local autostop_options = {"early", "move between shots", "in air", "full stop"}

local config_entries = {
    {key = "teleport", ref = teleport_enabled},
    {key = "tp_range", ref = teleport_range},
    {key = "recharge", ref = teleport_recharge},
    {key = "tp_mode", ref = teleport_recharge_mode},
    {key = "vel_expand", ref = movement_adaptation},
    {key = "aerobic", ref = aerobic_enabled},
    {key = "jump_h", ref = jump_height},
    {key = "crouch_h", ref = crouch_jump_height},
    {key = "aero_hc", ref = aerobic_hitchance},
    {key = "aero_head", ref = aerobic_head_scale},
    {key = "aero_body", ref = aerobic_body_scale},
    {key = "aero_nodelay", ref = disable_delay_shot},
    {type = "selectable", key = "aero_autostop", ref = aerobic_autostop, options = autostop_options},
    {key = "airborne_enemy", ref = airborne_enemy},
    {key = "aero_recharge", ref = aerobic_recharge},
    {type = "selectable", key = "additions", ref = additions, options = addition_options}
}

local function collect_config()
    local result = {}

    for _, entry in ipairs(config_entries) do
        if entry.type == "selectable" then
            local values = {}
            for i, _ in ipairs(entry.options) do
                values[i] = entry.ref:get(i)
            end
            result[entry.key] = values
        else
            result[entry.key] = entry.ref:get()
        end
    end

    return result
end

local function apply_config(values)
    if type(values) ~= "table" then
        return false
    end

    for _, entry in ipairs(config_entries) do
        local value = values[entry.key]
        if value ~= nil then
            if entry.type == "selectable" and type(value) == "table" then
                local selected = {}
                for i, _ in ipairs(entry.options) do
                    if value[i] then
                        selected[#selected + 1] = i
                    end
                end

                if #selected > 0 then
                    pcall(entry.ref.set, entry.ref, unpack(selected))
                else
                    pcall(entry.ref.set, entry.ref)
                end
            else
                pcall(entry.ref.set, entry.ref, value)
            end
        end
    end

    return true
end

local PRESET_PREFIX = "dtcfg_"
local PRESET_SUFFIX = "_dtcfg"

local function encode_config(value)
    local ok, serialized = pcall(json.stringify, value)
    if not ok then
        return nil
    end
    return base64.encode(serialized)
end

local function decode_config(value)
    if type(value) ~= "string" then
        return nil
    end

    value = value:gsub(PRESET_PREFIX, ""):gsub(PRESET_SUFFIX, "")

    local ok_decode, decoded = pcall(base64.decode, value)
    if not ok_decode or not decoded then
        return nil
    end

    local ok_json, parsed = pcall(json.parse, decoded)
    if not ok_json then
        return nil
    end

    return parsed
end

local PRESET_DB_KEY = "demontime_presets"
local presets = db[PRESET_DB_KEY] or {}
local preset_names = {}

local function persist_presets()
    db[PRESET_DB_KEY] = presets
end

local function rebuild_preset_names()
    preset_names = {}
    for name in pairs(presets) do
        preset_names[#preset_names + 1] = name
    end
    table.sort(preset_names)
end

local function refresh_preset_list()
    rebuild_preset_names()

    local values = {}
    for i, name in ipairs(preset_names) do
        values[i] = name
    end

    if #values == 0 then
        values[1] = "no presets"
    end

    preset_list:update(values)
end

local function selected_preset_name()
    if #preset_names == 0 then
        return nil
    end
    return preset_names[preset_list:get()]
end

save_button:set_callback(function()
    local name = preset_name_input:get()
    if not name or name:gsub(" ", "") == "" then
        return
    end

    presets[name] = encode_config({
        config = encode_config(collect_config()),
        time = common.get_unixtime()
    })

    persist_presets()
    refresh_preset_list()
    utils.console_exec("play ui/beepclear")
end)

load_button:set_callback(function()
    local name = selected_preset_name()
    if not name or not presets[name] then
        return
    end

    local outer = decode_config(presets[name])
    if not outer or not outer.config then
        return
    end

    local config = decode_config(outer.config)
    if config and apply_config(config) then
        utils.console_exec("play ui/beepclear")
    end
end)

export_button:set_callback(function()
    local name = selected_preset_name()
    if not name or not presets[name] then
        return
    end

    clipboard.set(PRESET_PREFIX .. presets[name] .. PRESET_SUFFIX)
    utils.console_exec("play ui/beepclear")
end)

import_button:set_callback(function()
    local clip = clipboard.get()
    if not clip or clip:gsub(" ", "") == "" then
        return
    end

    local name = preset_name_input:get()
    if not name or name:gsub(" ", "") == "" then
        return
    end

    if presets[name] then
        return
    end

    local payload = clip:gsub(PRESET_PREFIX, ""):gsub(PRESET_SUFFIX, "")
    local decoded = decode_config(payload)
    if not decoded or not decoded.config then
        return
    end

    presets[name] = payload
    persist_presets()
    refresh_preset_list()
    utils.console_exec("play ui/beepclear")
end)

delete_button:set_callback(function()
    if not selected_preset_name() then
        return
    end
    delete_button:visibility(false)
    confirm_delete:visibility(true)
    cancel_delete:visibility(true)
end)

confirm_delete:set_callback(function()
    local name = selected_preset_name()
    if name and presets[name] then
        presets[name] = nil
        persist_presets()
        refresh_preset_list()
        utils.console_exec("play buttons/weapon_cant_buy")
    end

    delete_button:visibility(true)
    confirm_delete:visibility(false)
    cancel_delete:visibility(false)
end)

cancel_delete:set_callback(function()
    delete_button:visibility(true)
    confirm_delete:visibility(false)
    cancel_delete:visibility(false)
end)

preset_list:set_callback(function()
    local selected = selected_preset_name()
    if selected then
        preset_name_input:set(selected)
    end
end)

rebuild_preset_names()
refresh_preset_list()

local function update_page_visibility()
    local tab = tabs:get()
    peek_group:visibility(tab == 1)
    aerobic_group:visibility(tab == 1)
    additions_group:visibility(tab == 1)
    presets_group:visibility(tab == 2)
end

tabs:set_callback(update_page_visibility, true)
update_page_visibility()





local hitbox_groups = {
    Head = {0},
    Chest = {4, 5, 6},
    Stomach = {2, 3},
    Arms = {13, 14, 15, 16, 17, 18}
}

local preferred_hitboxes = {0, 5, 2, 15, 17}
local force_baim_excluded_groups = {"Head", "Arms"}
local supported_peek_weapons = {"CWeaponSSG08", "CWeaponTaser", "CWeaponAWP"}
local aerobic_weapons = {"CWeaponSSG08"}
local sniper_weapons = {"CWeaponSSG08", "CWeaponAWP", "CWeaponG3SG1", "CWeaponSCAR20"}
local head_damage_multiplier = {
    CWeaponAWP = 4,
    CWeaponSSG08 = 4,
    CWeaponSCAR20 = 4,
    CWeaponG3SG1 = 4,
    CWeaponTaser = 1
}

local PATH_DISTANCE = 22
local MAX_STEP_HEIGHT = 18
local HULL_MINS = vector(-16, -16, 0)
local HULL_MAXS = vector(16, 16, 72)
local TRACE_MASK = 33636363
local TARGET_RETENTION_TIME = 0.06
local AEROBIC_COOLDOWN_TICKS = 64

local dt_state = {
    peek_wants_off = false,
    aero_wants_off = false,
    peek_restore_at = 0,
    aero_restore_at = 0
}

local saved_dt_enabled = nil

local peek_state = {
    targeting = false,
    returning = false,
    should_return = false,
    key_held = false,
    dt_was_targeting = false,
    last_target_rt = 0,
    last_target_point = nil,
    force_baim_held = false
}

local path_state = {
    current_velocity = 0,
    last_returning_tick = 0,
    active_point_index = 0,
    middle_pos = vector(),
    positions = {},
    current_target = nil
}

local aerobic_state = {
    last_fire_rt = 0,
    was_in_air = false,
    cooldown_end = 0,
    dt_was_targeting = false
}

local aerobic_move_stopping = false
local hitbox_ids = {}
local active_path = {active = false}

local function has_addition(name)
    return table.contains(additions:get(), name)
end

local function sync_doubletap_state(now)
    local peek_restore_at = dt_state.peek_restore_at
    local aero_restore_at = dt_state.aero_restore_at

    if peek_restore_at ~= 0 then
        local delta = peek_restore_at - now
        if delta > 5 or delta < -1 then
            dt_state.peek_restore_at = 0
            peek_restore_at = 0
        end
    end

    if aero_restore_at ~= 0 then
        local delta = aero_restore_at - now
        if delta > 5 or delta < -1 then
            dt_state.aero_restore_at = 0
            aero_restore_at = 0
        end
    end

    if peek_restore_at > 0 and peek_restore_at <= now then
        dt_state.peek_restore_at = 0
        peek_restore_at = 0
    end

    if aero_restore_at > 0 and aero_restore_at <= now then
        dt_state.aero_restore_at = 0
        aero_restore_at = 0
    end

    local peek_off = dt_state.peek_wants_off or peek_restore_at > 0
    local aero_off = dt_state.aero_wants_off or aero_restore_at > 0

    if peek_off then
        if saved_dt_enabled == nil then
            saved_dt_enabled = refs.dt.switch:get()
        end
        if saved_dt_enabled then
            refs.dt.switch:set(false)
        end
    elseif saved_dt_enabled ~= nil then
        refs.dt.switch:set(saved_dt_enabled)
        saved_dt_enabled = nil
    end

    if aero_off then
        refs.dt.switch:override(false)
    elseif not peek_off then
        refs.dt.switch:override()
    end
end





local function point_from_yaw(origin, distance, yaw)
    local radians = yaw * math.pi / 180
    return vector(
        origin.x + math.cos(radians) * distance,
        origin.y + math.sin(radians) * distance,
        origin.z
    )
end

local function is_enemy_player(ent)
    return ent:get_classname() == "CCSPlayer" and ent:is_enemy() or false
end

local function predict_position(player, origin, ticks, backwards)
    local interval = globals.tickinterval
    local gravity_step = 800 * interval
    local jump_step = 301.993377 * interval
    local velocity = player.m_vecVelocity
    local vertical_adjustment = velocity.z > 0 and -gravity_step or jump_step
    local position = origin

    for _ = 1, ticks do
        local previous = position
        local direction = backwards and -1 or 1

        position = vector(
            position.x + direction * velocity.x * interval,
            position.y + direction * velocity.y * interval,
            position.z + direction * (velocity.z + vertical_adjustment) * interval
        )

        local trace = utils.trace_line(previous, position, is_enemy_player, 33570827)
        if trace.fraction <= 0.99 then
            return previous
        end
    end

    return position
end

local function movement_scale(player, speed, adaptation, left_side)
    if adaptation == 0 then
        return 1
    end

    local clamped_speed = math.max(50, math.min(speed, 250))
    local speed_factor = math.pow((clamped_speed - 50) / 200, 0.7)
    local maximum_scale = 1 + adaptation / 100
    local velocity = player.m_vecVelocity
    local camera_yaw = render.camera_angles().y
    local velocity_yaw = math.atan2(velocity.y, velocity.x) * 180 / math.pi
    local delta = (velocity_yaw - camera_yaw + 180) % 360 - 180

    if (left_side and delta > 15) or (not left_side and delta < -15) then
        return 1 + (maximum_scale - 1) * speed_factor
    end

    return 1 + (maximum_scale - 1) * speed_factor * 0.3
end

local function trace_path_point(origin, previous_point, yaw, distance, point_index, view_offset, mins, maxs)
    local start = previous_point and (previous_point - view_offset) or origin
    local destination = point_from_yaw(start, point_index ~= 0 and distance or 0, yaw)

    local elevated = utils.trace_hull(
        start,
        start + vector(0, 0, MAX_STEP_HEIGHT),
        mins,
        maxs,
        is_enemy_player,
        TRACE_MASK
    ).end_pos

    local horizontal = utils.trace_hull(
        vector(start.x, start.y, elevated.z),
        vector(destination.x, destination.y, elevated.z),
        mins,
        maxs,
        is_enemy_player,
        TRACE_MASK
    )

    if horizontal.fraction < 0.97 then
        return false
    end

    
    
    if destination:dist2d(horizontal.end_pos) >= distance * 0.97 then
        return false
    end

    local floor_position = utils.trace_hull(
        horizontal.end_pos,
        vector(horizontal.end_pos.x, horizontal.end_pos.y, origin.z - 240),
        mins,
        maxs,
        is_enemy_player,
        TRACE_MASK
    ).end_pos

    return floor_position + view_offset
end

local function find_side_path(player, origin, yaw, distance, point_index, view_offset, mins, maxs, previous_point, left_side)
    local side_yaw = left_side and (yaw + 90) or (yaw - 90)

    local point = trace_path_point(origin, previous_point, side_yaw, distance, point_index, view_offset, mins, maxs)
    if point and (not previous_point or math.abs(previous_point.z - point.z) <= MAX_STEP_HEIGHT) then
        return point
    end

    for _, offset in ipairs({10, -10, 20, -20, 30, -30, 40, -40}) do
        point = trace_path_point(
            origin,
            previous_point,
            side_yaw + offset,
            distance,
            point_index,
            view_offset,
            mins,
            maxs
        )

        if point and (not previous_point or math.abs(previous_point.z - point.z) <= MAX_STEP_HEIGHT) then
            return point
        end
    end

    return false
end

local function build_peek_positions(player, origin, yaw, distance, target, distance_multiplier, adaptation)
    local view_offset = player.m_vecViewOffset
    local mins = player.m_vecMins
    local maxs = player.m_vecMaxs
    local positions = {}

    positions[0] = trace_path_point(origin, nil, 0, distance, 0, view_offset, mins, maxs)
    if not positions[0] then
        return positions
    end

    local speed = player.m_vecVelocity:length2d()
    local left_scale = movement_scale(player, speed, adaptation, true)
    local right_scale = movement_scale(player, speed, adaptation, false)

    if target and not target:is_dormant() then
        yaw = (target:get_origin() - origin):angles().y
    end

    positions[1] = find_side_path(
        player, origin, yaw, distance * distance_multiplier * left_scale,
        1, view_offset, mins, maxs, positions[0], true
    )

    positions[2] = find_side_path(
        player, origin, yaw, distance * distance_multiplier * right_scale,
        2, view_offset, mins, maxs, positions[0], false
    )

    return positions
end

local function build_return_positions(player, origin, yaw, distance, adaptation)
    local view_offset = player.m_vecViewOffset
    local mins = player.m_vecMins
    local maxs = player.m_vecMaxs
    local positions = {}

    positions[0] = trace_path_point(origin, nil, 0, distance, 0, view_offset, mins, maxs)
    if not positions[0] then
        return positions
    end

    local speed = player.m_vecVelocity:length2d()
    local left_scale = movement_scale(player, speed, adaptation, true)
    local right_scale = movement_scale(player, speed, adaptation, false)

    positions[1] = find_side_path(
        player, origin, yaw, distance * left_scale,
        1, view_offset, mins, maxs, positions[0], true
    )

    positions[2] = find_side_path(
        player, origin, yaw, distance * right_scale,
        2, view_offset, mins, maxs, positions[0], false
    )

    return positions
end

local function drive_toward_point(cmd, target_point, target)
    local target_origin = target:get_origin()
    local yaw = (target_point - target_origin):angles().y

    if has_addition("ignore unsafe edge 🚧") then
        local radians = yaw * math.pi / 180
        local ahead = vector(
            target_origin.x + math.cos(radians) * 20,
            target_origin.y + math.sin(radians) * 20,
            target_origin.z
        )

        local ground = utils.trace_hull(
            ahead,
            vector(ahead.x, ahead.y, ahead.z - 100),
            HULL_MINS,
            HULL_MAXS,
            target,
            TRACE_MASK
        )

        if ahead.z - ground.end_pos.z > 18 then
            cmd.in_forward = false
            cmd.in_back = false
            cmd.in_moveleft = false
            cmd.in_moveright = false
            cmd.forwardmove = 0
            cmd.sidemove = 0
            return
        end
    end

    cmd.in_forward = true
    cmd.in_back = false
    cmd.in_moveleft = false
    cmd.in_moveright = false
    cmd.in_speed = false
    cmd.forwardmove = 800
    cmd.sidemove = 0
    cmd.move_yaw = yaw
end





local function weapon_can_fire(player, weapon)
    if not weapon then
        return false
    end

    local next_attack = player.m_flNextAttack or 0
    local next_primary = weapon.m_flNextPrimaryAttack or 0
    local ready_at = math.max(0, next_attack, next_primary)
    return globals.curtime >= ready_at and weapon.m_iClip1 > 0
end

local function get_min_damage(player, target)
    local weapon = player:get_player_weapon()
    local classname = weapon and weapon:get_classname() or ""
    local value
    local ref = get_weapon_min_damage_ref(classname)

    if ref then
        local ok, result = pcall(function()
            return ref:get()
        end)

        if ok and result then
            value = result
        else
            value = refs.min_damage:get()
        end
    else
        value = refs.min_damage:get()
    end

    if value > 100 then
        value = target.m_iHealth + (value - 100)
    end

    return value
end

local function can_target_for_peek(player, target, bypass_exploit_check)
    if not target or target:is_dormant() or not target:is_enemy() then
        return false
    end

    local weapon = player:get_player_weapon()
    if not weapon_can_fire(player, weapon) then
        return false
    end

    if not refs.auto_scope:get()
        and table.contains(sniper_weapons, weapon:get_classname())
        and not player.m_bIsScoped then
        return false
    end

    if not bypass_exploit_check and rage.exploit:get() ~= 1 then
        return false
    end

    if player.m_flVelocityModifier ~= 1 then
        return false
    end

    return target:get_bbox().alpha >= 1
end

local function can_target_for_aerobic(player, target)
    if not target or target:is_dormant() or not target:is_enemy() then
        return false
    end

    local weapon = player:get_player_weapon()
    if not weapon_can_fire(player, weapon) then
        return false
    end

    if not refs.auto_scope:get()
        and table.contains(sniper_weapons, weapon:get_classname())
        and not player.m_bIsScoped then
        return false
    end

    if player.m_flVelocityModifier ~= 1 then
        return false
    end

    if airborne_enemy:get() and bit.band(target.m_fFlags, 1) == 1 then
        return false
    end

    return target:get_bbox().alpha >= 1
end

local function should_ignore_target(target)
    if not target then
        return false
    end

    if has_addition("ignore awp 🔫") then
        local weapon = target:get_player_weapon()
        if weapon and weapon:get_classname() == "CWeaponAWP" then
            return true
        end
    end

    if has_addition("ignore autosniper 🎯") then
        local weapon = target:get_player_weapon()
        if weapon then
            local classname = weapon:get_classname()
            if classname == "CWeaponG3SG1" or classname == "CWeaponSCAR20" then
                return true
            end
        end
    end

    if has_addition("ignore crouching 🧎") then
        local flags = target.m_fFlags or 0
        local duck = target.m_flDuckAmount or 0
        if bit.band(flags, 1) == 1 and duck > 0.3 then
            return true
        end
    end

    return false
end

local function find_peek_target_point(positions, player, target, active_hitboxes)
    if not target or target:is_dormant() or not target:is_enemy() then
        return nil, 0
    end

    if not active_hitboxes or #active_hitboxes == 0 or should_ignore_target(target) then
        return nil, 0
    end

    local min_damage = get_min_damage(player, target)
    local health = target.m_iHealth
    local weapon = player:get_player_weapon()
    local classname = weapon and weapon:get_classname() or ""
    local multiplier = head_damage_multiplier[classname] or 4

    for i = 1, #positions do
        local point = positions[i]
        if point then
            for j = 1, #active_hitboxes do
                local hitbox = active_hitboxes[j]
                local hit_position = target:get_hitbox_position(hitbox)
                if hit_position then
                    local damage = utils.trace_bullet(player, point, hit_position)
                    if hitbox == 0 then
                        damage = damage * multiplier
                    end

                    if damage > 0 and damage >= math.min(min_damage, health) then
                        return point, i
                    end
                end
            end
        end
    end

    return nil, 0
end

local function get_aerobic_shoot_position(player)
    local origin = player:get_origin()
    local ducking = bit.band(player.m_fFlags, 2) == 2
    local height = ducking and crouch_jump_height:get() or jump_height:get()
    local duck_offset = ducking and 18 or 0
    return vector(origin.x, origin.y, origin.z + height - duck_offset)
end

local function can_damage_target_from_point(point, player, target, active_hitboxes)
    if not target or target:is_dormant() or not target:is_enemy() then
        return false
    end

    if not active_hitboxes or #active_hitboxes == 0 or should_ignore_target(target) then
        return false
    end

    local weapon = player:get_player_weapon()
    local classname = weapon and weapon:get_classname() or ""
    local multiplier = head_damage_multiplier[classname] or 4
    local min_damage = get_min_damage(player, target)
    local health = target.m_iHealth

    for i = 1, #active_hitboxes do
        local hitbox = active_hitboxes[i]
        local hit_position = target:get_hitbox_position(hitbox)
        if hit_position then
            local damage = utils.trace_bullet(player, point, hit_position)
            if hitbox == 0 then
                damage = damage * multiplier
            end

            if damage > 0 and damage >= math.min(min_damage, health) then
                return true
            end
        end
    end

    return false
end

local function rebuild_hitbox_ids(force_baim)
    local allowed = has_addition("all hitboxes 💀") and {
        0, 4, 5, 6, 2, 3, 13, 14, 15, 16, 17, 18
    } or preferred_hitboxes

    local selected_groups = refs.hitboxes:get()
    if not selected_groups or #selected_groups == 0 then
        hitbox_ids = {}
        return
    end

    local result = {}
    for _, group_name in ipairs(selected_groups) do
        if not (force_baim and table.contains(force_baim_excluded_groups, group_name)) then
            local ids = hitbox_groups[group_name]
            if ids then
                for _, id in ipairs(ids) do
                    if table.contains(allowed, id) then
                        table.insert(result, id)
                    end
                end
            end
        end
    end

    hitbox_ids = result
end





local function clear_overrides()
    refs.multipoint.head_scale:override()

    if saved_dt_enabled ~= nil then
        refs.dt.switch:set(saved_dt_enabled)
        saved_dt_enabled = nil
    end

    refs.dt.switch:override()
    refs.dt.lag_options:override()
    refs.dt.fakelag_limit:override()
    refs.dt.immediate_teleport:override()
    refs.peek.switch:override()
    refs.peek.retreat_mode:override()
    refs.peek.max_distance:override()
    refs.peek.autostop:override()

    ssg_refs.safepoints:override()
    ssg_refs.hitchance:override()
    ssg_refs.delay_shot:override()
    ssg_refs.autostop:override()
    ssg_refs.head_scale:override()
    ssg_refs.body_scale:override()
end

local function reset_peek_state()
    peek_state.targeting = false
    peek_state.returning = false
    peek_state.should_return = false
    peek_state.key_held = false
    peek_state.dt_was_targeting = false
    peek_state.last_target_rt = 0
    peek_state.last_target_point = nil

    dt_state.peek_wants_off = false
    dt_state.peek_restore_at = 0

    active_path.active = false
    path_state.positions = {}
    path_state.active_point_index = 0

    refs.peek.switch:override()
    refs.peek.retreat_mode:override()
end

local function reset_aerobic_state()
    aerobic_state.cooldown_end = 0
    aerobic_state.was_in_air = false
    aerobic_state.last_fire_rt = 0
    aerobic_move_stopping = false

    ssg_refs.hitchance:override()
    ssg_refs.head_scale:override()
    ssg_refs.body_scale:override()
    ssg_refs.delay_shot:override()
    ssg_refs.autostop:override()
end

local function reset_aerobic_and_dt_state()
    reset_aerobic_state()
    aerobic_state.dt_was_targeting = false
    dt_state.aero_wants_off = false
    dt_state.aero_restore_at = 0
end

local function reset_all_state()
    clear_overrides()
    reset_peek_state()
    reset_aerobic_and_dt_state()
end

local function apply_aerobic_rage_settings()
    ssg_refs.hitchance:override(aerobic_hitchance:get())
    ssg_refs.head_scale:override(aerobic_head_scale:get())
    ssg_refs.body_scale:override(aerobic_body_scale:get())

    if disable_delay_shot:get() then
        ssg_refs.delay_shot:override(false)
    end

    local options = aerobic_autostop:get()
    if #options > 0 then
        ssg_refs.autostop:override(options)
    end
end





local function on_createmove(cmd)
    local player = entity.get_local_player()
    if not player or not player:is_alive() then
        reset_all_state()
        return
    end

    local weapon = player:get_player_weapon()
    if not weapon then
        reset_all_state()
        return
    end

    local weapon_class = weapon:get_classname()
    local tickcount = globals.tickcount
    local realtime = globals.realtime
    local on_ground = bit.band(player.m_fFlags, 1) == 1
    local in_air = not on_ground

    dt_state.peek_wants_off = false
    dt_state.aero_wants_off = false

    if #hitbox_ids == 0 then
        rebuild_hitbox_ids(refs.body_aim:get() == "Force")
    end

    local force_baim = refs.body_aim:get() == "Force"
    if force_baim ~= peek_state.force_baim_held then
        rebuild_hitbox_ids(force_baim)
        peek_state.force_baim_held = force_baim
    end

    if has_addition("force safe point 🛡️") then
        ssg_refs.safepoints:override("Force")
    end

    
    
    local weapon_damage_ref = get_weapon_min_damage_ref(weapon_class)
    local normal_min_damage = false
    if weapon_damage_ref then
        local ok, result = pcall(function()
            return weapon_damage_ref:get() < 100
        end)
        if ok then
            normal_min_damage = result
        end
    end

    
    
    

    local peek_key = peek_enabled:get()

    if not peek_key and peek_state.key_held then
        reset_peek_state()
    end

    if not normal_min_damage and table.contains(supported_peek_weapons, weapon_class) then
        if peek_key and not peek_state.key_held then
            path_state.middle_pos = predict_position(player, player:get_origin(), 13, true)
            peek_state.key_held = true
            peek_state.dt_was_targeting = false
            dt_state.peek_restore_at = 0
        end

        if not peek_key then
            peek_state.targeting = false
            peek_state.returning = false
            peek_state.should_return = false
            active_path.active = false
        else
            refs.peek.switch:override(true)
            refs.dt.fakelag_limit:override(1)
            refs.dt.immediate_teleport:override(false)

            local origin = player:get_origin()
            local speed = player.m_vecVelocity:length2d()
            local distance_to_middle = path_state.middle_pos:dist2d(origin)
            path_state.current_velocity = speed

            if not (peek_state.targeting or peek_state.returning)
                or (distance_to_middle > 0.15 and speed < 1.011 and speed ~= 0) then
                path_state.middle_pos = origin
            end

            local threat = entity.get_threat()
            local camera_yaw = render.camera_angles().y
            local teleport = teleport_enabled:get()
            local range_multiplier = teleport_range:get() / 100
            local adaptation = movement_adaptation:get()

            path_state.current_target = threat

            if teleport then
                path_state.positions = build_peek_positions(
                    player,
                    path_state.middle_pos,
                    camera_yaw,
                    PATH_DISTANCE,
                    threat,
                    range_multiplier,
                    adaptation
                )
            else
                path_state.positions = build_return_positions(
                    player,
                    path_state.middle_pos,
                    camera_yaw,
                    PATH_DISTANCE,
                    adaptation
                )
            end

            active_path.active = true

            local target_point = nil
            local point_index = 0

            if not in_air
                and not peek_state.returning
                and can_target_for_peek(player, threat, teleport) then
                target_point, point_index = find_peek_target_point(
                    path_state.positions,
                    player,
                    threat,
                    hitbox_ids
                )
            end

            if target_point then
                peek_state.last_target_rt = realtime
                peek_state.last_target_point = target_point
            end

            if not target_point
                and peek_state.last_target_rt > 0
                and realtime - peek_state.last_target_rt < TARGET_RETENTION_TIME
                and peek_state.last_target_point then

                local current_target = path_state.current_target
                if current_target
                    and not current_target:is_dormant()
                    and current_target:get_bbox().alpha >= 1 then
                    peek_state.targeting = true
                    target_point = peek_state.last_target_point
                else
                    peek_state.last_target_rt = 0
                    peek_state.last_target_point = nil
                    peek_state.targeting = false
                    point_index = 0
                end
            else
                peek_state.targeting = target_point ~= nil
                if not peek_state.targeting then
                    peek_state.last_target_rt = 0
                    peek_state.last_target_point = nil
                    point_index = 0
                end
            end

            path_state.active_point_index = point_index

            if teleport then
                local aggressive = teleport_recharge_mode:get() == "AGGRESSIVE 💀💀"
                local recharge_seconds = teleport_recharge:get() * globals.tickinterval

                if peek_state.targeting then
                    dt_state.peek_wants_off = true
                    if not peek_state.dt_was_targeting then
                        peek_state.dt_was_targeting = true
                        dt_state.peek_restore_at = 0
                    end
                else
                    if peek_state.dt_was_targeting then
                        if not aggressive and dt_state.peek_restore_at == 0 then
                            dt_state.peek_restore_at = realtime + recharge_seconds
                        end
                        peek_state.dt_was_targeting = false
                    end

                    if not aggressive and dt_state.peek_restore_at > 0 then
                        dt_state.peek_wants_off = true
                    end
                end
            end

            if peek_state.targeting then
                drive_toward_point(cmd, target_point, player)
                peek_state.returning = false
                peek_state.should_return = true
            elseif in_air then
                peek_state.returning = false
                peek_state.should_return = false
            elseif peek_state.should_return then
                peek_state.returning = true
                peek_state.should_return = false
            end

            if not peek_state.returning then
                path_state.last_returning_tick = tickcount
            end

            if peek_state.returning and (distance_to_middle < 0.15 or speed < 1) then
                peek_state.returning = false
            end

            if peek_state.targeting then
                refs.multipoint.head_scale:override(100)
            else
                refs.multipoint.head_scale:override()
            end

            if peek_state.returning then
                refs.peek.retreat_mode:override({"On Shot", "On Key Release"})
            else
                refs.peek.retreat_mode:override()
            end
        end
    end

    
    
    

    if not aerobic_enabled:get() or not table.contains(aerobic_weapons, weapon_class) then
        if aerobic_state.dt_was_targeting then
            local recharge_seconds = aerobic_recharge:get() * globals.tickinterval
            if dt_state.aero_restore_at == 0 then
                dt_state.aero_restore_at = realtime + recharge_seconds
            end
            aerobic_state.dt_was_targeting = false
        end

        if dt_state.aero_restore_at > 0 then
            dt_state.aero_wants_off = true
        end

        reset_aerobic_state()
    else
        apply_aerobic_rage_settings()
        refs.dt.fakelag_limit:override(1)
        refs.dt.immediate_teleport:override(false)

        local threat = entity.get_threat()
        local shoot_position = get_aerobic_shoot_position(player)
        local targetable = false

        if threat
            and can_target_for_aerobic(player, threat)
            and can_damage_target_from_point(shoot_position, player, threat, hitbox_ids) then
            targetable = true
        end

        if targetable then
            aerobic_state.last_fire_rt = realtime
        end

        local retained = false
        if not targetable
            and aerobic_state.last_fire_rt > 0
            and realtime - aerobic_state.last_fire_rt < TARGET_RETENTION_TIME
            and threat ~= nil
            and not threat:is_dormant()
            and threat:get_bbox().alpha >= 1 then
            retained = true
        end

        local active = targetable or retained
        local recharge_seconds = aerobic_recharge:get() * globals.tickinterval

        if active then
            dt_state.aero_wants_off = true
            if not aerobic_state.dt_was_targeting then
                aerobic_state.dt_was_targeting = true
                dt_state.aero_restore_at = 0
            end
        else
            if aerobic_state.dt_was_targeting then
                if dt_state.aero_restore_at == 0 then
                    dt_state.aero_restore_at = realtime + recharge_seconds
                end
                aerobic_state.dt_was_targeting = false
            end

            if dt_state.aero_restore_at > 0 then
                dt_state.aero_wants_off = true
            end
        end

        if active and on_ground and aerobic_state.cooldown_end < tickcount then
            local speed = player.m_vecVelocity:length2d()

            if speed > 15 then
                aerobic_move_stopping = true
                cmd.in_speed = true
                cmd.forwardmove = 0
                cmd.sidemove = 0
                cmd.in_forward = false
                cmd.in_back = false
                cmd.in_moveleft = false
                cmd.in_moveright = false
            else
                aerobic_move_stopping = false
                cmd.in_jump = true
                cmd.in_speed = true
                cmd.forwardmove = 0
                cmd.sidemove = 0
                aerobic_state.cooldown_end = tickcount + AEROBIC_COOLDOWN_TICKS
                aerobic_state.was_in_air = true
            end
        elseif aerobic_move_stopping and on_ground then
            cmd.in_speed = true
            cmd.forwardmove = 0
            cmd.sidemove = 0
            cmd.in_forward = false
            cmd.in_back = false
            cmd.in_moveleft = false
            cmd.in_moveright = false

            if player.m_vecVelocity:length2d() <= 15 then
                aerobic_move_stopping = false
            end
        elseif not active then
            aerobic_move_stopping = false
        end

        if aerobic_state.was_in_air and on_ground then
            aerobic_state.was_in_air = false
        end
    end

    sync_doubletap_state(realtime)
end

local function on_shutdown()
    reset_all_state()
end


rebuild_hitbox_ids(false)

local function rebuild_for_body_aim()
    rebuild_hitbox_ids(refs.body_aim:get() == "Force")
end

refs.hitboxes:set_callback(rebuild_for_body_aim)
refs.body_aim:set_callback(rebuild_for_body_aim)
additions:set_callback(rebuild_for_body_aim, true)

events.createmove:set(on_createmove)
events.shutdown:set(on_shutdown)
