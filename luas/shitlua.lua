



local ffi = require('ffi')
local vector = require('vector')

local pui = require('gamesense/pui')
local color = require('gamesense/color')
local base64 = require("gamesense/base64")
local inspect = require('gamesense/inspect')
local clipboard = require("gamesense/clipboard")

local entity2 = require("gamesense/entity")
local csgo_weapons = require("gamesense/csgo_weapons")
local antiaim_funcs = require("gamesense/antiaim_funcs")


local refs, refs2


do
    refs = {
        aa = {
            enabled = pui.reference("AA", "Anti-aimbot angles", "Enabled"),
            pitch = pui.reference("AA", "Anti-aimbot angles", "Pitch"),
            pitch_val = select(2, pui.reference("AA", "Anti-aimbot angles", "Pitch")),
            yaw_base = pui.reference("AA", "Anti-aimbot angles", "Yaw base"),
            yaw = pui.reference("AA", "Anti-aimbot angles", "Yaw"),
            yaw_val = select(2, pui.reference("AA", "Anti-aimbot angles", "Yaw")),
            jitter = pui.reference("AA", "Anti-aimbot angles", "Yaw jitter"),
            jitter_val = select(2, pui.reference("AA", "Anti-aimbot angles", "Yaw jitter")),
            body = pui.reference("AA", "Anti-aimbot angles", "Body yaw"),
            body_val = select(2, pui.reference("AA", "Anti-aimbot angles", "Body yaw")),
            body_fs = pui.reference("AA", "Anti-aimbot angles", "Freestanding body yaw"),
            fs = pui.reference("AA", "Anti-aimbot angles", "Freestanding"),
            edge = pui.reference("AA", "Anti-aimbot angles", "Edge yaw"),
            roll = pui.reference("AA", "Anti-aimbot angles", "Roll")
        },
        fl = {
            limit = pui.reference("AA","Fake lag", "Limit"),
            variance = pui.reference("AA","Fake lag", "Variance"),
            amount = pui.reference("AA","Fake lag", "Amount"),
            enabled = pui.reference("AA","Fake lag", "Enabled")
        },
        other = {
            slow = pui.reference("AA", "Other", "Slow motion"),
            osaa = pui.reference("AA","Other", "On shot anti-aim"),
            legmovement = pui.reference("AA","Other", "Leg movement"),
            fakepeek = pui.reference("AA","Other", "Fake peek")
        }
    }

    refs2 = {
        aimbot = pui.reference("RAGE", "Aimbot", "Enabled"),
        dt = pui.reference("RAGE", "Aimbot", "Double tap"),
        color = pui.reference("MISC", "Settings", "Menu Color"),
        dmg = pui.reference("RAGE", "Aimbot", "Minimum damage"),
        mdmg = pui.reference("RAGE", "Aimbot", "Minimum damage Override"),
        mdmg2 = select(2, pui.reference("RAGE", "Aimbot", "Minimum damage Override")),
        hc = pui.reference("RAGE", "Aimbot", "Minimum hit chance"),
        baim = pui.reference("RAGE", "Aimbot", "Force body aim"),
        safe = pui.reference("RAGE", "Aimbot", "Force safe point"),
        dt_fl = pui.reference("RAGE", "Aimbot", "Double tap fake lag limit"),
        ping = pui.reference("Misc", "Miscellaneous", "Ping spike"),
        ping_val = select(2, pui.reference("Misc", "Miscellaneous", "Ping spike")),
        scope = pui.reference('VISUALS', 'Effects', 'Remove scope overlay'),
        zoom = pui.reference('MISC', 'Miscellaneous', 'Override zoom FOV'),
        fov = pui.reference('MISC', 'Miscellaneous', 'Override FOV'),
        log_spread = pui.reference("RAGE", "Other", "Log misses due to spread"),
        log_dealt = pui.reference("Misc", "Miscellaneous", "Log damage dealt"),
        dpi = pui.reference("Misc", "Settings", "DPI scale"),
        fd = pui.reference("RAGE", "Other", "Duck peek assist"),
        thirdperson = pui.reference('VISUALS', 'Effects', 'Force third person (alive)'),
        tag = pui.reference('MISC', 'Miscellaneous', 'Clan tag spammer'),
        weapon = pui.reference('Rage', 'Weapon type', 'Weapon type'),
        lp = pui.reference('VISUALS', 'Colored models', 'Local player'),
        lp2 = select(2, pui.reference('VISUALS', 'Colored models', 'Local player')),
    }
end

local condition_list

do
    math.randomseed(globals.framecount() + globals.tickcount() + globals.realtime())
    pui.macros.r = '\aC8C8C8'
    pui.macros.ez = '\aafafff'
    condition_list = {"Default", "Standing", "Running", "Slowwalking", "Crouch", "Crouch Move", "Jumping", "Crouching Air", "Fake Lag", "Manual yaw", "Safe Head", "Dormant"}
end

local screen

do
    screen = {}
    screen.size = vector(client.screen_size())
    screen.center = vector(client.screen_size()) * 0.5
end








local colors,hard= {}, {}
local height = vector(renderer.measure_text('d', '1')).y

local version

do
    version = {}
    version[1] = "lait.lua"
end

local default

do
    default = {
        viewmodel = {
            fov = cvar.viewmodel_fov:get_string(),
            x = cvar.viewmodel_offset_x:get_string(),
            y = cvar.viewmodel_offset_y:get_string(),
            z = cvar.viewmodel_offset_z:get_string()
        },
        dist = cvar.cam_idealdist:get_string()
    }
end

local utils

do
    utils = {}

    utils.lerp = function(start, end_pos, time, ampl)
        if start == end_pos then return end_pos end
        ampl = ampl or 1/globals.frametime()
        local frametime = globals.frametime() * ampl
        time = time * frametime
        local val = start + (end_pos - start) * time
        if(math.abs(val - end_pos) < 0.25) then return end_pos end
        return val 
    end

    utils.to_hex = function(color, cut)
        return string.format("%02X%02X%02X".. (cut and '' or "%02X"), color.r, color.g, color.b, color.a or 255)
    end

    utils.to_rgb = function(hex)
        hex = hex:gsub("^#", "")
        return color(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16), tonumber(hex:sub(7, 8), 16) or 255)
    end

    utils.printc = function(text)
        local result = {}

        for color, content in text:gmatch("\a([A-Fa-f0-9][A-Fa-f0-9][A-Fa-f0-9][A-Fa-f0-9][A-Fa-f0-9][A-Fa-f0-9])([^%z\a]*)") do
            table.insert(result, {color, content})
        end
        local len = #result
        for i, t in pairs(result) do
            c = utils.to_rgb(t[1])
            client.color_log(c.r, c.g, c.b, t[2], len ~= i and '\0' or '')
        end
    end

    utils.normalize_yaw = function(x)
        return ((x + 180) % 360) - 180
    end
    
    utils.sine_yaw = function(tick, min, max)
        local amplitude = (max - min) / 2
        local center = (max + min) / 2
        return center + amplitude * math.sin(tick * 0.05)
    end
    
    utils.shuffle_table = function(t)
        for i = #t, 2, -1 do
            local j = math.random(i)
            t[i], t[j] = t[j], t[i]
        end
    end

    utils.rectangle = function(x, y, w, h, r, g, b, a, radius)
        radius = math.min(radius, w / 2, h / 2)

        local radius_2 = radius * 2

        renderer.rectangle(x + radius, y, w - radius_2, h, r, g, b, a)
        renderer.rectangle(x, y + radius, radius, h - radius_2, r, g, b, a)
        renderer.rectangle(x + w - radius, y + radius, radius, h - radius_2, r, g, b, a)

        renderer.circle(x + radius, y + radius, r, g, b, a, radius, 180, 0.25)
        renderer.circle(x + radius, y + h - radius, r, g, b, a, radius, 270, 0.25)
        renderer.circle(x + w - radius, y + radius, r, g, b, a, radius, 90, 0.25)
        renderer.circle(x + w - radius, y + h - radius, r, g, b, a, radius, 0, 0.25)
    end

    utils.rectangle_outline = function(x, y, w, h, r, g, b, a)
        renderer.line(x, y, x + w, y, r, g, b, a)  
        renderer.line(x + w, y, x + w, y + h, r, g, b, a)  
        renderer.line(x + w, y + h, x, y + h, r, g, b, a)  
        renderer.line(x, y + h, x, y, r, g, b, a)  
    end
end

local db

do
    db = {}
    local key = 'lait.lua::db'
    db.db = database.read(key)

    db.save = function()
        database.write(key, db.db)
            client.delay_call(0, function()
            database.flush()
        end)
    end

    do
        if not db.db then
            db.db = {
                configs = {
                    ['Local'] = {},
                }
            }
        end

        if not db.db.last then
            db.db.last = {
                on = false,
                cfg = nil
            }
        end

        if not db.db.data then
            db.db.data = {
                time = 0,
                loaded = 1,
                killed = 0,
            }
        end 
        db.db.data.loaded = db.db.data.loaded + 1
        db.db.data.killed = db.db.data.killed or 0

        db.loaded = globals.realtime()
        client.set_event_callback('aim_hit', function(e)
            local health = entity.get_prop(e.target, 'm_iHealth')
            if health <= 0 then
                db.db.data.killed = db.db.data.killed + 1
            end
        end)

        local saving = function() end
        saving = function()
            db.db.data.time = db.db.data.time + (globals.realtime() - db.loaded)
            db.save()
            client.delay_call(300, saving)
        end saving()

        defer(function()
            db.db.data.time = db.db.data.time + (globals.realtime() - db.loaded)
            db.save()
        end)
        
    end
    db.icons = {"f1pp", "Cat 1", "Cat 2", "Dog", "Clown"}
    
    local default_cfg = 'eyJBbnRpYWltcyI6eyJidWlsZGVyIjp7IkNyb3VjaCI6eyJib2R5Ijp7InNpZGUiOjAsInlhdyI6IkppdHRlciIsImRlbGF5Ijp7InJpZ2h0IjoxLCJsZWZ0IjoxLCJkZWxheSI6MywibW9kZSI6IlN0YXRpYyIsInN3aXRjaCI6MH19LCJlbmFibGVkIjp0cnVlLCJqaXR0ZXIiOnsidmFsdWUyIjoxMywidmFsdWUiOjAsInR5cGUiOiJPZmZzZXQiLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlNwaW4iLCJyYW5kIjo0fSwieWF3Ijp7ImJhc2UiOiJBdCB0YXJnZXRzIiwibGVmdCI6LTI2LCJnbG9iYWwiOjAsInJpZ2h0Ijo0OX0sImRlZmVuc2l2ZSI6eyJmb3JjZSI6dHJ1ZSwiZW5hYmxlZCI6dHJ1ZSwib3ZlcnJpZGUiOnRydWUsInNldHRpbmdzIjp7InBpdGNoX3NwZWVkIjoxMCwicGl0Y2hfdmFsIjotMjEsInBpdGNoIjoiQ3VzdG9tIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiU3BpbiIsImR1cmF0aW9uIjoxM319fSwiQ3JvdWNoaW5nIEFpciI6eyJib2R5Ijp7InNpZGUiOjAsInlhdyI6IkppdHRlciIsImRlbGF5Ijp7InJpZ2h0IjoxLCJsZWZ0Ijo0LCJkZWxheSI6MSwibW9kZSI6IlN3aXRjaCIsInN3aXRjaCI6NH19LCJlbmFibGVkIjp0cnVlLCJqaXR0ZXIiOnsidmFsdWUyIjozLCJ2YWx1ZSI6LTE1LCJ0eXBlIjoiT2Zmc2V0Iiwid2F5cyI6WzAsMCwwLDAsMF0sIm1vZGUiOiJTcGluIiwicmFuZCI6NX0sInlhdyI6eyJiYXNlIjoiQXQgdGFyZ2V0cyIsImxlZnQiOi0xNywiZ2xvYmFsIjowLCJyaWdodCI6NDN9LCJkZWZlbnNpdmUiOnsiZm9yY2UiOnRydWUsImVuYWJsZWQiOnRydWUsIm92ZXJyaWRlIjp0cnVlLCJzZXR0aW5ncyI6eyJwaXRjaF9zcGVlZCI6MTAsInBpdGNoX3ZhbCI6MTMsInBpdGNoIjoiQ3VzdG9tIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiUHJvZ3Jlc3NpdmUiLCJkdXJhdGlvbiI6MTF9fX0sIkNyb3VjaCBNb3ZlIjp7ImJvZHkiOnsic2lkZSI6MCwieWF3IjoiSml0dGVyIiwiZGVsYXkiOnsicmlnaHQiOjMsImxlZnQiOjIsImRlbGF5IjoyLCJtb2RlIjoiU3dpdGNoIiwic3dpdGNoIjozfX0sImVuYWJsZWQiOnRydWUsImppdHRlciI6eyJ2YWx1ZTIiOjAsInZhbHVlIjotMTUsInR5cGUiOiJSYW5kb20iLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlNwaW4iLCJyYW5kIjo1fSwieWF3Ijp7ImJhc2UiOiJBdCB0YXJnZXRzIiwibGVmdCI6LTI0LCJnbG9iYWwiOjAsInJpZ2h0IjozOH0sImRlZmVuc2l2ZSI6eyJmb3JjZSI6dHJ1ZSwiZW5hYmxlZCI6dHJ1ZSwib3ZlcnJpZGUiOnRydWUsInNldHRpbmdzIjp7InBpdGNoX3NwZWVkIjoxMCwicGl0Y2hfdmFsIjotMzUsInBpdGNoIjoiQ3VzdG9tIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiWWF3IE9wcG9zaXRlIiwiZHVyYXRpb24iOjExfX19LCJTbG93d2Fsa2luZyI6eyJib2R5Ijp7InNpZGUiOjAsInlhdyI6IkppdHRlciIsImRlbGF5Ijp7InJpZ2h0IjoxLCJsZWZ0Ijo1LCJkZWxheSI6MSwibW9kZSI6IlN3aXRjaCIsInN3aXRjaCI6NH19LCJlbmFibGVkIjp0cnVlLCJqaXR0ZXIiOnsidmFsdWUyIjoxNSwidmFsdWUiOjAsInR5cGUiOiJPZmZzZXQiLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlNwaW4iLCJyYW5kIjoxMH0sInlhdyI6eyJiYXNlIjoiQXQgdGFyZ2V0cyIsImxlZnQiOjE5LCJnbG9iYWwiOjAsInJpZ2h0IjotMX0sImRlZmVuc2l2ZSI6eyJmb3JjZSI6dHJ1ZSwiZW5hYmxlZCI6dHJ1ZSwib3ZlcnJpZGUiOnRydWUsInNldHRpbmdzIjp7InBpdGNoX3NwZWVkIjoxNywicGl0Y2hfdmFsIjowLCJwaXRjaCI6IlByb2dyZXNzaXZlIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoyNCwieWF3IjoiUHJvZ3Jlc3NpdmUiLCJkdXJhdGlvbiI6MTF9fX0sIkZha2UgTGFnIjp7ImJvZHkiOnsic2lkZSI6MCwieWF3IjoiT3Bwb3NpdGUiLCJkZWxheSI6eyJyaWdodCI6MSwibGVmdCI6MSwiZGVsYXkiOjEsIm1vZGUiOiJTdGF0aWMiLCJzd2l0Y2giOjB9fSwiaml0dGVyIjp7InZhbHVlMiI6MjIsInZhbHVlIjotMjIsInR5cGUiOiJPZmZzZXQiLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlNwaW4iLCJyYW5kIjo2fSwieWF3Ijp7ImJhc2UiOiJBdCB0YXJnZXRzIiwibGVmdCI6MCwiZ2xvYmFsIjowLCJyaWdodCI6MH0sImVuYWJsZWQiOnRydWV9LCJKdW1waW5nIjp7ImJvZHkiOnsic2lkZSI6MCwieWF3IjoiSml0dGVyIiwiZGVsYXkiOnsicmlnaHQiOjMsImxlZnQiOjIsImRlbGF5IjozLCJtb2RlIjoiU3dpdGNoIiwic3dpdGNoIjozfX0sImVuYWJsZWQiOnRydWUsImppdHRlciI6eyJ2YWx1ZTIiOjEyLCJ2YWx1ZSI6LTEsInR5cGUiOiJPZmZzZXQiLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlNwaW4iLCJyYW5kIjo3fSwieWF3Ijp7ImJhc2UiOiJBdCB0YXJnZXRzIiwibGVmdCI6LTI5LCJnbG9iYWwiOjAsInJpZ2h0Ijo0OX0sImRlZmVuc2l2ZSI6eyJmb3JjZSI6dHJ1ZSwiZW5hYmxlZCI6dHJ1ZSwib3ZlcnJpZGUiOnRydWUsInNldHRpbmdzIjp7InBpdGNoX3NwZWVkIjoxMCwicGl0Y2hfdmFsIjowLCJwaXRjaCI6Ik5vbmUiLCJkaXNhYmxlcnMiOlsifiJdLCJ5YXdfdmFsIjowLCJ5YXdfc3BlZWQiOjEwLCJ5YXciOiJTcGluIiwiZHVyYXRpb24iOjEwfX19LCJEZWZhdWx0Ijp7ImRlZmVuc2l2ZSI6eyJlbmFibGVkIjpmYWxzZSwiZm9yY2UiOmZhbHNlLCJzZXR0aW5ncyI6eyJwaXRjaF9zcGVlZCI6MTAsInBpdGNoX3ZhbCI6MCwicGl0Y2giOiJOb25lIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiTm9uZSIsImR1cmF0aW9uIjoxM319LCJib2R5Ijp7InNpZGUiOjAsInlhdyI6Ik9mZiIsImRlbGF5Ijp7InJpZ2h0IjoxLCJsZWZ0IjoxLCJkZWxheSI6MSwibW9kZSI6IlN0YXRpYyIsInN3aXRjaCI6MH19LCJ5YXciOnsiYmFzZSI6IkF0IHRhcmdldHMiLCJsZWZ0IjowLCJnbG9iYWwiOjAsInJpZ2h0IjowfSwiaml0dGVyIjp7InZhbHVlMiI6MCwidmFsdWUiOjAsInR5cGUiOiJPZmYiLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlN0YXRpYyIsInJhbmQiOjB9fSwiU2FmZSBIZWFkIjp7ImRlZmVuc2l2ZSI6eyJmb3JjZSI6dHJ1ZSwiZW5hYmxlZCI6dHJ1ZSwib3ZlcnJpZGUiOnRydWUsInNldHRpbmdzIjp7InBpdGNoX3NwZWVkIjoxMCwicGl0Y2hfdmFsIjowLCJwaXRjaCI6IkN1c3RvbSIsImRpc2FibGVycyI6WyJ+Il0sInlhd192YWwiOjAsInlhd19zcGVlZCI6MTAsInlhdyI6IlByb2dyZXNzaXZlIiwiZHVyYXRpb24iOjEzfX0sInlhdyI6eyJiYXNlIjoiQXQgdGFyZ2V0cyIsImxlZnQiOjAsImdsb2JhbCI6MCwicmlnaHQiOjB9LCJqaXR0ZXIiOnsidmFsdWUyIjozLCJ2YWx1ZSI6LTMsInR5cGUiOiJPZmZzZXQiLCJ3YXlzIjpbMCwwLDAsMCwwXSwibW9kZSI6IlNwaW4iLCJyYW5kIjo0fSwiY29uZGl0aW9ucyI6WyJKdW1waW5nIiwiQ3JvdWNoaW5nIEFpciIsIn4iXSwiYm9keSI6eyJzaWRlIjowLCJ5YXciOiJPcHBvc2l0ZSIsImRlbGF5Ijp7InJpZ2h0IjoxLCJsZWZ0IjoxLCJkZWxheSI6MSwibW9kZSI6IlN0YXRpYyIsInN3aXRjaCI6MH19LCJ3ZWFwb25zIjpbIktuaWZlIiwiWmV1cyIsIn4iXSwiZW5hYmxlZCI6dHJ1ZX0sIk1hbnVhbCB5YXciOnsiZGVmZW5zaXZlIjp7ImZvcmNlIjp0cnVlLCJlbmFibGVkIjp0cnVlLCJvdmVycmlkZSI6dHJ1ZSwic2V0dGluZ3MiOnsicGl0Y2hfc3BlZWQiOjEwLCJwaXRjaF92YWwiOjAsInBpdGNoIjoiQ3VzdG9tIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiWWF3IE9wcG9zaXRlIiwiZHVyYXRpb24iOjEzfX0sImJvZHkiOnsic2lkZSI6MCwieWF3IjoiT2ZmIiwiZGVsYXkiOnsicmlnaHQiOjEsImxlZnQiOjEsImRlbGF5IjoxLCJtb2RlIjoiU3RhdGljIiwic3dpdGNoIjowfX0sInlhdyI6eyJiYXNlIjoiTG9jYWwgdmlldyJ9LCJqaXR0ZXIiOnsidmFsdWUyIjowLCJ2YWx1ZSI6MCwidHlwZSI6Ik9mZiIsIndheXMiOlswLDAsMCwwLDBdLCJtb2RlIjoiU3RhdGljIiwicmFuZCI6MH19LCJSdW5uaW5nIjp7ImJvZHkiOnsic2lkZSI6MCwieWF3IjoiSml0dGVyIiwiZGVsYXkiOnsicmlnaHQiOjEsImxlZnQiOjQsImRlbGF5IjoxLCJtb2RlIjoiU3dpdGNoIiwic3dpdGNoIjozfX0sImVuYWJsZWQiOnRydWUsImppdHRlciI6eyJ2YWx1ZTIiOjI1LCJ2YWx1ZSI6MCwidHlwZSI6IlJhbmRvbSIsIndheXMiOlswLDAsMCwwLDBdLCJtb2RlIjoiU3BpbiIsInJhbmQiOjV9LCJ5YXciOnsiYmFzZSI6IkF0IHRhcmdldHMiLCJsZWZ0Ijo4LCJnbG9iYWwiOjAsInJpZ2h0IjotMX0sImRlZmVuc2l2ZSI6eyJmb3JjZSI6ZmFsc2UsImVuYWJsZWQiOnRydWUsIm92ZXJyaWRlIjp0cnVlLCJzZXR0aW5ncyI6eyJwaXRjaF9zcGVlZCI6MTAsInBpdGNoX3ZhbCI6NDUsInBpdGNoIjoiQ3VzdG9tIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiU2lkZXdheXMiLCJkdXJhdGlvbiI6MTB9fX0sIlN0YW5kaW5nIjp7ImJvZHkiOnsic2lkZSI6MCwieWF3IjoiSml0dGVyIiwiZGVsYXkiOnsicmlnaHQiOjEsImxlZnQiOjQsImRlbGF5IjoyLCJtb2RlIjoiU3dpdGNoIiwic3dpdGNoIjozfX0sImVuYWJsZWQiOnRydWUsImppdHRlciI6eyJ2YWx1ZTIiOjAsInZhbHVlIjowLCJ0eXBlIjoiT2ZmIiwid2F5cyI6WzAsMCwwLDAsMF0sIm1vZGUiOiJTdGF0aWMiLCJyYW5kIjowfSwieWF3Ijp7ImJhc2UiOiJBdCB0YXJnZXRzIiwibGVmdCI6LTE1LCJnbG9iYWwiOjAsInJpZ2h0Ijo0Mn0sImRlZmVuc2l2ZSI6eyJmb3JjZSI6ZmFsc2UsImVuYWJsZWQiOnRydWUsIm92ZXJyaWRlIjp0cnVlLCJzZXR0aW5ncyI6eyJwaXRjaF9zcGVlZCI6MTAsInBpdGNoX3ZhbCI6MCwicGl0Y2giOiJOb25lIiwiZGlzYWJsZXJzIjpbIn4iXSwieWF3X3ZhbCI6MCwieWF3X3NwZWVkIjoxMCwieWF3IjoiUHJvZ3Jlc3NpdmUiLCJkdXJhdGlvbiI6N319fX0sIm90aGVyMiI6eyJmbGljayI6dHJ1ZSwiZmxpY2tfaCI6WzEsMCwifiJdLCJmbGlja19hYSI6eyJwaXRjaF9zcGVlZCI6MTAsInBpdGNoX3ZhbCI6LTQ1LCJwaXRjaCI6IkN1c3RvbSIsImRpc2FibGVycyI6WyJ+Il0sInlhd192YWwiOjAsInlhdyI6IlByb2dyZXNzaXZlIiwieWF3X3NwZWVkIjoxMH0sImRlZmVuc2l2ZSI6ZmFsc2V9LCJob3RrZXlzIjp7InJpZ2h0IjpbMiwwLCJ+Il0sImxlZnQiOlsyLDAsIn4iXSwiZWRnZSI6WzEsMCwifiJdLCJmb3J3YXJkIjpbMiwwLCJ+Il0sImZzIjpbMSwwLCJ+Il0sImZzX2Rpc2FibGVycyI6WyJ+Il19LCJvdGhlciI6eyJhdm9pZF9iYWNrc3RhYiI6dHJ1ZSwiZmxfZGlzYWJsZXIiOlsiTm90IG1vdmluZyIsIn4iXSwibGFkZGVyIjp0cnVlfX0sIkZlYXR1cmVzIjp7ImNvbG9yIjp7InByZWRpY3Rpb24gZXJyb3JfYyI6IiNGRjdEN0RGRiIsImhpdF9jIjoiI0I0RTYxRUZGIiwidW5wcmVkaWN0ZWQgb2NjYXNpb25fYyI6IiNGRjdEN0RGRiIsImRlYXRoX2MiOiIjNjQ2NEZGRkYiLCJzcHJlYWRfYyI6IiNGRkM4MDBGRiIsIj9fYyI6IiNGRjAwMDBGRiJ9LCJ2aWV3bW9kZWwiOnsic2NvcGUiOmZhbHNlLCJmb3YiOjYwLCJ5IjoxMCwieiI6LTEwLCJvbiI6ZmFsc2UsIngiOjEwfSwiYXNwZWN0Ijp7InJhdGlvIjo1OSwib24iOmZhbHNlfSwibWFya2VyIjp7InNpemUiOjUsImV4dHJhIjp0cnVlLCJ0aW1lIjozMCwic3R5bGUiOiJTdHlsZTogQ3Jvc3MiLCJvbiI6dHJ1ZX0sIndhdGVybWFyayI6eyJjdXN0b20iOiIiLCJsb2NrIjoiQm90dG9tLUNlbnRlciIsImNvbG9yIjp7IkJhY2tncm91bmQiOnsicGlja2VyIjoiI0FGQUZGRkI5IiwicHJlc2V0IjoiQmFja2dyb3VuZDogRGVmYXVsdCJ9LCJUZXh0Ijp7InBpY2tlciI6IiNBRkFGRkZCOSIsInByZXNldCI6IlRleHQ6IERlZmF1bHQifX0sImVsZW1lbnRzIjpbIk5pY2tuYW1lIiwiRlBTIiwiUGluZyIsIlRpbWUiLCJ+Il0sIm9uIjp0cnVlLCJ1c2VkIjp0cnVlfSwidHJhY2VyIjp7InRpbWUiOjIwLCJvbiI6dHJ1ZSwiY29sb3IiOnsiQ29sb3IiOnsicGlja2VyIjoiI0ZGRkZGRkM4IiwicHJlc2V0IjoiQ29sb3I6IERlZmF1bHQifX19LCJjb25zb2xlIjp7Im9uIjp0cnVlfSwiaGVscGVyIjp7ImNvbG9yIjp7IkNvbG9yIjp7InBpY2tlciI6IiNGRkZGRkY0QiIsInByZXNldCI6IkNvbG9yOiBEZWZhdWx0In19LCJvbiI6dHJ1ZSwidGhpcmQiOiJUaGlyZHBlcnNvbjogTG9jYWwgUGxheWVyIiwiZmlyc3QiOiJGaXJzdHBlcnNvbjogQ3Jvc3NoYWlyIn0sImFuaW1hdGlvbnMiOnsiZXh0cmEiOlsiTGFuZGluZyBQaXRjaCIsIn4iXSwib24iOnRydWUsImFpciI6IlN0YXRpYyIsImdyb3VuZCI6IkppdHRlciJ9LCJzaGFyZWQiOnsib24iOmZhbHNlLCJib3giOjB9LCJjcm9zc2hhaXIiOnsic2V0dGluZ3MiOnsiRG91YmxlIFRhcCI6eyJvbiI6dHJ1ZSwiY29udGFpbmVyIjp7Im5hbWUiOiIiLCJjb2xvciI6eyJEb3VibGUgVGFwIjp7InBpY2tlciI6IiNGRkZGRkZGRiIsInByZXNldCI6IkRvdWJsZSBUYXA6IERlZmF1bHQifX19fSwiUmlubmVnYW4iOnsib24iOnRydWUsImNvbnRhaW5lciI6eyJuYW1lIjoiIiwiY29sb3IiOnsiUmlubmVnYW4iOnsicGlja2VyIjoiI0ZGRkZGRkZGIiwicHJlc2V0IjoiUmlubmVnYW46IERlZmF1bHQifSwiQWJ5c3MiOnsicGlja2VyIjoiI0ZGRkZGRkZGIiwicHJlc2V0IjoiQWJ5c3M6IERlZmF1bHQifX19fSwiQ29uZGl0aW9ucyI6eyJvbiI6dHJ1ZSwiY29udGFpbmVyIjp7Im5hbWUiOiIiLCJjb2xvciI6eyJDb25kaXRpb25zIjp7InBpY2tlciI6IiNCOUI5RkZGRiIsInByZXNldCI6IkNvbmRpdGlvbnM6IERlZmF1bHQifX19fSwiSGlkZSBTaG90cyI6eyJvbiI6dHJ1ZSwiY29udGFpbmVyIjp7Im5hbWUiOiIiLCJjb2xvciI6eyJIaWRlIFNob3RzIjp7InBpY2tlciI6IiNGRkZGRkZGRiIsInByZXNldCI6IkhpZGUgU2hvdHM6IERlZmF1bHQifX19fSwiUGluZyBTcGlrZSI6eyJvbiI6dHJ1ZSwiY29udGFpbmVyIjp7Im5hbWUiOiIiLCJjb2xvciI6eyJQaW5nIFNwaWtlIjp7InBpY2tlciI6IiNGRkZGRkZGRiIsInByZXNldCI6IlBpbmcgU3Bpa2U6IERlZmF1bHQifX19fSwiU2FmZSBQb2ludHMiOnsib24iOnRydWUsImNvbnRhaW5lciI6eyJuYW1lIjoiIiwiY29sb3IiOnsiU2FmZSBQb2ludHMiOnsicGlja2VyIjoiI0ZGRkZGRkZGIiwicHJlc2V0IjoiU2FmZSBQb2ludHM6IERlZmF1bHQifX19fSwiRnJlZXN0YW5kaW5nIjp7Im9uIjp0cnVlLCJjb250YWluZXIiOnsibmFtZSI6IiIsImNvbG9yIjp7IkZyZWVzdGFuZGluZyI6eyJwaWNrZXIiOiIjRkZGRkZGRkYiLCJwcmVzZXQiOiJGcmVlc3RhbmRpbmc6IERlZmF1bHQifX19fSwiQm9keSBBaW0iOnsib24iOnRydWUsImNvbnRhaW5lciI6eyJuYW1lIjoiIiwiY29sb3IiOnsiQm9keSBBaW0iOnsicGlja2VyIjoiI0ZGRkZGRkZGIiwicHJlc2V0IjoiQm9keSBBaW06IERlZmF1bHQifX19fSwiRmxpY2tpbmciOnsib24iOnRydWUsImNvbnRhaW5lciI6eyJuYW1lIjoiIiwiY29sb3IiOnsiRmxpY2tpbmciOnsicGlja2VyIjoiI0ZGRkZGRkZGIiwicHJlc2V0IjoiRmxpY2tpbmc6IERlZmF1bHQifX19fSwiTWluLiBEYW1hZ2UiOnsib24iOnRydWUsImNvbnRhaW5lciI6eyJuYW1lIjoiIiwiY29sb3IiOnsiTWluLiBEYW1hZ2UiOnsicGlja2VyIjoiI0ZGRkZGRkZGIiwicHJlc2V0IjoiTWluLiBEYW1hZ2U6IERlZmF1bHQifX19fSwiSGl0Y2hhbmNlIjp7Im9uIjp0cnVlLCJjb250YWluZXIiOnsibmFtZSI6IiIsImNvbG9yIjp7IkhpdGNoYW5jZSI6eyJwaWNrZXIiOiIjRkZGRkZGRkYiLCJwcmVzZXQiOiJIaXRjaGFuY2U6IERlZmF1bHQifX19fX0sImJveCI6MCwib24iOnRydWUsInVzZWQiOnRydWV9LCJjbGFudGFnIjp7Im9uIjp0cnVlfSwicXVha2UiOnsidm9sdW1lIjo1MCwiaW1hZ2UiOmZhbHNlLCJvbiI6ZmFsc2V9LCJtYW51YWwiOnsib24iOnRydWUsImNvbG9yIjp7IkNvbG9yIjp7InBpY2tlciI6IiNGRkZGRkZDOCIsInByZXNldCI6IkNvbG9yOiBEZWZhdWx0In19fSwic2NvcGUiOnsiY29sb3IiOnsiQ29sb3IiOnsicGlja2VyIjoiI0ZGRkZGRkM4IiwicHJlc2V0IjoiQ29sb3I6IERlZmF1bHQifX0sImdhcCI6MTAsImRhbGJhZWIyIjpmYWxzZSwic3R5bGUiOiJTdHlsZTogUGx1cyIsImxlbmd0aCI6NTAsIm9uIjp0cnVlLCJkYWxiYWViIjowfSwidHJhc2h0YWxrIjp7ImV2ZW50IjpbIk9uIEtpbGwiLCJPbiBEZWF0aCIsIn4iXSwib24iOnRydWUsInVzZWQiOmZhbHNlfSwiaGl0Y2hhbmNlIjp7ImJveCI6MCwib24iOmZhbHNlLCJzZXR0aW5ncyI6eyJNYWNoaW5lIGd1biI6eyJzY29wZSI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJidXR0b24iOnsiaG90a2V5IjpbMSwwLCJ+Il0sIm9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImFpciI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9fSwiQXV0b3NuaXBlcnMiOnsic2NvcGUiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYnV0dG9uIjp7ImhvdGtleSI6WzEsMCwifiJdLCJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJhaXIiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfX0sIlNNRyI6eyJzY29wZSI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJidXR0b24iOnsiaG90a2V5IjpbMSwwLCJ+Il0sIm9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImFpciI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9fSwiU1NHIDA4Ijp7InNjb3BlIjp7Im9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImJ1dHRvbiI6eyJob3RrZXkiOlsxLDAsIn4iXSwib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYWlyIjp7Im9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH19LCJEZXNlcnQgRWFnbGUiOnsic2NvcGUiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYnV0dG9uIjp7ImhvdGtleSI6WzEsMCwifiJdLCJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJhaXIiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfX0sIlJpZmxlIjp7InNjb3BlIjp7Im9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImJ1dHRvbiI6eyJob3RrZXkiOlsxLDAsIn4iXSwib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYWlyIjp7Im9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH19LCJHbG9iYWwiOnsic2NvcGUiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYnV0dG9uIjp7ImhvdGtleSI6WzEsMCwifiJdLCJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJhaXIiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfX0sIlpldXMiOnsic2NvcGUiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYnV0dG9uIjp7ImhvdGtleSI6WzEsMCwifiJdLCJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJhaXIiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfX0sIlI4IFJldm9sdmVyIjp7InNjb3BlIjp7Im9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImJ1dHRvbiI6eyJob3RrZXkiOlsxLDAsIn4iXSwib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYWlyIjp7Im9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH19LCJQaXN0b2wiOnsic2NvcGUiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfSwiYnV0dG9uIjp7ImhvdGtleSI6WzEsMCwifiJdLCJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJhaXIiOnsib24iOmZhbHNlLCJoaXRjaGFuY2UiOjUwfX0sIkFXUCI6eyJzY29wZSI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJidXR0b24iOnsiaG90a2V5IjpbMSwwLCJ+Il0sIm9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImFpciI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9fSwiU2hvdGd1biI6eyJzY29wZSI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9LCJidXR0b24iOnsiaG90a2V5IjpbMSwwLCJ+Il0sIm9uIjpmYWxzZSwiaGl0Y2hhbmNlIjo1MH0sImFpciI6eyJvbiI6ZmFsc2UsImhpdGNoYW5jZSI6NTB9fX19LCJkYW1hZ2UiOnsiYW5pbWF0aW9uIjoiQW5pbWF0aW9uOiBJbnN0YW50IiwiY29sb3IiOnsiQ29sb3IiOnsicGlja2VyIjoiI0ZGRkZGRkM4IiwicHJlc2V0IjoiQ29sb3I6IERlZmF1bHQifX0sImZvbnQiOiJGb250OiBEZWZhdWx0Iiwib24iOnRydWUsImRpc3BsYXkiOiJEaXNwbGF5OiBBbHdheXMgT24iLCJkcmFnIjp7InkiOjUwMCwieCI6NTAwfX0sImxvZ3MiOnsiY29sb3IiOnsiQmFja2dyb3VuZCI6eyJwaWNrZXIiOiIjMDAwMDAwNjQiLCJwcmVzZXQiOiJCYWNrZ3JvdW5kOiBEZWZhdWx0In19LCJvbiI6dHJ1ZSwidGltZSI6MzAsImRpc3BsYXkiOlsiT24gU2NyZWVuIiwiSW4gQ29uc29sZSIsIn4iXSwidXNlZCI6dHJ1ZX0sInpvb20iOnsic2Vjb25kIjo1MCwidGhpcmQiOjMwLCJtb2RlIjoiTW9kZTogU2luZ2xlIiwic3RhY2siOmZhbHNlLCJidXR0b24iOlsxLDAsIn4iXSwib24iOmZhbHNlLCJmaXJzdCI6MzB9fX0='

    db.db.configs['Local'][1] = {"Default", default_cfg}
    db.configs = {"Default"}

    
    

end

local gradient

do
    gradient = {}
    gradient.animated_gradient_text = function(text, colors, speed, a)
        local output = ""
        local length = #text
        local time_offset = (utils.normalize_yaw(globals.realtime() * speed, 1, 3) * speed) % 1
    
        for i = 1, length do
            
            if text:sub(i, i) == "·" then
                output = output .. string.format("\a%02x%02x%02x%02x", 185, 185, 255, 255) .. text:sub(i, i)
            else
                
                local t = ((i - 1) / (length - 1) + time_offset) % 1
                local color = color.linear_gradient(colors, t)
                color:alpha_modulate(utils.sine_yaw(globals.framecount() / i % 3 * (0.92 - i % 5), 0, 255))
                output = output .. string.format("\a%02x%02x%02x%02x", color.r, color.g, color.b, color.a * a) .. text:sub(i, i)
            end
        end
    
        return output
    end
    
    
    gradient.randomize_colors = function(count)
        local randomized_colors = {}
    
        
        local step = 1 / (count - 1)
    
        for i = 1, count do
            
            local r = math.random(150, 240)
            local g = math.random(150, 200)
            local b = math.random(250, 255)
            local a = math.random(100, 255)
    
            
            local t = (i - 1) * step
    
            
            table.insert(randomized_colors, { color(r, g, b, a), t })
        end
    
        return randomized_colors
    end
    
    gradient.table = gradient.randomize_colors(100)
end

local drag

do
    local is_menu_visible = false
    local is_mouse_held_before_hover = false
    local mouse = vector()

    drag = {}
    drag.windows = {}

    function drag.on_config_load()
        for _, point in pairs(drag.windows) do
            point.position = vector(point.ui_callbacks.x:get()*screen.size.x/1000, point.ui_callbacks.y:get()*screen.size.y/1000)
        end
    end

    function drag.register(position, size, global_name, ins_function, limits, outline)
        local data = {
            size = size,
            is_dragging = false,
            drag_position = vector(),
            is_mouse_held_before_hover = false, 
            global_name = global_name,
            ins_function = ins_function,
            ui_callbacks = {x = position.x, y = position.y},
            limits = limits and {x={min=limits[1], max=limits[2]}, y={min=limits[3],max=limits[4]}} or nil,
            outline = outline == nil and true or outline
        }
        data.position = vector(data.ui_callbacks.x.value/1000*screen.size.x - data.size.x/2, data.ui_callbacks.y.value/1000*screen.size.y - data.size.y/2)
         
        table.insert(drag.windows, data)
        return setmetatable(data, { __index = drag })
    end
    
    
    function drag:limit_positions(table)
        self.position.x = math.max(table and table.x.min or 0, math.min(self.position.x, table and table.x.max or screen.size.x - self.size.x))
        self.position.y = math.max(table and table.y.min or 0, math.min(self.position.y, table and table.y.max or screen.size.y - self.size.y))
    end
    
    function drag:is_in_area(mouse_position)
        return mouse_position.x >= self.position.x and mouse_position.x <= self.position.x + self.size.x and 
               mouse_position.y >= self.position.y and mouse_position.y <= self.position.y + self.size.y
    end
    
    function drag:update(...)
        if is_menu_visible then
            if self.outline then
                utils.rectangle_outline(self.position.x, self.position.y, self.size.x, self.size.y, 255, 255, 255, 100)
            end
            local is_in_area = self:is_in_area(mouse)
            local is_key_pressed = client.key_state(0x01)
    
            if is_in_area and client.key_state(0x02) then
                self.position.x = (screen.size.x - self.size.x) / 2
                self.ui_callbacks.x:set(math.floor(self.position.x / screen.size.x * 1000))
            end
    
            if is_key_pressed and not self.is_dragging and not is_in_area then
                self.is_mouse_held_before_hover = true
            end
    
            if (is_in_area or self.is_dragging) and is_key_pressed and not self.is_mouse_held_before_hover then
                if not self.is_dragging then
                    self.is_dragging = true
                    self.drag_position = mouse - self.position
                else
                    self.position = mouse - self.drag_position
                    self:limit_positions(self.limits)
                    self.ui_callbacks.x:set(math.floor(self.position.x/screen.size.x*1000))
                    self.ui_callbacks.y:set(math.floor(self.position.y/screen.size.y*1000))
                end
            elseif not is_key_pressed then
                self.is_dragging = false
                self.drag_position = vector()
                self.is_mouse_held_before_hover = false
            end
        end
        self.ins_function(self, ...)
    end
    
    local function block(cmd)
        cmd.in_attack = false
        cmd.in_attack2 = false
    end
    
    local function mouse_input()
        height = vector(renderer.measure_text('d', '1')).y
        is_menu_visible = ui.is_menu_open()
        if is_menu_visible then
            mouse = vector(ui.mouse_position())
            local is_key_pressed = client.key_state(0x01)
            local in_area = false
            if is_menu_visible then
                for _, window in pairs(drag.windows) do
                    if window.is_dragging or window:is_in_area(mouse) then
                        in_area = true
                        break
                    end
                end
            end
            
            if in_area then
                client.set_event_callback("setup_command", block)
            else
                client.unset_event_callback("setup_command", block)
            end

            
            if not is_key_pressed then
                is_mouse_held_before_hover = false
            end
            
            return not in_area
        end
    end
    
    client.set_event_callback("paint", mouse_input)
end 

local menu

do
    menu = {}

    local hide_menu

    do
        hide_menu = function()
            for _, group in pairs(refs) do
                for _, ref in pairs(group) do
                    ref:set_visible(false)
                end
            end
            if menu.Antiaims and menu.Antiaims.hotkeys then
                for _, ref in pairs(menu.Antiaims.hotkeys) do
                    ref:set_visible(false)
                end
            end
        end
        client.set_event_callback("paint_ui", hide_menu)
    end

    local tabs

    do
        tabs = {
            aa = pui.group("AA", "Anti-aimbot angles"),
            fl = pui.group("AA", "Fake lag"),
            other = pui.group("AA", "Other")
        }
    end

    local tab = tabs.fl:combobox("\v lait.lua  •  AA builder", {"Home", "Antiaims", "Defensive", "AimUtils", "Misc"}, false)
    local author_label = tabs.fl:label("\aA8A8A8FFby @issuesocial")
    local tab_label = tabs.fl:label("\a707070FF━━━━━━━━━━━━━━━━━━━━━━━━━━")

    local setup = tabs.aa:combobox("Builder section", {"None"}, false)
    setup:set_visible(false)

    local Home = {} do
        local types = {"Local", "Cloud"}

        local aa

        do
            aa = {}

            aa.config_label = tabs.aa:label("\vConfig System")
            aa.divider = tabs.aa:label("\a373737FF‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾")
            aa.type = tabs.aa:combobox("\n", types, nil, false)
            aa.type:set_enabled(false)
            aa.sort = tabs.aa:combobox("\n", {"Sort by: Last Update", "Sort by: First Created"}, nil, false)
                :depend({aa.type, 'Cloud'})

            aa.box = tabs.aa:listbox("Config system", db.configs, nil, false)

            aa.selected_label = tabs.aa:label("Selected - \vDefault")
            aa.load = tabs.aa:button("Load")
            aa.loadaa = tabs.aa:button("Load AA")

            aa.save = tabs.aa:button("Save")
                :depend({aa.type, 'Local'}, {aa.box, 0, true})
            aa.export = tabs.aa:button("Export")
                :depend({aa.type, 'Local'}, {aa.box, 0, true})
            aa.delete = tabs.aa:button("\aFF0000FFDelete")
                :depend({aa.type, 'Local'}, {aa.box, 0, true})

            
            
            
            aa.box:set_callback(function(self)
                local table = {}
                if aa.type.value == 'Cloud' then
                    for i=1, #db.configs['Cloud'] do
                        table[i] = i == 1 and db.configs['Cloud'][1] or pui.format('\r[\v'..db.configs.authors[i - 1]..'\r] ~ '.. (i == self.value + 1 and '\v' or '') .. db.configs['Cloud'][i])
                    end
                else
                    table = db.configs
                end
                self:update(table)
                aa.selected_label:set("Selected - \v"..table[self.value + 1])
                client.exec('playvol buttons\\lightswitch2 0.5')
            end, true)

            Home.aa = aa
        end

        local fl

        do
            local session = 0
            fl = {
                a = tabs.fl:label("\n123"),
                played = tabs.fl:label("Total Playtime: \v" .. string.format(db.db.data.time < 3600 and "%.2f" or "%.0f", db.db.data.time / 3600) .. " hours"),
                session = tabs.fl:label("Current Session: \v"..session),
                loaded = tabs.fl:label("Times Loaded: \v"..db.db.data.loaded),
                killed = tabs.fl:label("Times Killed: \v"..db.db.data.killed),
            }
            local update_session = function() end
            update_session = function()
                session = globals.realtime() - db.loaded
                fl.played:set("Total Playtime: \v" .. string.format(db.db.data.time < 3600 and "%.2f" or "%.0f", db.db.data.time / 3600) .. " hours")
                fl.session:set("Session time: \v"..math.floor(session)..' sec')
                fl.killed:set("Times Killed: \v"..db.db.data.killed)
                client.delay_call(1, update_session)
            end update_session()

            Home.fl = fl
        end

        local other

        do
            other = {
                Local = {
                    autoload = tabs.other:checkbox("Autoload last config", nil, false),
                    autoload_save = tabs.other:multiselect("Save config on", {"Load", "Save", "Shutdown"}, nil, false),
                    label_cfg_name = tabs.other:label("\vConfig Name"),
                    name = tabs.other:textbox("Config name", nil, false),
                    create = tabs.other:button("Create & Save"),
                    import = tabs.other:button("Import & Load")
                },


                Cloud = {
                    selected = tabs.other:combobox("\vSelect Config", db.configs, nil, false),
                    upload = tabs.other:button("\vUpload to Cloud"),
                    
                },

                
                
            }
            other.Local.autoload:set(db.db.last.on)
            other.Local.autoload:set_callback(function(self)
                db.db.last.on = self.value
                db.save()
            end)
            other.Local.autoload_save:set(db.db.last.save or {})
            other.Local.autoload_save:depend({other.Local.autoload, true})
            other.Local.autoload_save:set_callback(function(self)
                db.db.last.save = self.value
                db.save()
            end)

            for _, name in pairs(types) do
                for _, el in pairs(other[name]) do
                    el:depend({Home.aa.type, name})
                end
            end

            Home.other = other
        end

        menu.Home = Home
    end

    local Antiaims = {} do

        local settings = {} do
            settings.cond = tabs.fl:combobox('\v.✦ ݁˖ lait.lua builder', condition_list, nil, false)
            settings.page = tabs.fl:combobox('\aB8B8B8FF.✦ ݁˖ module', {"Base", "Jitter", "Delay Jitter", "Body Yaw"}, nil, false)
            settings.brand = tabs.fl:label('by @issuesocial   |   clan: @stalkers')
            settings.brand_speed = tabs.fl:slider('Label flow speed', 1, 100, 42, true, '%', 1)
            settings.brand_glow = tabs.fl:slider('Label glow', 25, 255, 220, true, '', 1)

            Antiaims.settings = settings
        end

        local other = {} do
            other.header = tabs.other:label("\aA8A8A8FFlait.lua  /  AA utilities")
            other.avoid_backstab = tabs.other:checkbox('.✦ ݁˖ Avoid Backstab')
            other.freestanding = tabs.other:hotkey('.✦ ݁˖ Freestanding')
            Antiaims.other = other
        end

        local hotkeys = {} do
            hotkeys.space = tabs.aa:label('\nlabel3')
            hotkeys.edge = tabs.aa:hotkey('Edge Yaw')
            hotkeys.fs = tabs.aa:hotkey('Freestanding')
            hotkeys.fs_disablers = tabs.aa:multiselect("Disablers \nFS", {"Yaw Jitter", "Body Yaw"})
            hotkeys.space1 = tabs.aa:label('\nlabel2')
            hotkeys.left = tabs.aa:hotkey('Manual \v<\r Left')
            hotkeys.right = tabs.aa:hotkey('Manual \v>\r Right')
            hotkeys.forward = tabs.aa:hotkey('Manual \v^\r Forward')
            hotkeys.space2 = tabs.aa:label('\nlabel2')
            for _, ref in pairs(hotkeys) do
                ref:set_visible(false)
            end

            Antiaims.hotkeys = hotkeys
        end

        local t1,t2,t3 = {}, {}, {}
        for i=-180, 180 do
            t1[i] = i..' max'
        end
        for i=-180, 180 do
            t2[i] = i..' min'
        end
        for i=0, 50 do
            t3[i] = i*.1 ..' °/s'
        end

        local max_angle = 180

        local builder = {} do
            local xd2 = {table.unpack(condition_list)}
            table.remove(xd2, 1)
            table.remove(xd2, 10)
            for i, name in pairs(condition_list) do
                builder[name] = {}

                pui.macros.x = '\n'..name


                builder[name].enabled = (name ~= condition_list[1] and name ~= condition_list[10]) and tabs.aa:checkbox("Enabled - \v"..name) or nil
                builder[name].conditions = name == condition_list[11] and tabs.aa:multiselect("Conditions", (xd2)) or nil
                builder[name].weapons = name == condition_list[11] and tabs.aa:multiselect("\nWeapons", {
                    "Knife", 
                    "Zeus", 
                    "Height Advantage"
                }) or nil
                builder[name].label_en = tabs.aa:label("\aC8C8C8FF.✦ ݁˖ BASE YAW")
                builder[name].yaw = {
                    base = tabs.aa:combobox(".✦ ݁˖ Base mode", (name == condition_list[10] and {"Local view", "At targets"} or {"At targets", "Local view"})),
                    global = name ~= condition_list[10] and tabs.aa:slider(".✦ ݁˖ Base angle\f<x>", -max_angle, max_angle, 0, true, '°') or nil,
                    left = name ~= condition_list[10] and tabs.aa:slider(".✦ ݁˖ Left angle\f<x>", -max_angle, max_angle, 0, true, '°') or nil,
                    right = name ~= condition_list[10] and tabs.aa:slider("\n.✦ ݁˖ Right angle\f<x>", -max_angle, max_angle, 0, true, '°') or nil,
                }
                builder[name].label_yaw = tabs.aa:label("\a707070FF────────────────────────")

                builder[name].section_jitter = tabs.aa:label("\aA8A8A8FF.✦ ݁˖ JITTER")
                builder[name].jitter = {
                    type = tabs.aa:combobox(".✦ ݁˖ Jitter type\f<x>", {"Off", "Offset", "Center", "Random", "3-Way", "5-Way"}),
                    left = tabs.aa:slider("⇐\f<x>", -max_angle, max_angle, -25, true, '°'),
                    right = tabs.aa:slider("⇒\f<x>", -max_angle, max_angle, 25, true, '°'),
                    random = tabs.aa:slider("Jitter randomize\f<x>", 0, 90, 0, true, '°', 1),
                    ways = (function()
                        local values = {}
                        for index = 1, 5 do
                            values[index] = tabs.aa:slider("Jitter way " .. index .. "\f<x>", -max_angle, max_angle, 0, true, '°')
                        end
                        return values
                    end)()
                }
                builder[name].jitter.left:depend({builder[name].jitter.type, 'Off', true})
                builder[name].jitter.right:depend({builder[name].jitter.type, 'Off', true})
                builder[name].jitter.random:depend({builder[name].jitter.type, 'Off', '3-Way', '5-Way', true})
                for index = 1, 5 do
                    builder[name].jitter.ways[index]:depend({builder[name].jitter.type, function()
                        return (index <= 3 and builder[name].jitter.type.value == '3-Way') or builder[name].jitter.type.value == '5-Way'
                    end})
                end

                builder[name].section_delay = tabs.aa:label("\aC8C8C8FF.✦ ݁˖ DELAY JITTER")
                builder[name].delay_jitter = {
                    enabled = tabs.aa:checkbox(".✦ ݁˖ Enable Delay Jitter\f<x>"),
                    left = tabs.aa:slider("⇐\f<x>", -max_angle, max_angle, -60, true, '°'),
                    right = tabs.aa:slider("⇒\f<x>", -max_angle, max_angle, 60, true, '°'),
                    speed = tabs.aa:slider("⌛︎\f<x>", 1, 32, 4, true, 't', 1),
                    ticket_randomizer = tabs.aa:checkbox(".✦ ݁˖ Angle Redictor\f<x>"),
                    random_ticks = tabs.aa:slider("∠\f<x>", 0, 16, 0, true, 't', 1, {[0] = 'Off'})
                }
                builder[name].delay_jitter.left:depend({builder[name].delay_jitter.enabled, true})
                builder[name].delay_jitter.right:depend({builder[name].delay_jitter.enabled, true})
                builder[name].delay_jitter.speed:depend({builder[name].delay_jitter.enabled, true})
                builder[name].delay_jitter.ticket_randomizer:depend({builder[name].delay_jitter.enabled, true})
                builder[name].delay_jitter.random_ticks:depend({builder[name].delay_jitter.enabled, true}, {builder[name].delay_jitter.ticket_randomizer, true})

                builder[name].section_body = tabs.aa:label("\aA8A8A8FF.✦ ݁˖ BODY YAW")
                builder[name].body = {
                    mode = tabs.aa:combobox(".✦ ݁˖ Body yaw\f<x>", {"Off", "Static", "Opposite", "Jitter"}),
                    side = tabs.aa:slider("Body side\f<x>", 0, 1, 0, true, nil, 1, {[0] = "Left", [1] = "Right"}),
                    use_delay = tabs.aa:checkbox("Body uses delay jitter\f<x>")
                }
                builder[name].body.side:depend({builder[name].body.mode, 'Static'})
                builder[name].body.use_delay:depend({builder[name].body.mode, 'Jitter'})
                builder[name].label_def = tabs.aa:label("\nlait builder divider")
                builder[name].export = tabs.aa:button("Export \v"..name)
                builder[name].import = tabs.aa:button("Import \v"..name)
                builder[name].export:set_callback(function(self)
                    local config = pui.setup(builder[name])

                    clipboard.set(base64.encode( json.stringify(config:save()) ))
                    client.exec('playvol buttons\\button18 0.5')
                    utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ Exported condition \f<ez>" .. name))
                end)
                builder[name].import:set_callback(function(self)
                    local config = pui.setup(builder[name])

                    config:load(json.parse(base64.decode(clipboard.get())))
                    client.exec('playvol buttons\\button17 0.5')
                    utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ Imported config for \f<ez>" .. name ..'\f<r> condition'))
                end)
                local bind_page = function(page, controls)
                    pui.traverse(controls, function(control)
                        control:depend({settings.page, page})
                    end)
                end
                bind_page('Base', {builder[name].enabled, builder[name].conditions, builder[name].weapons, builder[name].label_en, builder[name].yaw, builder[name].label_yaw, builder[name].label_def, builder[name].export, builder[name].import})
                bind_page('Jitter', {builder[name].section_jitter, builder[name].jitter})
                bind_page('Delay Jitter', {builder[name].section_delay, builder[name].delay_jitter})
                bind_page('Body Yaw', {builder[name].section_body, builder[name].body})
            end

            pui.traverse(builder, function(element, path)
                element:depend({settings.cond, path[1]})
                if path[1] ~= condition_list[1] and path[1] ~= condition_list[10] and path[2] ~= 'enabled' then
                    element:depend({builder[path[1]].enabled, true})
                end
            end)

            Antiaims.builder = builder
        end

        menu.Antiaims = Antiaims
    end

    local Defensive = {} do
        Defensive.title = tabs.aa:label("\aC8C8C8FF.✦ ݁˖ DEFENSIVE")
        Defensive.state = tabs.aa:combobox(".✦ ݁˖ Defensive state", condition_list, nil, false)
        Defensive.master = tabs.aa:checkbox(".✦ ݁˖ Enable Defensive")
        Defensive.builder = {}

        local pitch_modes = {"Off", "Switch ticks", "Jitter", "Slowspin", "Spin", "Fastspin", "3way"}
        local yaw_modes = {"Off", "Switch ticks", "Jitter", "Slowspin", "Spin", "Fastspin", "3way"}
        for _, state_name in ipairs(condition_list) do
            local profile = {}
            profile.header = tabs.aa:label("\aB8B8B8FF.✦ ݁˖ " .. state_name)
            profile.enabled = tabs.aa:checkbox(".✦ ݁˖ State enabled\v" .. state_name)
            profile.pitch = tabs.aa:combobox(".✦ ݁˖ Pitch mode\v" .. state_name, pitch_modes)
            profile.yaw = tabs.aa:combobox(".✦ ݁˖ Yaw mode\v" .. state_name, yaw_modes)
            profile.tick_mode = tabs.aa:combobox(".✦ ݁˖ Tick mode\v" .. state_name, {"Manual", "Auto"})
            profile.manual_ticks = tabs.aa:slider("∠\v" .. state_name, 2, 30, 6, true, 't', 1)
            profile.auto_floor = tabs.aa:slider(".✦ ݁˖ Auto min\v" .. state_name, 2, 30, 4, true, 't', 1)
            profile.auto_ceiling = tabs.aa:slider(".✦ ݁˖ Auto max\v" .. state_name, 2, 30, 18, true, 't', 1)
            profile.switch_strength = tabs.aa:slider(".✦ ݁˖ Switch strength\v" .. state_name, 0, 180, 90, true, '°', 1)
            profile.jitter_strength = tabs.aa:slider(".✦ ݁˖ Jitter strength\v" .. state_name, 0, 180, 60, true, '°', 1)
            profile.spin_speed = tabs.aa:slider(".✦ ݁˖ Spin speed\v" .. state_name, 1, 64, 16, true, '°', 1)
            profile.three_a = tabs.aa:slider("⇐\v" .. state_name, -180, 180, -90, true, '°')
            profile.three_b = tabs.aa:slider("⌁\v" .. state_name, -180, 180, 0, true, '°')
            profile.three_c = tabs.aa:slider("⇒\v" .. state_name, -180, 180, 90, true, '°')
            profile.predict_bias = tabs.aa:slider(".✦ ݁˖ Predictor bias\v" .. state_name, -90, 90, 0, true, '°')
            profile.packet_window = tabs.aa:slider(".✦ ݁˖ Packet window\v" .. state_name, 2, 30, 8, true, 't', 1)
            profile.force = tabs.aa:checkbox(".✦ ݁˖ Force Defensive\v" .. state_name)
            profile.force_cycle = tabs.aa:slider(".✦ ݁˖ Force cycle\v" .. state_name, 2, 30, 7, true, 't', 1)
            profile.force_cycle:depend({profile.force, true})
            profile.enabled:depend({Defensive.master, true})
            for _, control in pairs(profile) do
                if control ~= profile.header and control ~= profile.enabled then
                    control:depend({Defensive.master, true}, {profile.enabled, true})
                end
            end
            profile.manual_ticks:depend({profile.tick_mode, 'Manual'})
            profile.auto_floor:depend({profile.tick_mode, 'Auto'})
            profile.auto_ceiling:depend({profile.tick_mode, 'Auto'})
            profile.spin_speed:depend({profile.yaw, 'Slowspin', 'Spin', 'Fastspin'})
            profile.switch_strength:depend({profile.yaw, 'Switch ticks'})
            profile.jitter_strength:depend({profile.yaw, 'Jitter'})
            profile.three_a:depend({profile.yaw, '3way'})
            profile.three_b:depend({profile.yaw, '3way'})
            profile.three_c:depend({profile.yaw, '3way'})
            Defensive.builder[state_name] = profile
        end
        pui.traverse(Defensive.builder, function(element, path)
            element:depend({Defensive.state, path[1]})
        end)
        menu.Defensive = Defensive
    end

    local Misc = {} do
        Misc.title = tabs.other:label("\aC8C8C8FF.✦ ݁˖ MISC")
        Misc.clantag = tabs.other:checkbox(".✦ ݁˖ Clantag")
        Misc.note = tabs.other:label("\a7A7A7FFббюджета не хватило на миски")

        local previous_tag = nil
        Misc.clantag:set_event('paint', function()
            local tag = Misc.clantag.value and '@stalkers' or ''
            if tag ~= previous_tag then
                client.set_clan_tag(tag)
                previous_tag = tag
            end
        end)
        Misc.clantag:set_callback(function(self)
            refs2.tag:set_enabled(not self.value)
            if not self.value then
                refs2.tag:override()
                client.set_clan_tag('')
            else
                refs2.tag:override(false)
            end
        end)
        menu.Misc = Misc
    end

    local AimUtils = {} do
        AimUtils.title = tabs.aa:label("\aC8C8C8FF.✦ ݁˖ AIMUTILS")
        AimUtils.lagcomp = tabs.aa:checkbox(".✦ ݁˖ Lagcompensation Peek")
        AimUtils.bruteforce = tabs.aa:checkbox(".✦ ݁˖ BruteForce all")
        AimUtils.defensive_fix = tabs.aa:checkbox(".✦ ݁˖ Defensive fix")
        AimUtils.full_logs = tabs.aa:checkbox(".✦ ݁˖ Hit/Miss logs")
        AimUtils.resolver_title = tabs.aa:label("\aC8C8C8FF.✦ ݁˖ CUSTOM RESOLVER")
        AimUtils.resolver_predictor = tabs.aa:checkbox(".✦ ݁˖ Resolver predictor")
        AimUtils.center_jitter = tabs.aa:checkbox(".✦ ݁˖ Center jitter scan")
        AimUtils.body_yaw_tracker = tabs.aa:checkbox(".✦ ݁˖ Body yaw tracker")
        AimUtils.resolver = {}
        local resolver_names = {
            "Adaptive resolve", "Jitter trace", "Delta scan", "Desync probe", "Static fallback",
            "Air correction", "Moving correction", "Dormant cleanup", "Head protect", "Body priority"
        }
        for index, resolver_name in ipairs(resolver_names) do
            AimUtils.resolver[index] = tabs.aa:checkbox(".✦ ݁˖ " .. resolver_name)
        end
        menu.AimUtils = AimUtils
    end

    client.set_event_callback('post_config_load', function()
        setup:set("None")
    end)

    pui.traverse(menu, function(element, path)
        element:depend({tab, path[1]})
        if path[3] == 'color' then goto skip end
        ::skip::
    end)
end

local Config

do
    Config = pui.setup(menu)

    local update_box = function()
        db.configs = {}
        for i, cfgs in pairs(db.db.configs[menu.Home.aa.type.value]) do
            table.insert(db.configs, pui.format('[\v'..i..'\r] ' .. cfgs[1])) 
        end
        menu.Home.aa.box:update(db.configs)
    end update_box()

    local create_config = function(name, cfg)
        name = cfg and name or menu.Home.other.Local.name:get()
        if #name >= 1 then
            table.insert(db.db.configs['Local'], {name, cfg or base64.encode(json.stringify(Config:save())) } )
            db.save()
            menu.Home.other.Local.name:set('')
            utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ \f<ez>"..(cfg and 'Imported' or 'Created').." \f<r>config \f<ez>" .. name))
        end
        update_box()
        menu.Home.aa.box:set(#db.db.configs['Local'] - 1)
    end
    menu.Home.other.Local.create:set_callback(create_config)

    local get_config = function()
        local t = db.db.configs['Local'][menu.Home.aa.box.value + 1]
        return t[1], t[2]
    end

    menu.Home.aa.delete:set_callback(function()
        local val = menu.Home.aa.box:get()
        utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ \f<ez>Deleted \f<r>config \f<ez>" .. get_config(val)))

        client.exec('playvol buttons\\button16 0.5')
        table.remove(db.db.configs['Local'], val + 1)
        menu.Home.aa.box:set(0)
        db.save()
        update_box()
    end)

    menu.Home.aa.save:set_callback(function()
        local cfg = base64.encode( json.stringify(Config:save()) )
        db.db.configs['Local'][menu.Home.aa.box.value + 1][2] = cfg
        if menu.Home.other.Local.autoload_save:get("Save") then
            db.db.last.cfg = cfg
        end
        utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ \f<ez>Updated \f<r>config \f<ez> ".. get_config()))

        client.exec('playvol buttons\\button16 0.5')
        db.save()
    end)

    menu.Home.aa.export:set_callback(function()
        local name, cfg = get_config()
        local text = string.format('lait.lua::%s::%s', name, cfg)
        client.exec('playvol buttons\\button18 0.5')
        clipboard.set(text)
        utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ \f<ez>Exported \f<r>config \f<ez>" .. name))

    end)
    
    local load_config = function(self, cfg)
        local name, config = get_config()
        local decrypted = json.parse( base64.decode(config) )
        Config:load(decrypted, self.name == "Load AA" and "Antiaims" or nil)
        drag.on_config_load()
        utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ \f<ez>Loaded"..(self.name == "Load AA" and " antiaim" or '').." \f<r>config \f<ez>" .. name))
        client.exec('playvol buttons\\button17 0.5')
        if menu.Home.other.Local.autoload_save:get("Load") then
            db.db.last.cfg = base64.encode( json.stringify(Config:save()) )
        end
        db.save()
    end

    menu.Home.other['Local'].import:set_callback(function()
        local text = clipboard.get()
        local name, config = text:match("lait.lua::([%s%S]+)::([%s%S]+)")
        if not name or not config then return end
        create_config(name,config)
        load_config(menu.Home.aa.load)
    end)
    
    menu.Home.aa.load:set_callback(load_config)
    menu.Home.aa.loadaa:set_callback(load_config)
    if db.db.last.on and db.db.last.cfg then
        local decrypted = json.parse( base64.decode(db.db.last.cfg) )
        Config:load(decrypted)
        utils.printc(pui.format("\f<r>[\f<ez>lait.lua\f<r>] ~ \f<ez>Loaded \f<r>last saved config"))
        
        client.exec('playvol buttons\\button17 0.5')
    end

    defer(function()
        if db.db.last.on and menu.Home.other.Local.autoload_save:get("Shutdown") then
            db.db.last.cfg = base64.encode( json.stringify(Config:save()) )
            db.save()
        end
    end)
end

local lp

do
    lp = {}
    lp.state = "Standing"
    lp.manual = nil
    lp.in_score = false
    lp.scoped = false
    lp.zoom = 0
    lp.entity = nil
    
    lp.weapon = nil
    lp.flicking = false
    lp.exploit = ''

    lp.on_ground = false
    lp.moving = false
    lp.crouch = false

    local height_advantage = function()
        local origin = vector(entity.get_origin(lp.entity))
        local threat = client.current_threat()
        if not threat then return false end
        local threat_origin = vector(entity.get_origin(threat))
        local height_to_threat = origin.z-threat_origin.z
        return height_to_threat > 50
    end

    local update_state = function(e)
        lp.flicking = false
        lp.exploit = ''
        lp.entity = entity.get_local_player()
        

        local flags = entity.get_prop(lp.entity, "m_fFlags")
        local velocity = vector(entity.get_prop(lp.entity, "m_vecVelocity"))
    
        lp.on_ground = bit.band(flags, 1) ~= 0 and e.in_jump == 0
        lp.crouch = entity.get_prop(lp.entity, "m_flDuckAmount") > 0.9
        lp.moving = math.sqrt((velocity.x * velocity.x) + (velocity.y * velocity.y) + (velocity.z * velocity.z)) > 5

        lp.in_score = e.in_score == 1
        lp.scoped = entity.get_prop(lp.entity, 'm_bIsScoped') == 1
        lp.weapon = entity.get_player_weapon(lp.entity)
        lp.zoom = lp.weapon and entity.get_prop(lp.weapon, 'm_zoomLevel') or 0

        local state = (function()
            if lp.manual then return condition_list[10] end
            if menu.Antiaims.builder[condition_list[12]].enabled:get() and #entity.get_players(true) == 0 then return condition_list[12] end
            if not (refs2.dt.value and refs2.dt.hotkey:get())
            and not (refs.other.osaa.value and refs.other.osaa.hotkey:get())
            and refs.fl.enabled.value and refs.fl.enabled.hotkey:get() then return condition_list[9] end
            if lp.on_ground then
                if lp.crouch then return lp.moving and condition_list[6] or condition_list[5]
                else if lp.moving then 
                    return e.in_speed == 1 and condition_list[4] or condition_list[3]
                    else return condition_list[2] end 
                end
            else return lp.crouch and condition_list[8] or condition_list[7]
            end
        end)()
        
        local csgoweapon = csgo_weapons(lp.weapon)
        local safehead
        if csgoweapon and menu.Antiaims.builder[condition_list[11]].conditions:get(state) then
            local work = (
                csgoweapon.is_knife and menu.Antiaims.builder[condition_list[11]].weapons:get("Knife") or 
                csgoweapon.is_taser and menu.Antiaims.builder[condition_list[11]].weapons:get("Zeus") or
                menu.Antiaims.builder[condition_list[11]].weapons:get("Height Advantage") and height_advantage()
            )
            safehead = work and condition_list[11] or false
        end
        lp.state = safehead or state
    end
    client.set_event_callback('setup_command', update_state)
    client.set_event_callback("level_init", function()
        lp.entity = nil
    end)
end


local manuals


do
    manuals = {
        keys = {
            [menu.Antiaims.hotkeys.forward] = 'Forward',
            [menu.Antiaims.hotkeys.left] = 'Left',
            [menu.Antiaims.hotkeys.right] = 'Right',
        },
        yaw = {Forward = 180, Left = -90, Right = 90}
    }
    local state = {}
    client.set_event_callback('paint', function()
        for key, direction in pairs(manuals.keys) do
            local active, mode = key:get()
            if active ~= state[direction] then
                state[direction] = active
                if mode == 1 then
                    lp.manual = active and direction or nil
                elseif mode == 2 then
                    lp.manual = lp.manual == direction and nil or direction
                end
            end
        end
    end)
end

local resolver_log_cache = {}

local entity_layer_resolver

do
    local resolver = {
        records = {},
        profiles = {
    [1] = {
        id = 1,
        name = "baseline",
        layer = 1,
        priority = 16,
        miss_budget = 3,
        retry_window = 3,
        break_limit = 6,
        angles = {-9, 13, 0, 57, 20, 53, 30, 56, -49, 58, 1, -16, -30, 51, 25, -41, -55, 19, 52, -11, 15, -33, -56, 58, 9, -49, 49, 16, -49, -49, -56, -27},
        timing = {9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4},
        weights = {95, 44, 25, 62, 35, 68, 41, 42, 71, 20, 5, 46, 27, 92, 89, 26, 27, 60, 5, 74, 59, 12, 97, 30},
        route = {7, 6, 7, 3, 8, 6, 8, 7, 8, 6, 3, 9, 7, 3, 1, 5, 1, 7},
        feedback = {
            hit = 6,
            miss = 8,
            reset = 10,
            lock = 12
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [2] = {
        id = 2,
        name = "micro_jitter",
        layer = 2,
        priority = 29,
        miss_budget = 4,
        retry_window = 4,
        break_limit = 9,
        angles = {-16, 24, 0, -8, -8, 30, 24, -58, -26, -52, -30, 31, 15, 8, 55, 25, 52, -6, -4, 9, 6, 34, -32, 15, -41, -32, 30, 29, -55, 37, -53, -2},
        timing = {16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7},
        weights = {94, 67, 40, 89, 90, 59, 76, 25, 98, 19, 32, 49, 78, 23, 36, 61, 94, 63, 80, 1, 90, 63, 8, 85},
        route = {3, 1, 5, 6, 5, 1, 8, 3, 1, 1, 2, 3, 7, 1, 2, 2, 8, 1},
        feedback = {
            hit = 11,
            miss = 2,
            reset = 2,
            lock = 4
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [3] = {
        id = 3,
        name = "wide_jitter",
        layer = 3,
        priority = 42,
        miss_budget = 5,
        retry_window = 5,
        break_limit = 12,
        angles = {-23, 35, 0, 55, -36, 18, 7, 51, -3, -45, 45, -28, 49, -24, -32, -26, 53, -31, 57, 18, -3, -27, -19, -28, 26, -4, 11, 31, 45, -5, -39, 23},
        timing = {7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10},
        weights = {41, 90, 7, 64, 45, 50, 11, 8, 73, 18, 11, 52, 77, 54, 83, 48, 61, 66, 55, 76, 21, 66, 71, 40},
        route = {6, 3, 5, 2, 4, 7, 8, 6, 1, 5, 1, 4, 7, 8, 3, 8, 6, 4},
        feedback = {
            hit = 5,
            miss = 9,
            reset = 11,
            lock = 15
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [4] = {
        id = 4,
        name = "left_bias",
        layer = 4,
        priority = 55,
        miss_budget = 6,
        retry_window = 6,
        break_limit = 15,
        angles = {-30, 46, 0, 1, 42, -5, 1, 54, 31, -38, 14, 19, -23, 50, 9, 29, 54, -56, 1, 38, -23, 29, 5, 35, -24, 24, 3, 33, 39, -47, -25, 48},
        timing = {14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13},
        weights = {40, 65, 22, 91, 48, 41, 98, 91, 100, 69, 38, 55, 76, 85, 30, 35, 28, 69, 82, 51, 4, 17, 82, 95},
        route = {9, 7, 3, 5, 1, 2, 1, 2, 3, 9, 7, 7, 7, 6, 4, 5, 4, 9},
        feedback = {
            hit = 10,
            miss = 3,
            reset = 3,
            lock = 7
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [5] = {
        id = 5,
        name = "right_bias",
        layer = 5,
        priority = 68,
        miss_budget = 7,
        retry_window = 7,
        break_limit = 18,
        angles = {-37, 57, 0, 53, 14, -28, -16, 57, 54, -31, -28, -51, 22, 7, 39, -22, 44, 25, -55, 47, -32, -21, 29, -8, 43, 52, -16, 35, 22, 39, -22, -44},
        timing = {5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16},
        weights = {87, 88, 37, 66, 3, 32, 33, 74, 27, 68, 17, 58, 27, 16, 77, 70, 43, 24, 57, 78, 35, 68, 93, 2},
        route = {5, 2, 1, 8, 7, 8, 1, 7, 5, 6, 6, 1, 7, 4, 5, 2, 2, 3},
        feedback = {
            hit = 4,
            miss = 10,
            reset = 12,
            lock = 18
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [6] = {
        id = 6,
        name = "static_break",
        layer = 6,
        priority = 81,
        miss_budget = 2,
        retry_window = 8,
        break_limit = 21,
        angles = {-44, 10, 0, -1, -14, -40, -33, -57, -40, -24, 47, -4, -50, -36, -48, 44, 45, 0, 6, -50, -41, 35, 53, -51, -7, -48, -35, 48, 16, -3, -8, -19},
        timing = {12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3},
        weights = {86, 11, 4, 93, 58, 23, 68, 57, 54, 19, 44, 61, 26, 47, 24, 57, 10, 27, 32, 53, 18, 71, 4, 57},
        route = {8, 6, 8, 4, 6, 3, 1, 1, 7, 1, 5, 4, 5, 2, 6, 8, 9, 6},
        feedback = {
            hit = 9,
            miss = 4,
            reset = 4,
            lock = 10
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = false
        }
    },
    [7] = {
        id = 7,
        name = "moving_trace",
        layer = 7,
        priority = 94,
        miss_budget = 3,
        retry_window = 9,
        break_limit = 24,
        angles = {-51, 21, 0, -55, -42, 54, -39, -54, -17, -17, 16, 54, -5, 38, -7, -7, 35, -25, -50, -30, 56, -26, -40, 23, -57, -20, -54, 50, 10, -34, -5, 6},
        timing = {3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6},
        weights = {33, 34, 19, 68, 13, 14, 55, 40, 81, 18, 23, 64, 25, 78, 71, 92, 77, 30, 59, 28, 49, 22, 15, 12},
        route = {2, 1, 8, 7, 3, 7, 1, 6, 7, 5, 2, 7, 5, 9, 7, 5, 7, 9},
        feedback = {
            hit = 3,
            miss = 11,
            reset = 13,
            lock = 2
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [8] = {
        id = 8,
        name = "slow_walk",
        layer = 8,
        priority = 10,
        miss_budget = 4,
        retry_window = 10,
        break_limit = 27,
        angles = {-58, 32, 0, 8, 47, 31, -56, -51, 17, -21, -26, -16, 29, 6, 23, 48, 36, -50, 0, -21, 47, 41, -16, -31, 10, 8, 44, 52, -7, 41, 9, 31},
        timing = {10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9},
        weights = {80, 57, 86, 95, 68, 5, 90, 71, 56, 17, 50, 15, 76, 9, 18, 79, 44, 33, 34, 3, 80, 73, 26, 67},
        route = {5, 3, 6, 3, 9, 4, 1, 2, 9, 9, 1, 1, 5, 7, 8, 2, 5, 3},
        feedback = {
            hit = 8,
            miss = 5,
            reset = 5,
            lock = 13
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [9] = {
        id = 9,
        name = "airborne",
        layer = 9,
        priority = 23,
        miss_budget = 5,
        retry_window = 2,
        break_limit = 30,
        angles = {-7, 43, 0, -57, 19, 19, 55, -48, 40, -14, -57, 31, -43, -37, 53, -3, 37, 42, -56, -1, 38, -20, -3, 43, -40, 25, 36, -52, -13, 10, 12, 56},
        timing = {1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12},
        weights = {79, 80, 1, 70, 71, 96, 25, 54, 83, 68, 29, 18, 75, 40, 65, 14, 59, 88, 9, 30, 63, 76, 37, 74},
        route = {1, 7, 4, 6, 8, 8, 1, 5, 2, 4, 9, 2, 5, 5, 9, 8, 5, 6},
        feedback = {
            hit = 2,
            miss = 12,
            reset = 14,
            lock = 5
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [10] = {
        id = 10,
        name = "ducking",
        layer = 10,
        priority = 36,
        miss_budget = 6,
        retry_window = 3,
        break_limit = 33,
        angles = {-14, 54, 0, 6, -9, -4, 38, -45, -54, -7, 18, -39, 2, 37, -23, -54, 27, 17, 5, 19, 18, 36, 21, 0, 27, 53, 17, -50, -30, -32, 26, -36},
        timing = {8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15},
        weights = {26, 55, 16, 97, 26, 87, 60, 37, 10, 67, 56, 21, 74, 71, 64, 1, 26, 91, 36, 5, 94, 27, 48, 29},
        route = {4, 2, 4, 9, 5, 5, 3, 1, 4, 8, 8, 5, 5, 3, 1, 5, 3, 9},
        feedback = {
            hit = 7,
            miss = 6,
            reset = 6,
            lock = 16
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [11] = {
        id = 11,
        name = "post_shot",
        layer = 1,
        priority = 49,
        miss_budget = 7,
        retry_window = 4,
        break_limit = 36,
        angles = {-21, 7, 0, -48, -37, -16, 21, -53, -31, 0, -13, 8, 47, -6, 7, 12, 28, -19, -51, 28, 9, -14, 45, -43, -23, -36, -2, -48, -36, 43, 29, -11},
        timing = {15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2},
        weights = {25, 78, 83, 24, 81, 78, 47, 20, 37, 66, 35, 24, 73, 2, 11, 88, 93, 94, 11, 80, 77, 78, 11, 84},
        route = {7, 6, 2, 5, 2, 9, 3, 6, 6, 3, 5, 8, 5, 1, 2, 4, 1, 5},
        feedback = {
            hit = 1,
            miss = 13,
            reset = 15,
            lock = 8
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [12] = {
        id = 12,
        name = "lby_shift",
        layer = 2,
        priority = 62,
        miss_budget = 2,
        retry_window = 5,
        break_limit = 39,
        angles = {-28, 18, 0, 4, 41, -39, 15, -50, 3, 7, -55, -51, -25, -49, 37, -50, 29, -44, 10, 48, 0, 42, -48, 20, 44, -8, -21, -46, -42, 12, 43, 14},
        timing = {6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5},
        weights = {72, 1, 98, 99, 36, 69, 82, 3, 64, 17, 62, 27, 24, 33, 58, 23, 60, 97, 86, 55, 8, 81, 22, 91},
        route = {3, 8, 9, 8, 1, 6, 3, 9, 6, 7, 4, 2, 5, 8, 3, 1, 8, 8},
        feedback = {
            hit = 6,
            miss = 7,
            reset = 7,
            lock = 19
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = true,
            jitter = true,
            delta = false
        }
    },
    [13] = {
        id = 13,
        name = "delta_low",
        layer = 3,
        priority = 75,
        miss_budget = 3,
        retry_window = 6,
        break_limit = 42,
        angles = {-35, 29, 0, -50, 13, 55, -2, -47, 26, 14, 20, -4, 9, 36, -39, 16, 19, 48, -46, -49, -20, -19, -24, -23, -6, 9, -29, -33, 58, -30, 46, 39},
        timing = {13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8},
        weights = {71, 24, 65, 26, 91, 60, 17, 86, 39, 16, 41, 30, 23, 64, 5, 10, 75, 52, 13, 82, 39, 32, 33, 46},
        route = {6, 3, 7, 4, 7, 1, 3, 5, 8, 4, 3, 5, 3, 6, 4, 7, 6, 2},
        feedback = {
            hit = 11,
            miss = 1,
            reset = 16,
            lock = 11
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [14] = {
        id = 14,
        name = "delta_mid",
        layer = 4,
        priority = 88,
        miss_budget = 4,
        retry_window = 7,
        break_limit = 45,
        angles = {-42, 40, 0, 13, -15, 43, -8, -44, 49, 21, -11, 43, 54, -7, -9, -35, 20, 23, 15, -40, -29, 48, 0, 51, -56, 37, -48, -31, 52, 56, -57, -53},
        timing = {4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11},
        weights = {18, 47, 80, 1, 94, 51, 4, 69, 66, 15, 68, 33, 22, 95, 52, 45, 42, 55, 88, 57, 22, 83, 44, 1},
        route = {9, 7, 7, 7, 4, 7, 3, 8, 1, 8, 9, 8, 3, 4, 5, 4, 4, 5},
        feedback = {
            hit = 5,
            miss = 8,
            reset = 8,
            lock = 3
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [15] = {
        id = 15,
        name = "delta_high",
        layer = 5,
        priority = 4,
        miss_budget = 5,
        retry_window = 8,
        break_limit = 48,
        angles = {-49, 51, 0, -52, -43, 20, -25, -41, -45, 28, -53, -27, -18, -50, 21, 31, 10, -2, -41, -20, -38, -13, 13, 8, 11, -52, 50, -29, 35, 14, -54, -28},
        timing = {11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14},
        weights = {17, 22, 95, 28, 49, 42, 39, 100, 93, 66, 47, 36, 73, 74, 99, 32, 9, 58, 63, 32, 53, 86, 55, 56},
        route = {3, 2, 5, 1, 3, 2, 5, 4, 3, 3, 8, 9, 3, 2, 6, 1, 2, 8},
        feedback = {
            hit = 10,
            miss = 2,
            reset = 17,
            lock = 14
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [16] = {
        id = 16,
        name = "fakelag_short",
        layer = 6,
        priority = 17,
        miss_budget = 6,
        retry_window = 9,
        break_limit = 51,
        angles = {-56, 4, 0, 11, 46, 8, -42, -38, -11, 35, 33, 31, 27, 24, -55, -20, 11, -27, 20, 0, -58, 43, 37, -46, -39, -24, 31, -27, 29, -17, -40, -14},
        timing = {2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1},
        weights = {64, 45, 62, 3, 4, 33, 74, 83, 20, 65, 74, 39, 72, 5, 46, 67, 76, 61, 90, 59, 36, 37, 66, 63},
        route = {8, 6, 3, 6, 9, 8, 5, 9, 5, 7, 7, 3, 3, 9, 7, 7, 9, 2},
        feedback = {
            hit = 4,
            miss = 9,
            reset = 9,
            lock = 6
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [17] = {
        id = 17,
        name = "fakelag_long",
        layer = 7,
        priority = 30,
        miss_budget = 7,
        retry_window = 10,
        break_limit = 54,
        angles = {-5, 15, 0, -43, 18, -15, -48, -35, 12, 42, -9, -39, -45, -8, -25, 35, 12, -52, -36, 9, 50, -7, -56, 28, 28, -7, 23, -14, 12, 58, -37, 11},
        timing = {9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4},
        weights = {63, 68, 77, 30, 59, 24, 61, 66, 47, 64, 53, 42, 71, 36, 93, 54, 91, 64, 65, 34, 67, 88, 77, 18},
        route = {2, 8, 1, 9, 6, 3, 5, 3, 5, 2, 6, 6, 3, 7, 8, 4, 7, 5},
        feedback = {
            hit = 9,
            miss = 3,
            reset = 1,
            lock = 17
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [18] = {
        id = 18,
        name = "spin_trace",
        layer = 8,
        priority = 43,
        miss_budget = 2,
        retry_window = 2,
        break_limit = 57,
        angles = {-12, 26, 0, 20, -10, -38, 52, -32, 35, 49, -51, 8, -11, -51, 5, -16, 2, 29, 14, 29, 41, 49, -32, -15, -22, 21, 4, -12, 6, 16, -23, 36},
        timing = {16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7},
        weights = {10, 91, 44, 5, 14, 15, 96, 49, 22, 15, 80, 45, 22, 67, 40, 89, 58, 19, 40, 9, 98, 39, 88, 73},
        route = {5, 3, 1, 3, 5, 9, 5, 8, 7, 6, 3, 9, 3, 3, 9, 1, 5, 8},
        feedback = {
            hit = 3,
            miss = 10,
            reset = 10,
            lock = 9
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = false
        }
    },
    [19] = {
        id = 19,
        name = "side_swap",
        layer = 9,
        priority = 56,
        miss_budget = 3,
        retry_window = 3,
        break_limit = 60,
        angles = {-19, 37, 0, -45, -49, -50, 35, -40, 58, 56, 35, 55, 34, 23, 46, 50, 3, 4, -42, 49, 21, -12, -8, -58, 45, 49, -15, -10, 0, -15, -20, -56},
        timing = {7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10},
        weights = {9, 14, 59, 32, 17, 6, 31, 32, 49, 14, 59, 48, 21, 98, 87, 76, 25, 22, 67, 84, 81, 42, 51, 28},
        route = {8, 7, 8, 8, 2, 4, 5, 4, 9, 1, 2, 3, 3, 1, 1, 7, 3, 4},
        feedback = {
            hit = 8,
            miss = 4,
            reset = 2,
            lock = 1
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [20] = {
        id = 20,
        name = "body_flick",
        layer = 10,
        priority = 69,
        miss_budget = 4,
        retry_window = 4,
        break_limit = 5,
        angles = {-26, 48, 0, 18, 40, 44, 29, -37, -25, -54, -7, -15, -38, -20, -41, -1, 4, -21, 19, 58, 12, 55, 16, 16, -5, -40, -34, -8, -17, -57, -6, -31},
        timing = {14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13},
        weights = {56, 37, 74, 7, 72, 97, 18, 15, 76, 65, 86, 99, 20, 29, 34, 63, 92, 25, 42, 11, 12, 93, 62, 35},
        route = {4, 2, 6, 2, 8, 8, 7, 7, 2, 5, 1, 6, 1, 8, 2, 6, 3, 7},
        feedback = {
            hit = 2,
            miss = 11,
            reset = 11,
            lock = 12
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = false,
            delta = true
        }
    },
    [21] = {
        id = 21,
        name = "safe_cycle",
        layer = 1,
        priority = 82,
        miss_budget = 5,
        retry_window = 5,
        break_limit = 8,
        angles = {-33, 59, 0, -36, 12, 21, 12, -34, -2, -47, -38, 43, 7, 54, -11, 54, -6, -46, -37, -39, 3, -6, 29, -38, -55, -23, -53, 5, -23, 29, -3, -6},
        timing = {5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16},
        weights = {55, 12, 41, 34, 27, 88, 53, 98, 3, 64, 65, 2, 19, 60, 81, 98, 7, 28, 17, 86, 43, 44, 73, 90},
        route = {7, 4, 6, 7, 7, 5, 7, 3, 2, 2, 7, 7, 1, 6, 3, 3, 1, 1},
        feedback = {
            hit = 7,
            miss = 5,
            reset = 3,
            lock = 4
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [22] = {
        id = 22,
        name = "desync_wide",
        layer = 2,
        priority = 95,
        miss_budget = 6,
        retry_window = 6,
        break_limit = 11,
        angles = {-40, 12, 0, 16, -16, 9, 6, -31, 21, -40, 37, -27, 52, 22, 30, 3, -5, 46, 24, -30, -17, 50, 53, 36, 12, 5, 56, 7, -40, -13, 11, 19},
        timing = {12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3},
        weights = {2, 35, 56, 9, 82, 79, 88, 81, 30, 63, 92, 5, 70, 91, 28, 85, 74, 83, 44, 61, 26, 47, 84, 45},
        route = {1, 8, 4, 1, 4, 9, 7, 6, 4, 6, 6, 1, 1, 4, 4, 9, 8, 4},
        feedback = {
            hit = 1,
            miss = 12,
            reset = 12,
            lock = 15
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [23] = {
        id = 23,
        name = "desync_tight",
        layer = 3,
        priority = 11,
        miss_budget = 7,
        retry_window = 7,
        break_limit = 14,
        angles = {-47, 23, 0, -38, -44, -14, -11, -28, 44, -44, -5, 20, -20, -21, -57, -48, -15, 21, -32, -10, -26, 0, -40, -7, -38, 33, 37, 9, -46, -44, 14, 44},
        timing = {3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6},
        weights = {1, 58, 23, 36, 37, 70, 75, 12, 5, 14, 71, 8, 69, 22, 75, 20, 41, 86, 19, 88, 57, 98, 95, 100},
        route = {6, 3, 2, 4, 1, 6, 7, 2, 6, 1, 5, 4, 1, 2, 5, 6, 6, 7},
        feedback = {
            hit = 6,
            miss = 6,
            reset = 4,
            lock = 7
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [24] = {
        id = 24,
        name = "shot_window",
        layer = 4,
        priority = 24,
        miss_budget = 2,
        retry_window = 8,
        break_limit = 17,
        angles = {-54, 34, 0, 25, 45, -26, -28, -25, -50, -37, -36, -50, 14, 53, -27, 18, -14, -4, 29, 10, -35, 56, -16, -50, 29, -56, 18, 11, -52, 31, 28, -48},
        timing = {10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9},
        weights = {48, 81, 38, 11, 40, 61, 10, 95, 32, 13, 98, 11, 68, 53, 22, 7, 8, 89, 94, 63, 40, 49, 6, 7},
        route = {9, 7, 9, 9, 9, 1, 7, 7, 8, 5, 4, 7, 1, 9, 6, 3, 4, 1},
        feedback = {
            hit = 11,
            miss = 13,
            reset = 13,
            lock = 18
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = true,
            jitter = true,
            delta = false
        }
    },
    [25] = {
        id = 25,
        name = "dormant_return",
        layer = 5,
        priority = 37,
        miss_budget = 3,
        retry_window = 9,
        break_limit = 20,
        angles = {-3, 45, 0, -29, 17, -49, -34, -22, -16, -30, 39, 8, -58, 10, 14, -33, -13, -40, -27, 19, -55, -5, 8, 13, -21, -39, -1, 24, 48, 0, 31, -23},
        timing = {1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12},
        weights = {95, 4, 53, 38, 95, 52, 45, 78, 59, 12, 77, 14, 19, 84, 69, 42, 23, 92, 21, 38, 71, 52, 17, 62},
        route = {3, 9, 9, 3, 6, 7, 7, 1, 1, 9, 1, 1, 1, 7, 7, 9, 2, 4},
        feedback = {
            hit = 5,
            miss = 7,
            reset = 5,
            lock = 10
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [26] = {
        id = 26,
        name = "peek_left",
        layer = 6,
        priority = 50,
        miss_budget = 4,
        retry_window = 10,
        break_limit = 23,
        angles = {-10, 56, 0, 23, -22, 45, -51, -19, 7, -23, 8, 55, -13, -22, 44, 22, -23, 52, 34, 39, 53, -55, 21, -30, 46, -11, -9, 26, 42, -42, 45, 2},
        timing = {8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15},
        weights = {94, 79, 20, 13, 50, 43, 32, 61, 86, 63, 4, 17, 18, 15, 16, 29, 90, 47, 96, 13, 2, 3, 28, 17},
        route = {6, 4, 7, 8, 3, 2, 9, 6, 1, 4, 9, 4, 1, 5, 8, 6, 9, 7},
        feedback = {
            hit = 10,
            miss = 1,
            reset = 14,
            lock = 2
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [27] = {
        id = 27,
        name = "peek_right",
        layer = 7,
        priority = 63,
        miss_budget = 5,
        retry_window = 2,
        break_limit = 26,
        angles = {-17, 9, 0, -31, -50, 33, -57, -27, 30, -16, -34, -15, 32, 52, -43, -29, -22, 27, -22, -58, 44, 1, 45, 44, -4, 17, -28, 28, 25, 33, 48, 27},
        timing = {15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2},
        weights = {41, 2, 35, 40, 5, 34, 67, 44, 13, 62, 83, 20, 17, 46, 63, 64, 57, 50, 71, 40, 85, 54, 91, 24},
        route = {2, 8, 5, 2, 2, 8, 9, 2, 3, 8, 8, 5, 8, 3, 9, 3, 7, 3},
        feedback = {
            hit = 4,
            miss = 8,
            reset = 6,
            lock = 13
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [28] = {
        id = 28,
        name = "slow_break",
        layer = 8,
        priority = 76,
        miss_budget = 6,
        retry_window = 3,
        break_limit = 29,
        angles = {-24, 20, 0, 32, 39, 10, 43, -24, 53, -9, 41, 32, -40, 9, -13, 37, -21, 2, 28, -49, 24, 57, -48, 1, -54, 34, -47, 41, 19, 2, -55, 52},
        timing = {6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5},
        weights = {40, 25, 2, 15, 8, 25, 2, 27, 88, 61, 10, 23, 68, 77, 10, 51, 24, 53, 98, 15, 16, 57, 2, 79},
        route = {5, 3, 5, 5, 8, 3, 9, 5, 5, 3, 7, 8, 8, 1, 1, 9, 5, 6},
        feedback = {
            hit = 9,
            miss = 2,
            reset = 15,
            lock = 5
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [29] = {
        id = 29,
        name = "air_break",
        layer = 9,
        priority = 89,
        miss_budget = 7,
        retry_window = 4,
        break_limit = 32,
        angles = {-31, 31, 0, -33, 11, -2, 26, -21, -30, -2, 10, -38, -6, -34, 28, -14, -31, -23, -28, -29, 15, 7, -24, -53, 13, -55, 51, 43, 2, -40, -52, -40},
        timing = {13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8},
        weights = {87, 48, 17, 42, 63, 16, 89, 10, 15, 12, 89, 26, 67, 8, 57, 38, 39, 56, 73, 90, 99, 8, 13, 34},
        route = {8, 7, 3, 1, 5, 9, 9, 1, 7, 9, 4, 2, 8, 8, 2, 6, 3, 9},
        feedback = {
            hit = 3,
            miss = 9,
            reset = 7,
            lock = 16
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [30] = {
        id = 30,
        name = "duck_break",
        layer = 10,
        priority = 5,
        miss_budget = 2,
        retry_window = 5,
        break_limit = 35,
        angles = {-38, 42, 0, 30, -17, -25, 20, -18, -7, 5, -32, 20, 39, 40, 58, 41, -30, -48, 33, -9, 6, -54, 0, 21, -37, -27, 32, 45, -4, 46, -38, -15},
        timing = {4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11},
        weights = {86, 71, 32, 17, 18, 7, 24, 41, 42, 11, 16, 29, 66, 39, 56, 73, 6, 11, 48, 17, 30, 59, 24, 89},
        route = {4, 9, 1, 4, 4, 4, 9, 6, 9, 4, 3, 5, 8, 6, 3, 5, 1, 3},
        feedback = {
            hit = 8,
            miss = 3,
            reset = 16,
            lock = 8
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = false,
            jitter = false,
            delta = false
        }
    },
    [31] = {
        id = 31,
        name = "jitter_sync",
        layer = 1,
        priority = 18,
        miss_budget = 3,
        retry_window = 6,
        break_limit = 38,
        angles = {-45, 53, 0, -24, -45, -48, 3, -15, 16, 12, 54, -50, -33, 8, -29, -10, -40, 44, -23, 0, -14, 2, 24, -22, 30, 1, 24, 47, -10, 4, -35, 10},
        timing = {11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14},
        weights = {33, 94, 99, 44, 73, 98, 59, 24, 69, 10, 95, 80, 17, 70, 3, 60, 73, 14, 75, 92, 61, 62, 35, 96},
        route = {7, 4, 8, 9, 1, 8, 2, 9, 9, 8, 2, 8, 8, 4, 4, 2, 1, 6},
        feedback = {
            hit = 2,
            miss = 10,
            reset = 8,
            lock = 19
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [32] = {
        id = 32,
        name = "jitter_async",
        layer = 2,
        priority = 31,
        miss_budget = 4,
        retry_window = 7,
        break_limit = 41,
        angles = {-52, 6, 0, 28, 44, 57, -3, -12, 39, 19, 12, -3, 12, -35, 12, 56, -39, 8, 38, 20, -23, -48, 37, 52, -20, 18, 5, -57, -27, -27, -21, 35},
        timing = {2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1},
        weights = {32, 69, 14, 19, 28, 89, 46, 7, 96, 61, 22, 83, 16, 1, 50, 95, 40, 17, 50, 67, 44, 13, 46, 51},
        route = {1, 8, 8, 3, 9, 5, 2, 5, 2, 3, 8, 2, 8, 2, 5, 8, 8, 9},
        feedback = {
            hit = 7,
            miss = 4,
            reset = 17,
            lock = 11
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [33] = {
        id = 33,
        name = "lby_return",
        layer = 3,
        priority = 44,
        miss_budget = 5,
        retry_window = 8,
        break_limit = 44,
        angles = {-59, 17, 0, -26, 5, 34, -20, -9, -44, 26, -19, 44, 57, 39, 42, 5, -38, -17, -18, 40, -32, 8, -56, -2, 47, 46, -14, -55, -33, 48, -18, -57},
        timing = {9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4},
        weights = {79, 92, 81, 46, 31, 80, 81, 90, 71, 60, 1, 86, 15, 32, 97, 82, 7, 20, 25, 42, 75, 64, 57, 6},
        route = {4, 3, 6, 6, 6, 9, 2, 8, 4, 7, 7, 3, 6, 9, 6, 5, 6, 3},
        feedback = {
            hit = 1,
            miss = 11,
            reset = 9,
            lock = 3
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [34] = {
        id = 34,
        name = "micro_static",
        layer = 4,
        priority = 57,
        miss_budget = 6,
        retry_window = 9,
        break_limit = 47,
        angles = {-8, 28, 0, 37, -23, 22, -37, -6, -21, 33, 56, -15, -26, -4, -45, -46, -48, -42, 43, 49, -52, -53, -32, -45, -3, -43, -33, -53, -50, 6, -4, -32},
        timing = {16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7},
        weights = {78, 15, 96, 73, 86, 71, 16, 73, 98, 11, 80, 89, 14, 63, 44, 17, 22, 23, 52, 69, 58, 67, 68, 61},
        route = {9, 5, 4, 2, 3, 6, 2, 4, 6, 2, 6, 6, 6, 7, 7, 2, 4, 8},
        feedback = {
            hit = 6,
            miss = 5,
            reset = 1,
            lock = 14
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [35] = {
        id = 35,
        name = "wide_static",
        layer = 5,
        priority = 70,
        miss_budget = 7,
        retry_window = 10,
        break_limit = 50,
        angles = {-15, 39, 0, -17, -51, -1, -43, -14, 2, 40, 14, 32, 19, -36, -4, 9, -47, 50, -13, -48, 56, 14, -8, 29, -53, -15, -41, -51, -56, -25, -1, -7},
        timing = {7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10},
        weights = {25, 38, 11, 48, 41, 62, 3, 56, 25, 10, 7, 92, 65, 94, 91, 4, 89, 78, 27, 44, 89, 18, 31, 68},
        route = {3, 9, 4, 5, 2, 1, 2, 9, 6, 6, 5, 9, 6, 5, 8, 8, 2, 2},
        feedback = {
            hit = 11,
            miss = 12,
            reset = 10,
            lock = 6
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [36] = {
        id = 36,
        name = "last_hit",
        layer = 6,
        priority = 83,
        miss_budget = 2,
        retry_window = 2,
        break_limit = 53,
        angles = {-22, 50, 0, 35, 38, -24, 57, -11, 25, 47, -17, -38, -53, 38, 26, -42, -57, 25, 48, -39, 47, -47, 16, -14, 14, 2, 57, -38, 55, 50, 13, 18},
        timing = {14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13},
        weights = {24, 61, 78, 75, 96, 53, 38, 39, 52, 9, 86, 95, 64, 25, 38, 91, 56, 81, 2, 19, 20, 69, 42, 23},
        route = {6, 4, 2, 8, 8, 7, 2, 3, 8, 1, 2, 3, 6, 1, 9, 5, 9, 5},
        feedback = {
            hit = 5,
            miss = 6,
            reset = 2,
            lock = 17
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = true,
            jitter = true,
            delta = false
        }
    },
    [37] = {
        id = 37,
        name = "miss_chain",
        layer = 7,
        priority = 96,
        miss_budget = 3,
        retry_window = 3,
        break_limit = 56,
        angles = {-29, 3, 0, -19, 10, -36, 51, -8, -58, 54, 58, 9, -8, -5, 56, 24, -56, 0, -19, -19, 27, 9, 40, 49, -36, 30, 38, -36, 38, 19, 27, 43},
        timing = {5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16},
        weights = {71, 84, 93, 50, 51, 44, 73, 22, 79, 60, 13, 98, 63, 56, 85, 26, 23, 84, 29, 94, 3, 20, 53, 78},
        route = {2, 8, 9, 4, 5, 2, 4, 8, 1, 7, 1, 6, 6, 8, 1, 2, 7, 8},
        feedback = {
            hit = 10,
            miss = 13,
            reset = 11,
            lock = 9
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [38] = {
        id = 38,
        name = "resolver_lock",
        layer = 8,
        priority = 12,
        miss_budget = 4,
        retry_window = 4,
        break_limit = 59,
        angles = {-36, 14, 0, 44, -18, 58, 34, -5, -35, -56, 27, -50, 37, -48, -20, -27, -55, -36, 42, 1, 18, -41, 53, 6, 31, 58, 19, -34, 32, -23, 30, -49},
        timing = {12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3},
        weights = {70, 59, 60, 77, 54, 35, 60, 53, 54, 59, 92, 1, 14, 87, 32, 13, 38, 87, 4, 21, 34, 23, 64, 33},
        route = {5, 3, 7, 7, 4, 8, 4, 4, 3, 2, 9, 9, 6, 6, 2, 8, 5, 2},
        feedback = {
            hit = 4,
            miss = 7,
            reset = 3,
            lock = 1
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [39] = {
        id = 39,
        name = "adaptive_left",
        layer = 9,
        priority = 25,
        miss_budget = 5,
        retry_window = 5,
        break_limit = 4,
        angles = {-43, 25, 0, -21, -46, 35, 17, -2, -12, 57, -15, -3, -46, 26, 10, 28, 52, 56, -14, 10, 9, 15, -40, -37, -19, -31, 0, -32, 15, -54, 44, -24},
        timing = {3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6},
        weights = {17, 82, 75, 52, 9, 26, 95, 36, 81, 58, 19, 4, 13, 18, 79, 48, 5, 42, 79, 96, 17, 74, 75, 40},
        route = {8, 5, 7, 3, 1, 3, 4, 7, 5, 6, 6, 3, 6, 4, 3, 7, 3, 5},
        feedback = {
            hit = 9,
            miss = 1,
            reset = 12,
            lock = 12
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [40] = {
        id = 40,
        name = "adaptive_right",
        layer = 10,
        priority = 38,
        miss_budget = 6,
        retry_window = 6,
        break_limit = 7,
        angles = {-50, 36, 0, 42, 43, 23, 11, 1, 11, -53, -57, 44, -1, -6, 40, -23, 53, 31, 47, 30, -11, -46, -16, 37, 48, -14, -8, -19, 9, 21, 47, 1},
        timing = {10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9},
        weights = {64, 5, 90, 79, 64, 17, 30, 19, 8, 9, 98, 7, 12, 49, 26, 35, 72, 45, 6, 71, 48, 25, 86, 95},
        route = {2, 9, 5, 6, 7, 9, 4, 3, 5, 1, 5, 4, 4, 2, 4, 4, 1, 8},
        feedback = {
            hit = 3,
            miss = 8,
            reset = 4,
            lock = 4
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = false,
            delta = true
        }
    },
    [41] = {
        id = 41,
        name = "velocity_peak",
        layer = 1,
        priority = 51,
        miss_budget = 7,
        retry_window = 7,
        break_limit = 10,
        angles = {-57, 47, 0, -12, 4, 0, -6, 4, 45, -46, 29, -26, 44, -49, -36, 43, 54, 6, -9, 50, -20, 21, 8, -17, -2, 14, -27, -17, -8, -21, -56, 26},
        timing = {1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12},
        weights = {63, 28, 57, 54, 19, 8, 17, 2, 35, 8, 25, 10, 63, 80, 73, 70, 39, 48, 81, 98, 79, 28, 97, 50},
        route = {7, 4, 3, 9, 6, 4, 4, 8, 7, 5, 4, 7, 4, 9, 5, 1, 8, 2},
        feedback = {
            hit = 8,
            miss = 2,
            reset = 13,
            lock = 15
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [42] = {
        id = 42,
        name = "velocity_stop",
        layer = 2,
        priority = 64,
        miss_budget = 2,
        retry_window = 8,
        break_limit = 13,
        angles = {-6, 58, 0, 40, -24, -12, -12, 7, -49, -39, -13, 21, -28, 25, -6, -8, 44, -19, 52, -58, -29, -40, 32, 57, -52, 42, -46, -15, -14, -52, -53, 51},
        timing = {8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15},
        weights = {10, 51, 72, 81, 74, 99, 52, 85, 62, 7, 4, 61, 62, 11, 20, 57, 54, 51, 56, 73, 62, 79, 8, 57},
        route = {1, 8, 3, 5, 3, 1, 6, 2, 9, 9, 3, 1, 4, 7, 6, 7, 8, 7},
        feedback = {
            hit = 2,
            miss = 9,
            reset = 5,
            lock = 7
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = false
        }
    },
    [43] = {
        id = 43,
        name = "walk_jitter",
        layer = 3,
        priority = 77,
        miss_budget = 3,
        retry_window = 9,
        break_limit = 16,
        angles = {-13, 11, 0, -14, -52, -35, -29, 10, -26, -32, -44, -38, 17, -18, 24, 58, 45, -44, -4, -38, -49, 16, 56, 14, 15, -47, 52, -13, -20, 23, -39, -41},
        timing = {15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2},
        weights = {9, 26, 39, 56, 77, 90, 87, 68, 37, 58, 31, 64, 61, 42, 67, 92, 21, 6, 83, 48, 93, 30, 71, 12},
        route = {4, 1, 1, 8, 9, 5, 6, 7, 2, 4, 9, 4, 4, 5, 7, 4, 6, 1},
        feedback = {
            hit = 7,
            miss = 3,
            reset = 14,
            lock = 18
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [44] = {
        id = 44,
        name = "duck_jitter",
        layer = 4,
        priority = 90,
        miss_budget = 4,
        retry_window = 10,
        break_limit = 19,
        angles = {-20, 22, 0, 49, 37, -58, -46, 2, -3, -25, 31, 9, 51, -50, -52, -4, 35, 48, 57, -18, -58, -34, -48, -29, -35, -30, 44, 0, -37, -8, -36, -16},
        timing = {6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5},
        weights = {56, 49, 54, 83, 32, 81, 74, 51, 64, 57, 10, 67, 60, 73, 14, 79, 88, 9, 58, 23, 24, 33, 82, 67},
        route = {9, 5, 8, 4, 8, 9, 6, 1, 2, 8, 8, 7, 4, 3, 8, 1, 4, 4},
        feedback = {
            hit = 1,
            miss = 10,
            reset = 6,
            lock = 10
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [45] = {
        id = 45,
        name = "air_jitter",
        layer = 5,
        priority = 6,
        miss_budget = 5,
        retry_window = 2,
        break_limit = 22,
        angles = {-27, 33, 0, -5, 9, 47, -52, 5, 31, -18, -11, 56, -21, 24, -22, -55, 36, 12, 1, -9, 50, 22, -24, 34, 32, -2, 25, 2, -43, -50, -22, 9},
        timing = {13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8},
        weights = {55, 72, 69, 58, 87, 72, 9, 82, 91, 56, 37, 70, 11, 4, 61, 66, 55, 12, 33, 50, 7, 84, 93, 22},
        route = {3, 9, 6, 7, 5, 6, 6, 6, 4, 5, 7, 1, 4, 1, 9, 7, 2, 7},
        feedback = {
            hit = 6,
            miss = 4,
            reset = 15,
            lock = 2
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [46] = {
        id = 46,
        name = "combat_refresh",
        layer = 6,
        priority = 19,
        miss_budget = 6,
        retry_window = 3,
        break_limit = 25,
        angles = {-34, 44, 0, 47, -19, 24, 48, 8, 54, -11, -42, -14, 24, -19, 8, 11, 37, -13, -55, 11, 30, -39, 0, -9, -18, 26, 6, 4, 57, 36, -19, 34},
        timing = {4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11},
        weights = {2, 95, 36, 85, 42, 63, 44, 65, 18, 7, 16, 73, 10, 35, 8, 1, 70, 15, 60, 25, 38, 35, 4, 29},
        route = {6, 4, 6, 1, 2, 1, 6, 2, 6, 9, 4, 2, 4, 8, 1, 4, 9, 1},
        feedback = {
            hit = 11,
            miss = 11,
            reset = 7,
            lock = 13
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [47] = {
        id = 47,
        name = "angle_probe_a",
        layer = 7,
        priority = 32,
        miss_budget = 7,
        retry_window = 4,
        break_limit = 28,
        angles = {-41, 55, 0, -7, -47, 12, 31, 11, -40, -4, 33, 44, -48, 55, 49, -40, 27, -38, -5, 31, 21, 28, 24, -52, 49, 43, -13, 17, 51, -6, -5, -58},
        timing = {11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14},
        weights = {1, 18, 51, 60, 97, 54, 31, 48, 45, 6, 43, 76, 9, 66, 55, 88, 37, 70, 35, 100, 21, 38, 15, 84},
        route = {9, 8, 4, 6, 1, 7, 8, 5, 8, 4, 3, 5, 2, 6, 2, 1, 7, 4},
        feedback = {
            hit = 5,
            miss = 5,
            reset = 16,
            lock = 5
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [48] = {
        id = 48,
        name = "angle_probe_b",
        layer = 8,
        priority = 45,
        miss_budget = 2,
        retry_window = 5,
        break_limit = 31,
        angles = {-48, 8, 0, 56, 31, -11, 25, 14, -17, 3, 2, -26, -3, 12, -38, 15, 28, 54, 56, 40, 12, -33, 48, 22, -1, -46, -32, 19, 45, -48, -2, -33},
        timing = {2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1},
        weights = {48, 41, 18, 87, 100, 45, 66, 31, 20, 57, 22, 79, 60, 97, 2, 23, 4, 73, 10, 27, 52, 89, 26, 39},
        route = {5, 1, 2, 9, 7, 2, 8, 1, 1, 8, 2, 8, 2, 4, 3, 7, 5, 7},
        feedback = {
            hit = 10,
            miss = 12,
            reset = 8,
            lock = 16
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = true,
            jitter = true,
            delta = false
        }
    },
    [49] = {
        id = 49,
        name = "angle_probe_c",
        layer = 9,
        priority = 58,
        miss_budget = 3,
        retry_window = 6,
        break_limit = 34,
        angles = {-55, 19, 0, -9, 3, -34, 8, 17, 17, 10, -40, 21, 31, -20, -8, -36, 29, 29, 0, -57, -8, 23, -45, -32, -51, -18, -40, 21, 28, 38, 12, -19},
        timing = {9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4},
        weights = {47, 16, 33, 62, 55, 36, 1, 14, 47, 56, 49, 82, 59, 28, 49, 10, 71, 76, 37, 2, 83, 40, 37, 94},
        route = {8, 5, 2, 5, 4, 8, 8, 6, 1, 3, 1, 2, 2, 2, 4, 6, 3, 1},
        feedback = {
            hit = 4,
            miss = 6,
            reset = 17,
            lock = 8
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [50] = {
        id = 50,
        name = "angle_probe_d",
        layer = 10,
        priority = 71,
        miss_budget = 4,
        retry_window = 7,
        break_limit = 37,
        angles = {-4, 30, 0, 54, -25, -46, 2, 20, 40, 17, 46, -49, -41, 54, 33, 30, 19, 4, -56, -48, -17, -27, -32, 42, 16, 10, 58, 23, 22, -4, 15, 6},
        timing = {16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7},
        weights = {94, 39, 48, 89, 10, 27, 88, 97, 74, 55, 28, 85, 58, 59, 48, 45, 86, 79, 12, 77, 66, 43, 48, 1},
        route = {2, 9, 9, 8, 3, 3, 8, 9, 3, 7, 7, 5, 2, 9, 5, 3, 1, 6},
        feedback = {
            hit = 9,
            miss = 13,
            reset = 9,
            lock = 19
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [51] = {
        id = 51,
        name = "angle_probe_e",
        layer = 1,
        priority = 84,
        miss_budget = 5,
        retry_window = 8,
        break_limit = 40,
        angles = {-11, 41, 0, 0, -53, 48, -15, 23, -54, 24, 4, -2, 4, 11, -54, -21, 20, -21, 5, -28, -26, 29, -8, -1, -34, 27, 39, 36, 5, -35, 29, 31},
        timing = {7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10},
        weights = {93, 62, 15, 64, 65, 18, 23, 80, 1, 6, 55, 88, 9, 90, 95, 32, 53, 82, 87, 52, 97, 94, 11, 56},
        route = {7, 4, 7, 2, 9, 9, 8, 5, 5, 2, 6, 8, 2, 7, 6, 9, 8, 9},
        feedback = {
            hit = 3,
            miss = 7,
            reset = 1,
            lock = 11
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [52] = {
        id = 52,
        name = "angle_probe_f",
        layer = 2,
        priority = 97,
        miss_budget = 6,
        retry_window = 9,
        break_limit = 43,
        angles = {-18, 52, 0, -54, 36, 25, -32, 15, -31, 31, -38, 56, 49, -32, -24, 45, 10, -57, -51, -8, -46, -32, 16, -44, 33, 55, 20, 38, -1, 40, 32, 56},
        timing = {14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13},
        weights = {40, 85, 30, 91, 20, 9, 58, 63, 28, 5, 34, 91, 8, 21, 42, 67, 20, 37, 14, 79, 80, 45, 22, 11},
        route = {1, 6, 5, 7, 6, 4, 8, 1, 7, 6, 5, 9, 2, 5, 7, 6, 6, 3},
        feedback = {
            hit = 8,
            miss = 1,
            reset = 10,
            lock = 3
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [53] = {
        id = 53,
        name = "angle_probe_g",
        layer = 3,
        priority = 13,
        miss_budget = 7,
        retry_window = 10,
        break_limit = 46,
        angles = {-25, 5, 0, -2, 8, 13, -38, 18, 3, 38, 48, -14, -23, 53, 17, -17, 11, 35, 10, 1, -55, 35, 40, 19, -17, -34, 12, 40, -7, 9, 46, -36},
        timing = {5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16},
        weights = {39, 8, 97, 66, 23, 100, 45, 94, 3, 4, 61, 94, 7, 52, 89, 54, 87, 40, 89, 54, 11, 96, 33, 66},
        route = {4, 1, 5, 1, 5, 1, 1, 4, 9, 3, 4, 3, 2, 3, 8, 3, 6, 6},
        feedback = {
            hit = 2,
            miss = 8,
            reset = 2,
            lock = 14
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [54] = {
        id = 54,
        name = "angle_probe_h",
        layer = 4,
        priority = 26,
        miss_budget = 2,
        retry_window = 2,
        break_limit = 49,
        angles = {-32, 16, 0, -56, -20, -10, -55, 21, 26, 34, 6, 33, 11, 10, 47, 49, 12, 10, -46, 21, 53, -26, -53, -24, 50, -6, -7, 42, -24, -33, 49, -11},
        timing = {12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3},
        weights = {86, 83, 12, 93, 78, 91, 80, 77, 30, 55, 40, 45, 6, 83, 36, 41, 2, 43, 16, 29, 42, 99, 44, 73},
        route = {7, 5, 3, 4, 2, 5, 1, 9, 9, 7, 1, 6, 9, 8, 9, 9, 4, 9},
        feedback = {
            hit = 7,
            miss = 2,
            reset = 11,
            lock = 6
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = false
        }
    },
    [55] = {
        id = 55,
        name = "layer_merge",
        layer = 5,
        priority = 39,
        miss_budget = 3,
        retry_window = 3,
        break_limit = 52,
        angles = {-39, 27, 0, 7, 58, -22, 56, 24, 49, 41, -25, -37, 56, -33, -40, -2, 2, -15, 15, 41, 33, 30, -40, 50, 0, 11, -26, 55, -30, 42, -54, 14},
        timing = {3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6},
        weights = {33, 6, 27, 68, 33, 82, 15, 60, 57, 54, 67, 48, 57, 14, 83, 76, 69, 46, 91, 56, 25, 50, 55, 28},
        route = {3, 9, 1, 9, 8, 9, 1, 3, 2, 2, 9, 9, 9, 6, 1, 6, 2, 3},
        feedback = {
            hit = 1,
            miss = 9,
            reset = 3,
            lock = 17
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = false,
            delta = true
        }
    },
    [56] = {
        id = 56,
        name = "layer_split",
        layer = 6,
        priority = 52,
        miss_budget = 4,
        retry_window = 4,
        break_limit = 55,
        angles = {-46, 38, 0, -58, 30, -45, 39, 27, -45, 48, 50, 21, -16, 41, 1, -53, 3, -40, -41, 50, 24, -20, -16, 7, -50, 39, -45, 57, -47, 11, -51, 39},
        timing = {10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9},
        weights = {32, 29, 94, 95, 88, 73, 50, 43, 84, 53, 46, 51, 56, 93, 30, 63, 36, 1, 66, 31, 56, 1, 66, 83},
        route = {6, 2, 1, 3, 7, 6, 1, 8, 4, 6, 8, 3, 9, 4, 2, 3, 9, 6},
        feedback = {
            hit = 6,
            miss = 3,
            reset = 12,
            lock = 9
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = true,
            jitter = true,
            delta = true
        }
    },
    [57] = {
        id = 57,
        name = "feedback_left",
        layer = 7,
        priority = 65,
        miss_budget = 5,
        retry_window = 5,
        break_limit = 58,
        angles = {-53, 49, 0, 5, 2, 49, 22, 30, -22, 55, 8, -49, 29, -2, 31, 2, -7, 52, 9, -47, 15, 36, 8, -47, 17, -50, 53, -58, -53, -31, -37, -53},
        timing = {1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12},
        weights = {79, 52, 9, 70, 91, 64, 37, 26, 11, 4, 73, 54, 55, 24, 77, 98, 3, 4, 93, 6, 39, 4, 77, 90},
        route = {9, 6, 8, 8, 4, 1, 1, 4, 6, 1, 5, 6, 9, 2, 3, 9, 7, 2},
        feedback = {
            hit = 11,
            miss = 10,
            reset = 4,
            lock = 1
        },
        flags = {
            moving = false,
            airborne = true,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [58] = {
        id = 58,
        name = "feedback_right",
        layer = 8,
        priority = 78,
        miss_budget = 6,
        retry_window = 6,
        break_limit = 3,
        angles = {-2, 2, 0, -49, -26, 37, 16, 33, 12, -55, -23, -2, -43, -34, -56, -49, -6, 16, -47, -27, -5, -25, 32, 27, -33, -22, 45, -56, 47, 55, -34, -28},
        timing = {8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15},
        weights = {78, 75, 76, 97, 46, 55, 72, 9, 86, 3, 52, 57, 6, 55, 24, 85, 18, 7, 68, 81, 70, 55, 88, 45},
        route = {5, 1, 6, 2, 3, 7, 3, 7, 6, 5, 4, 7, 9, 9, 4, 8, 5, 5},
        feedback = {
            hit = 5,
            miss = 4,
            reset = 13,
            lock = 12
        },
        flags = {
            moving = true,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [59] = {
        id = 59,
        name = "feedback_center",
        layer = 9,
        priority = 91,
        miss_budget = 7,
        retry_window = 7,
        break_limit = 6,
        angles = {-9, 13, 0, 3, -54, 14, -1, 36, 35, -48, 52, 45, 2, 40, -26, 17, -5, -9, 14, -18, -14, 42, 56, -16, 34, -5, 26, -43, 41, 13, -20, -3},
        timing = {15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2},
        weights = {25, 98, 91, 24, 1, 94, 7, 92, 13, 2, 79, 60, 5, 86, 71, 20, 85, 10, 43, 8, 1, 6, 51, 100},
        route = {8, 5, 4, 5, 9, 2, 3, 3, 8, 9, 3, 1, 9, 7, 5, 5, 3, 8},
        feedback = {
            hit = 10,
            miss = 11,
            reset = 5,
            lock = 4
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    },
    [60] = {
        id = 60,
        name = "final_cycle",
        layer = 10,
        priority = 7,
        miss_budget = 2,
        retry_window = 8,
        break_limit = 9,
        angles = {-16, 24, 0, -51, 35, 2, -7, 28, 58, -41, 21, -25, 36, -3, 15, -34, -15, -34, -42, 2, -23, -19, -37, 58, -16, 23, 7, -41, 35, -18, -17, 22},
        timing = {6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8, 5},
        weights = {24, 73, 6, 99, 56, 85, 94, 23, 40, 53, 58, 63, 4, 17, 18, 7, 52, 65, 70, 83, 84, 9, 62, 55},
        route = {2, 9, 4, 1, 6, 8, 3, 8, 1, 6, 2, 4, 9, 5, 6, 2, 1, 2},
        feedback = {
            hit = 4,
            miss = 5,
            reset = 14,
            lock = 15
        },
        flags = {
            moving = true,
            airborne = true,
            ducking = true,
            jitter = false,
            delta = false
        }
    },
    [61] = {
        id = 61,
        name = "final_lock",
        layer = 1,
        priority = 20,
        miss_budget = 3,
        retry_window = 9,
        break_limit = 12,
        angles = {-23, 35, 0, 12, 7, -21, -24, 31, -36, -34, -21, 33, -36, -46, 45, 32, -14, 58, 19, 22, -43, 37, -24, 4, 51, 51, -12, -39, 18, 57, -3, 47},
        timing = {13, 6, 11, 12, 9, 2, 7, 8, 5, 14, 3, 4, 1, 10, 15, 16, 13, 6, 11, 12, 9, 2, 7, 8},
        weights = {71, 96, 73, 26, 11, 76, 29, 6, 67, 52, 85, 66, 55, 48, 65, 94, 19, 68, 45, 58, 15, 60, 73, 62},
        route = {5, 2, 2, 4, 5, 3, 3, 2, 3, 1, 8, 7, 7, 3, 7, 8, 8, 5},
        feedback = {
            hit = 9,
            miss = 12,
            reset = 6,
            lock = 7
        },
        flags = {
            moving = false,
            airborne = false,
            ducking = false,
            jitter = true,
            delta = true
        }
    }
        },
        layer_names = {
            [1] = "adaptive", [2] = "jitter", [3] = "delta", [4] = "desync", [5] = "static",
            [6] = "air", [7] = "moving", [8] = "dormant", [9] = "head", [10] = "body"
        },
        layer_index = {
            adaptive = 1, jitter = 2, delta = 3, desync = 4, static = 5,
            air = 6, moving = 7, dormant = 8, head = 9, body = 10
        },
        refresh_interval = 0.075,
        next_refresh = 0,
        max_history = 48
    }

    local function clamp(value, minimum, maximum)
        if value < minimum then return minimum end
        if value > maximum then return maximum end
        return value
    end

    local function normalize_yaw(value)
        while value > 180 do value = value - 360 end
        while value < -180 do value = value + 360 end
        return value
    end

    local function push(history, value, limit)
        history[#history + 1] = value
        while #history > limit do table.remove(history, 1) end
    end

    local function average(history, fallback)
        if #history == 0 then return fallback or 0 end
        local total = 0
        for _, value in ipairs(history) do total = total + value end
        return total / #history
    end

    local function latest_delta(history)
        if #history < 2 then return 0 end
        return normalize_yaw(history[#history] - history[#history - 1])
    end

    local function make_record(entity_index)
        return {
            entity = entity_index,
            active = true,
            created = globals.realtime(),
            updated = 0,
            sim_time = 0,
            old_sim_time = 0,
            eye_yaw = 0,
            old_eye_yaw = 0,
            lower_body_yaw = 0,
            old_lower_body_yaw = 0,
            velocity = 0,
            velocity_history = {},
            yaw_history = {},
            lower_body_history = {},
            delta_history = {},
            sim_history = {},
            center_history = {},
            body_yaw_history = {},
            predictor = {
                center_jitter = false,
                center_score = 0,
                center_direction = 0,
                body_yaw = false,
                body_score = 0,
                body_direction = 0,
                center_cycle = 0,
                body_cycle = 0,
                last_route = 'baseline'
            },
            layer_scores = {adaptive = 0, jitter = 0, delta = 0, desync = 0, static = 0, air = 0, moving = 0, dormant = 0, head = 0, body = 0},
            layers = {air = false, moving = false, ducking = false, dormant = false, jitter = false, desync = false, static = false, shot = false},
            misses = 0,
            hits = 0,
            consecutive_misses = 0,
            consecutive_hits = 0,
            profile_index = 1,
            profile_cursor = 1,
            route_cursor = 1,
            feedback_cursor = 1,
            resolved_angle = 0,
            previous_angle = 0,
            last_reason = "init",
            last_shot = 0,
            last_hit = 0,
            last_miss = 0,
            lock_until = 0,
            dormant_since = 0,
            resolver_revision = 0,
            confidence = 0,
            priority = 0,
            pending = false
        }
    end

    local function get_record(entity_index)
        local record = resolver.records[entity_index]
        if not record then
            record = make_record(entity_index)
            resolver.records[entity_index] = record
        end
        return record
    end

    local function any_custom_layer_enabled()
        for _, control in ipairs(menu.AimUtils.resolver) do
            if control.value then return true end
        end
        return false
    end

    local function layer_enabled(layer)
        local index = resolver.layer_index[layer]
        
        if not any_custom_layer_enabled() then return true end
        return index and menu.AimUtils.resolver[index] and menu.AimUtils.resolver[index].value or false
    end

    local function sign(value)
        if value > 0 then return 1 end
        if value < 0 then return -1 end
        return 0
    end

    local function analyze_center_jitter(record)
        if not menu.AimUtils.resolver_predictor.value or not menu.AimUtils.center_jitter.value then
            record.predictor.center_jitter = false
            record.predictor.center_score = 0
            return
        end
        local history = record.yaw_history
        if #history < 6 then return end
        local flips, centered, total = 0, 0, 0
        local previous = 0
        for index = math.max(1, #history - 11), #history do
            local value = normalize_yaw(history[index])
            local direction = sign(value)
            if math.abs(value) <= 68 then centered = centered + 1 end
            if previous ~= 0 and direction ~= 0 and direction ~= previous then flips = flips + 1 end
            if direction ~= 0 then previous = direction end
            total = total + 1
        end
        local mean = average(record.yaw_history, 0)
        local score = flips * 15 + centered * 6 - math.floor(math.abs(mean) * 0.25)
        record.predictor.center_score = score
        record.predictor.center_jitter = score >= 42 and math.abs(mean) <= 28
        record.predictor.center_direction = previous
        if record.predictor.center_jitter then
            record.predictor.center_cycle = record.predictor.center_cycle + 1
            record.predictor.last_route = 'center_jitter'
        end
    end

    local function analyze_body_yaw(record)
        if not menu.AimUtils.resolver_predictor.value or not menu.AimUtils.body_yaw_tracker.value then
            record.predictor.body_yaw = false
            record.predictor.body_score = 0
            return
        end
        local body = record.lower_body_history
        local eye = record.yaw_history
        if #body < 5 or #eye < 5 then return end
        local switches, magnitude, previous = 0, 0, 0
        for index = math.max(2, #body - 11), #body do
            local delta = normalize_yaw(body[index] - body[index - 1])
            local direction = sign(delta)
            magnitude = magnitude + math.abs(delta)
            if previous ~= 0 and direction ~= 0 and direction ~= previous then switches = switches + 1 end
            if direction ~= 0 then previous = direction end
        end
        local separation = math.abs(normalize_yaw((eye[#eye] or 0) - (body[#body] or 0)))
        local score = switches * 14 + math.floor(magnitude * 0.35) + math.floor(separation * 0.7)
        record.predictor.body_score = score
        record.predictor.body_yaw = score >= 38
        record.predictor.body_direction = previous
        if record.predictor.body_yaw then
            record.predictor.body_cycle = record.predictor.body_cycle + 1
            record.predictor.last_route = 'body_yaw'
        end
    end

    local function update_resolver_predictor(record)
        analyze_center_jitter(record)
        analyze_body_yaw(record)
    end

    local function score_layers(record)
        local scores = record.layer_scores
        for name in pairs(scores) do scores[name] = 0 end

        local yaw_delta = math.abs(latest_delta(record.yaw_history))
        local lby_delta = math.abs(latest_delta(record.lower_body_history))
        local velocity_avg = average(record.velocity_history, 0)
        local sim_delta = math.abs(latest_delta(record.sim_history))

        scores.adaptive = 12 + record.consecutive_misses * 7 + math.floor(yaw_delta * 0.2)
        scores.jitter = (record.layers.jitter and 60 or 0) + math.floor(yaw_delta * 1.5) + (record.consecutive_misses % 3) * 9 + record.predictor.center_score
        scores.delta = math.floor(lby_delta * 1.3) + math.floor(yaw_delta * 0.5) + (record.layers.desync and 18 or 0) + record.predictor.body_score
        scores.desync = math.floor(math.abs(normalize_yaw(record.eye_yaw - record.lower_body_yaw)) * 1.2) + record.consecutive_misses * 6
        scores.static = (record.layers.static and 52 or 0) + (velocity_avg < 4 and 22 or 0) + (yaw_delta < 4 and 14 or 0)
        scores.air = (record.layers.air and 70 or 0) + (record.layers.ducking and 8 or 0)
        scores.moving = (record.layers.moving and 65 or 0) + math.floor(velocity_avg * 0.25)
        scores.dormant = (record.layers.dormant and 85 or 0) + (record.dormant_since > 0 and 25 or 0)
        scores.head = (record.consecutive_misses >= 2 and 42 or 0) + (record.layers.jitter and 18 or 0)
        scores.body = (record.consecutive_misses >= 4 and 55 or 0) + (lby_delta > 35 and 20 or 0)
        scores.adaptive = scores.adaptive + math.floor(sim_delta * 4)
    end

    local function select_profile(record)
        score_layers(record)
        local best_index, best_score = record.profile_index, -math.huge
        for index, profile in ipairs(resolver.profiles) do
            local layer_name = resolver.layer_names[profile.layer]
            local score = record.layer_scores[layer_name] or 0
            score = score + profile.priority * 0.18
            score = score + (profile.weights[((record.feedback_cursor - 1) % #profile.weights) + 1] or 0) * 0.06
            if profile.flags.moving and record.layers.moving then score = score + 9 end
            if profile.flags.airborne and record.layers.air then score = score + 14 end
            if profile.flags.ducking and record.layers.ducking then score = score + 7 end
            if profile.flags.jitter and record.layers.jitter then score = score + 12 end
            if profile.flags.delta and record.layers.desync then score = score + 11 end
            if not layer_enabled(layer_name) then score = score - 1000 end
            if score > best_score then
                best_index, best_score = index, score
            end
        end
        record.profile_index = best_index
        record.priority = best_score
        record.confidence = clamp(math.floor(best_score), 0, 100)
        return resolver.profiles[best_index]
    end

    local function profile_angle(record, profile)
        local angle_index = ((record.profile_cursor - 1) % #profile.angles) + 1
        local route_index = ((record.route_cursor - 1) % #profile.route) + 1
        local route_value = profile.route[route_index]
        local angle = profile.angles[angle_index]
        local base_delta = normalize_yaw(record.eye_yaw - record.lower_body_yaw)
        local yaw_delta = latest_delta(record.yaw_history)
        local lby_delta = latest_delta(record.lower_body_history)

        if route_value == 1 then angle = angle + yaw_delta * 0.25 end
        if route_value == 2 then angle = angle - yaw_delta * 0.25 end
        if route_value == 3 then angle = angle + lby_delta * 0.35 end
        if route_value == 4 then angle = angle - lby_delta * 0.35 end
        if route_value == 5 then angle = angle + base_delta * 0.15 end
        if route_value == 6 then angle = -angle end
        if route_value == 7 then angle = angle + record.consecutive_misses * 7 end
        if route_value == 8 then angle = angle - record.consecutive_hits * 3 end
        if route_value == 9 then angle = angle + (record.layers.moving and 9 or -5) end

        if record.layers.air then angle = angle * 0.72 end
        if record.layers.ducking then angle = angle * 0.84 end
        if record.layers.dormant then angle = angle * 0.55 end
        if record.layers.jitter then angle = angle + (record.profile_cursor % 2 == 0 and 13 or -13) end
        if record.layers.desync then angle = angle + clamp(base_delta * 0.25, -24, 24) end
        if record.predictor.center_jitter then
            local center_routes = {-58, 58, -29, 29, -44, 44, -14, 14}
            local route = center_routes[((record.predictor.center_cycle + record.consecutive_misses - 1) % #center_routes) + 1]
            angle = route + record.predictor.center_direction * 6
        end
        if record.predictor.body_yaw then
            local body_routes = {-52, 52, -38, 38, -66, 66, -22, 22}
            local route = body_routes[((record.predictor.body_cycle + record.consecutive_misses - 1) % #body_routes) + 1]
            angle = route + record.predictor.body_direction * 8
        end
        return clamp(math.floor(normalize_yaw(angle)), -60, 60)
    end

    local function apply(record, profile)
        local target = record.entity
        if not entity.is_alive(target) or not entity.is_enemy(target) then return end
        local angle = profile_angle(record, profile)
        record.previous_angle = record.resolved_angle
        record.resolved_angle = angle
        record.resolver_revision = record.resolver_revision + 1
        resolver_log_cache[target] = {
            profile = profile.name,
            profile_id = profile.id,
            layer = resolver.layer_names[profile.layer] or 'unknown',
            angle = record.resolved_angle,
            confidence = record.confidence,
            priority = record.priority,
            misses = record.consecutive_misses,
            hits = record.consecutive_hits,
            revision = record.resolver_revision,
            eye_yaw = record.eye_yaw,
            lby = record.lower_body_yaw,
            velocity = record.velocity,
            flags = record.layers
        }
        
    end

    local function update_record(record)
        local target = record.entity
        if not entity.is_alive(target) or not entity.is_enemy(target) then
            record.active = false
            return
        end
        record.active = true
        local now = globals.realtime()
        local sim_time = entity.get_prop(target, "m_flSimulationTime") or 0
        local eye_yaw = entity.get_prop(target, "m_angEyeAngles[1]") or 0
        local lower_body_yaw = entity.get_prop(target, "m_flLowerBodyYawTarget") or eye_yaw
        local vx, vy, vz = entity.get_prop(target, "m_vecVelocity")
        local velocity = math.sqrt((vx or 0) * (vx or 0) + (vy or 0) * (vy or 0) + (vz or 0) * (vz or 0))
        local flags = entity.get_prop(target, "m_fFlags") or 0
        local duck = entity.get_prop(target, "m_flDuckAmount") or 0
        local dormant = entity.is_dormant(target)

        record.old_sim_time, record.sim_time = record.sim_time, sim_time
        record.old_eye_yaw, record.eye_yaw = record.eye_yaw, eye_yaw
        record.old_lower_body_yaw, record.lower_body_yaw = record.lower_body_yaw, lower_body_yaw
        record.velocity = velocity
        record.updated = now
        push(record.velocity_history, velocity, resolver.max_history)
        push(record.yaw_history, eye_yaw, resolver.max_history)
        push(record.lower_body_history, lower_body_yaw, resolver.max_history)
        push(record.delta_history, normalize_yaw(eye_yaw - lower_body_yaw), resolver.max_history)
        push(record.sim_history, sim_time, resolver.max_history)

        update_resolver_predictor(record)
        record.layers.air = bit.band(flags, 1) == 0
        record.layers.moving = velocity > 9
        record.layers.ducking = duck > 0.65
        record.layers.dormant = dormant
        record.layers.jitter = math.abs(latest_delta(record.yaw_history)) > 18
        record.layers.desync = math.abs(normalize_yaw(eye_yaw - lower_body_yaw)) > 22
        record.layers.static = velocity < 4 and math.abs(latest_delta(record.yaw_history)) < 5
        if dormant then
            record.dormant_since = record.dormant_since == 0 and now or record.dormant_since
        else
            record.dormant_since = 0
        end
    end

    function resolver:refresh()
        if not menu.AimUtils.bruteforce.value and not menu.AimUtils.defensive_fix.value and not any_custom_layer_enabled() then return end
        local now = globals.realtime()
        if now < self.next_refresh then return end
        self.next_refresh = now + self.refresh_interval
        for _, target in ipairs(entity.get_players(true)) do
            local record = get_record(target)
            update_record(record)
            local profile = select_profile(record)
            apply(record, profile)
        end
    end

    function resolver:on_miss(event)
        if not menu.AimUtils.bruteforce.value then return end
        local record = get_record(event.target)
        record.misses = record.misses + 1
        record.consecutive_misses = record.consecutive_misses + 1
        record.consecutive_hits = 0
        record.last_miss = globals.realtime()
        record.last_reason = event.reason or "unknown"
        if record.predictor.center_jitter then
            record.profile_cursor = record.profile_cursor + 2
            record.route_cursor = record.route_cursor + 3
            record.predictor.center_cycle = record.predictor.center_cycle + 1
            record.predictor.last_route = 'center_jitter_miss'
        elseif record.predictor.body_yaw then
            record.profile_cursor = record.profile_cursor + 3
            record.route_cursor = record.route_cursor + 4
            record.predictor.body_cycle = record.predictor.body_cycle + 1
            record.predictor.last_route = 'body_yaw_miss'
        else
            record.profile_cursor = record.profile_cursor + 1
            record.route_cursor = record.route_cursor + 1
            record.predictor.last_route = 'generic_miss'
        end
        record.feedback_cursor = record.feedback_cursor + 1
        local profile = select_profile(record)
        if record.consecutive_misses >= profile.miss_budget then
            record.profile_index = (record.profile_index % #self.profiles) + 1
            record.profile_cursor = record.profile_cursor + profile.feedback.miss
            record.route_cursor = record.route_cursor + profile.feedback.lock
        end
        apply(record, self.profiles[record.profile_index])
    end

    function resolver:on_hit(event)
        local record = get_record(event.target)
        record.hits = record.hits + 1
        record.consecutive_hits = record.consecutive_hits + 1
        record.consecutive_misses = 0
        record.last_hit = globals.realtime()
        record.profile_cursor = math.max(1, record.profile_cursor - 1)
        record.route_cursor = math.max(1, record.route_cursor - 1)
        record.feedback_cursor = record.feedback_cursor + 1
    end

    client.set_event_callback('paint', function() resolver:refresh() end)
    client.set_event_callback('aim_miss', function(event) resolver:on_miss(event) end)
    client.set_event_callback('aim_hit', function(event) resolver:on_hit(event) end)
end

local aimutils_log

do
    local hitgroups = {'generic', 'head', 'chest', 'stomach', 'left arm', 'right arm', 'left leg', 'right leg', 'neck', '?', 'gear'}
    local shots = {}

    local function bool_flag(value, text)
        return value and text or ''
    end

    local function resolver_context(target)
        local context = resolver_log_cache[target]
        if not context then return 'resolver=awaiting entity record' end
        local flags = context.flags or {}
        local layer_flags = table.concat({
            bool_flag(flags.air, 'AIR'), bool_flag(flags.moving, 'MOVE'), bool_flag(flags.ducking, 'DUCK'),
            bool_flag(flags.dormant, 'DORMANT'), bool_flag(flags.jitter, 'JITTER'), bool_flag(flags.desync, 'DESYNC')
        }, ','):gsub('^,+', ''):gsub(',+$', '')
        if layer_flags == '' then layer_flags = 'STATIC' end
        return string.format('resolver={profile=%s#%d layer=%s angle=%d conf=%d prio=%d rev=%d streak[h:%d/m:%d] eye=%.1f angle_delta=%.1f vel=%.1f flags=%s}',
            context.profile or '?', context.profile_id or 0, context.layer or '?', context.angle or 0,
            context.confidence or 0, context.priority or 0, context.revision or 0, context.hits or 0,
            context.misses or 0, context.eye_yaw or 0, context.lby or 0, context.velocity or 0, layer_flags)
    end

    local function output(kind, message)
        utils.printc(string.format('\\f<r>[\\f<ez>lait.lua\\f<r>] [\\f<ez>%s\\f<r>] %s', kind, message))
    end

    client.set_event_callback('aim_fire', function(event)
        if not menu.AimUtils.full_logs.value then return end
        local flags = table.concat({
            bool_flag(event.teleported, 'T'), bool_flag(event.interpolated, 'I'), bool_flag(event.extrapolated, 'E'),
            bool_flag(event.boosted, 'B'), bool_flag(event.high_priority, 'H')
        })
        shots[event.id] = {
            target = event.target,
            target_name = entity.get_player_name(event.target) or 'unknown',
            hitgroup = hitgroups[(event.hitgroup or 0) + 1] or '?',
            expected_damage = event.damage or 0,
            hit_chance = event.hit_chance or 0,
            backtrack = event.backtrack or 0,
            tick = event.tick or 0,
            flags = flags ~= '' and flags or '-',
            point = {event.x or 0, event.y or 0, event.z or 0},
            resolver = resolver_context(event.target)
        }
    end)

    client.set_event_callback('aim_hit', function(event)
        if not menu.AimUtils.full_logs.value then return end
        local shot = shots[event.id] or {}
        local name = entity.get_player_name(event.target) or shot.target_name or 'unknown'
        local group = hitgroups[(event.hitgroup or 0) + 1] or shot.hitgroup or '?'
        local health = entity.get_prop(event.target, 'm_iHealth') or 0
        output('HIT', string.format('target=%s | group=%s | damage=%d | hp=%d | hc=%.1f%% | expected=%d | bt=%d | tick=%d | flags=%s | point=[%.1f %.1f %.1f] | %s',
            name, group, event.damage or 0, health, event.hit_chance or shot.hit_chance or 0, shot.expected_damage or 0,
            shot.backtrack or 0, shot.tick or 0, shot.flags or '-', (shot.point or {{0,0,0}})[1], (shot.point or {{0,0,0}})[2],
            (shot.point or {{0,0,0}})[3], resolver_context(event.target)))
        shots[event.id] = nil
    end)

    client.set_event_callback('aim_miss', function(event)
        if not menu.AimUtils.full_logs.value then return end
        local shot = shots[event.id] or {}
        local name = entity.get_player_name(event.target) or shot.target_name or 'unknown'
        local group = hitgroups[(event.hitgroup or 0) + 1] or shot.hitgroup or '?'
        output('MISS', string.format('target=%s | group=%s | reason=%s | hc=%.1f%% | expected=%d | bt=%d | tick=%d | flags=%s | point=[%.1f %.1f %.1f] | %s',
            name, group, event.reason or '?', event.hit_chance or shot.hit_chance or 0, shot.expected_damage or 0,
            shot.backtrack or 0, shot.tick or 0, shot.flags or '-', (shot.point or {{0,0,0}})[1], (shot.point or {{0,0,0}})[2],
            (shot.point or {{0,0,0}})[3], resolver_context(event.target)))
        shots[event.id] = nil
    end)
end

local lagcomp_peek = {until_time = 0, pitch = 0, yaw = 0}
client.set_event_callback('aim_fire', function()
    if not menu.AimUtils.lagcomp.value then return end
    local pitch, yaw = client.camera_angles()
    lagcomp_peek.pitch = pitch or 0
    lagcomp_peek.yaw = yaw or 0
    lagcomp_peek.until_time = globals.curtime() + 0.45
end)

local defensive_core

do
    local catalog = {
    ["Default"] = {
        [1] = {
            id = 1, state = "Default", seed = 1122,
            pitch = {switch = {-89, 0, 89, 79, 20, 70, 82, -76, 47, 22, -23, -37, 3, -5, -39, 33, 5, 58, 24, -41, -17, -80, 73, -33, -20, -78, -22, 71}, jitter = {42, -68, -3, -79, 85, -48, 40, 86, 84, 42, 74, 66, 21, -52, -64, 76, 34, 43, -4, 31, -64, -20, -19, 17, 55, -20, 29, -85}, spin = {-86, -69, 41, -58, -29, -50, -2, 6, -58, -1, 55, -73, 39, 80, 27, 3, 63, 28, 84, -76, 68, -76, 68, -49, 67, 38, 17, -62}},
            yaw = {switch = {-60, 60, 0, -32, 60, 151, -168, -57, 35, 63, 39, -25, -101, -142, 166, -114, 130, -65, 88, -45, 92, 103, 25, -86, -128, 90, 118, 167, 163, -148, 100, 169, 72, -99, 68, -178}, jitter = {-166, -21, 102, 63, 154, 33, 180, -83, -42, -168, -49, -61, -107, 38, 78, 140, 174, 171, 58, -12, -90, 64, 28, -35, -72, -73, -169, -124, -108, -128, 26, -13, -138, 90, -72, 144}, spin = {171, -146, -136, 158, -113, -145, -134, -169, -59, -38, -77, -97, -173, -143, -70, 93, -143, 106, -32, 21, 149, 25, 31, 76, 44, -176, -95, -54, -18, -108, -48, 166, 13, -82, -152, 105}, three = {-90, 0, 90, -108, -19, 38, -87, 106, -76, 92, -165, -73, -179, 37, -158, -14, -99, -19}},
            ticks = {27, 2, 20, 16, 24, 18, 10, 4, 15, 20, 21, 20, 2, 23, 7, 22, 23, 11, 8, 24, 10, 20, 13, 2, 25, 22, 17, 14, 18, 8, 27, 4}, confidence = {53, 62, 63, 24, 57, 50, 23, 76, 9, 10, 83, 96, 73, 30, 19, 88, 45, 62, 39, 96, 49, 34, 7, 24}, route = {6, 7, 12, 5, 2, 7, 4, 1, 6, 11, 4, 5, 6, 7, 4, 9, 6, 11, 4, 1},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Default", seed = 1235,
            pitch = {switch = {-89, 0, 89, -4, 86, -26, 89, 37, -55, 46, -50, 52, 28, 87, -67, -83, 24, -29, 88, -50, 88, 54, 89, 39, 81, 66, -17, 42}, jitter = {-38, -1, 73, 80, -28, 35, 47, -43, -18, 3, 47, -24, 46, 40, 24, -40, 53, -44, -3, 22, 41, -2, -3, -27, -23, 8, 34, 65}, spin = {13, -2, -62, -78, 37, 33, 5, 56, 19, 23, -35, 16, 64, -7, -1, 3, -34, -59, -31, 31, -69, 58, 84, 23, 52, 66, 85, 88}},
            yaw = {switch = {-60, 60, 0, 111, -151, 66, 93, 25, 102, 130, 17, -70, -55, -137, -145, 4, 104, -114, 73, -102, 88, -34, -179, 74, -9, -46, 58, 9, 42, -1, -81, -59, -76, 141, -178, -72}, jitter = {140, 3, -138, -155, -57, -52, 80, -61, 85, -101, -71, -106, -61, 43, 68, -103, 148, 122, -17, -69, -34, -73, -176, -176, 107, -149, 132, 139, 132, 79, -155, 120, 75, -31, 103, -111}, spin = {116, -122, -15, -60, 37, 131, 127, -87, 68, 29, -159, -82, -67, -138, -20, 151, -169, -3, -47, -36, -156, -112, -173, -125, -138, 49, -155, -152, -139, 99, 132, -62, -135, 158, -37, -150}, three = {-90, 0, 90, 35, 131, -47, 174, -173, 51, 159, 174, -118, -73, 42, -108, 44, -125, -128}},
            ticks = {13, 2, 19, 10, 23, 22, 6, 14, 14, 30, 29, 6, 20, 18, 14, 16, 13, 7, 5, 2, 6, 10, 2, 7, 20, 30, 26, 26, 3, 16, 23, 19}, confidence = {54, 51, 32, 33, 10, 95, 80, 49, 46, 11, 100, 49, 94, 43, 16, 89, 98, 27, 32, 37, 98, 51, 100, 5}, route = {7, 8, 5, 10, 11, 12, 1, 2, 3, 12, 1, 2, 3, 8, 5, 6, 3, 12, 5, 10},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Default", seed = 1348,
            pitch = {switch = {-89, 0, 89, -24, -27, 57, -83, 87, 22, 70, -77, 25, 53, 0, 21, -20, 43, -53, 89, -59, 14, 72, -74, -5, 66, -85, 51, -50}, jitter = {61, 66, 33, -3, 38, -61, 54, 70, 59, 27, 20, 65, 71, -47, -4, 23, 72, -68, 61, -50, 83, -47, 13, 45, -38, -27, -77, 36}, spin = {-67, -51, 77, 81, -76, -63, 12, -10, 33, 47, -62, -11, 89, 85, -29, 66, -15, -83, 33, 22, 36, 13, -79, -84, -26, -85, -26, 59}},
            yaw = {switch = {-60, 60, 0, -107, -1, -19, -7, 47, -132, -164, -5, -115, -9, -132, -155, 62, 78, 138, 58, -159, 144, -171, -22, -67, 170, -122, -2, -89, -79, -155, 39, 134, 137, 80, -63, 94}, jitter = {85, 27, 43, -12, 93, -137, -20, 21, -149, -34, -93, -151, -15, 48, 118, 15, 122, 13, -32, -126, 22, 151, -19, -16, -135, 76, 72, -19, 11, -135, -35, -48, -73, -92, -143, 55}, spin = {61, -98, 166, 83, -174, 46, 27, -65, -166, 96, 180, -127, -21, -133, 30, -92, 166, -112, -62, -153, -100, 112, -16, 95, -19, -27, 86, 111, 101, -55, -109, 71, 78, 97, 78, 16}, three = {-90, 0, 90, 178, -80, -132, 74, -151, 178, -135, 92, -163, -27, 47, -118, 162, -151, -177}},
            ticks = {28, 2, 26, 12, 22, 26, 2, 3, 13, 11, 8, 13, 17, 13, 29, 2, 3, 11, 23, 9, 10, 29, 20, 12, 7, 17, 27, 30, 17, 24, 27, 5}, confidence = {55, 40, 49, 94, 63, 40, 37, 74, 83, 12, 17, 2, 63, 56, 13, 90, 51, 40, 25, 78, 95, 68, 93, 34}, route = {8, 9, 6, 3, 8, 5, 10, 11, 12, 5, 2, 7, 12, 9, 10, 11, 12, 5, 6, 11},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Default", seed = 1461,
            pitch = {switch = {-89, 0, 89, -44, 39, -39, -76, 21, -80, -85, 75, -65, -38, -87, -7, -20, 62, 39, -26, 48, 56, 27, 58, 67, -12, 59, 56, -79}, jitter = {-19, -46, -7, -23, -75, -41, 61, -59, -43, 51, -7, -25, -83, 45, -32, 86, -88, 24, -54, -59, 9, 87, 29, -62, 63, 1, -72, -56}, spin = {32, 16, 37, -2, -10, 20, 19, 40, -69, 8, -89, 78, -65, -2, 59, -50, 4, 9, -82, 13, -38, -32, -63, 51, -41, 59, -21, 30}},
            yaw = {switch = {-60, 60, 0, 36, 149, -104, -107, 129, -5, -97, -87, -160, 37, -127, -105, 180, 52, 29, -17, 145, -161, 53, 135, 93, -72, 103, -122, 174, 161, 52, -142, -94, -71, -41, 52, -161}, jitter = {30, 111, -137, 131, -118, 139, -120, 43, -22, 33, -115, -136, 31, 53, 168, 73, 96, -36, -47, 118, 18, 14, 138, -157, 44, 0, -48, -117, -110, 72, 145, 85, 140, 148, -28, 161}, spin = {6, -74, -14, -135, -24, -39, -73, 17, -39, 163, 158, -172, 25, -128, 20, 26, 140, -161, -77, 151, -104, -25, 141, -106, 160, -163, 26, 13, -20, 152, 71, -97, -70, -24, -168, 122}, three = {-90, 0, 90, -40, 70, 144, -26, -69, -56, -68, 70, -148, 19, 52, -68, -81, -117, 75}},
            ticks = {14, 2, 4, 14, 21, 30, 27, 13, 12, 21, 16, 20, 6, 8, 15, 25, 22, 7, 20, 16, 14, 19, 9, 25, 2, 25, 7, 13, 2, 24, 23, 20}, confidence = {56, 77, 66, 3, 16, 85, 94, 47, 20, 13, 34, 3, 84, 69, 62, 43, 4, 5, 18, 71, 92, 85, 86, 15}, route = {9, 10, 7, 12, 9, 10, 7, 12, 9, 6, 11, 4, 5, 10, 11, 4, 9, 10, 11, 8},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Default", seed = 1574,
            pitch = {switch = {-89, 0, 89, -64, -74, 44, -69, 71, -3, -61, -15, 24, -13, 68, -35, 43, 81, -48, 38, 39, -18, -18, 74, -40, -27, 87, -55, 71}, jitter = {80, 21, 69, -43, -9, 42, 68, 54, -29, 75, -34, -52, 5, -42, 56, 86, -6, 0, 10, -68, -65, 42, -18, 73, 48, -34, -4, -85}, spin = {-48, 83, -66, -22, 56, -76, 26, -26, 8, 32, 63, -12, 23, -89, 31, 13, 23, -15, -81, 4, 4, -77, 69, -56, 60, 87, 47, -62}},
            yaw = {switch = {-60, 60, 0, 119, -62, 172, 154, 151, 122, -90, -109, -145, 83, -122, -115, -63, 26, -20, -32, 28, -165, -84, -69, -48, 107, 27, 179, 76, 40, -102, -22, 39, 142, -162, 167, -55}, jitter = {-25, 135, -16, -87, 32, -6, 141, 125, 105, 100, 164, 180, 77, 58, 158, -170, 70, -145, -62, 61, 74, -123, -66, 3, 163, -136, -108, 146, 130, -82, -96, -143, -68, 27, 87, -94}, spin = {-49, -50, 107, 8, 126, -124, -173, 39, 88, -131, 136, 144, 71, -123, 70, 84, 114, 91, -152, 94, -48, -162, -63, 54, -82, 122, -34, -145, -141, -62, -170, 36, 83, -145, -53, -133}, three = {-90, 0, 90, 103, -141, 59, -126, -47, 71, -1, 48, 168, 65, 57, -78, 37, -143, -34}},
            ticks = {29, 2, 3, 16, 20, 5, 23, 2, 11, 2, 16, 27, 24, 3, 22, 19, 12, 3, 17, 15, 10, 9, 27, 30, 18, 12, 16, 25, 16, 3, 27, 14}, confidence = {57, 66, 35, 12, 69, 30, 51, 72, 57, 14, 51, 56, 5, 82, 59, 44, 57, 18, 11, 12, 41, 2, 79, 44}, route = {10, 11, 12, 5, 6, 3, 4, 9, 10, 7, 8, 1, 2, 11, 4, 1, 6, 11, 12, 5},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Default", seed = 1687,
            pitch = {switch = {-89, 0, 89, -84, -8, -52, -62, 5, 11, -37, -42, -3, 12, -19, 53, -73, -79, -72, -77, 30, 87, -63, -89, -84, 74, 52, 13, -21}, jitter = {0, -28, 29, -63, 57, -54, 75, -75, 48, -80, 55, 37, 30, -66, 28, -30, 13, -87, 11, -77, -23, -3, -2, -34, -30, -6, 64, 65}, spin = {51, -29, 73, -42, -57, 7, 33, 24, 85, 56, 36, 77, 48, 3, -60, 13, 42, 77, -17, -68, -70, 57, 85, 16, 45, 52, 52, 88}},
            yaw = {switch = {-60, 60, 0, -99, 28, 87, 54, -128, -112, -23, -131, 171, -172, -117, -65, 55, 0, -129, -47, -29, -109, 140, 28, 112, -135, -49, 59, -82, -81, 45, 158, 172, -6, 138, -79, 51}, jitter = {-80, 159, 165, -4, -179, -91, 41, 147, -129, 107, 142, 135, -178, 63, -153, -52, 44, 107, -77, 4, 130, 101, 31, 163, -19, 149, 133, 48, 9, 125, 84, -10, 145, -94, -159, 12}, spin = {-104, -26, -73, 151, -85, 152, 88, 121, -146, -64, 114, 159, 117, -118, 60, -159, 148, 42, -167, 37, 8, 62, 94, -87, 97, -14, -154, 118, 99, 145, 10, 169, -65, 95, 62, -27}, three = {-90, 0, 90, -115, 9, -26, 135, 35, -163, 66, 26, 123, 111, 62, -28, 95, -169, -83}},
            ticks = {7, 2, 10, 18, 19, 30, 19, 12, 10, 12, 24, 13, 13, 27, 8, 13, 2, 7, 14, 22, 14, 28, 16, 6, 13, 20, 17, 8, 30, 11, 23, 29}, confidence = {58, 55, 52, 21, 22, 75, 8, 45, 46, 15, 20, 9, 26, 95, 8, 45, 10, 83, 56, 53, 38, 67, 72, 25}, route = {3, 12, 1, 10, 3, 8, 1, 10, 7, 8, 5, 10, 11, 12, 5, 6, 3, 4, 1, 2},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Default", seed = 1800,
            pitch = {switch = {-89, 0, 89, 75, 58, 31, -55, 55, 88, -13, -69, 86, 37, 73, 25, -10, 3, 20, -13, -42, -50, 71, -73, -12, 59, 80, 18, -50}, jitter = {-80, 39, -74, -83, -56, 29, 82, 38, -54, -56, 28, -53, 55, 26, -63, 33, 32, 5, 75, 30, 82, -48, 14, 38, 71, -41, 69, -27}, spin = {-29, 38, -30, -62, 9, -89, 40, -42, -17, 80, 9, 50, 73, -21, -88, 76, 61, 53, 47, -77, 35, 12, -78, -28, -33, 80, -59, 59}},
            yaw = {switch = {-60, 60, 0, 44, 178, 2, -46, -106, 15, 44, -153, 126, -126, -112, -15, 113, -26, -178, -62, -86, -53, 3, -176, -89, 44, 176, -1, -180, 159, -109, -83, -56, -154, 17, 36, 157}, jitter = {-135, -178, -75, 139, -29, -176, -59, -132, -2, 174, 120, 150, -132, 68, -163, 66, 18, 58, -152, -53, 126, -36, -173, 22, 100, 73, 73, -110, -112, -29, -157, 123, -3, -155, -44, 118}, spin = {142, 58, 48, -127, 65, 67, -12, 143, -19, 3, 32, 114, -138, -113, 110, -41, 122, -67, 179, -80, 4, -75, -170, 73, -145, -90, 147, 20, -22, -9, -171, -59, 148, 34, 177, 79}, three = {-90, 0, 90, 28, 159, -111, 35, 57, -36, 133, 4, 78, 157, 67, 22, -148, 166, 169}},
            ticks = {22, 10, 9, 20, 18, 5, 15, 30, 30, 22, 3, 20, 2, 22, 15, 28, 21, 3, 3, 29, 18, 26, 5, 19, 29, 7, 26, 12, 15, 19, 27, 15}, confidence = {59, 44, 21, 30, 75, 20, 17, 70, 83, 16, 37, 62, 47, 8, 5, 46, 63, 48, 49, 94, 35, 84, 65, 6}, route = {4, 9, 6, 3, 12, 1, 10, 7, 4, 9, 2, 3, 8, 1, 6, 11, 8, 5, 2, 3},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Default", seed = 1913,
            pitch = {switch = {-89, 0, 89, 55, -55, -65, -48, -11, -14, 11, 83, -4, 62, -14, -66, -10, 22, -4, -12, -51, 55, 26, -57, 60, -19, 45, 86, -79}, jitter = {-44, -73, 65, 76, 10, -67, 89, 88, 23, -32, 1, 36, 80, -61, 88, -83, 51, -19, -40, 21, 8, 86, 30, -6, 56, -13, -42, -56}, spin = {70, -74, -70, -82, 75, -6, 47, 8, 60, -75, -81, -40, -81, 71, 63, -40, 80, -34, -68, -86, -39, -33, -62, 44, -48, 45, 9, -33}},
            yaw = {switch = {-60, 60, 0, -174, -33, -83, -146, -24, 142, 111, -175, 81, -80, -47, -25, -130, -52, 74, -137, -143, -57, -134, -19, 131, 163, 100, -61, 83, 38, 98, 97, 77, -1, -104, 151, -98}, jitter = {171, -154, 106, -79, 121, 100, -159, -110, 125, -120, 98, 105, -86, 73, -113, 124, 52, -51, -167, -170, -179, -173, -16, -179, -82, -63, 13, 153, 128, 118, 23, -105, 150, 85, 71, -137}, spin = {87, 82, -132, 16, -146, -18, -112, -136, 108, 10, 10, 69, -92, -108, 160, 77, 96, -176, 164, -137, 60, 149, -13, -128, 34, 135, 27, -138, -143, -163, -51, 74, 0, -87, -69, -176}, three = {-90, 0, 90, 111, -52, 165, -65, 139, 31, -161, -78, 93, -98, 72, 12, -30, 140, 120}},
            ticks = {8, 10, 16, 22, 17, 9, 11, 11, 29, 3, 11, 27, 28, 17, 30, 22, 11, 7, 29, 7, 22, 16, 15, 24, 24, 15, 27, 24, 8, 19, 23, 30}, confidence = {60, 33, 38, 39, 28, 65, 74, 43, 20, 17, 54, 63, 68, 21, 2, 99, 16, 61, 42, 87, 84, 1, 58, 35}, route = {5, 10, 7, 8, 9, 6, 7, 8, 1, 10, 3, 12, 5, 2, 11, 4, 5, 10, 3, 12},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Default", seed = 2026,
            pitch = {switch = {-89, 0, 89, -28, 11, 18, -41, 39, 63, 35, 56, 85, 87, 78, 85, 53, 41, 88, 52, -60, -19, -19, -41, 16, -34, 73, -88, 71}, jitter = {55, -6, -38, 56, 76, 16, -83, 22, -79, -8, -26, 9, -74, 31, 60, -83, 70, 73, 24, 12, 50, 41, 46, 66, -22, -48, -37, -85}, spin = {-10, 56, 6, 77, -38, 77, 54, -58, -42, -51, 71, 49, -56, -16, -28, 23, -80, 58, -67, 21, 3, -78, -46, 0, 53, 73, 14, -62}},
            yaw = {switch = {-60, 60, 0, -31, 117, -168, 115, -2, -92, 178, 104, 96, -34, -42, 25, -12, -78, 25, -152, 101, -1, 90, 138, -70, -19, -36, 180, -15, -83, -56, -144, -151, -149, 136, -95, 8}, jitter = {116, -70, -134, 64, -90, 15, 102, -28, -109, -53, 76, 60, -40, 138, -63, -119, 26, -100, 179, 134, -123, 51, 141, -19, 37, -139, -107, 55, 7, -36, 143, 28, 2, -36, -175, -31}, spin = {32, 106, -11, 159, 4, -103, 149, -114, 175, 77, -12, 84, -46, -103, 150, 135, 70, 136, 149, 167, 116, 72, 144, 92, 153, 59, -33, 125, 97, -16, 129, -154, 153, 153, 46, -70}, three = {-90, 0, 90, -107, 98, 80, -165, 161, 158, -154, -100, 48, -52, 77, 62, 88, 114, 11}},
            ticks = {23, 10, 15, 16, 16, 13, 7, 29, 28, 13, 19, 5, 17, 12, 8, 16, 30, 3, 26, 6, 18, 6, 4, 8, 11, 2, 7, 7, 22, 27, 27, 16}, confidence = {61, 22, 7, 48, 81, 10, 31, 68, 57, 18, 71, 16, 37, 34, 51, 100, 17, 26, 35, 28, 81, 18, 3, 16}, route = {6, 11, 12, 1, 6, 11, 4, 5, 10, 11, 12, 9, 10, 3, 12, 1, 2, 3, 8, 9},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Default", seed = 2139,
            pitch = {switch = {-89, 0, 89, -48, 77, -78, -34, -27, -39, 59, -34, 58, -4, -9, -6, -63, 60, 1, -63, -69, 23, -64, -25, 88, 67, 38, -20, -21}, jitter = {-25, 61, -78, -27, -37, -80, -76, 72, -2, 16, -53, -81, 14, -56, -31, -20, 89, 49, 88, -60, -24, -4, 62, 22, -37, -20, 31, 65}, spin = {89, -56, -34, 57, 28, -19, 61, -8, 35, -27, 44, -41, -31, 76, -56, 23, -61, 34, -3, 12, -71, 56, -30, 72, 38, 38, 82, 88}},
            yaw = {switch = {-60, 60, 0, 112, -94, 108, -45, 80, 35, -116, 82, 51, 12, -37, 15, 106, -44, -84, -167, 44, 55, -47, -66, 90, 100, -112, 120, -173, 157, 91, 36, 42, 64, 75, 80, 114}, jitter = {61, -46, 47, -154, 60, -70, 2, -6, 18, 14, -6, 15, 6, 143, -73, -1, 0, 152, 164, 77, -67, -86, -63, -160, -145, 86, -167, -43, -114, 171, -38, 161, -146, -97, -60, 75}, spin = {-23, 130, 170, -59, 154, 173, 49, -32, -59, 144, -34, 39, 0, -98, -161, -108, 44, 27, 74, 110, 112, -65, -60, -109, -89, -17, -93, 27, -24, -170, -112, -21, 5, 92, -140, 36}, three = {-90, 0, 90, 36, -113, -5, 96, -118, -76, -87, -122, 3, -6, 82, 52, 146, 88, -98}},
            ticks = {9, 10, 22, 18, 15, 17, 3, 10, 27, 23, 19, 20, 6, 7, 23, 10, 20, 7, 23, 13, 22, 25, 22, 13, 6, 10, 16, 11, 7, 6, 23, 2}, confidence = {62, 59, 24, 9, 34, 55, 88, 41, 94, 19, 88, 69, 58, 47, 48, 1, 70, 39, 80, 69, 78, 35, 96, 97}, route = {7, 12, 1, 6, 3, 4, 1, 6, 7, 12, 9, 2, 7, 4, 5, 6, 11, 4, 9, 6},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Default", seed = 2252,
            pitch = {switch = {-89, 0, 89, -68, -36, 5, -27, 23, 38, 83, -61, -32, 21, 83, -34, 0, 79, -23, 1, 38, -51, 70, -72, 44, 52, 66, 48, -50}, jitter = {74, -51, 61, -47, 29, 3, -69, -57, 75, 40, 36, 8, 39, 36, -59, 43, -71, -38, 89, -69, 81, -49, 78, -85, 64, -55, -80, -27}, spin = {9, 11, -74, -26, -85, 64, 68, -74, -67, -3, 17, -68, 57, -11, 32, 86, -42, -53, 61, 3, 34, 11, -14, -35, -40, 66, -29, 59}},
            yaw = {switch = {-60, 60, 0, -106, 56, 23, -145, 102, 162, -49, 60, 6, 118, -32, 65, 164, -70, 168, 179, -13, 51, 177, 91, -51, -82, 113, 0, 90, 36, -63, 156, 175, -84, -46, -166, -81}, jitter = {6, -22, -133, -11, -151, -155, -98, 76, 85, 81, -28, 30, 52, 148, -23, 117, -26, 43, 89, -40, -71, -163, 94, 0, -26, 10, 74, 160, 126, 17, 82, -7, 67, 143, 55, -120}, spin = {-78, 154, -10, 84, -57, 88, -51, -10, 68, -150, -56, -6, 46, -33, -171, 10, 18, -22, 59, -7, 168, 159, 97, 111, 90, -153, 148, -71, -145, 37, 68, 112, -143, -29, -25, -159}, three = {-90, 0, 90, 179, 37, -90, -4, -96, 51, -20, -144, -42, 40, 87, 102, -97, 62, -147}},
            ticks = {24, 10, 29, 20, 14, 21, 28, 28, 26, 25, 27, 27, 24, 2, 9, 25, 18, 3, 20, 20, 26, 15, 11, 18, 22, 26, 17, 23, 21, 14, 27, 17}, confidence = {63, 48, 41, 18, 87, 100, 45, 66, 31, 20, 57, 22, 79, 60, 97, 2, 23, 4, 73, 10, 27, 52, 89, 26}, route = {8, 1, 2, 3, 12, 9, 10, 3, 4, 1, 6, 11, 4, 5, 6, 11, 8, 9, 10, 7},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Default", seed = 2365,
            pitch = {switch = {-89, 0, 89, -88, 30, 88, -20, -43, -64, 44, -88, 57, 46, -4, -62, 0, -81, 69, 2, 29, 54, 25, -56, -63, -26, -85, 53, -79}, jitter = {-6, 79, -42, -67, -84, 86, -62, 56, -27, 64, 9, -19, 64, -51, 29, -73, -52, 54, -26, -78, -56, 85, 31, -13, 49, -27, -75, -56}, spin = {-71, 78, 2, -46, -19, -32, 75, -24, 10, 21, -10, 21, 82, 81, 4, -30, 40, -77, -54, -6, 76, -34, -61, -79, -55, 31, -24, -33}},
            yaw = {switch = {-60, 60, 0, -23, -155, -62, 116, -177, -132, 18, 38, -39, 164, -27, 115, -79, -96, 119, 164, -130, 107, 100, -113, 109, 37, 37, -60, -8, -85, 144, -25, -53, 69, -167, -51, 25}, jitter = {-49, 2, -12, 132, -1, 121, 163, 98, -149, 148, -50, -15, 158, 153, -33, 175, -52, -6, 74, -97, -15, 61, -110, -141, 153, -126, 14, 62, 5, 164, -99, 126, -141, 22, 170, -14}, spin = {-133, -123, 111, -134, 93, 3, -151, 12, -166, -83, -138, -51, 152, -28, -121, 128, -8, -131, 44, -64, -137, 22, -107, -90, -152, 132, 88, 132, 95, -117, -173, -56, 70, -150, 90, -53}, three = {-90, 0, 90, -39, -174, -175, -104, -14, 178, 47, -166, -27, 86, 152, 152, 21, 36, 105}},
            ticks = {10, 10, 28, 22, 13, 25, 24, 9, 25, 6, 6, 5, 13, 26, 16, 19, 8, 28, 9, 27, 22, 5, 29, 2, 17, 5, 26, 6, 6, 22, 23, 3}, confidence = {64, 37, 10, 27, 40, 45, 2, 39, 68, 73, 74, 23, 100, 73, 94, 55, 76, 17, 66, 3, 24, 69, 82, 7}, route = {9, 2, 7, 8, 9, 2, 7, 4, 1, 2, 3, 8, 1, 6, 7, 4, 5, 10, 11, 4},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Default", seed = 2478,
            pitch = {switch = {-89, 0, 89, 71, -83, -8, -13, 7, 13, 68, 64, -33, 71, 88, 26, 63, -62, 45, 66, 20, -83, -20, -40, 9, -41, 59, -58, 8}, jitter = {-86, -33, -82, -87, -18, -10, -55, -73, 50, 25, -18, 70, 89, 41, 1, -73, -33, 30, 38, -87, 49, 40, 47, -57, -29, -62, -7, -85}, spin = {28, -34, -38, -66, 47, 51, 82, 89, 24, 45, 79, -69, -72, -6, -24, 33, 59, 15, 10, -78, 2, -16, -45, -7, 46, 59, 44, -62}},
            yaw = {switch = {-60, 60, 0, 120, -5, -147, 16, -155, -5, 85, 16, -24, -151, -22, 105, 39, -122, 10, 89, 174, 163, -37, -16, -32, -145, -99, -120, -166, 155, -10, 95, 80, -79, 133, 64, 131}, jitter = {-104, 26, 169, -86, 149, 36, 63, 180, -22, -146, -72, -60, -157, 158, 17, -68, -78, -115, 59, -154, 41, -76, -13, 19, -89, 159, -46, -36, -116, 10, 81, -102, 72, -99, -76, 92}, spin = {173, -99, -69, 9, -118, -82, 110, 94, -39, -16, -160, -36, -163, -23, -71, -175, -34, 121, 29, -121, -141, -115, 50, 70, 27, -4, -32, 34, -26, 90, 7, 77, -138, 90, -156, 53}, three = {-90, 0, 90, 104, -24, 101, 157, 8, -56, 114, 113, -72, -169, 157, 142, 139, 70, 56}},
            ticks = {25, 18, 6, 24, 12, 29, 20, 27, 24, 16, 14, 12, 10, 29, 2, 13, 27, 3, 6, 26, 26, 24, 18, 7, 4, 21, 27, 18, 20, 22, 27, 26}, confidence = {65, 26, 27, 36, 93, 90, 59, 64, 5, 74, 91, 76, 21, 86, 91, 56, 29, 82, 59, 44, 21, 86, 75, 36}, route = {10, 11, 8, 1, 6, 7, 4, 5, 10, 3, 4, 5, 10, 7, 12, 1, 2, 3, 4, 1},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Default", seed = 2591,
            pitch = {switch = {-89, 0, 89, 51, -17, 75, -6, -59, -89, -87, 37, -60, -83, 1, -2, -53, -43, -42, -49, 11, 22, -65, -24, -35, 60, 87, -53, -21}, jitter = {13, 34, -6, 72, 48, 73, -48, 40, 64, 49, -45, -20, -65, -46, 89, -10, -14, -57, -77, 20, -25, 58, 63, 15, -44, -34, -2, 2}, spin = {-52, 33, 38, -86, -66, 71, 89, -40, -78, 69, 52, 20, -47, 86, 64, 33, 78, -72, 11, -87, -72, -61, -29, -51, 31, 24, 49, 88}},
            yaw = {switch = {-60, 60, 0, -98, 145, 129, -84, -73, 122, 152, -66, -69, -105, -17, 155, 157, -148, -39, 74, 117, 159, -174, 141, 128, -26, -175, 121, 97, 34, -164, -86, -148, 134, 12, 179, -124}, jitter = {-159, 50, -71, -3, -62, -49, -37, -159, 105, -79, -94, -105, -111, 163, 7, 50, -104, -164, 44, 150, 37, 148, 144, 179, 90, 23, -166, 167, 124, -144, -160, 31, -76, -160, 39, -163}, spin = {118, -75, 52, 152, 32, -167, 10, 116, 88, 51, 179, -81, -117, -18, -81, -57, -60, 72, -46, 123, -85, 109, 147, -71, 146, -80, -92, -64, -87, -124, 127, -151, 75, 29, -41, 159}, three = {-90, 0, 90, -114, 126, 16, 57, 90, 71, -180, 91, -117, -123, 162, -169, -164, 44, -53}},
            ticks = {11, 18, 5, 26, 11, 4, 16, 8, 23, 26, 22, 27, 28, 24, 9, 7, 17, 28, 3, 4, 30, 14, 7, 20, 28, 29, 7, 22, 5, 30, 23, 12}, confidence = {18, 15, 96, 45, 46, 35, 16, 37, 42, 75, 8, 29, 90, 47, 40, 57, 82, 47, 52, 85, 70, 3, 68, 17}, route = {11, 12, 1, 6, 3, 12, 1, 2, 11, 8, 1, 10, 3, 8, 1, 6, 11, 4, 5, 10},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Default", seed = 2704,
            pitch = {switch = {-89, 0, 89, 31, 49, -21, 1, -9, -75, -63, -53, 29, 5, -86, 86, -53, -24, -66, 15, -61, -52, -47, -8, 37, 45, 52, 15, -50}, jitter = {-67, -78, -46, 52, -65, -23, -41, -89, -38, 73, -72, 69, 23, 46, 61, 53, 68, -81, -76, 11, 80, 13, 79, -29, 57, -6, 66, -27}, spin = {-16, -16, -2, 73, 0, -25, -83, 73, -1, 30, 25, -7, -22, -1, 36, -83, -82, 83, 75, 83, -30, 73, -13, 21, -47, 52, -62, 59}},
            yaw = {switch = {-60, 60, 0, 45, -66, 44, 177, -51, -112, -142, -88, -114, -59, -12, 145, -146, -174, -148, 59, 60, -146, 50, -63, -73, 153, 50, 61, -1, -87, -17, 34, -15, -74, -109, -67, -18}, jitter = {87, 134, 110, 140, 88, -134, -137, -77, -129, -12, -116, -90, -65, 168, 57, 108, -130, 88, 29, 33, 93, 11, -60, 38, -152, -53, 135, 69, 3, 63, 20, 164, 137, 80, 154, -57}, spin = {63, -51, -128, -126, -179, 49, -90, -163, -146, 118, 157, -126, -71, -13, -31, 61, -86, -37, -61, 66, -29, -28, -57, 89, -36, 145, -152, 139, 153, 83, -54, -18, -73, -92, 74, -96}, three = {-90, 0, 90, 29, -85, -69, -43, 112, -163, -113, 69, -102, -77, 167, -179, -46, 18, -162}},
            ticks = {26, 18, 12, 28, 10, 8, 12, 26, 22, 7, 22, 5, 17, 19, 24, 22, 7, 3, 29, 11, 26, 4, 17, 25, 15, 16, 16, 5, 19, 9, 27, 27}, confidence = {19, 4, 13, 54, 99, 80, 73, 62, 31, 76, 25, 82, 11, 60, 37, 58, 35, 60, 97, 78, 67, 20, 61, 98}, route = {12, 1, 2, 11, 12, 5, 10, 3, 8, 9, 10, 7, 12, 5, 6, 11, 8, 9, 6, 11},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Default", seed = 2817,
            pitch = {switch = {-89, 0, 89, 11, -64, 62, 8, -75, 2, -39, -80, -61, 30, 6, 58, 10, -5, 26, 79, -70, -10, 87, 8, -70, -33, 80, 83, -79}, jitter = {32, -11, 30, 32, 1, 60, -34, 24, 39, -82, 17, 42, 48, -41, 33, 53, 87, 11, -12, 2, -57, -32, -84, 43, 42, -41, -45, -56}, spin = {83, 51, 74, 53, 66, 58, -76, -56, 76, 54, -2, 82, 66, -88, -55, -20, -63, -4, -40, 74, 75, 28, 3, -86, 54, 17, 6, -33}},
            yaw = {switch = {-60, 60, 0, -173, 84, -41, 77, 31, 15, -135, -110, -159, 47, -7, -166, -28, 161, 104, 44, -57, -90, -87, 94, 147, -89, -26, -59, -99, 153, -171, -147, 118, 139, 131, 48, 88}, jitter = {32, 158, -130, -78, 178, 142, 124, -55, -2, 55, 163, -135, -19, 173, 107, -135, -156, 39, -46, -24, 149, -126, 97, -163, 27, 172, 15, -29, -118, -91, 140, -64, -71, -41, -92, 49}, spin = {8, -27, -7, 17, -29, -36, 171, -141, -19, -176, 135, -171, -25, -8, -41, 119, -52, -86, -76, 9, -33, -165, 100, -112, 83, 69, 89, 41, 32, -71, 66, 115, 140, 148, -172, 10}, three = {-90, 0, 90, 112, 65, -154, -143, -167, -36, -46, 47, -147, -31, 172, -129, 72, -8, 150}},
            ticks = {12, 18, 11, 30, 9, 12, 8, 7, 21, 17, 30, 12, 6, 14, 10, 16, 26, 28, 18, 10, 30, 23, 6, 30, 10, 3, 17, 17, 4, 17, 23, 13}, confidence = {20, 41, 82, 63, 52, 77, 30, 35, 68, 77, 94, 83, 32, 73, 86, 11, 88, 25, 90, 19, 64, 37, 6, 27}, route = {1, 2, 7, 4, 9, 10, 7, 12, 5, 10, 7, 4, 9, 6, 7, 8, 5, 2, 7, 8},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Default", seed = 2930,
            pitch = {switch = {-89, 0, 89, -72, 2, -34, 15, -25, 79, -15, 72, 28, 55, -81, 30, 73, 77, -61, 80, -79, -84, 42, 24, 65, -48, 45, 88, 8}, jitter = {-48, 56, -10, 12, 67, -36, -27, 74, -63, -58, -10, -48, 73, 51, -58, -63, -73, -13, 52, -7, 48, -77, -68, -64, -36, -13, -40, -85}, spin = {3, -61, 34, 33, -47, -38, -69, 57, -26, 78, -29, -8, -88, 4, -83, -20, -44, -28, 24, 2, 1, -17, 19, 49, 39, 45, 11, -62}},
            yaw = {switch = {-60, 60, 0, -30, -127, -126, -23, 53, 142, -68, -132, -144, 93, -2, -116, 90, 135, 55, -31, -114, -34, 137, -110, -54, 90, -162, -119, 104, 32, 36, -27, -110, -9, 70, 163, -167}, jitter = {-23, -179, 51, 65, -33, 57, 24, 27, 125, 122, 141, -180, 87, 178, 97, -17, 179, -70, -61, -81, 145, 98, -107, -3, 146, 96, -45, -127, -179, 56, -41, 69, 142, -102, 23, 155}, spin = {-47, -3, 174, 160, 121, -121, 71, -59, 108, -109, 53, -156, 21, -3, 9, -124, -78, 166, -91, -48, 23, 59, -104, 108, -99, -67, 29, -57, -89, 136, -115, -113, -68, 87, -57, 116}, three = {-90, 0, 90, -106, -146, 122, 118, -145, 91, 21, 25, 169, 15, 177, -79, 130, -34, 41}},
            ticks = {27, 18, 18, 24, 8, 16, 25, 25, 12, 27, 9, 19, 24, 9, 17, 10, 16, 24, 15, 17, 5, 13, 24, 14, 26, 11, 26, 21, 18, 17, 27, 28}, confidence = {21, 30, 99, 72, 5, 22, 87, 60, 5, 78, 11, 36, 53, 86, 83, 12, 41, 38, 83, 60, 61, 54, 99, 8}, route = {2, 3, 8, 9, 6, 3, 4, 1, 2, 11, 4, 1, 6, 7, 8, 1, 10, 3, 8, 5},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Default", seed = 3043,
            pitch = {switch = {-89, 0, 89, 87, 68, 49, 22, 88, -23, 9, 45, 1, 80, 11, -61, -43, -83, -85, -35, -88, 21, -3, -23, -42, 53, 73, -23, -21}, jitter = {51, 7, -50, -71, -46, 47, -20, 8, 14, -34, -37, 41, -81, -36, -86, 0, -54, 79, -63, -79, -26, 57, -52, 71, -51, -48, 28, 2}, spin = {-77, 6, -6, 13, 19, 45, -62, -72, 51, -77, 60, -35, -63, -83, 68, 43, -25, 64, 25, -7, 43, -62, 35, -58, -39, 73, 79, 88}},
            yaw = {switch = {-60, 60, 0, 113, 23, 150, -123, 135, -92, -1, -154, 172, 139, 3, -126, 148, 109, -54, -46, -171, -38, 0, 47, 106, -152, 123, -179, 6, -89, -118, 153, 83, -157, -51, -83, -61}, jitter = {-78, -155, 172, -153, 117, -28, -76, 49, -109, 129, 119, 136, 133, -178, 147, 101, -148, -179, -76, -138, -160, -39, 50, -144, -36, -40, -105, 76, 61, -98, 79, -159, -6, 138, -163, -100}, spin = {-102, 81, -66, -58, -90, 155, -29, -37, -126, -42, 31, 160, 127, 2, -1, -6, -104, 117, -106, -165, 79, -78, 53, -93, 20, -143, -31, -155, 151, -78, 5, 20, 145, -34, 58, -139}, three = {-90, 0, 90, 37, 4, 37, 18, -63, 158, 88, -57, 124, 121, -179, -89, -113, -60, -8}},
            ticks = {13, 26, 17, 26, 7, 20, 21, 6, 11, 8, 17, 5, 13, 4, 3, 25, 6, 28, 12, 24, 30, 3, 13, 19, 21, 27, 27, 4, 3, 25, 23, 14}, confidence = {22, 19, 68, 33, 58, 67, 44, 33, 42, 79, 28, 89, 74, 99, 32, 13, 94, 3, 76, 1, 10, 19, 92, 89}, route = {3, 4, 1, 2, 3, 8, 1, 10, 11, 12, 5, 6, 3, 8, 1, 6, 7, 8, 1, 6},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Default", seed = 3156,
            pitch = {switch = {-89, 0, 89, 67, -45, -47, 29, -41, 54, 33, 18, -89, -74, -76, -89, -43, -64, 7, 29, 19, 63, -48, -7, -86, 38, 38, -18, -50}, jitter = {-29, 74, 26, 88, 20, -49, -13, 58, -88, -10, -64, -49, -56, 56, 2, 63, -35, -8, 1, -88, 16, 12, 80, -36, 50, -20, 33, -27}, spin = {22, 73, 70, -70, 85, -51, -55, 41, -51, -53, 33, 54, -38, 9, -23, -73, -6, -23, 89, -16, -31, 72, -12, 14, -54, 38, 84, -4}},
            yaw = {switch = {-60, 60, 0, -105, 173, 65, 138, 157, 35, 66, 125, 127, -176, 8, -76, -95, 83, -103, -61, 133, 18, -137, -157, -35, 27, 47, 62, -92, 151, 29, -28, -145, -4, -172, 32, 105}, jitter = {-133, -131, -8, -10, -94, -113, -176, 131, 18, -165, 97, 151, 179, -173, 137, 159, -174, 133, -91, 106, -104, -176, -154, 16, 83, -116, 136, -22, -60, 109, -102, 34, -154, 17, -48, 66}, spin = {-157, 105, 115, 85, 60, 70, -129, 45, -59, -35, 9, 115, 173, 7, 49, 112, -130, 8, 180, 139, 135, 146, -151, 127, -162, 82, -151, 48, 30, 129, -176, -148, -3, -155, 173, 27}, three = {-90, 0, 90, 180, 154, -48, -82, -41, -76, 155, -79, 139, 167, -174, -39, 5, -86, -117}},
            ticks = {28, 26, 24, 28, 6, 24, 17, 24, 10, 18, 25, 12, 10, 28, 10, 19, 25, 24, 9, 2, 5, 30, 2, 24, 8, 6, 7, 16, 17, 4, 27, 29}, confidence = {23, 8, 85, 42, 11, 12, 1, 58, 79, 80, 45, 42, 43, 12, 29, 66, 95, 68, 21, 94, 7, 36, 85, 18}, route = {4, 1, 2, 11, 12, 1, 10, 11, 8, 1, 2, 3, 12, 9, 2, 11, 4, 9, 2, 3},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Default", seed = 3269,
            pitch = {switch = {-89, 0, 89, 47, 21, 36, 36, 72, -48, 57, -72, 0, 14, 16, -1, 20, -45, -17, -86, 10, -11, 86, 9, -14, -40, 66, 50, 37}, jitter = {70, -38, -14, 68, 86, 34, -6, -8, -11, 14, 88, -76, -31, -31, -26, 63, -16, -32, 2, 82, -58, -33, -83, 36, 35, -55, -78, -56}, spin = {-58, -39, 30, 89, -28, 32, 68, -88, 26, -29, 6, -36, -13, -78, -51, -10, 13, -47, -26, -25, 74, 27, 4, -30, 47, 66, -27, -33}},
            yaw = {switch = {-60, 60, 0, -22, -38, -20, 38, -122, 162, 133, 103, 82, -130, 13, -86, 23, 117, 149, -76, 16, 74, 87, -60, 125, 146, -89, 2, 111, 90, -125, 92, -12, -152, 128, 147, -150}, jitter = {173, -107, 173, 133, 56, 163, 85, 153, 85, -98, 75, 106, -136, -168, -174, -84, 161, 24, -166, 49, -108, 48, 3, -125, -99, 109, 76, -120, 180, -45, 18, 167, -1, -44, 67, 172}, spin = {149, 129, -65, -133, -151, -15, 132, 67, 68, 32, -13, 70, -142, 12, 99, 170, -156, -101, 165, 82, 131, 9, 6, -74, -43, 6, 150, -50, -91, -25, -56, -15, -151, 85, -73, 133}, three = {-90, 0, 90, -38, -57, -133, 179, 41, 51, -139, -101, 94, -148, -169, -49, 123, -112, -166}},
            ticks = {14, 26, 2, 30, 5, 28, 13, 5, 9, 28, 25, 19, 28, 23, 25, 13, 15, 28, 27, 30, 9, 20, 20, 8, 3, 22, 16, 28, 2, 12, 23, 15}, confidence = {24, 97, 2, 51, 64, 57, 58, 31, 16, 81, 62, 43, 64, 25, 26, 67, 48, 81, 14, 35, 4, 53, 78, 99}, route = {5, 2, 3, 4, 9, 6, 7, 8, 5, 2, 11, 12, 5, 10, 7, 8, 1, 2, 3, 12},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Default", seed = 3382,
            pitch = {switch = {-89, 0, 89, 27, 87, -60, 43, -57, 29, 81, 80, 89, 39, -8, -29, 83, -26, 75, -85, 1, -85, 41, 25, 58, -55, 31, -61, 8}, jitter = {-10, 29, 62, 48, -27, -62, 1, 42, 66, 38, -2, 13, 57, 61, -54, -53, 3, 60, 66, 73, 47, -78, -67, -8, -43, -27, -10, -85}, spin = {41, -88, -73, 69, 38, -64, 75, 25, -76, -5, -21, 53, 75, 14, 37, -10, 32, 45, 38, 82, -63, -18, 20, 42, 32, 31, 41, -62}},
            yaw = {switch = {-60, 60, 0, 121, 112, -105, -62, -100, -132, -161, 81, 97, -84, 18, -36, 141, 91, 40, -151, -41, 70, -50, 97, -16, -36, -165, -118, 13, -31, 82, -89, 121, 61, 7, -99, -44}, jitter = {118, -23, -67, -145, -155, 78, -15, -126, -149, -31, -7, 61, -90, -163, -124, 34, 135, -25, 180, -8, -52, -89, 100, 35, 20, 33, -44, 83, 59, 102, -163, -61, -149, -165, -179, -83}, spin = {94, 153, 56, 10, -1, -100, 32, 149, -166, 99, -35, 85, -96, 17, 89, -73, 179, -150, 150, 25, -174, -128, 103, 86, 136, -130, 30, -148, 149, -179, 124, 118, 2, 24, 42, -122}, three = {-90, 0, 90, 105, 93, 143, 79, 63, 178, -132, -123, 49, -102, -164, 1, -180, -138, 86}},
            ticks = {21, 26, 30, 3, 4, 3, 9, 23, 8, 9, 4, 5, 17, 18, 11, 7, 13, 24, 24, 8, 5, 10, 9, 13, 19, 30, 17, 3, 16, 20, 27, 9}, confidence = {25, 34, 71, 60, 17, 2, 15, 56, 53, 82, 31, 96, 85, 38, 75, 68, 1, 46, 7, 76, 53, 70, 71, 28}, route = {10, 3, 8, 9, 6, 11, 4, 9, 2, 3, 8, 9, 2, 11, 8, 1, 10, 7, 4, 9},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Default", seed = 3495,
            pitch = {switch = {-89, 0, 89, 7, -26, 23, 50, 56, -73, -74, 53, 62, 64, 84, -57, -33, -7, -12, -21, -8, 20, -4, 41, 14, 46, 59, -56, -21}, jitter = {89, -83, 22, 28, 39, 21, 8, -24, -36, 62, -29, -77, 82, 37, 34, 10, 22, 36, -49, 1, 89, 56, -51, 64, -58, -62, -5, 2}, spin = {-39, -21, 66, 49, -75, 19, 82, 75, 1, 19, -48, 26, -79, -73, 9, 53, -65, 21, -77, 73, 42, -63, 36, -2, -46, 59, 46, 88}},
            yaw = {switch = {-60, 60, 0, -97, -99, 171, -162, -18, -5, -94, 59, 52, 22, 23, 14, -162, 65, -9, -166, -98, 126, 174, -107, 144, 83, 60, -178, -85, -152, -72, 31, -107, -87, -114, 16, 62}, jitter = {63, 1, 114, -2, -5, -7, -115, -104, -22, 36, -29, 16, 16, -158, -134, 152, 109, -134, 165, -65, 4, 135, -104, -166, -162, -43, -104, -15, -62, -52, -43, 72, 64, 75, -64, 23}, spin = {-21, 177, -124, 93, 149, 176, -68, 171, -39, 166, -117, 40, -50, 22, 139, 45, 153, 102, 135, -92, -118, 156, -101, -55, -106, 155, -30, 55, 28, 28, -117, -110, -146, -97, 157, -16}, three = {-90, 0, 90, -113, -118, 58, -21, 145, -56, -65, -145, 4, -56, -159, 51, -62, -164, -23}},
            ticks = {7, 26, 8, 5, 3, 7, 5, 4, 7, 11, 12, 12, 6, 13, 18, 22, 3, 28, 21, 15, 9, 29, 19, 26, 14, 17, 26, 15, 30, 20, 23, 24}, confidence = {26, 23, 88, 69, 70, 47, 72, 29, 90, 83, 48, 49, 6, 51, 72, 69, 54, 59, 100, 17, 50, 87, 64, 9}, route = {11, 4, 9, 2, 3, 4, 1, 6, 11, 4, 5, 2, 11, 12, 1, 6, 7, 8, 9, 10},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Default", seed = 3608,
            pitch = {switch = {-89, 0, 89, -13, 40, -73, 57, -73, 4, 66, 26, -28, 89, -3, 31, -33, 12, -36, 43, -80, 62, -49, 57, 86, 31, 24, 12, -50}, jitter = {-54, 47, -81, 8, -74, -75, 15, 26, 41, 86, -56, 12, -72, -50, 6, 73, 41, -51, 15, -8, 15, 11, -35, 20, 43, -34, 63, -27}, spin = {60, 46, -37, 29, -9, -77, 89, 9, 15, 43, 41, -64, -54, 19, -82, -63, -46, -66, -76, 64, -32, 71, 52, 70, -61, 24, -65, -4}},
            yaw = {switch = {-60, 60, 0, 46, 51, 86, 99, 4, 122, -27, 37, 7, 68, 28, 4, -44, 39, -118, 180, -155, -179, 37, 50, -57, -99, -16, 123, 178, 88, 135, -150, 26, 66, 126, 131, 168}, jitter = {8, 25, -126, 141, 145, -92, 146, -22, 105, 103, -51, 31, 62, -153, -84, -151, 83, 118, 150, 179, 0, 58, 53, 54, -43, -179, -164, -113, 178, 155, 137, -156, -84, -46, 51, 129}, spin = {-76, -160, -3, -125, -62, 91, -168, -108, 88, -128, -139, -5, 56, 27, 129, 163, 127, 53, 60, -149, -122, 19, 56, 105, 73, 19, -90, -43, -93, 175, 63, 23, 67, 143, -89, 90}, three = {-90, 0, 90, -30, 32, -27, -121, 167, 71, 2, -167, 19, 50, -154, 41, 56, -130, -72}},
            ticks = {22, 26, 7, 7, 2, 11, 30, 22, 6, 21, 20, 19, 24, 8, 4, 16, 22, 24, 18, 22, 13, 19, 8, 2, 30, 25, 27, 27, 15, 28, 27, 10}, confidence = {27, 12, 57, 78, 23, 92, 29, 54, 27, 36, 65, 2, 27, 64, 21, 22, 7, 24, 93, 10, 47, 4, 9, 90}, route = {12, 5, 2, 7, 12, 9, 10, 7, 8, 5, 6, 11, 8, 1, 2, 11, 4, 1, 10, 7},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Default", seed = 3721,
            pitch = {switch = {-89, 0, 89, 83, -73, -53, 64, 40, 81, -89, -1, 61, -65, 89, 3, 30, 31, 56, -72, -89, -12, 85, 73, 42, -47, 52, 80, 37}, jitter = {45, -65, 58, -12, -8, 8, 22, -40, 55, 47, -83, -15, -47, 42, -85, 73, 60, 41, 16, -17, -59, -34, -19, -87, 28, -69, 68, -56}, spin = {-20, -66, -77, 9, 57, 6, -83, 59, -87, 67, 14, 25, -29, -5, 69, 0, -27, 89, -12, 55, 73, 26, 68, -37, 40, 52, -60, -33}},
            yaw = {switch = {-60, 60, 0, -172, -160, 1, -1, 86, -112, 40, -45, 22, 114, 33, 54, 74, 13, -167, 165, 89, 178, -40, -154, 163, 20, -152, 3, 20, -33, -79, -30, 159, -82, 65, -115, -87}, jitter = {-47, 49, 55, -77, -66, -177, 46, 0, -129, 170, -73, -14, 108, -148, -94, -33, 57, 69, 75, 122, 56, -79, -151, -147, 136, 106, 77, 150, 57, 1, -104, -23, 69, -107, 166, -126}, spin = {-131, -76, 178, 18, 88, 6, 93, -86, -146, -61, -161, -50, 102, 32, 179, -140, 101, -56, 45, 155, -66, -118, -148, -36, -169, -57, 151, -141, 147, 21, -178, 156, -141, 82, 26, -165}, three = {-90, 0, 90, 113, -179, -112, 140, -112, -163, 69, 112, -26, 96, -149, 91, 174, -156, 180}},
            ticks = {8, 5, 14, 30, 30, 15, 26, 3, 5, 2, 28, 26, 21, 3, 11, 10, 12, 20, 15, 21, 17, 9, 26, 7, 25, 12, 7, 10, 29, 7, 23, 25}, confidence = {28, 1, 74, 87, 76, 37, 86, 27, 64, 37, 82, 3, 96, 77, 18, 23, 60, 89, 38, 51, 96, 21, 2, 19}, route = {1, 2, 3, 12, 9, 2, 7, 4, 9, 6, 3, 8, 5, 2, 3, 8, 1, 2, 11, 4},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Default", seed = 3834,
            pitch = {switch = {-89, 0, 89, 63, -7, 30, 71, -89, -84, -65, 88, -29, 23, 2, -88, -86, 50, 32, -71, 81, -86, 40, 89, -65, -62, 17, 85, 8}, jitter = {-35, 2, -45, -32, 58, -88, 29, 10, -47, 71, 69, 74, -22, -45, 66, -43, -37, 17, 80, -26, -17, -79, -3, -15, -50, -41, -43, 31}, spin = {79, 1, -1, -11, -56, 89, -76, -7, -10, -88, -13, -65, -4, 87, 41, 0, -8, 2, 52, -17, -64, 44, 84, -81, 25, 17, 8, -62}},
            yaw = {switch = {-60, 60, 0, -29, -10, -144, -101, 108, 15, 107, -67, -23, 160, 98, 44, -169, -13, 85, 150, 32, -127, -177, 3, -38, -162, 133, -57, -78, -154, 128, 150, -69, 131, -56, 60, 19}, jitter = {-102, 73, 176, 66, 84, 99, -54, 82, -2, -124, -95, -59, 154, -143, -44, 85, 31, -40, 60, 65, 112, 145, 6, 73, -106, -30, 17, -8, -64, 148, 76, 110, -79, 133, -80, -20}, spin = {175, -52, -62, 161, 178, -79, -7, -4, -19, 6, 178, -35, 148, 37, -132, -22, 75, -165, 30, 98, -10, 106, 9, 124, 10, -133, 91, 122, 26, -133, 2, -72, 72, -39, 141, -59}, three = {-90, 0, 90, -105, -29, 164, 40, -90, -36, 136, 90, -71, 142, -144, 81, -129, 179, 131}},
            ticks = {23, 5, 13, 3, 29, 19, 22, 21, 4, 12, 28, 12, 10, 27, 26, 4, 2, 24, 4, 28, 13, 28, 15, 20, 12, 20, 16, 14, 14, 15, 27, 11}, confidence = {29, 90, 43, 48, 29, 82, 43, 52, 53, 38, 99, 56, 17, 90, 15, 24, 13, 2, 31, 92, 93, 38, 95, 100}, route = {2, 3, 8, 5, 6, 7, 4, 5, 6, 11, 12, 5, 10, 3, 8, 1, 10, 7, 12, 1},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Default", seed = 3947,
            pitch = {switch = {-89, 0, 89, 43, 59, -66, 78, 24, -7, -41, 61, -56, 48, -85, 63, -23, 69, -55, -7, 72, -44, -5, 42, 7, 39, 45, -26, -21}, jitter = {64, 69, -85, 64, -55, -5, 36, -56, 30, -84, -21, -16, 66, 47, 38, 20, -18, -70, -35, 81, 88, 55, -50, -59, -65, -76, 25, 2}, spin = {-1, -48, -41, -31, 10, -7, -69, 43, 67, 52, -40, 87, 84, 0, -50, 63, 11, -85, -63, -26, 41, -1, -79, -9, -53, 45, 76, 25}},
            yaw = {switch = {-60, 60, 0, 114, 140, 132, 160, -171, 142, 174, -89, -68, -155, 103, 94, -111, -39, 36, 75, -25, -71, 47, 160, -179, -43, -3, -177, -176, 86, -26, -91, 124, -17, -177, 175, 125}, jitter = {-157, 97, -4, -152, -127, 14, -154, 104, 125, -57, -177, -44, -161, -78, 6, -158, 5, -89, 45, 8, 168, 8, 163, -128, 73, -106, -103, -106, 176, -6, -165, -58, 134, 12, 35, 86}, spin = {120, -28, 119, -57, -33, -164, -107, 18, 108, 73, 156, -80, -167, 42, -142, 96, 109, 147, 15, -19, -14, -31, 166, -77, 129, 92, -29, -36, -95, 74, 122, 61, -76, -160, -45, 47}, three = {-90, 0, 90, 38, 121, 19, -60, -8, 91, -158, 68, -116, -173, -139, 131, -11, 153, 22}},
            ticks = {9, 5, 20, 5, 28, 23, 18, 2, 24, 22, 7, 19, 28, 22, 12, 19, 21, 20, 30, 6, 17, 18, 4, 25, 7, 7, 17, 26, 28, 15, 23, 26}, confidence = {30, 79, 60, 57, 82, 27, 100, 25, 90, 39, 68, 9, 38, 3, 64, 25, 66, 67, 24, 33, 90, 55, 88, 29}, route = {3, 4, 9, 2, 3, 12, 1, 2, 3, 12, 9, 10, 7, 4, 9, 6, 7, 12, 1, 2},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Default", seed = 4060,
            pitch = {switch = {-89, 0, 89, 23, -54, 17, 85, 74, 70, -17, 34, 33, 73, 7, -28, -23, -28, 37, 57, 0, 61, -50, 58, -37, 24, 73, -21, -50}, jitter = {-16, -43, 54, 44, 11, 78, 43, -6, -72, -60, -48, 73, -88, -40, -53, 83, 1, 85, 29, 72, 14, 73, -34, 13, 36, -48, 30, -27}, spin = {-81, 19, -81, 65, 76, 76, -62, -23, -35, 76, -67, -3, -70, -87, -78, -53, 30, 70, -62, -35, -33, -46, 53, 63, -68, 10, 81, -4}},
            yaw = {switch = {-60, 60, 0, -104, -71, 47, 60, -149, -92, -180, -111, -113, -49, 108, 84, 7, -65, -73, 60, -82, -75, -90, -104, -19, 76, -79, 124, 27, -35, -180, 89, -104, 136, 123, -71, -70}, jitter = {149, -180, 177, -9, 23, -71, 107, -175, -109, 10, 162, -89, -55, -73, -4, -100, -21, 163, 30, -109, 164, -129, -41, 32, -169, 119, -163, 157, 55, -160, 15, 75, -14, -49, 150, -109}, spin = {65, -4, -61, 86, 117, 112, 154, 100, -126, 140, 74, -125, -121, 107, -92, -147, 83, 38, 0, -76, 42, -168, -38, 143, -53, 16, -89, -134, 145, -140, -59, -107, 137, 80, 70, -148}, three = {-90, 0, 90, -180, -90, -66, -160, 14, 158, -91, 46, -101, -127, -134, 121, 107, 127, -87}},
            ticks = {24, 5, 27, 7, 27, 27, 14, 20, 23, 3, 15, 26, 17, 17, 19, 13, 11, 24, 27, 13, 21, 8, 22, 30, 23, 15, 26, 9, 13, 23, 27, 12}, confidence = {31, 16, 77, 66, 35, 72, 57, 50, 27, 40, 85, 10, 59, 16, 61, 78, 19, 80, 17, 26, 39, 72, 81, 10}, route = {4, 5, 10, 7, 12, 9, 10, 3, 12, 1, 6, 7, 4, 5, 2, 11, 12, 1, 6, 11},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Default", seed = 4173,
            pitch = {switch = {-89, 0, 89, 3, 12, -79, -87, -55, -32, 7, 7, -57, -81, -80, -56, 40, -9, 13, -58, -9, -13, -32, 74, 35, -54, 38, 47, 37}, jitter = {83, 24, -49, 24, 77, -18, 50, -72, 5, -36, -75, 46, -63, 52, -81, 83, 20, -2, -86, 63, 56, 28, -18, 85, 21, -20, -81, -56}, spin = {18, 86, -5, 45, -37, -20, -55, 27, 42, -79, 22, 86, -45, 5, 10, -53, 49, -17, 2, -44, 9, 88, 69, 19, 33, 38, -30, -33}},
            yaw = {switch = {-60, 60, 0, -21, 79, -38, -40, -67, 35, -113, -133, -98, -3, 113, 134, 125, -91, 179, 45, 162, -19, 134, 53, 141, -106, 146, 64, -71, -156, -33, -152, 29, -12, 2, 44, 36}, jitter = {94, -156, -63, 134, 173, -156, 7, -153, 18, 77, 140, -134, -9, -68, 46, 18, 13, 114, 15, -166, -141, 95, 56, -109, 10, 43, 138, -1, -66, 47, 135, -153, 139, -170, -96, -3}, spin = {10, 20, 60, -132, -94, 27, 54, 122, 1, -154, 52, -170, -15, 112, -102, -89, 57, -11, -75, -133, 98, 56, 59, -58, 66, -120, -149, 129, 24, 67, 61, 26, -71, 19, -176, -42}, three = {-90, 0, 90, -37, 60, -151, 41, 96, -76, -24, 24, -146, -81, -69, 171, -136, 101, -136}},
            ticks = {10, 5, 26, 9, 26, 2, 10, 30, 22, 13, 23, 4, 6, 12, 5, 7, 30, 20, 24, 12, 17, 27, 11, 14, 10, 2, 27, 13, 27, 2, 23, 6}, confidence = {32, 5, 46, 75, 88, 17, 14, 23, 64, 41, 2, 63, 80, 29, 10, 79, 72, 45, 62, 67, 36, 89, 74, 91}, route = {5, 6, 3, 12, 9, 2, 7, 12, 9, 2, 7, 4, 1, 6, 3, 8, 9, 6, 7, 8},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Default", seed = 4286,
            pitch = {switch = {-89, 0, 89, -17, 78, 4, -80, 58, 45, 31, -20, -84, -56, 12, -84, -76, 10, -74, 6, -18, 29, -77, -89, -72, -69, 66, -64, 8}, jitter = {3, -25, -89, 4, -36, 65, 57, -22, 82, -12, 77, -44, -38, -35, 7, -33, 39, -89, -85, 54, -18, -17, -2, 41, -57, -55, -76, 31}, spin = {-62, -26, -45, 25, 29, 63, -48, -39, -60, -55, -5, -4, -20, -82, -18, 10, 68, -41, 66, 63, -65, 43, 85, -88, 18, 3, -25, -62}},
            yaw = {switch = {-60, 60, 0, 122, -132, -123, -140, -45, 162, -46, 146, -143, 43, 118, -177, -178, -117, 130, 30, 105, 37, -3, -151, 0, 13, 70, -56, -169, 84, 174, 28, 162, -160, -119, 159, 142}, jitter = {39, -132, 118, -144, -38, 120, -93, -131, 145, 84, 118, -179, 37, -63, 36, 136, -13, 5, -60, 138, -85, -42, -148, 51, 129, -93, 18, -99, 174, -107, -46, -20, -9, 70, 19, 103}, spin = {-45, 44, -120, 11, 56, -58, -46, -157, 68, -87, 30, -155, 31, 117, -52, 29, 31, -120, -90, 171, 94, -81, -145, 102, -116, 165, 92, -29, -97, -87, -120, 159, 142, -102, -61, 64}, three = {-90, 0, 90, 106, -151, 125, -59, 118, 51, 43, -58, 170, 25, -64, -140, -78, 75, 116}},
            ticks = {25, 5, 4, 11, 25, 6, 6, 19, 21, 23, 2, 19, 3, 15, 12, 22, 20, 16, 13, 19, 21, 17, 21, 19, 5, 18, 7, 25, 12, 10, 27, 21}, confidence = {85, 94, 63, 84, 41, 62, 71, 48, 1, 42, 19, 16, 1, 42, 7, 80, 73, 58, 55, 8, 33, 6, 67, 20}, route = {6, 7, 4, 5, 6, 7, 4, 1, 6, 3, 4, 1, 10, 7, 4, 1, 6, 7, 8, 5},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Default", seed = 4399,
            pitch = {switch = {-89, 0, 89, -37, -35, 87, -73, -71, -57, 55, 69, 5, 32, -75, 4, -76, 29, 81, 7, -27, -45, 57, -73, 63, 32, 31, -59, -21}, jitter = {-77, 42, -13, -16, 30, -31, 64, -88, -20, 12, 50, 45, -13, 57, -21, 30, 58, 66, -21, -18, 87, -62, 14, -66, -72, -27, -8, 2}, spin = {-26, 41, 31, 5, -84, -33, -41, 11, 17, -31, -32, -31, 5, 10, -46, 73, 87, 51, -49, 54, 40, -2, -78, 47, -60, 31, 43, 25}},
            yaw = {switch = {-60, 60, 0, -96, 18, 153, 121, 37, -72, 21, 124, 173, 89, 123, 174, -60, -83, 21, -45, 48, 33, -140, 6, 160, -169, -66, -116, 94, -37, 20, 148, -66, 53, 121, -87, -113}, jitter = {-76, -108, -122, -1, 112, 35, 168, -49, -149, 151, 96, -164, 83, -58, 86, -167, -39, -104, -75, 81, -89, -179, 9, -150, -53, -169, -42, 164, 53, 40, 74, 113, -157, -51, 134, -152}, spin = {-100, 128, 1, 94, -155, -143, -146, -135, -166, -80, 8, 161, 77, 122, -2, 147, 5, 132, -105, 54, 150, 143, 12, -39, 3, 29, 32, -127, 143, 120, 0, -69, -6, 138, 54, 170}, three = {-90, 0, 90, -112, -1, 40, -159, -161, 178, 110, -80, 125, 71, -59, -150, 40, 49, 67}},
            ticks = {11, 13, 3, 13, 24, 10, 2, 29, 20, 4, 2, 26, 21, 10, 27, 16, 10, 20, 10, 26, 25, 7, 10, 3, 21, 26, 16, 8, 26, 10, 23, 7}, confidence = {86, 83, 32, 93, 94, 7, 28, 73, 38, 43, 36, 69, 70, 3, 4, 33, 26, 23, 48, 49, 82, 23, 12, 1}, route = {7, 4, 9, 10, 3, 12, 1, 10, 3, 4, 1, 6, 3, 8, 9, 6, 3, 12, 9, 6},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Default", seed = 4512,
            pitch = {switch = {-89, 0, 89, -57, 31, -9, -66, 42, 20, 79, 42, -85, 57, 17, -24, -13, 48, -6, 71, 80, 60, 12, -57, -44, 17, 59, 9, 66}, jitter = {22, -70, -53, -36, -83, 52, 8, -38, 57, 36, -40, -45, 75, -30, -49, 30, 77, -21, 43, -27, 13, 72, 30, 69, 29, -62, 60, -27}, spin = {73, -71, -9, -15, -18, 50, -34, -55, -85, -7, -59, 58, 30, -77, 42, -43, -73, -36, 15, 45, 82, -47, -62, -60, -75, 59, -68, -4}},
            yaw = {switch = {-60, 60, 0, 47, 168, 68, 21, 59, -5, 88, 102, 128, 135, 128, -137, 58, -109, -28, -60, -9, 89, 84, 163, -41, -50, -142, -176, -64, -158, -134, -33, 67, -155, 60, 28, -7}, jitter = {-131, -84, 59, 142, -99, -50, 68, -27, -22, -143, 14, 152, 129, -53, 76, -49, -65, -153, -90, -36, -33, 45, 166, 70, 66, 56, -162, 66, -68, -114, -107, -115, -4, -112, -112, -46}, spin = {-155, 152, -179, -124, -5, 133, 115, -53, -39, -13, -14, 116, 123, 127, -12, -156, -21, 83, -120, -3, -155, 6, 169, 121, -179, -47, -88, 136, 22, -94, 180, 64, -154, 77, 169, -85}, three = {-90, 0, 90, -29, 149, -45, 102, -139, -56, 177, -102, 140, 117, -54, -100, 158, 23, -42}},
            ticks = {26, 13, 10, 15, 23, 14, 27, 18, 19, 14, 10, 4, 10, 5, 5, 10, 8, 16, 7, 4, 21, 26, 28, 8, 16, 13, 17, 20, 19, 18, 27, 22}, confidence = {87, 72, 49, 2, 47, 52, 85, 46, 75, 44, 5, 70, 91, 16, 53, 34, 79, 88, 41, 42, 79, 88, 5, 82}, route = {8, 5, 10, 3, 12, 5, 10, 11, 12, 5, 10, 3, 12, 9, 10, 3, 12, 1, 2, 3},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Default", seed = 4625,
            pitch = {switch = {-89, 0, 89, 39, -82, 74, -59, -87, -82, -76, 15, 4, 82, -70, 64, 50, 67, -30, -44, 71, -77, -33, -41, -88, -61, 24, 14, 37}, jitter = {-58, -3, 23, -56, -17, -44, 15, 75, -45, 60, -67, -72, -79, 62, 39, -86, -83, -45, -72, -36, 55, 27, 46, -38, 14, -34, 65, 60}, spin = {-7, 59, 67, -35, 48, -46, -27, -5, -71, 17, -86, -32, -61, 15, 14, -43, 9, -60, 16, 36, 8, 87, -46, 12, 26, 24, -63, -33}},
            yaw = {switch = {-60, 60, 0, -171, -43, -17, -79, 141, 122, 155, 80, 143, -120, 133, -147, 176, -135, -137, -75, -126, 145, -53, -41, 179, 129, 83, 65, -162, 82, 13, 87, -161, 58, -61, 143, 99}, jitter = {175, 0, 180, -76, 51, -135, -32, 55, 105, -76, -8, 107, 175, -48, 126, 69, -91, 99, -105, -93, 23, -92, -38, -131, -116, -20, 139, -92, 172, 93, 13, 18, -152, 128, 3, 60}, spin = {151, 176, -58, 19, 145, 48, 15, -31, 88, 54, -96, 131, 169, 132, 38, -38, -47, -26, 166, -60, -159, -131, -35, -20, -60, 178, -148, 38, -99, 113, -61, -164, -1, -44, -77, 21}, three = {-90, 0, 90, 114, -62, -130, 2, -57, 71, -177, -124, 95, 163, -49, -110, -145, -3, -151}},
            ticks = {12, 13, 9, 9, 22, 18, 23, 28, 18, 24, 18, 11, 28, 29, 20, 4, 27, 20, 4, 3, 25, 24, 17, 13, 3, 21, 26, 24, 4, 26, 2, 8}, confidence = {88, 61, 18, 11, 100, 97, 42, 71, 12, 45, 22, 23, 12, 29, 50, 35, 32, 1, 86, 83, 76, 5, 98, 11}, route = {9, 6, 3, 8, 9, 10, 7, 8, 9, 6, 7, 12, 9, 6, 3, 8, 9, 6, 3, 12},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Standing"] = {
        [1] = {
            id = 1, state = "Standing", seed = 2131,
            pitch = {switch = {-89, 0, 89, 79, 31, -72, 70, 66, 86, -18, -41, 23, -85, 9, 25, 4, 60, 58, -71, 18, -12, -70, -68, 36, 14, -78, -7, 27}, jitter = {31, -4, -72, -79, -83, -11, 28, -14, -56, -61, 56, -53, 49, -38, 0, 47, 89, 43, 80, 27, -59, -10, 19, 86, 89, 43, 44, 50}, spin = {-34, 58, -28, -58, -18, -13, -77, 85, -19, 75, 37, -13, 67, -85, -88, -89, 2, -88, 52, -80, 10, -66, -73, 20, -15, -78, 32, 73}},
            yaw = {switch = {-60, 60, 0, 14, 177, -92, 60, -134, -130, -133, -56, 99, 120, -33, 177, 120, -155, 134, -168, -100, 8, -96, -150, -137, 74, -131, -111, -131, 99, 112, -154, 54, 180, 7, -123, 125}, jitter = {132, 111, 146, 109, -90, 151, 107, 141, -147, -3, -144, 123, 114, 147, 89, 13, -111, 9, 163, -67, -114, -135, -147, -26, -171, 127, -37, -61, -172, -169, 133, -128, 30, -165, 98, 86}, spin = {48, -74, -92, -157, 4, -27, 154, 55, 137, 127, 129, 87, 108, -34, -59, -94, -67, -116, 133, -94, 125, -174, -144, 25, -115, -36, 37, 9, -82, -149, 59, 51, -180, 24, 18, 47}, three = {-90, 0, 90, -62, 158, 156, -160, 29, 120, -104, 101, 111, 102, 146, -147, 160, -23, 120}},
            ticks = {23, 15, 2, 22, 7, 11, 29, 6, 12, 23, 26, 15, 28, 8, 18, 7, 3, 14, 12, 5, 25, 7, 23, 9, 2, 12, 27, 15, 16, 12, 4, 12}, confidence = {94, 15, 52, 5, 62, 43, 40, 53, 98, 75, 16, 9, 54, 43, 8, 61, 26, 59, 24, 73, 78, 63, 20, 17}, route = {3, 12, 9, 2, 7, 8, 5, 2, 11, 12, 5, 2, 3, 4, 9, 10, 3, 4, 9, 2},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Standing", seed = 2244,
            pitch = {switch = {-89, 0, 89, 59, -82, 11, 77, -63, -16, -57, -68, -67, -60, -78, -3, 67, 79, 34, -7, -54, -86, 64, -52, -71, -1, -50, -2, -2}, jitter = {-49, -53, 67, 80, -17, 9, 35, 36, 21, -37, 29, 36, -42, 54, 88, -69, -71, 19, -35, 18, -17, -55, 35, 42, 11, 8, 49, 21}, spin = {65, -54, -68, -78, 48, 70, -70, 19, 58, -80, -53, 76, -24, 7, 63, -26, 21, 4, 53, -89, -64, 68, -57, -87, 86, -50, -79, 44}},
            yaw = {switch = {-60, 60, 0, 157, -34, -177, -40, -112, -3, -66, -78, 114, 166, -28, -134, 178, 180, 25, 178, -157, 64, 128, 7, 83, -108, 154, -171, 72, -22, -42, 26, -174, 32, -54, -8, -130}, jitter = {77, 135, -34, -109, 60, 66, 7, -138, -80, 64, -166, 78, 160, 152, 79, 131, -137, -100, 148, 177, -58, 89, 10, 134, -52, -9, -97, -159, 68, 38, -48, 5, -178, 135, -148, -169}, spin = {-7, 10, 89, -14, 154, -112, 54, 137, -97, -167, 107, 102, 154, -29, -9, 24, -93, 136, 118, -151, -180, 50, 13, -176, 64, -112, -23, -89, 158, 58, -122, -177, -27, -97, 133, 153}, three = {-90, 0, 90, 81, -53, 71, 101, 51, -114, -37, 79, 66, 148, 151, -97, -83, 11, 71}},
            ticks = {9, 15, 9, 24, 6, 15, 25, 24, 11, 4, 5, 22, 17, 3, 25, 22, 22, 18, 9, 12, 21, 26, 4, 14, 18, 28, 7, 27, 30, 20, 29, 27}, confidence = {95, 4, 69, 14, 15, 88, 97, 78, 35, 76, 33, 62, 75, 56, 5, 62, 79, 72, 17, 66, 75, 80, 65, 46}, route = {4, 1, 10, 7, 4, 1, 2, 3, 8, 1, 6, 11, 12, 5, 10, 3, 12, 9, 2, 11},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Standing", seed = 2357,
            pitch = {switch = {-89, 0, 89, 39, -16, -85, 84, 50, 61, -33, 84, 85, -35, 77, 85, 67, -81, -53, 57, -63, -44, 19, -36, 64, -79, -85, 66, 85}, jitter = {50, 14, -36, 60, 49, -87, 42, -30, -81, -13, 2, -54, -17, -33, 60, -6, 11, -68, 29, 9, 88, -37, 51, -65, -4, 36, -62, -8}, spin = {-15, 13, 8, 81, -65, -26, -63, 69, -44, -56, -80, -14, 1, -80, 35, 37, 40, -83, -62, 81, 41, 23, -41, 48, 8, -85, -11, 15}},
            yaw = {switch = {-60, 60, 0, -121, 116, 99, -140, -30, 64, 1, -160, 69, -89, -23, -144, -65, 154, -24, 163, 87, 120, -9, 164, -118, 11, 18, 130, -26, -143, 165, 146, -41, -116, -175, 107, -24}, jitter = {22, 159, 87, 34, -151, -79, -93, -116, 47, 131, 173, 33, -155, 157, 129, -172, -163, -149, 133, 120, -62, -48, 167, -67, 127, -85, -157, 104, -53, -176, 72, 138, 35, 14, -33, -63}, spin = {-62, 34, -151, 129, -57, 164, -46, 159, 30, -100, 85, 57, -161, -24, 41, 142, -119, 87, 43, 153, 177, -87, 170, 44, -178, 113, -143, 174, 37, -96, -2, -44, -175, -158, -113, -102}, three = {-90, 0, 90, -137, 97, -14, 1, 133, 13, 30, -3, 21, -167, 156, -107, 35, -15, -38}},
            ticks = {24, 23, 8, 26, 5, 19, 21, 5, 10, 14, 13, 8, 6, 27, 11, 16, 12, 14, 6, 11, 25, 16, 22, 27, 13, 7, 8, 2, 15, 20, 4, 13}, confidence = {96, 93, 38, 23, 68, 33, 54, 51, 72, 29, 50, 15, 96, 69, 2, 15, 32, 37, 62, 7, 72, 97, 58, 27}, route = {5, 10, 3, 12, 1, 6, 11, 12, 5, 2, 3, 4, 9, 6, 3, 8, 9, 2, 3, 8},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Standing", seed = 2470,
            pitch = {switch = {-89, 0, 89, 19, 50, -2, -88, -79, -41, -9, -6, -5, -10, -10, 57, -49, -62, 39, -58, -72, 61, 37, -20, -43, 85, -57, 71, 56}, jitter = {-30, 81, -76, 40, -64, -4, 49, 20, -4, -52, -25, 35, 8, -57, 32, -6, 30, 87, 30, 0, 14, -82, 67, 70, -82, 1, -57, 79}, spin = {84, 80, -32, 61, 1, 57, -56, 3, -30, -32, 72, -41, 26, 12, -56, 37, 59, 72, 2, 9, -33, -22, -25, -59, -7, -57, -6, -14}},
            yaw = {switch = {-60, 60, 0, 22, -95, 14, 121, -8, -170, 68, 179, 24, -43, -18, -94, 53, 128, -133, 148, 30, 116, -146, -40, 42, -171, -58, 10, -124, 97, 11, -35, 152, 97, 65, -139, 82}, jitter = {-33, -178, -93, 117, -1, -164, 168, -34, 174, -163, 151, 48, -49, 162, 179, -54, 172, 103, 58, 63, -6, 176, -37, 153, -115, 140, 84, -54, -174, 31, -109, -30, -113, -107, 82, 43}, spin = {-117, 58, 30, -89, 93, 79, -146, -120, 157, -33, 63, 12, -55, -19, 31, -161, -85, -22, 28, 96, -128, 137, -34, -157, 1, 37, 158, 76, -84, 51, 178, 89, 38, 82, 2, 4}, three = {-90, 0, 90, 6, -114, -99, -159, 155, 140, 97, -25, -24, -121, 161, -57, 153, -41, -147}},
            ticks = {10, 23, 15, 28, 4, 15, 17, 23, 9, 24, 13, 15, 24, 22, 26, 10, 2, 18, 24, 18, 29, 6, 11, 3, 29, 23, 17, 14, 29, 28, 29, 28}, confidence = {97, 82, 55, 32, 21, 78, 11, 76, 9, 30, 67, 68, 17, 82, 51, 16, 85, 50, 55, 48, 21, 14, 51, 8}, route = {6, 11, 4, 5, 10, 11, 8, 1, 2, 7, 12, 1, 6, 7, 4, 5, 6, 3, 4, 5},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Standing", seed = 2583,
            pitch = {switch = {-89, 0, 89, -1, -63, 81, -81, 34, 36, 15, -33, 84, 15, 82, 29, 14, -43, 15, -57, -81, -13, -8, -67, -87, 7, 87, -40, 27}, jitter = {69, -31, 0, 20, 2, 79, 56, -46, 10, -28, -52, 8, 33, 35, -59, 57, 49, 0, -85, -72, 56, 52, 20, -37, 82, 29, 11, 50}, spin = {4, 31, 44, 41, 67, -39, -49, 53, 47, -71, 45, 48, 51, -12, -84, -79, 78, -15, 66, 0, 9, -67, -9, 13, -85, 87, 62, 73}},
            yaw = {switch = {-60, 60, 0, 165, 55, -71, 21, 74, -43, 135, 157, -21, 3, -13, -44, 111, 102, 119, 73, -27, 172, 78, 117, -99, -52, -134, -50, 139, -24, 158, 85, -76, -111, -56, -24, -173}, jitter = {-88, -94, 28, -101, 149, 112, 68, -12, -60, -96, 69, 3, -3, 167, 169, 64, 146, 54, 43, 6, 50, 39, 120, -48, 64, 64, 24, -152, 66, -123, 11, 103, 100, 133, -164, 149}, spin = {-172, 82, 151, -6, -118, -6, 115, -98, -77, 34, 41, -33, -9, -14, 81, -43, -111, -71, 13, -21, -72, 0, 123, 63, 120, -99, 98, -82, 156, -103, -63, -79, -110, -39, 117, 110}, three = {-90, 0, 90, 149, 36, 177, 102, -124, -94, 164, -47, -9, -15, 166, -67, -150, -67, 165}},
            ticks = {25, 23, 14, 30, 3, 19, 13, 4, 8, 5, 21, 22, 21, 17, 4, 25, 21, 14, 21, 25, 25, 25, 29, 8, 24, 2, 26, 26, 14, 7, 4, 14}, confidence = {98, 71, 24, 41, 74, 23, 68, 49, 46, 31, 84, 69, 38, 95, 48, 17, 38, 15, 48, 89, 18, 31, 44, 37}, route = {7, 12, 9, 10, 7, 4, 5, 10, 3, 8, 9, 10, 3, 8, 9, 10, 3, 8, 5, 6},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Standing", seed = 2696,
            pitch = {switch = {-89, 0, 89, -21, 3, -15, -74, 84, 50, 39, -60, -6, 40, -5, -62, 14, 39, -72, 7, 26, 29, -53, -51, -15, -8, -64, 28, -65}, jitter = {-11, 36, -40, 0, 68, -17, 63, 4, 87, -4, 37, -82, 58, -52, -87, -59, 68, -87, -21, -81, -18, 7, 36, 35, 4, -6, 79, 21}, spin = {-76, -81, 4, 21, -46, 44, -42, -13, -55, -47, 18, -42, 76, 80, 4, -16, -82, -39, -49, -9, -65, 67, -56, -31, 79, -64, -49, 44}},
            yaw = {switch = {-60, 60, 0, -53, -156, -156, -79, 96, 84, 142, 135, -6, 49, 52, -54, -132, 76, 70, 58, -84, -133, -59, -87, 61, 127, 91, -170, -19, -145, 4, -96, 57, 102, -117, 91, -67}, jitter = {-143, -70, -152, 42, -62, 27, -32, 70, 67, -29, 47, -42, 43, 172, -142, 122, 120, -55, 28, -111, 106, -98, -84, 172, -178, -72, -96, 111, -55, 84, -170, -125, -108, 72, -49, -106}, spin = {134, 106, -29, 137, 32, -91, 15, -16, 50, 101, -41, -18, 37, -9, 71, 75, -137, -180, -2, -78, -76, -137, -81, -138, -62, -175, -22, -180, 35, 104, 117, 54, 43, -100, -129, -145}, three = {-90, 0, 90, -129, -175, 92, 2, -102, 33, -130, -69, -54, 31, 171, -17, -32, -93, 56}},
            ticks = {11, 23, 21, 3, 2, 23, 9, 22, 7, 15, 29, 29, 10, 12, 19, 19, 11, 10, 18, 3, 29, 15, 18, 21, 11, 18, 27, 9, 28, 15, 29, 8}, confidence = {51, 8, 41, 50, 27, 68, 25, 74, 35, 32, 53, 22, 7, 8, 97, 70, 91, 28, 41, 82, 15, 96, 37, 18}, route = {8, 1, 10, 3, 4, 9, 2, 11, 12, 9, 6, 7, 8, 9, 10, 3, 8, 9, 10, 3},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Standing", seed = 2809,
            pitch = {switch = {-89, 0, 89, 75, 69, 68, -67, 18, -52, 63, -87, -33, -51, 87, 89, 77, 58, 83, 71, 17, -45, 81, -35, 57, -86, 80, 33, 85}, jitter = {88, -76, 36, -20, -45, 66, 7, -62, -15, 20, 10, 7, -33, 40, 1, -59, 87, 68, 43, 89, 87, -38, 52, -9, -11, 22, 84, -71}, spin = {23, -14, 80, 1, 20, -52, -35, 37, 22, -23, -72, -69, -78, -7, -24, 47, -63, 53, -48, -18, 40, 22, -40, 41, 1, 80, -44, 15}},
            yaw = {switch = {-60, 60, 0, 90, -6, 120, -179, 178, -150, -152, 113, -51, 95, 57, -4, -14, 50, -39, 43, 160, -137, 165, 10, -140, -115, 15, 131, -117, 95, -150, 24, -171, -46, 123, -155, 39}, jitter = {103, -46, -31, -176, 88, -58, -132, 92, -167, 38, 25, -87, 89, 177, -152, -121, 154, -164, 13, -168, 102, 126, 13, -29, 1, -148, -156, -47, -176, -130, -50, 8, 105, -49, 126, 0}, spin = {79, 130, 92, -81, -179, -176, -85, 6, 177, 168, -63, -63, 83, -4, 121, 133, -163, 72, -77, -135, -20, 87, 76, 22, 57, 50, -82, 83, -26, -50, -124, -174, -105, 140, -14, -39}, three = {-90, 0, 90, 14, -25, 7, -98, -20, 160, -63, -91, -99, 77, 176, 33, 86, -119, 7}},
            ticks = {26, 23, 20, 26, 30, 27, 5, 3, 6, 25, 8, 15, 28, 7, 26, 13, 30, 14, 15, 2, 4, 5, 7, 26, 6, 26, 7, 13, 13, 23, 4, 23}, confidence = {52, 97, 10, 59, 80, 13, 82, 47, 72, 33, 70, 75, 28, 21, 94, 71, 44, 93, 34, 23, 64, 13, 30, 99}, route = {9, 2, 3, 8, 1, 2, 11, 8, 9, 10, 7, 12, 5, 10, 11, 12, 5, 2, 11, 12},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Standing", seed = 2922,
            pitch = {switch = {-89, 0, 89, 55, -44, -28, -60, 68, 25, 87, 65, 56, -26, 0, -2, -39, 77, -4, -44, 8, 60, 36, -19, 13, 78, -71, -78, 56}, jitter = {8, 54, -4, 76, 21, -30, 14, -12, 62, 44, -17, -83, -8, -47, -27, 4, -73, -19, 44, 80, 13, -83, 68, 63, -89, -13, -27, 79}, spin = {59, 53, 40, -19, 86, 31, -28, -29, -80, 1, 80, 20, 10, 85, -52, 47, -44, -34, 16, 89, 82, -23, -24, -66, -14, -71, 24, -77}},
            yaw = {switch = {-60, 60, 0, -128, 144, 35, 82, -161, -23, -85, 31, -96, -160, 62, -14, 104, 24, -88, 28, 103, -81, 28, 167, 80, 64, -121, 71, 146, -26, 57, -157, -38, 167, 2, -40, -156}, jitter = {48, -22, 150, -33, -123, -143, 129, 174, -40, 45, 3, -72, 135, -119, -102, -3, 128, 148, -2, 136, 158, -11, 170, 131, 120, 137, 145, -145, 64, 77, 130, 141, -43, -170, -120, 166}, spin = {24, -147, -88, 62, -29, 100, 176, 88, -57, -126, -85, -108, 129, 1, 171, -110, 172, 23, -92, 169, 36, -50, 173, -119, -125, -26, 159, -75, -147, 157, 56, -41, 108, 19, 101, 67}, three = {-90, 0, 90, 157, 125, -78, 163, 2, -74, 4, -173, -84, 123, -180, 23, 144, -145, -102}},
            ticks = {12, 2, 27, 28, 29, 2, 30, 21, 26, 6, 16, 22, 17, 2, 12, 7, 20, 10, 12, 9, 29, 3, 25, 2, 22, 13, 8, 25, 27, 23, 29, 9}, confidence = {53, 86, 27, 20, 33, 58, 39, 72, 9, 34, 87, 28, 49, 34, 91, 72, 45, 58, 79, 64, 61, 30, 23, 28}, route = {10, 3, 4, 1, 10, 7, 8, 9, 6, 11, 4, 9, 2, 11, 4, 5, 2, 3, 12, 9},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Standing", seed = 3035,
            pitch = {switch = {-89, 0, 89, 35, 22, 55, -53, 2, -77, -68, -25, -34, -1, -87, -30, 24, -83, -28, -43, -1, -77, -9, -3, 85, 0, 73, -73, 27}, jitter = {-72, -58, -44, 56, 87, 53, 21, -78, -40, 68, -44, 69, 17, 45, -55, 67, -54, -43, -71, 8, 55, 51, 84, -44, 75, 15, -22, 50}, spin = {-21, -59, 0, 77, -27, -65, -21, 21, -3, 25, 53, -70, 35, -2, 36, -69, -25, -58, 80, 80, 8, -68, -8, 69, 87, 73, 29, 73}},
            yaw = {switch = {-60, 60, 0, 15, -67, -50, -18, -79, 104, -18, 9, -141, -114, 67, 36, 162, 58, 164, 13, 46, -25, -109, -37, -121, -178, 164, -49, 48, -147, -97, -37, 95, -41, -59, 75, -50}, jitter = {-7, 2, -30, 110, 27, 133, 29, -165, 87, 112, -19, -117, -120, -114, -52, 115, 102, 39, -77, 79, -147, -148, -34, -10, -62, 1, 25, 118, -57, -77, -111, -87, 110, 130, -5, -89}, spin = {-31, -123, 93, -156, 121, 15, 76, 110, 70, -119, -107, -153, -126, 66, 161, 8, 146, -86, -107, 52, 32, 174, -31, 41, -6, -102, 99, -173, 93, -57, 176, 92, -40, -102, -145, -128}, three = {-90, 0, 90, -61, -146, -163, 63, 84, -7, 71, 166, -129, 169, -175, 73, -99, -171, 150}},
            ticks = {27, 2, 5, 30, 28, 6, 26, 2, 25, 16, 16, 29, 6, 26, 27, 22, 10, 14, 30, 16, 4, 22, 6, 15, 17, 21, 17, 8, 12, 2, 4, 24}, confidence = {54, 75, 44, 29, 86, 3, 96, 45, 46, 35, 4, 29, 70, 47, 40, 73, 98, 71, 72, 5, 58, 47, 68, 9}, route = {11, 12, 5, 10, 7, 12, 5, 6, 3, 12, 1, 6, 11, 12, 5, 10, 11, 8, 1, 10},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Standing", seed = 3148,
            pitch = {switch = {-89, 0, 89, 15, 88, -41, -46, 52, 0, -44, -52, 55, 24, 5, 58, 24, -64, 64, 21, -73, 28, -54, 13, -22, -15, -78, -5, -65}, jitter = {27, 9, 32, 36, -26, -43, 28, -28, 37, -87, -71, -21, 42, -42, 33, -49, -35, 49, -7, -1, -19, 6, -79, -88, -3, -20, 46, 21}, spin = {78, 8, 76, 57, 39, 18, -14, -45, 74, 49, 26, 19, 60, -89, 8, -6, -6, 34, -35, 71, -66, 66, 8, -38, 72, -78, -82, 44}},
            yaw = {switch = {-60, 60, 0, 98, 83, -135, -118, -57, -130, 49, -13, -126, -68, 72, 26, -81, 32, 55, -62, -11, -29, 115, 120, 99, 1, 28, -109, -110, 93, 50, 143, -133, 172, -180, -171, 56}, jitter = {-62, 26, 91, -108, 177, 48, -71, -83, -147, 179, -101, -162, -74, -109, -62, 173, 76, -10, -92, -38, -151, 76, 123, 150, 57, -75, -35, 20, -118, 130, 69, 46, -38, 9, 110, 17}, spin = {-86, -99, -147, -13, -90, -70, -24, -169, 137, -52, -129, -138, -80, 71, -150, 126, 120, -135, -122, -5, 88, 97, 126, -160, 173, 123, 39, 90, -28, 150, -5, -136, 113, -163, -30, -22}, three = {-90, 0, 90, 82, 4, 113, -37, 106, 120, 138, 144, -174, -86, -110, 63, 19, 164, 101}},
            ticks = {13, 2, 4, 3, 27, 10, 22, 20, 24, 26, 24, 7, 3, 21, 5, 16, 8, 10, 27, 23, 8, 12, 24, 20, 4, 8, 26, 12, 26, 10, 29, 10}, confidence = {55, 64, 13, 38, 39, 48, 53, 70, 83, 36, 21, 82, 91, 60, 37, 26, 51, 36, 65, 98, 7, 64, 61, 38}, route = {12, 1, 10, 3, 4, 5, 2, 7, 12, 1, 10, 3, 8, 1, 10, 3, 8, 1, 2, 7},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Standing", seed = 3261,
            pitch = {switch = {-89, 0, 89, -5, -25, 42, -39, -14, 77, -20, -79, 28, 49, -82, 30, 87, -45, -23, 85, -82, -46, 80, 29, -66, 86, -50, 63, 85}, jitter = {-53, 76, -8, 16, 40, 40, 35, 85, -65, -63, 18, 68, 67, 50, 5, -49, -16, 25, 57, -10, 86, -39, -63, -16, -18, 8, -65, -71}, spin = {-2, -41, 36, 37, -74, -78, -7, 5, -28, 73, -1, -8, 85, 3, -83, 57, 76, 10, -34, 62, -24, 21, 24, -82, -6, 66, -14, 15}},
            yaw = {switch = {-60, 60, 0, -120, -128, 141, 143, 25, -3, 116, -35, -171, -22, 77, 76, 37, 6, 6, -77, -128, 27, -22, -84, -102, 120, -48, 132, 153, -28, -104, -98, 60, 24, 60, -56, 162}, jitter = {-117, 110, -89, -25, -34, -37, -171, -61, -80, -115, -123, 154, -28, -104, -12, -70, 50, -119, -107, -95, -95, -1, -81, -51, -125, 150, -155, -138, 122, -84, -172, 179, 175, -112, -136, 123}, spin = {-141, -75, 34, 130, 60, -155, -124, -147, -97, 15, 150, 178, -34, 76, -160, -177, 94, 117, -137, -62, 144, -40, -78, 60, -69, 47, -81, -8, -149, -4, 175, -3, -35, 77, 85, 84}, three = {-90, 0, 90, -136, 154, 28, -137, -173, -114, 145, 122, 142, -40, -105, 113, 137, 138, -8}},
            ticks = {28, 2, 11, 5, 26, 14, 18, 30, 23, 7, 3, 22, 21, 24, 20, 10, 27, 6, 24, 22, 4, 2, 13, 4, 28, 16, 27, 24, 11, 18, 4, 25}, confidence = {56, 1, 30, 47, 92, 93, 10, 43, 20, 37, 90, 35, 60, 73, 86, 27, 4, 49, 58, 39, 4, 81, 54, 19}, route = {1, 2, 11, 8, 1, 10, 11, 4, 9, 2, 7, 8, 5, 2, 11, 12, 5, 2, 7, 4},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Standing", seed = 3374,
            pitch = {switch = {-89, 0, 89, -25, -22, -54, -32, 36, -25, 4, 73, -62, -42, 10, 2, -29, -26, -47, -30, 88, -4, 35, -18, 6, 71, -85, 68, 56}, jitter = {46, -36, 68, -4, -73, -56, 42, -44, 12, -39, -9, -22, -24, -37, -86, 14, 3, -62, -58, -19, -51, -84, -47, -60, 83, -27, -60, 79}, spin = {-82, 26, -67, 17, -8, 5, 0, -61, 49, -82, 88, 81, -69, -84, 68, 57, -84, -77, 30, -10, 81, -24, 40, -10, -21, -85, -9, -77}},
            yaw = {switch = {-60, 60, 0, 23, 22, 56, 43, 47, 64, -178, -57, 145, 24, 82, 126, 155, -20, -103, -92, 176, 83, -159, 73, 58, -122, 177, 72, 55, -149, 103, 82, -168, -124, -1, 59, -93}, jitter = {-172, 134, 32, 118, 116, -122, 90, 21, 47, -48, -145, 169, 18, -99, -22, 48, 24, 133, -122, -152, -39, -138, 76, 169, -6, 74, 146, 125, 1, 123, 8, 11, 27, 128, -21, -132}, spin = {165, -51, 155, -148, -151, 121, 137, -65, 30, 82, 128, 133, 12, 81, -110, -59, 68, 68, 149, -119, 140, -177, 79, -141, 110, -89, -141, -166, 91, -158, -66, 130, 178, -44, -161, -171}, three = {-90, 0, 90, 7, -57, -57, 124, -151, 13, -149, 100, 157, 6, -100, 163, -166, 172, -57}},
            ticks = {14, 2, 10, 7, 25, 18, 14, 19, 22, 9, 11, 29, 10, 19, 27, 4, 17, 10, 21, 29, 8, 21, 2, 9, 15, 3, 7, 7, 25, 18, 29, 11}, confidence = {57, 90, 99, 56, 45, 38, 67, 68, 57, 38, 7, 88, 81, 34, 83, 28, 57, 14, 3, 80, 1, 98, 47, 100}, route = {2, 3, 4, 1, 10, 3, 8, 5, 6, 3, 8, 5, 10, 3, 12, 5, 2, 7, 8, 1},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Standing", seed = 3487,
            pitch = {switch = {-89, 0, 89, -45, 44, 29, -25, -30, 52, -35, 46, 27, -17, -77, -89, 34, -7, 45, 34, 79, -78, -10, -2, -38, -7, -57, -43, -36}, jitter = {-34, -85, 28, -24, -7, 27, 49, 69, 89, -15, -36, -49, 1, 55, 65, 77, 85, 30, -57, 88, 54, 50, 85, 12, 68, 1, 8, 50}, spin = {17, -86, 72, -3, 58, 25, 7, -11, -53, -58, 61, -9, 19, 8, 40, -59, -65, 78, -85, -19, 7, -69, -7, 62, 80, 59, 59, 73}},
            yaw = {switch = {-60, 60, 0, 166, 172, -29, -57, 129, -170, -111, -79, 160, 70, 87, 116, -148, -46, -152, -107, 119, 139, 125, -131, -83, 57, 101, 12, -103, 151, -51, -159, -35, 29, -122, 174, 13}, jitter = {134, 158, -148, -100, -95, 154, -10, 43, 174, 19, -167, 124, 64, -94, 28, 166, -2, 84, 164, 152, -43, 86, -128, -32, 173, -62, 86, 27, -120, -31, 128, 144, 180, 67, 94, -26}, spin = {110, -27, -25, -5, -1, 36, 37, -43, 157, 149, 106, 88, 58, 86, -60, 59, 42, -41, 134, 125, -165, 47, -125, 79, -132, -165, 160, 97, -30, -11, 114, -38, 30, -105, -46, -65}, three = {-90, 0, 90, 90, 93, -142, 24, -69, 140, -82, 18, 112, 52, -95, 153, -48, 146, -166}},
            ticks = {29, 2, 17, 9, 24, 22, 10, 29, 21, 19, 19, 7, 28, 14, 13, 19, 7, 6, 10, 7, 12, 11, 20, 14, 10, 11, 8, 19, 10, 26, 4, 26}, confidence = {58, 79, 16, 65, 98, 83, 24, 41, 94, 39, 24, 89, 2, 47, 80, 29, 10, 79, 96, 21, 98, 15, 40, 29}, route = {3, 4, 5, 6, 7, 8, 5, 2, 3, 4, 5, 2, 7, 12, 5, 10, 11, 8, 9, 2},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Standing", seed = 3600,
            pitch = {switch = {-89, 0, 89, -65, -69, -67, -18, 20, -50, -11, -44, -63, 8, 15, 62, 34, 12, 21, 35, 7, 27, -55, 14, 34, -22, 87, -38, -65}, jitter = {65, -18, -75, -44, 59, -69, 56, -60, -13, 9, -63, 40, 26, -32, 37, -39, -75, 6, 7, 79, -20, 5, -78, 84, -10, 29, 13, -42}, spin = {-63, -19, -31, -23, -55, -71, 14, -77, -39, -34, 34, 80, 44, -79, -51, 4, -46, -9, -21, -28, 49, -51, 9, 18, 65, 87, 64, 44}},
            yaw = {switch = {-60, 60, 0, -52, -39, -114, -157, 151, -43, -44, -161, 115, 176, 92, 166, -30, -72, 100, 179, 62, 135, -12, -34, 77, 176, -35, -108, 160, 30, 96, 21, 98, -119, 118, -72, 119}, jitter = {79, -179, -27, 43, 55, 69, -110, 125, -60, 86, 172, 79, 170, -89, 18, -137, -28, -25, 149, 35, 13, -51, -31, -173, -69, -138, -34, -131, 120, 176, -53, -84, 32, -54, -152, 80}, spin = {55, 57, 96, 138, 149, -109, -63, 39, -77, -145, 84, 103, 104, 91, -70, 177, 76, -150, 119, 68, -109, -90, 32, -122, 47, 60, 40, -1, -151, -165, -127, 95, -178, 135, 69, 41}, three = {-90, 0, 90, -128, -118, 134, -76, -47, -94, -15, -4, 67, 98, -90, -158, 70, 120, 146}},
            ticks = {7, 10, 16, 3, 23, 26, 6, 18, 20, 29, 19, 22, 17, 9, 20, 13, 26, 10, 7, 14, 8, 30, 9, 27, 26, 27, 17, 23, 24, 5, 29, 20}, confidence = {59, 68, 85, 74, 51, 28, 81, 66, 31, 92, 41, 42, 23, 60, 29, 82, 63, 92, 89, 14, 47, 32, 33, 10}, route = {8, 1, 10, 11, 4, 1, 2, 3, 12, 5, 2, 11, 4, 1, 6, 3, 8, 1, 10, 11},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Standing", seed = 3713,
            pitch = {switch = {-89, 0, 89, 31, -3, 16, -11, -46, 27, 13, -71, 89, 33, -72, -29, -82, -85, -66, -80, -2, -47, 79, 30, -73, 79, -64, 30, 85}, jitter = {-78, 49, 64, -64, -54, 14, 63, 53, 1, -30, 89, -50, 51, 60, -54, -39, -56, -81, 71, 70, 22, 23, -62, 40, -25, -6, 81, -71}, spin = {36, 48, -71, -43, 11, 12, 21, -27, 38, -10, 7, 53, 69, 13, -79, 67, -27, 83, 43, -37, -25, 83, 25, -89, -13, 52, -47, 15}},
            yaw = {switch = {-60, 60, 0, 91, 111, 162, 104, -128, 84, 23, 178, 70, -139, 97, 156, 88, -98, -9, 164, -55, -170, -149, 123, -64, -6, -111, -168, 62, -91, -58, 141, -130, 94, -3, 103, -136}, jitter = {24, -155, 154, -175, -156, -16, 151, 147, 67, 153, 90, 34, -145, -84, 68, -19, -54, -74, 134, -22, 69, 173, 126, -13, 110, 87, -94, 132, -1, 22, 67, 49, -116, -175, -37, -175}, spin = {-60, 81, -84, -80, -62, 167, 138, 61, 50, -78, 62, 58, -151, 96, -20, -126, 50, 162, 104, 11, -53, 134, 129, 38, 166, -16, -20, -159, 89, 42, 53, -133, 35, 14, -117, 147}, three = {-90, 0, 90, 15, 32, 49, -176, 35, 33, 52, -26, 22, -157, -85, -168, -173, 94, 37}},
            ticks = {22, 10, 23, 5, 22, 30, 2, 28, 19, 10, 27, 29, 6, 4, 6, 7, 16, 6, 4, 13, 12, 20, 27, 3, 13, 14, 26, 6, 9, 13, 4, 6}, confidence = {60, 57, 2, 35, 4, 25, 38, 39, 68, 93, 58, 95, 44, 73, 26, 83, 16, 57, 82, 55, 44, 49, 26, 39}, route = {9, 2, 11, 4, 1, 6, 11, 12, 1, 10, 11, 4, 1, 2, 11, 12, 5, 6, 3, 8},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Standing", seed = 3826,
            pitch = {switch = {-89, 0, 89, 11, 63, -80, -4, 4, 41, 37, 81, -1, 58, 20, -57, -19, -66, 26, -16, -11, -5, -82, 46, 62, 64, 80, -81, 56}, jitter = {21, -63, 24, 32, 12, -82, 70, -76, 78, -6, -1, 39, 76, -27, -82, 24, -37, 74, -44, 61, -52, -22, -46, -67, 76, 22, -30, 79}, spin = {-44, -1, 68, -63, 77, -84, 28, 86, -64, -49, -20, -37, -85, -74, 9, 67, -8, 59, 44, 70, 80, 38, 41, 46, -28, 80, 21, -77}},
            yaw = {switch = {-60, 60, 0, -127, -100, 77, 4, -106, -150, 90, 156, 25, -93, 102, -155, -155, -124, -58, 149, -112, -114, 75, -81, 96, 113, 114, 73, -36, 149, 149, -40, 3, -114, -64, -143, 30}, jitter = {-31, -131, -86, -32, -6, -101, 51, -132, -167, -141, 68, 49, -99, -79, 118, 99, -80, 178, 119, -79, 65, 36, -78, 147, -132, 11, 147, 34, -122, 169, -114, -179, 97, 125, 78, -9}, spin = {-115, 105, 37, 63, 88, 82, 38, 143, 177, -11, -20, 13, -105, 101, -30, -8, 24, 53, 29, -46, -57, -3, -75, -103, -16, -152, -140, 104, -32, -112, 173, 0, -113, -47, -2, -108}, three = {-90, 0, 90, 158, -179, -36, 85, 57, 160, 119, -48, 37, -111, -80, -118, -115, 68, -72}},
            ticks = {8, 10, 22, 7, 21, 5, 27, 17, 18, 20, 6, 7, 3, 28, 21, 30, 6, 10, 30, 20, 16, 10, 8, 16, 8, 22, 27, 18, 23, 21, 29, 21}, confidence = {61, 46, 71, 44, 57, 70, 95, 64, 57, 94, 27, 48, 13, 86, 75, 84, 69, 70, 27, 96, 41, 66, 19, 20}, route = {10, 3, 4, 9, 10, 11, 8, 1, 10, 11, 8, 1, 10, 3, 12, 5, 10, 7, 4, 5},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Standing", seed = 3939,
            pitch = {switch = {-89, 0, 89, -9, -50, 3, 3, -62, -61, 61, 54, 88, -33, -67, -85, -19, -47, 2, 48, -83, -79, 52, 62, -45, -14, -71, -76, -36}, jitter = {-59, 4, -79, 12, 78, 1, 77, 37, -24, 18, -28, 12, -78, 65, 6, 87, -18, -13, -43, -11, 53, -67, -30, 5, 61, -13, -25, 50}, spin = {55, 66, -35, 33, -36, -1, 35, -43, 13, -25, 69, 52, -60, 18, -19, -49, 11, -28, -71, 61, -57, -7, 57, -61, 73, -71, 26, 73}},
            yaw = {switch = {-60, 60, 0, 16, 50, -8, -96, -24, -23, 157, 134, 40, -47, 107, -105, -97, -150, -167, 134, -169, -118, -62, 76, -105, -69, 38, 13, 167, 28, -5, 80, 136, 99, 176, -28, 136}, jitter = {-86, -47, 95, 111, 144, 175, -49, -110, -40, -74, 46, 4, -53, -74, 108, 157, -46, 69, 44, -136, 121, -101, 79, 6, 47, -125, 87, -64, 118, 15, 66, -46, -111, 4, -168, 97}, spin = {-170, 129, -143, -155, -123, -3, -62, 165, -57, 56, -42, -32, -59, 106, 20, 110, -2, 4, 14, -163, -1, -140, 82, 57, 103, 133, 161, 6, -153, 95, -8, 133, 100, -168, 113, 58}, three = {-90, 0, 90, -60, -29, -121, -15, 139, -74, -175, -70, -8, -65, -75, -68, 3, 42, -121}},
            ticks = {23, 10, 29, 9, 20, 9, 23, 27, 9, 30, 14, 14, 21, 23, 28, 16, 25, 6, 27, 27, 20, 29, 26, 21, 24, 9, 7, 22, 8, 21, 4, 7}, confidence = {62, 83, 88, 53, 10, 15, 52, 37, 94, 95, 44, 49, 34, 99, 72, 85, 22, 35, 20, 37, 90, 83, 64, 1}, route = {11, 4, 5, 6, 7, 4, 5, 10, 7, 12, 9, 10, 3, 4, 1, 10, 7, 12, 5, 6},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Standing", seed = 4052,
            pitch = {switch = {-89, 0, 89, -29, 16, 86, -53, -12, 16, 85, 27, 61, -8, 25, 3, 44, -28, -85, 49, 87, 26, 7, 78, 27, -29, 73, -8, -65}, jitter = {40, 71, 60, -8, -35, 84, 84, 87, 53, 42, -55, -78, 10, -22, -22, 87, 1, 79, 21, -20, -84, 67, -14, -39, -17, 15, 43, -42}, spin = {-25, -46, -75, 13, 30, 82, 42, 70, -89, -1, 42, -38, 28, -69, -47, 14, 30, -52, -7, 52, 48, -52, 73, 11, 58, 73, -85, 44}},
            yaw = {switch = {-60, 60, 0, 99, -161, -93, 165, -2, 104, 164, 112, -5, -1, 112, -115, 21, -176, 145, 119, 75, -62, 162, -128, 115, 50, -38, -47, 69, -93, -159, -101, -92, -49, 55, 87, -119}, jitter = {-141, -23, -85, -107, -67, 90, -149, -88, 87, -7, 24, -41, -7, -69, 158, -86, -72, 20, 29, 108, 177, 123, -125, 166, 166, 160, 27, 139, -3, -139, -175, 87, 102, -117, -53, -158}, spin = {136, 153, 38, -12, 27, -88, -162, -114, 70, 123, -64, -17, -13, 111, 70, 168, -28, -105, -1, 141, 55, 84, -122, -144, -79, -3, 101, -92, 87, -119, 112, -95, -108, 72, -133, 164}, three = {-90, 0, 90, 83, 121, 155, -115, 161, -7, -108, -152, -53, -19, -70, -78, 121, 16, 131}},
            ticks = {9, 10, 7, 11, 19, 13, 19, 16, 8, 11, 22, 29, 10, 18, 14, 10, 15, 2, 16, 5, 16, 19, 15, 26, 19, 17, 8, 5, 22, 29, 29, 22}, confidence = {63, 72, 5, 62, 63, 60, 9, 62, 31, 96, 61, 2, 55, 12, 21, 38, 23, 100, 13, 30, 87, 100, 57, 30}, route = {12, 5, 6, 11, 4, 9, 2, 11, 4, 1, 6, 7, 12, 5, 6, 3, 4, 1, 6, 3},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Standing", seed = 4165,
            pitch = {switch = {-89, 0, 89, -49, 82, -10, -46, 38, -86, -70, -63, -29, 17, 1, -25, -72, -9, 70, -66, 78, 68, -38, 31, -17, 72, -78, 60, 85}, jitter = {-40, 22, -43, -28, 31, -12, -88, 21, -49, 66, -82, 11, 35, 70, 66, -29, 20, 55, 85, -29, 21, 22, 2, 33, -32, -20, 48, -71}, spin = {74, 21, 1, -7, -83, -14, 49, -59, -12, 23, 15, -65, 53, 23, 41, 14, 49, 40, 57, -20, -26, 82, 89, -33, -20, -78, -80, -48}},
            yaw = {switch = {-60, 60, 0, -119, -11, -178, 65, 80, -130, -130, 30, -50, 105, 117, -65, 139, -142, 36, 44, 18, -6, 25, 29, -86, -132, -174, -167, -29, 147, -12, 19, 101, 164, -6, -159, -13}, jitter = {165, 1, 36, -24, 83, 5, 112, -6, -147, 0, 2, -26, 99, -64, 148, 32, -98, -89, 14, 51, 173, -14, 32, -35, -16, 24, -93, 41, -124, 68, 5, -141, -46, 123, 62, -52}, spin = {81, 177, 159, 131, 177, -173, 99, -92, -164, -171, -86, -62, 33, 116, 60, -75, -54, 147, -16, 84, 51, -53, 35, 76, 40, -79, -19, 111, -34, 88, -69, 38, 105, -49, -18, -91}, three = {-90, 0, 90, -135, -90, 70, 146, -118, 120, -41, -174, -98, 27, -65, -28, 179, -10, 82}},
            ticks = {24, 10, 6, 13, 10, 17, 15, 26, 7, 21, 22, 7, 28, 13, 21, 4, 5, 6, 13, 4, 20, 9, 4, 10, 6, 4, 17, 17, 7, 8, 4, 8}, confidence = {64, 61, 74, 71, 16, 5, 66, 87, 68, 97, 78, 55, 76, 25, 18, 39, 76, 13, 6, 71, 84, 65, 50, 11}, route = {1, 6, 11, 4, 1, 2, 11, 8, 1, 2, 3, 12, 9, 6, 7, 12, 1, 6, 7, 12},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Standing", seed = 4278,
            pitch = {switch = {-89, 0, 89, -69, -31, 73, -39, -28, -9, -46, 89, 60, 42, -86, 63, -9, 10, -17, -2, 69, -6, -83, 47, 55, -6, 66, 65, 56}, jitter = {59, 89, -83, -48, -82, 71, -81, 71, 28, -89, 70, -79, 60, -17, 38, 34, 39, -32, -30, 78, -53, -23, -45, -11, 69, 8, -63, 79}, spin = {-6, 88, -39, -27, -17, 69, 56, 54, 65, 47, -12, 24, 78, -64, 13, 77, 68, -47, 58, -29, 79, 37, 42, 39, -35, 66, -12, -77}},
            yaw = {switch = {-60, 60, 0, 24, 139, 98, -35, 102, -3, -63, 8, -95, 151, 122, -75, -164, -168, -13, 29, -39, -10, -112, -175, 74, -13, 111, 134, 174, 26, -166, -162, -127, -44, -127, -44, 93}, jitter = {110, 25, -144, 119, -128, -80, 12, 16, -20, 67, -80, -71, 145, -59, -163, 150, -124, -138, -1, -6, -132, -151, -172, -176, 103, -52, -153, -57, 116, -146, 125, 52, 167, 62, 177, 54}, spin = {26, -100, -21, -147, -34, 103, -1, -10, -97, -104, -108, -107, 139, 121, 110, 43, -80, 98, -91, -33, 107, 171, -169, -125, -142, 146, -79, 13, -155, -66, 51, -130, -43, -110, 97, 15}, three = {-90, 0, 90, 8, 60, -15, 46, -96, -114, 26, 165, -83, 133, -60, -38, -64, -36, -27}},
            ticks = {10, 18, 13, 15, 9, 21, 11, 15, 6, 2, 30, 14, 17, 8, 7, 19, 3, 2, 10, 11, 24, 7, 22, 15, 30, 12, 26, 29, 21, 16, 29, 23}, confidence = {65, 50, 91, 80, 69, 50, 23, 60, 5, 98, 95, 56, 97, 38, 15, 40, 29, 78, 99, 12, 33, 82, 43, 92}, route = {2, 3, 12, 9, 10, 7, 8, 9, 10, 3, 12, 9, 6, 7, 12, 5, 10, 11, 12, 9},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Standing", seed = 4391,
            pitch = {switch = {-89, 0, 89, -89, 35, -23, -32, 22, 68, -22, 62, -30, 67, 6, 35, -9, 29, 75, 62, -3, -80, 51, 63, 11, -21, -85, -46, -36}, jitter = {-21, -23, -7, -68, -79, -25, -74, 5, -74, -65, -20, 73, 85, -41, 10, -82, 58, -56, -29, 69, -11, -68, -29, 61, 54, -27, 5, 50}, spin = {-86, -24, 37, -47, 49, -27, 63, -75, -37, 71, -39, -66, -76, 28, -78, -39, -29, -71, -57, -38, -58, -8, 58, -68, 66, -85, 56, 73}},
            yaw = {switch = {-60, 60, 0, 167, -72, 13, -135, -177, 124, 4, -14, -80, -164, 127, -25, -46, 167, -122, 14, -96, 46, 112, -78, -67, 166, -25, 14, 76, -95, 41, -42, 6, 169, 113, 71, -162}, jitter = {55, 49, -23, -99, 22, -165, -88, 98, 47, 134, -102, -116, -170, -54, -113, -153, -150, 114, -16, -123, -76, 73, -75, -16, -79, -128, 88, 146, -5, 61, -56, -176, -41, -59, -69, 160}, spin = {-29, -76, 100, -4, 116, 18, -101, 12, 30, -97, -130, -152, -176, 126, 100, 161, -106, -11, -106, -90, 163, 34, -12, 95, -23, 70, 162, -85, 85, 141, -130, 3, 170, 130, -149, 121}, three = {-90, 0, 90, 91, -151, -100, -54, -14, 13, 93, 143, -128, 179, -55, 12, 54, -62, -136}},
            ticks = {25, 18, 12, 17, 8, 25, 7, 25, 5, 12, 9, 21, 14, 3, 22, 13, 22, 6, 7, 18, 20, 26, 11, 20, 17, 28, 27, 4, 6, 16, 4, 9}, confidence = {18, 39, 60, 89, 22, 95, 80, 85, 42, 99, 64, 9, 66, 51, 64, 93, 82, 91, 44, 53, 30, 99, 36, 21}, route = {3, 4, 5, 2, 7, 12, 5, 6, 7, 4, 9, 6, 3, 8, 1, 10, 7, 12, 1, 10},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Standing", seed = 4504,
            pitch = {switch = {-89, 0, 89, 7, -78, -3, -25, -44, -34, 2, 35, -57, -24, -81, 7, 54, 48, 51, -53, -12, -38, 6, 79, 83, 80, 59, -41, -65}, jitter = {78, 44, -47, -88, -13, 58, -67, 55, 3, -41, -47, -17, -69, 51, -81, -82, 77, 36, 35, 60, -85, 66, -13, -46, -24, 1, 10, -42}, spin = {13, -73, -3, -67, -64, 56, 70, 38, 40, -84, 50, 23, -51, 4, 73, 24, -10, 21, 7, -47, 47, -53, 74, 67, 51, 59, 61, 44}},
            yaw = {switch = {-60, 60, 0, -51, 78, -72, 126, -155, -170, 71, -36, -125, -118, 132, 25, 72, 141, 130, -1, 148, 102, -25, 79, 93, -76, -101, -46, -22, 145, -113, 138, 139, 21, -8, -175, -56}, jitter = {-60, 133, 158, 44, 172, 111, 173, 120, 174, -160, -124, -161, -124, -49, -123, -35, -176, 65, -91, -180, -20, -64, 82, -157, 40, 97, 28, 48, -126, -93, 64, -43, 172, -180, 46, -95}, spin = {-84, -52, -80, 139, -95, -67, 160, 94, 157, -30, 149, -137, -130, 131, 150, -142, -132, -60, -121, -147, 159, -103, 85, -106, 156, -66, 102, 118, -36, -73, -10, 136, -38, 9, -34, -134}, three = {-90, 0, 90, -127, -1, 176, -154, 8, 140, 100, 121, -173, -136, -50, 62, 172, -28, 176}},
            ticks = {11, 18, 19, 11, 7, 29, 3, 14, 4, 22, 17, 7, 3, 27, 29, 7, 12, 2, 25, 17, 24, 16, 29, 4, 12, 7, 7, 16, 20, 24, 29, 3}, confidence = {19, 28, 77, 98, 75, 40, 37, 58, 79, 100, 81, 62, 87, 64, 61, 94, 35, 56, 37, 46, 27, 16, 29, 2}, route = {4, 5, 6, 7, 4, 5, 6, 7, 4, 5, 10, 3, 8, 9, 2, 7, 4, 5, 2, 7},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Standing", seed = 4617,
            pitch = {switch = {-89, 0, 89, -13, -12, 80, -18, 6, 43, 26, 8, 32, 1, 11, -84, -62, 67, -36, -52, -21, 67, -39, -84, -24, 65, 87, 27, 85}, jitter = {-2, -68, 29, 8, 53, -38, -60, -11, 80, -17, -74, 72, 19, -36, 70, -19, -20, -51, -80, 51, 20, 21, 3, 89, -39, -34, 78, -71}, spin = {49, -6, 73, -87, 2, -40, 77, 88, 54, -60, 23, -4, 37, -83, -18, 24, 9, -3, 71, 60, -27, 81, -89, -40, -27, 87, -50, -48}},
            yaw = {switch = {-60, 60, 0, 92, -133, 144, 26, -73, -43, 138, -58, -170, -72, -164, 15, -171, 115, 81, -76, 91, 98, -162, -125, -48, 103, 124, -106, -120, 24, 34, -103, -89, -127, -69, -60, 50}, jitter = {-115, 157, -82, -174, -39, 26, 73, -159, -60, -93, -146, -146, -78, -44, -73, 83, 159, -44, -106, 124, -24, 160, -122, 3, 159, 21, -32, -50, 114, 114, -117, 90, 24, 120, -140, 11}, spin = {-139, -28, 41, -79, 55, -152, 60, 116, -77, 37, 127, 179, -84, 136, 140, -24, -158, -169, -136, 157, -146, -180, -119, 54, -86, -142, 42, 20, -157, 134, 170, -92, 175, -52, 81, -28}, three = {-90, 0, 90, 16, 149, 91, 107, 90, -94, 167, 39, 143, -90, -45, 52, -131, -54, 67}},
            ticks = {26, 18, 18, 13, 6, 4, 28, 24, 3, 24, 25, 14, 21, 22, 15, 30, 2, 27, 22, 24, 28, 6, 10, 9, 28, 23, 8, 28, 13, 3, 4, 18}, confidence = {20, 65, 46, 59, 28, 85, 94, 83, 16, 1, 98, 15, 8, 77, 10, 95, 88, 69, 30, 87, 76, 33, 22, 31}, route = {5, 6, 11, 12, 1, 10, 3, 4, 1, 6, 7, 8, 5, 10, 7, 12, 1, 6, 3, 4},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Standing", seed = 4730,
            pitch = {switch = {-89, 0, 89, -33, 54, -16, -11, -60, -59, -13, -82, -58, 26, -76, 67, 1, 86, -60, 12, -30, -7, -84, -68, -68, -13, 52, -84, -7}, jitter = {-82, -1, -11, -12, -60, 45, -53, 39, -85, 7, 78, 45, 44, 56, -21, 44, -1, -75, -16, -21, -54, -24, 19, -18, 62, -6, 83, 79}, spin = {-31, 61, 33, 9, 68, 43, 84, 22, -48, -36, -4, 85, 62, 9, -46, 87, 28, 89, 72, 51, 15, 36, -73, -84, -42, 52, -45, -77}},
            yaw = {switch = {-60, 60, 0, -126, 17, 59, -74, -51, 84, -156, -140, 146, 34, -159, 65, -113, 89, -28, -91, 34, 154, 62, 32, 112, -139, 48, 135, 83, -97, -120, 77, 44, 26, 171, 55, -145}, jitter = {-170, -180, 99, -31, 111, -59, -27, -137, 67, -26, -168, 170, -32, 21, -83, -160, 133, -153, -121, 67, 32, 83, 35, 163, -23, -115, -152, -148, -7, -40, 3, -138, -124, -1, -25, 177}, spin = {167, -4, -139, 64, -156, 124, -40, -163, 50, 104, 105, 134, -38, 141, -171, 94, -124, 143, -151, 40, -90, 44, 38, -87, 93, 143, -78, -78, 83, -20, -71, 41, 27, -173, -165, 78}, three = {-90, 0, 90, 159, -62, -54, 7, 112, 33, -127, 17, 158, -44, -40, 102, -13, -80, 18}},
            ticks = {12, 18, 25, 15, 5, 8, 24, 13, 2, 5, 25, 21, 10, 17, 22, 16, 21, 2, 19, 2, 24, 25, 28, 22, 23, 2, 17, 11, 27, 11, 29, 4}, confidence = {21, 54, 63, 68, 81, 30, 51, 56, 53, 2, 15, 16, 29, 90, 7, 96, 41, 34, 23, 28, 73, 50, 67, 12}, route = {6, 7, 12, 9, 10, 3, 12, 5, 2, 7, 4, 5, 2, 11, 8, 5, 10, 11, 8, 5},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Standing", seed = 4843,
            pitch = {switch = {-89, 0, 89, -53, -59, 67, -4, -10, 18, 11, 70, 31, 51, 16, -24, 1, -11, 32, 76, 77, 35, 50, -52, 4, -28, 80, -79, -36}, jitter = {17, -50, -51, -32, 6, -51, -46, -27, -8, 31, 51, -45, 69, -31, -49, -72, 18, 17, 48, -30, -12, -69, 35, -62, 47, -41, -28, -13}, spin = {68, -51, -7, -11, -45, -53, -88, 72, 29, -12, -31, -5, 87, -78, -74, -29, 47, 2, -43, 42, -59, -9, -57, -12, 59, 80, 23, 73}},
            yaw = {switch = {-60, 60, 0, -43, 167, -26, -174, 31, -150, -89, -162, 161, 80, -154, 55, 5, 63, -77, -106, -23, -151, -15, -172, -89, 40, -88, 75, -15, 143, 87, -104, 177, -122, 50, 170, -39}, jitter = {136, -156, -81, 112, -100, -144, 174, -55, -167, 41, 111, 125, 74, 26, -33, -102, 107, 159, -136, -50, 88, -54, -169, 22, 96, 170, 149, 55, -128, 107, -178, -5, 29, -122, 90, -78}, spin = {112, 80, 42, -154, -6, 39, -140, -141, 177, 171, 83, 149, 68, -155, -121, -149, -150, 34, 135, -17, -94, -93, -166, 73, -149, 7, -138, -176, -38, -174, 109, 174, 180, 67, -50, -117}, three = {-90, 0, 90, -59, 88, -139, -93, -167, 160, -60, -5, 113, 2, -35, 92, 105, -106, -91}},
            ticks = {27, 18, 3, 17, 4, 12, 20, 23, 30, 15, 4, 28, 28, 12, 8, 10, 11, 27, 16, 9, 28, 15, 17, 27, 10, 18, 26, 15, 12, 11, 4, 19}, confidence = {22, 43, 80, 77, 34, 75, 8, 81, 90, 55, 32, 69, 50, 3, 4, 49, 94, 99, 68, 21, 70, 67, 60, 93}, route = {7, 8, 1, 2, 7, 12, 9, 2, 11, 8, 1, 2, 11, 12, 1, 10, 3, 12, 9, 2},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Standing", seed = 4956,
            pitch = {switch = {-89, 0, 89, -73, 7, -29, 3, -76, 32, 35, 43, 4, 76, -71, -52, 64, 8, 8, -39, 68, -39, 5, 80, -40, 73, -71, -11, -65}, jitter = {-63, 17, 25, -52, 72, 32, -39, 23, 69, -8, -39, 44, -85, 61, -77, -72, 37, -7, 49, -39, -86, 65, 51, 10, -31, -13, 40, -42}, spin = {-12, 16, 69, -31, 21, 30, -81, 6, -73, 12, -58, 84, -67, 14, 14, 34, 66, -22, 21, 33, 46, 9, -41, 60, 44, 45, -88, -19}},
            yaw = {switch = {-60, 60, 0, 100, -44, -111, 87, 53, -23, -22, 177, 116, 126, -149, 105, 123, 37, 175, -121, -140, -155, -152, -15, 131, 159, -164, 15, -113, 22, -67, 16, -51, 91, -11, -76, 67}, jitter = {81, -132, 40, -166, 50, 132, 74, -33, -40, 108, 89, 80, 120, 31, 17, 16, 81, 50, 150, -107, 84, 170, -12, -179, -86, 34, 29, -43, 112, -47, -58, 128, -119, 118, -156, 28}, spin = {57, 104, 163, -11, 144, -46, 121, -59, -57, -123, 61, 104, 114, -150, -131, -91, -176, -75, 120, -74, -38, 131, -9, -68, 30, -69, 103, 27, -159, -27, -132, -54, 32, -54, 65, -11}, three = {-90, 0, 90, 84, -123, 137, 168, -145, -74, 7, -27, 68, 108, 30, 142, -138, -132, 161}},
            ticks = {13, 26, 2, 19, 3, 16, 16, 12, 29, 25, 12, 14, 25, 7, 23, 4, 30, 2, 13, 8, 3, 5, 6, 3, 5, 26, 27, 27, 26, 19, 29, 5}, confidence = {23, 32, 49, 86, 87, 20, 65, 54, 79, 56, 1, 22, 71, 16, 53, 50, 47, 12, 61, 62, 19, 84, 53, 22}, route = {8, 5, 6, 7, 4, 5, 6, 3, 8, 1, 10, 7, 8, 1, 2, 7, 12, 5, 10, 11},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Standing", seed = 5069,
            pitch = {switch = {-89, 0, 89, 86, 73, 54, 10, -26, -70, 59, 16, -86, -78, 21, -80, -52, 27, -79, -38, 59, 66, -40, -83, 32, 58, 73, -6, 85}, jitter = {36, 84, -15, -72, -41, -64, -32, -43, -33, 16, -66, -46, -60, -26, 11, -9, 56, 85, -66, -48, 19, 83, 4, 82, -46, -48, 45, -71}, spin = {87, 83, 29, -51, 87, -66, -74, 56, 4, -27, 31, 57, -42, -73, -14, 34, 85, 70, 85, -39, 88, -36, -88, 16, -34, 73, -83, -48}},
            yaw = {switch = {-60, 60, 0, -118, 106, 165, -13, 135, 104, 45, 155, 71, 172, -144, 155, -120, 11, 66, -136, 164, -99, 72, 142, -70, -23, 61, -105, 90, -99, 80, -165, 142, -57, -132, 39, 173}, jitter = {26, -108, -140, -23, -161, 47, -26, 49, 87, 175, 67, 95, 166, 36, 7, 134, 115, 1, 135, -164, 140, 33, 145, -19, 33, -42, -31, -141, -9, 160, 122, -40, 94, 57, -41, 134}, spin = {2, 128, -17, 72, -67, -131, 21, -37, 70, -56, -21, 59, 160, -145, -81, 27, 159, -124, 105, -131, 18, -6, 148, 92, 149, 156, 43, -71, 81, 180, 48, 79, -116, -115, 180, 95}, three = {-90, 0, 90, -134, 27, 52, 68, -63, 53, 74, -49, 23, 154, 35, 132, -80, -158, 112}},
            ticks = {28, 26, 9, 21, 2, 20, 12, 22, 20, 6, 20, 21, 14, 2, 30, 27, 20, 27, 2, 15, 28, 24, 24, 16, 21, 13, 7, 10, 11, 27, 4, 20}, confidence = {24, 21, 66, 95, 40, 65, 22, 79, 16, 57, 18, 75, 40, 29, 50, 51, 100, 77, 54, 3, 16, 1, 46, 3}, route = {9, 6, 7, 12, 1, 10, 3, 12, 5, 2, 11, 4, 1, 2, 7, 12, 9, 10, 11, 8},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Standing", seed = 5182,
            pitch = {switch = {-89, 0, 89, 66, -40, -42, 17, 87, 7, 83, -11, 3, 10, -66, 8, 11, 46, 13, 26, 50, -71, -85, -67, -75, -20, -78, 62, -7}, jitter = {-44, -28, 61, 87, 25, 19, -25, 7, 44, 40, 86, -73, 28, 66, -17, 54, 75, 61, -2, 59, 61, 38, 20, 38, 55, -20, -66, 79}, spin = {7, 34, -74, -71, -26, 17, -67, -10, 81, -3, 4, -33, -17, 19, 74, -82, -75, 46, -30, -48, 14, -81, -72, 88, -49, 38, -15, -77}},
            yaw = {switch = {-60, 60, 0, 25, -105, 80, -113, 157, -130, 112, 133, 26, -143, -139, 145, -62, -15, 17, 150, 107, -43, -65, -122, 90, 96, -15, -165, -8, 141, -74, -45, -86, 96, 108, 154, -82}, jitter = {-29, -24, -19, 120, -11, -38, -126, 71, -147, -119, 45, 50, -149, 41, 57, -109, 89, -108, 120, 140, -165, -104, -59, -160, -149, -178, -91, 62, -130, 6, -119, 93, -54, -64, 74, -121}, spin = {-53, 152, 104, -146, 83, 145, -79, 45, -164, 11, -43, 14, -155, -140, -91, 145, 133, 128, 90, 113, 14, -143, -56, -109, -33, 80, -17, -169, -40, 26, 168, -89, 97, 125, -66, -160}, three = {-90, 0, 90, -51, 177, -33, -32, -41, 120, 141, -131, 38, -161, 40, -179, 38, 177, 3}},
            ticks = {14, 26, 8, 23, 30, 24, 8, 11, 19, 16, 28, 28, 3, 5, 16, 13, 10, 23, 28, 22, 3, 14, 13, 21, 16, 29, 8, 14, 25, 6, 29, 6}, confidence = {25, 10, 35, 4, 45, 10, 79, 52, 53, 58, 35, 76, 61, 42, 99, 52, 1, 90, 47, 44, 13, 18, 39, 84}, route = {10, 7, 12, 5, 10, 3, 12, 1, 2, 3, 8, 1, 10, 3, 8, 5, 6, 11, 4, 9},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Standing", seed = 5295,
            pitch = {switch = {-89, 0, 89, 46, 26, 41, 24, -42, 84, -72, 78, -87, 35, 26, -20, 11, 65, -11, -89, -22, 34, -67, -51, 60, -35, 66, -49, -36}, jitter = {55, 39, 21, 67, -88, -77, -18, -59, -58, 64, 59, 16, 53, -21, 71, -62, -85, -26, 62, 50, -13, -7, 36, -69, -23, 8, -61, -13}, spin = {-73, -78, 65, 88, 40, -79, -60, 40, -21, 21, -23, 56, 71, -68, 46, -19, -56, -41, -29, -57, -60, 53, -56, -19, 52, 66, -10, 73}},
            yaw = {switch = {-60, 60, 0, 168, 45, -5, 148, -122, -3, 119, 51, 41, -37, -134, -166, 56, 19, -92, 135, 50, 13, 159, 35, -51, -86, -151, 76, -106, 20, 133, 135, 47, -52, -13, -92, 24}, jitter = {-84, 0, 162, -98, 139, -123, 135, 153, -20, -52, 23, 5, -103, 46, 47, -51, 63, 144, 105, 23, -169, 120, 38, 0, -30, 107, 150, -36, 110, 153, 61, -135, 99, 176, -172, -15}, spin = {-108, 176, -76, -3, -128, 60, -179, 67, -97, 78, -65, 29, -109, -135, -41, -98, 107, 79, 15, 56, 70, 81, 41, 111, 86, -56, -137, 94, -101, -128, -13, 44, -111, 4, 49, -54}, three = {-90, 0, 90, 92, -34, -118, -132, 41, -114, -153, -153, -7, -115, 45, -129, 156, 151, -46}},
            ticks = {21, 26, 15, 25, 29, 28, 4, 21, 18, 26, 28, 6, 21, 29, 23, 7, 29, 27, 25, 29, 7, 4, 2, 26, 3, 8, 17, 26, 10, 14, 4, 29}, confidence = {26, 47, 52, 13, 98, 55, 36, 77, 90, 59, 52, 29, 82, 3, 96, 5, 54, 55, 40, 37, 10, 35, 32, 13}, route = {3, 8, 1, 10, 7, 8, 9, 10, 11, 4, 5, 10, 7, 4, 9, 10, 3, 4, 5, 6},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Standing", seed = 5408,
            pitch = {switch = {-89, 0, 89, -37, -87, -55, 31, 71, -18, -48, 51, 65, 60, -61, 68, 74, 84, 81, -25, -31, -40, 67, -35, -47, 66, -85, -44, -65}, jitter = {-88, -73, -82, 47, -22, 6, -11, -9, 19, 88, 32, -74, 78, 71, 43, -62, -66, 66, 63, 41, -87, -52, 52, 3, -38, -27, 7, -42}, spin = {26, -11, -38, 68, -73, 4, -53, -26, 56, 45, -50, 29, -83, 24, 18, -19, -37, -65, 35, -66, -18, 8, -40, -63, 37, -85, 58, -19}},
            yaw = {switch = {-60, 60, 0, -50, -166, -90, 48, -100, 124, -175, 29, -4, 9, -129, -176, 174, -7, -141, 120, -67, 9, 22, -169, 109, 33, 134, 16, 157, -101, -21, -106, 180, 161, -74, 83, 130}, jitter = {-139, 24, -78, 45, -72, 153, 35, 175, 47, -45, -59, -40, 3, 51, 97, 67, 37, 95, 90, -34, -113, -17, -166, -141, 149, -29, 90, -134, -11, -1, -180, -2, -49, 115, -57, 91}, spin = {138, -161, 45, 140, 22, -25, 82, 149, 30, 145, -87, -16, -3, -130, 9, -40, 81, -30, 0, -1, 126, -56, -163, -90, -96, -132, 164, -64, 139, 79, 107, 177, 102, -57, 164, 52}, three = {-90, 0, 90, -126, 116, 158, 129, 63, 13, -86, -175, -52, -69, 50, -139, -87, 125, -155}},
            ticks = {7, 26, 14, 19, 28, 3, 29, 10, 17, 7, 7, 21, 10, 24, 9, 30, 27, 23, 22, 28, 3, 23, 12, 10, 27, 24, 26, 9, 24, 14, 29, 15}, confidence = {27, 36, 21, 22, 51, 100, 93, 50, 27, 60, 69, 82, 3, 16, 93, 6, 7, 20, 85, 78, 59, 52, 25, 94}, route = {4, 9, 6, 3, 4, 1, 6, 11, 8, 5, 2, 3, 4, 1, 2, 7, 12, 5, 6, 3},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Standing", seed = 5521,
            pitch = {switch = {-89, 0, 89, -57, -21, 28, 38, -58, 59, -24, 24, -25, 85, 31, 40, -42, -76, 57, 39, -40, 65, 22, -19, 25, 51, 59, 24, 22}, jitter = {11, 57, 57, -36, 44, 89, -4, -75, -83, -67, -58, 15, -76, -16, 15, 1, -47, 42, -52, 32, -45, 82, 68, -41, 63, 1, 75, -71}, spin = {-54, 56, -78, 48, -70, 87, -46, 24, -46, 69, -77, -61, -58, -63, -73, 44, 45, 27, -80, 41, 87, -37, -24, 9, -41, 59, -53, -48}},
            yaw = {switch = {-60, 60, 0, 93, -16, -175, -52, -18, -110, -108, 7, -49, 55, -124, -126, -129, -33, 111, 105, -124, 65, -115, -12, -32, -149, -2, -44, -1, 139, -175, 74, -48, 13, 166, -163, -125}, jitter = {167, 48, 103, -173, 78, 68, -65, -104, 174, 22, -81, -25, 49, 56, 147, -176, 11, -14, 15, -91, -57, -154, -9, 19, -93, -105, -30, 129, -132, -155, 0, 131, 164, -6, 58, -164}, spin = {83, -77, -135, -78, 172, -110, -18, 171, 157, -149, -109, -61, 43, -125, -1, 78, 55, -139, -15, -58, -179, 168, -6, 70, 23, 93, 44, -162, 18, -135, -74, -51, -46, -178, -22, 158}, three = {-90, 0, 90, 17, -95, 73, 29, 145, 140, -19, 164, -37, 37, 55, -89, -29, 99, 157}},
            ticks = {22, 5, 21, 21, 27, 7, 25, 20, 16, 17, 15, 28, 7, 19, 24, 16, 17, 27, 11, 6, 7, 13, 30, 15, 14, 3, 27, 21, 9, 22, 4, 30}, confidence = {28, 25, 38, 83, 4, 45, 50, 75, 64, 61, 38, 35, 24, 29, 42, 7, 60, 33, 78, 19, 56, 17, 70, 23}, route = {5, 10, 7, 8, 1, 6, 3, 8, 5, 6, 11, 12, 1, 2, 3, 12, 9, 10, 7, 12},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Standing", seed = 5634,
            pitch = {switch = {-89, 0, 89, -77, 45, -68, 45, 55, -43, 0, -3, 64, -69, -56, -51, -42, -57, -30, 40, -49, -72, -23, -3, -19, -27, 87, 29, -7}, jitter = {-69, -55, 17, -56, -69, -70, 3, -25, -6, -43, -85, -12, -51, 76, -76, 64, -28, -45, 12, -40, 60, 37, 84, 31, 48, -34, 80, 16}, spin = {45, -56, 61, -35, -4, -9, -39, -42, 31, -86, 12, 28, -33, 29, 78, -72, 64, -60, -16, 32, 13, -82, -8, -35, -56, 87, -48, -77}},
            yaw = {switch = {-60, 60, 0, -125, 134, 101, -152, 4, -43, -41, -15, -94, 101, -119, -136, -11, -59, 62, 30, 180, 121, 109, 145, 128, -30, -78, -164, -99, 18, -28, -167, 85, 166, 45, -48, 41}, jitter = {112, 72, -77, -30, -133, -17, -165, -82, -60, 89, -103, -70, 95, 61, 137, -118, -15, -63, 0, -148, -61, 70, 148, 179, 86, 120, -90, -29, 168, 52, 120, -97, -44, -127, 173, 2}, spin = {28, -53, 46, 65, -39, 166, -118, -108, -77, -142, 170, -106, 89, -120, 49, -165, 29, 173, -30, -175, 178, 31, 151, -71, 142, 17, -16, 101, -103, 72, 46, 82, 167, 62, 93, -37}, three = {-90, 0, 90, 160, 55, -12, -71, 167, -94, 48, 142, -82, 83, 60, -99, 89, 133, 48}},
            ticks = {8, 5, 28, 23, 26, 11, 21, 9, 15, 27, 23, 6, 25, 14, 2, 10, 7, 23, 8, 13, 11, 11, 19, 28, 9, 19, 7, 25, 23, 30, 29, 16}, confidence = {29, 14, 55, 92, 57, 90, 7, 48, 1, 62, 55, 36, 93, 42, 39, 60, 13, 98, 71, 60, 53, 34, 63, 4}, route = {6, 7, 8, 5, 10, 11, 12, 9, 2, 7, 12, 9, 10, 3, 8, 5, 6, 3, 8, 1},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Running"] = {
        [1] = {
            id = 1, state = "Running", seed = 3140,
            pitch = {switch = {-89, 0, 89, -37, -21, -35, -5, -34, -54, 58, -59, 83, -57, 86, 89, -88, -64, -58, 76, 14, -7, -60, -30, -74, -68, -15, 8, -17}, jitter = {83, -56, 38, -16, 44, -37, -47, 65, -17, 15, 38, -56, -39, -24, 64, 18, -35, -73, -15, 86, 62, 0, 57, 39, -56, 43, 59, 6}, spin = {-45, 6, 82, 5, -7, 24, -89, 48, 20, -28, -44, 47, -21, -71, 39, 61, 57, -88, -43, -21, 15, 60, -35, 89, 19, -15, -69, 29}},
            yaw = {switch = {-60, 60, 0, 0, -7, 26, -13, 90, 66, 32, -151, -78, 40, 76, -173, -67, -79, -88, -3, -155, -16, 66, 36, 173, -85, 69, 21, -68, 35, 71, -47, -61, -13, 173, -13, 7}, jitter = {9, -118, -171, 95, 87, -152, -26, 64, 49, 162, 122, -54, 34, -105, 100, -174, -35, 148, -93, 179, -138, 27, 39, -77, 31, -94, 95, 2, 125, 151, -121, 118, 138, -59, -93, -32}, spin = {-15, 58, -48, -111, -180, 91, 21, -22, -28, -69, 34, -90, 28, 75, 12, 140, 9, 23, -123, -149, 101, -12, 42, -26, 147, 164, 169, 72, -86, 171, 166, -64, -72, 130, 128, -71}, three = {-90, 0, 90, -16, -86, -87, 68, -108, -45, 61, 6, -66, -38, -106, -136, 33, 113, -42}},
            ticks = {27, 7, 13, 7, 11, 4, 27, 16, 9, 5, 2, 10, 17, 22, 29, 13, 12, 25, 24, 15, 3, 23, 25, 16, 29, 10, 8, 16, 6, 16, 2, 20}, confidence = {87, 68, 41, 34, 67, 36, 5, 82, 87, 92, 49, 74, 87, 56, 97, 86, 7, 4, 61, 2, 55, 92, 85, 10}, route = {8, 1, 6, 7, 8, 9, 10, 3, 4, 1, 6, 11, 4, 1, 2, 7, 12, 1, 6, 11},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Running", seed = 3253,
            pitch = {switch = {-89, 0, 89, -57, 45, 48, 2, 79, 23, 82, -86, -7, -32, -1, 61, -25, -45, 34, 77, 5, 35, 74, -14, 61, 33, -50, 13, -46}, jitter = {3, 11, -2, -36, -69, 46, -40, -1, 60, 39, 11, -83, -14, -48, -27, 18, 47, 19, 49, 77, -12, -45, 73, -68, -71, 71, 64, -23}, spin = {54, 73, 42, -15, 59, -72, -82, -81, -82, -4, -71, -43, 4, 21, -52, -55, 76, 4, 21, 86, -59, 78, -19, -18, -59, -50, -64, 0}},
            yaw = {switch = {-60, 60, 0, 143, 143, -59, -113, 172, -168, 99, -173, -63, 86, 81, -123, 51, -105, -137, -18, 89, 40, -71, -168, 32, 94, -67, -39, 135, -86, -83, 133, 72, 140, 52, 102, 113}, jitter = {-46, -94, 10, -123, -124, 124, -126, 86, 116, -132, 100, -99, 80, -100, 90, -56, -61, 99, -108, 122, -82, -110, -165, 83, -151, -170, 35, -96, 64, -63, 59, -110, -10, -120, 22, 74}, spin = {-70, 82, 133, -28, -30, 6, -79, 0, 99, -2, 12, -135, 74, 80, 2, -163, -17, -26, -138, 155, 97, -149, -162, -167, -95, 28, 109, -26, 154, 17, -15, 69, 141, 69, -118, 35}, three = {-90, 0, 90, 127, 64, -172, -32, -26, 82, 128, -76, -111, 68, -101, -86, 151, 87, -151}},
            ticks = {13, 7, 20, 9, 10, 8, 23, 26, 8, 15, 10, 17, 14, 17, 7, 7, 2, 21, 13, 14, 7, 13, 6, 21, 16, 18, 17, 28, 20, 24, 6, 6}, confidence = {88, 57, 58, 43, 20, 81, 62, 55, 24, 93, 66, 75, 8, 69, 94, 87, 60, 69, 54, 43, 52, 9, 78, 39}, route = {9, 2, 7, 12, 5, 2, 7, 12, 1, 2, 7, 8, 1, 2, 3, 4, 9, 2, 7, 8},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Running", seed = 3366,
            pitch = {switch = {-89, 0, 89, -77, -68, -48, 9, -50, -79, -73, 66, 82, -7, -88, -30, 38, -26, 10, -38, -4, -39, 29, 2, -46, 18, -22, 81, 41}, jitter = {-77, -38, 74, -56, -3, -50, -33, 49, -42, 63, -16, 6, 11, 44, -55, 81, 66, -5, -66, 5, -86, -27, 89, 4, 30, 36, -47, -52}, spin = {-26, -39, -61, -35, -54, 11, -75, 32, -5, 20, 81, 46, 29, -3, -80, -55, -84, -20, 85, 77, 46, 33, -3, -62, -74, -22, 4, -29}},
            yaw = {switch = {-60, 60, 0, -75, -68, -144, 148, -167, -101, 166, 106, -108, 132, 86, -133, 169, -131, 115, -93, 32, 36, 153, -11, -169, -148, -143, -99, 37, 154, 124, -108, -156, -8, -69, -144, -142}, jitter = {-101, -70, 131, 20, 26, 39, 135, 168, -118, -65, 78, -144, 126, -95, 140, 62, -87, -10, -123, 65, -86, 114, -8, -58, -32, 55, -25, 167, -57, 144, 179, 23, 143, 120, 137, 180}, spin = {-125, 106, -107, 115, 120, -79, -179, 82, -135, 65, -10, -120, 120, 85, 52, -45, 17, -135, -153, 98, 153, 75, -5, -7, 84, -48, 49, -124, 33, -137, 105, -159, -67, -52, -3, 141}, three = {-90, 0, 90, -151, -147, 104, -132, -4, -152, -166, -98, -156, 114, -96, -96, -152, 61, 101}},
            ticks = {28, 7, 19, 11, 9, 4, 19, 15, 7, 17, 18, 3, 3, 12, 22, 30, 21, 25, 10, 21, 11, 3, 24, 5, 11, 5, 18, 3, 5, 24, 10, 21}, confidence = {89, 46, 27, 52, 25, 26, 19, 80, 61, 94, 83, 28, 77, 82, 91, 88, 13, 82, 47, 84, 1, 26, 23, 20}, route = {10, 3, 12, 5, 2, 7, 4, 1, 10, 3, 4, 5, 6, 3, 8, 9, 6, 7, 8, 5},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Running", seed = 3479,
            pitch = {switch = {-89, 0, 89, 82, -2, 35, 16, 63, -2, 67, -24, 55, 81, 4, -58, -78, 56, -77, 26, -76, 66, -16, 18, 26, -60, -57, 86, 12}, jitter = {22, 29, 34, -76, 63, 33, -26, -17, 35, 87, -43, -84, -80, -43, -83, -35, 85, 87, -2, -4, 19, -72, -74, -40, 15, 64, -42, 35}, spin = {73, 28, 78, -55, 12, -85, -68, 82, 72, 44, 54, 19, 54, 89, 8, 8, -65, 72, 86, 68, 88, -12, 13, 10, 27, -57, 9, -58}},
            yaw = {switch = {-60, 60, 0, 68, 82, 132, 48, -85, 26, -128, 84, -153, 178, 91, -83, -134, -157, 6, -108, -25, 92, 16, 146, 51, 31, 142, 142, -61, 33, -30, 72, -23, -156, 171, 31, -36}, jitter = {-156, -46, -49, 163, 176, -46, 35, -171, 9, 2, -4, 172, 172, -90, -171, 180, -113, -59, -138, -52, -30, -23, 149, 102, 147, -21, -145, 9, -178, -10, -2, 156, -5, -1, -109, -75}, spin = {-180, -171, 74, -103, -91, -164, 82, 104, -8, 132, -32, -165, 166, 90, 42, 73, -9, 177, 133, -19, -152, -62, 152, 153, -158, 177, -71, 139, -88, 10, -76, -26, 146, -173, 112, -114}, three = {-90, 0, 90, -8, 3, 19, 129, 78, -25, -99, -120, 160, 160, -91, -46, -34, 35, 52}},
            ticks = {14, 15, 26, 5, 8, 8, 15, 25, 6, 27, 18, 10, 21, 7, 8, 16, 11, 21, 7, 28, 7, 22, 13, 10, 27, 13, 27, 15, 19, 3, 6, 7}, confidence = {90, 35, 44, 61, 78, 71, 76, 53, 98, 47, 100, 81, 98, 95, 40, 89, 66, 47, 40, 25, 98, 43, 16, 49}, route = {11, 12, 1, 10, 11, 12, 1, 10, 7, 4, 1, 10, 3, 4, 9, 2, 11, 12, 1, 6},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Running", seed = 3592,
            pitch = {switch = {-89, 0, 89, -1, 64, -61, 23, -66, 75, -88, -51, -35, -73, -83, -86, -78, 75, 15, -89, -85, -71, 2, 34, -18, -75, -29, -25, -17}, jitter = {-58, -83, -69, 83, -50, -63, -19, 33, -67, 48, 46, 5, -55, 49, 5, 28, -75, 63, -1, -13, 61, 62, -58, 32, -63, 29, 26, 6}, spin = {-7, -84, -25, -75, 78, -2, -61, 16, 86, 68, 27, -71, -37, 2, -20, 71, -46, 48, -29, 59, 14, -57, 29, -34, 12, -29, 77, 29}},
            yaw = {switch = {-60, 60, 0, -150, -129, 47, -52, -63, 153, -61, 62, 163, -77, 156, -33, -16, 178, -43, -123, -142, 148, -121, -58, -150, 150, 6, 82, -159, -28, 117, -169, 170, 57, 110, 146, 70}, jitter = {150, -22, 72, -55, -35, -131, -65, -89, 136, 69, -26, -174, -143, -85, 180, -123, -79, -168, -153, -109, 26, -160, -55, -99, -95, -157, 156, -89, 62, -164, 118, -12, -153, -62, 6, 31}, spin = {126, -147, -166, 40, 59, 112, -18, -175, 119, -162, -54, 151, -149, 95, 92, -170, -35, 68, 118, -76, -156, 162, -52, 12, 21, 101, -131, -19, 152, -144, 44, 107, -2, 127, -74, -8}, three = {-90, 0, 90, 135, 153, -66, 29, 100, 102, -32, -142, 175, -155, -86, 4, 84, 9, -57}},
            ticks = {29, 15, 25, 7, 7, 12, 11, 14, 5, 8, 26, 17, 10, 2, 15, 10, 30, 17, 4, 6, 11, 12, 2, 23, 22, 29, 7, 27, 4, 11, 10, 22}, confidence = {91, 24, 13, 70, 31, 16, 33, 78, 35, 48, 69, 34, 19, 8, 37, 42, 19, 60, 85, 18, 95, 60, 9, 30}, route = {12, 1, 6, 3, 8, 5, 10, 11, 4, 5, 10, 7, 12, 5, 10, 7, 8, 1, 2, 3},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Running", seed = 3705,
            pitch = {switch = {-89, 0, 89, -21, -49, 22, 30, 47, -27, -64, -78, 54, -48, 9, 2, -15, -85, -9, -25, 85, 34, -43, -13, 54, 26, -64, 43, 70}, jitter = {41, -16, 70, 0, 16, 20, -12, -33, -53, 72, 19, -22, -30, -38, -23, 28, -56, -24, 63, -22, -13, 17, 74, -12, -78, 57, -85, -23}, spin = {-87, 46, -65, 84, 81, 81, -54, 66, -16, -87, -63, 18, -12, -85, 68, 71, -27, -39, 35, -13, -60, 77, 45, 38, -66, -64, -34, 0}},
            yaw = {switch = {-60, 60, 0, -7, 21, -38, -152, 19, -81, 6, 40, 178, -31, 161, -43, 102, 152, -152, -138, 162, -157, 103, 99, 10, -32, -70, -38, 44, -149, -37, 11, -58, -151, -11, -100, -125}, jitter = {95, 2, -108, 88, 115, 145, -165, -67, -98, 136, -48, 142, -37, -20, -131, -5, -105, 84, 133, -166, 22, 64, 102, 121, 84, 128, 36, 174, -59, -17, -63, 121, 60, 178, 121, -164}, spin = {71, -123, 15, -178, -152, 27, -118, -153, -115, -95, -136, 106, -43, 100, 82, -112, -61, 19, 103, -133, -100, 25, 105, 172, 140, -35, 110, -117, 31, 63, -137, -61, -150, 6, 41, 158}, three = {-90, 0, 90, -83, -58, -151, -71, -179, -132, 35, -164, 130, -109, -81, -6, -159, -17, -106}},
            ticks = {15, 15, 3, 9, 6, 16, 7, 24, 4, 18, 5, 24, 28, 26, 30, 4, 20, 21, 22, 5, 15, 2, 20, 28, 9, 8, 8, 10, 18, 19, 6, 8}, confidence = {92, 13, 30, 31, 84, 61, 90, 51, 72, 49, 86, 35, 40, 21, 86, 43, 20, 25, 78, 59, 92, 77, 2, 11}, route = {5, 2, 7, 8, 5, 10, 7, 8, 5, 10, 7, 4, 9, 6, 3, 4, 5, 6, 3, 12},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Running", seed = 3818,
            pitch = {switch = {-89, 0, 89, -41, 17, -74, 37, -82, -13, -40, 74, 27, -23, -78, -26, 48, -66, 83, -24, 76, -40, -88, 3, -53, -52, -36, 48, 41}, jitter = {-39, 51, 30, -20, 82, -76, -5, 17, 24, -83, -8, 67, -5, 54, 65, -88, -37, 68, -52, 85, -87, -28, -89, 60, 23, 22, -80, 64}, spin = {12, -66, 74, 1, -32, -15, -47, 0, 61, 53, 89, -72, 13, 7, 40, -45, -8, -63, -80, -22, -18, 32, -2, -69, -81, -36, -29, -29}},
            yaw = {switch = {-60, 60, 0, 136, 171, -123, 109, 41, 46, 73, 18, 133, 15, 166, 7, 160, 126, 160, 148, 105, -161, -34, -165, -131, 87, 155, -98, -54, 91, 170, 131, 75, 62, -132, 15, -19}, jitter = {40, 86, 73, -130, -96, 60, 96, 15, 29, -158, -70, 97, 9, -15, -141, 113, -131, 35, 118, 138, 78, -73, -102, -80, -158, 52, -24, 16, -180, -171, 57, -107, -148, 57, -125, -58}, spin = {-44, -99, -165, -35, -2, -58, 143, -71, 12, -28, -158, 121, 3, 165, 132, 6, -87, -90, 88, 111, -44, -112, -99, -29, -42, -111, 50, 146, -90, -91, -17, 72, 3, -115, 156, -97}, three = {-90, 0, 90, 60, 92, 125, -171, -157, -5, 102, 115, 85, -3, -76, 44, -101, -43, 146}},
            ticks = {22, 15, 10, 11, 5, 20, 3, 13, 3, 28, 13, 10, 17, 21, 8, 19, 10, 17, 19, 12, 11, 21, 9, 4, 4, 24, 17, 14, 3, 19, 10, 2}, confidence = {93, 50, 47, 40, 37, 6, 47, 76, 61, 50, 3, 88, 61, 34, 83, 44, 73, 90, 71, 100, 41, 42, 95, 40}, route = {6, 3, 8, 5, 2, 3, 4, 9, 2, 11, 8, 1, 6, 7, 4, 9, 2, 7, 4, 9},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Running", seed = 3931,
            pitch = {switch = {-89, 0, 89, -61, 83, 9, 44, -32, 64, -16, 47, -63, 2, 14, 62, 48, -47, 59, 40, 4, 2, 46, 19, 82, -67, -71, -63, 12}, jitter = {-3, -61, -73, -40, -31, 7, 2, -49, -78, -59, -35, -23, 20, -33, 37, -25, -18, 44, 12, 76, -45, -73, -73, -47, 8, 50, -12, 35}, spin = {-68, 1, -29, -19, 34, 68, -40, 50, -41, 77, 62, 80, 38, -80, 12, 18, 11, 29, -79, -31, 87, -13, 14, 66, 20, -71, 39, -58}},
            yaw = {switch = {-60, 60, 0, -142, -40, 153, 9, 123, 173, 80, -64, 88, 61, 171, -3, -83, 160, 51, 133, 48, -105, -171, -8, 29, -95, 79, -158, -152, -30, 16, -50, -153, -86, 168, 130, 87}, jitter = {-15, 110, -167, 13, 54, -25, -4, 37, 156, -91, -92, 112, 55, -10, -91, 171, -157, -74, 103, 21, 134, 151, -5, 80, -39, -84, -84, -82, 60, 36, -124, 26, 65, -64, -10, 48}, spin = {-99, -75, -44, 108, 148, -143, 43, -49, 139, 39, -180, 76, 49, 170, -179, 124, -113, 162, 73, 54, -48, 112, 58, -170, 77, 114, -10, -12, 150, 56, 163, -156, -145, 125, -90, 9}, three = {-90, 0, 90, -158, -119, 40, 90, -75, 122, 169, 93, 40, 43, -11, 34, 17, -69, 97}},
            ticks = {8, 15, 9, 13, 4, 24, 28, 23, 23, 9, 21, 17, 14, 16, 23, 13, 29, 21, 16, 19, 15, 19, 27, 17, 20, 3, 18, 26, 17, 27, 6, 17}, confidence = {94, 39, 16, 49, 90, 51, 4, 49, 98, 51, 20, 41, 30, 47, 80, 97, 26, 3, 64, 93, 38, 59, 88, 21}, route = {7, 4, 1, 10, 11, 8, 1, 6, 11, 12, 5, 6, 3, 8, 9, 2, 11, 12, 9, 10},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Running", seed = 4044,
            pitch = {switch = {-89, 0, 89, -81, -30, -87, 51, 81, -38, 8, -43, 26, -89, -73, 34, -68, -28, -28, -75, -5, -72, 1, 35, -25, 34, -43, 5, -17}, jitter = {-83, 69, 66, -60, 35, -89, 9, 1, -1, -35, -62, 66, 45, 59, 9, -25, 1, -43, 76, 67, 60, 61, -57, 88, -70, 15, -7, 6}, spin = {31, 68, -69, -39, -79, -28, -33, -16, 36, -78, 35, -10, 63, 12, -79, 81, 30, -58, -15, -40, 13, -58, 30, -41, 5, -43, 44, 29}},
            yaw = {switch = {-60, 60, 0, 1, 110, 68, -91, 145, -61, 147, -86, 43, 107, 176, 47, 35, 134, -58, 118, -69, -49, 53, 149, -172, 24, -57, 83, 111, -151, 163, 70, -20, 127, 47, -116, -168}, jitter = {-70, 134, 14, 96, -157, -110, -104, 59, -78, -84, -174, 67, 101, -5, -41, -72, 178, -123, 88, -36, 130, 14, 152, -61, 140, -160, 157, -180, -61, -118, -4, 159, -83, -125, 105, 154}, spin = {-154, -51, 137, -110, -63, 133, -57, 33, -95, 106, 159, 31, 95, 175, 172, -179, -139, 113, -2, -3, 8, -25, 155, -10, -105, 38, -130, -110, 29, -98, -78, -23, 68, 64, 25, 115}, three = {-90, 0, 90, -15, 31, -45, -10, -53, -172, -125, 71, 55, 89, -6, 84, 135, -95, -12}},
            ticks = {23, 15, 16, 15, 3, 28, 24, 12, 22, 19, 21, 24, 3, 19, 9, 7, 27, 17, 13, 18, 19, 9, 16, 22, 15, 19, 27, 9, 2, 6, 10, 3}, confidence = {95, 28, 33, 58, 43, 96, 13, 74, 35, 52, 37, 42, 51, 60, 29, 98, 79, 68, 9, 34, 35, 76, 81, 2}, route = {8, 5, 2, 3, 8, 1, 10, 7, 8, 1, 2, 3, 8, 9, 10, 11, 8, 5, 10, 7},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Running", seed = 4157,
            pitch = {switch = {-89, 0, 89, 78, 36, -4, 58, -48, 39, 32, -70, -64, -64, 19, 6, -5, -9, 64, -11, -14, 33, -44, 51, -69, 19, -15, 10, 70}, jitter = {16, -43, -37, -80, -78, -6, 16, -65, 76, -11, 27, 39, -46, -28, -82, 38, 20, -67, 77, 58, -14, 16, -41, -19, -85, 43, 61, -23}, spin = {-49, -44, 7, -59, -13, 55, -26, 34, -66, -54, 8, 79, -28, -75, 72, 81, -67, -82, 49, 67, 55, 76, 46, 31, -73, -78, -67, 0}},
            yaw = {switch = {-60, 60, 0, 144, -101, -17, 170, -134, 66, -147, -108, 58, 153, -180, 97, 153, 108, -107, 103, -126, -53, -84, -55, 48, -158, -133, 23, -47, 89, 9, -111, 113, -81, -74, -1, -62}, jitter = {-125, 158, 135, -122, -7, 166, 157, 141, 49, -17, 165, 22, 147, 0, -51, 46, 152, 129, 13, -93, -175, -123, -52, 99, -102, 65, 97, 83, 179, 89, 176, -69, 70, 115, -141, -101}, spin = {152, 33, -103, -27, 87, 48, -157, 55, 32, 173, 137, -14, 141, 180, -139, -61, -165, 4, -17, -60, 64, -162, -49, -151, 14, -38, 171, 153, -92, 109, 102, 110, -80, -57, 140, -140}, three = {-90, 0, 90, 128, -180, -130, -110, 29, -45, -58, 49, 10, 135, -1, 74, -168, -121, -121}},
            ticks = {9, 23, 15, 17, 2, 3, 20, 22, 21, 29, 29, 2, 21, 14, 16, 30, 17, 21, 10, 25, 15, 28, 26, 27, 2, 27, 7, 13, 16, 14, 6, 18}, confidence = {96, 17, 2, 67, 96, 41, 70, 99, 72, 53, 6, 95, 72, 21, 26, 99, 32, 81, 2, 75, 84, 93, 26, 31}, route = {9, 2, 7, 8, 5, 6, 7, 4, 5, 2, 11, 12, 5, 10, 3, 4, 5, 6, 11, 4},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Running", seed = 4270,
            pitch = {switch = {-89, 0, 89, 58, -77, 79, 65, 65, -63, 56, 82, 88, -39, -68, -85, 58, 10, 40, -10, -23, -41, -89, 67, 3, -59, -50, 78, 41}, jitter = {-64, 24, -77, 79, -12, 77, 23, -15, -26, 13, 0, -51, -21, 64, 69, -78, 39, 25, -38, -14, 28, -29, -25, 53, 16, 8, -50, 64}, spin = {50, 23, -33, -79, 53, 75, -19, -32, 11, -30, -19, -11, -3, 17, -19, -35, -48, 10, -66, 58, -19, 31, 62, -13, -88, -50, 1, -29}},
            yaw = {switch = {-60, 60, 0, -74, 49, -102, 70, -112, -168, -80, -130, 13, -102, -175, 87, -150, 82, 145, 88, 178, 3, 140, 102, -153, -39, 92, -97, -145, -32, -145, 9, -115, 132, 166, 114, 44}, jitter = {-180, -179, -45, 21, 143, 81, 57, 163, 176, 50, 143, -23, -108, 5, -1, 164, 126, 20, -2, -150, -119, 101, 105, -42, 77, -11, -23, -75, 58, -125, -65, 64, -78, -6, -26, 5}, spin = {97, 57, 78, 116, -124, -37, 104, 137, 99, 180, 55, 1, -174, -176, -149, 57, 170, -45, -32, -177, 120, 122, 108, 9, -168, -174, 51, 55, 148, -45, -139, -118, 73, -178, -106, -34}, three = {-90, 0, 90, -150, -30, 146, 151, 51, 82, 9, 27, -35, -180, 4, 124, -50, -87, -170}},
            ticks = {24, 23, 22, 19, 30, 7, 16, 11, 20, 10, 8, 17, 10, 9, 2, 16, 7, 17, 28, 3, 19, 18, 15, 11, 26, 14, 8, 25, 30, 22, 10, 4}, confidence = {97, 6, 19, 76, 49, 86, 27, 72, 9, 54, 23, 48, 93, 34, 75, 100, 85, 46, 95, 16, 81, 10, 19, 12}, route = {10, 3, 8, 1, 2, 11, 4, 5, 2, 3, 8, 9, 2, 11, 4, 9, 2, 11, 12, 5},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Running", seed = 4383,
            pitch = {switch = {-89, 0, 89, -25, -11, -17, 72, -64, 14, 80, 55, -2, -14, 24, 66, 58, 29, -47, 54, 84, 1, 45, 83, 75, -74, -22, 83, 12}, jitter = {35, -88, -1, 59, 54, -19, 30, -81, 51, 37, -27, 38, 4, -23, -22, -15, -58, -62, 26, -23, -46, -74, -9, 9, 1, 36, -45, 35}, spin = {-30, -26, 43, 80, -60, -21, -12, 18, 88, -6, 70, -38, 22, -70, -47, 28, -29, -14, -2, 49, 86, -14, 78, 59, 13, -85, 6, 58}},
            yaw = {switch = {-60, 60, 0, 69, -162, 174, -90, -30, -41, -13, -152, -32, -56, -170, 137, -32, 56, 96, 13, 121, 59, 3, -102, 67, 140, 16, -157, 118, -153, 62, -172, 78, -16, 105, -132, 150}, jitter = {126, -95, 76, 164, -68, -4, -43, -116, -118, 117, 121, -8, -62, 10, -11, -139, 100, -29, -17, 94, -123, 24, -99, 118, -165, -147, -83, -173, -63, 82, 115, -164, 135, -67, 149, 111}, spin = {42, 81, -162, -102, 26, 179, 4, 159, -135, -114, 33, -44, -68, -171, -99, 175, 144, -154, -47, 127, 116, -15, -96, 169, -49, 111, -9, -103, 27, 162, 41, 15, -75, 122, 9, 72}, three = {-90, 0, 90, -7, 120, 61, 51, 133, -152, 16, -55, -80, -74, 9, 174, 68, -113, 82}},
            ticks = {10, 23, 21, 13, 29, 11, 12, 21, 19, 20, 16, 24, 28, 4, 9, 10, 26, 13, 25, 10, 23, 8, 4, 16, 13, 22, 17, 8, 15, 22, 6, 19}, confidence = {98, 95, 88, 85, 2, 31, 84, 97, 46, 55, 40, 1, 14, 47, 72, 53, 38, 11, 88, 9, 78, 27, 12, 41}, route = {11, 4, 1, 6, 3, 4, 1, 2, 11, 4, 9, 2, 11, 8, 5, 2, 11, 12, 5, 2},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Running", seed = 4496,
            pitch = {switch = {-89, 0, 89, -45, 55, 66, 79, 49, -88, -75, 28, 87, 11, -63, -25, -58, 48, -71, -61, 75, -73, 0, 36, 31, 27, -57, -28, -80}, jitter = {-45, -21, -41, -24, -59, 64, 37, -31, -51, 61, -54, 11, 29, 69, -50, -15, -39, -86, -89, -32, 59, 60, -56, 81, -77, 64, 23, 6}, spin = {69, 41, 3, 60, 6, 62, -5, -48, -14, 18, 43, 51, 47, 22, -75, -88, -10, 78, -1, 40, 12, -59, -85, 15, -2, -57, 74, 29}},
            yaw = {switch = {-60, 60, 0, -149, -12, 89, 171, -8, 26, 54, 127, -77, -10, -165, 127, 86, 30, -13, -2, 4, 55, -74, 55, -134, -102, -120, 144, -40, 87, -92, -52, -150, -164, -16, -17, -105}, jitter = {71, -71, -104, -54, 82, -89, -143, -94, 9, -177, 99, -53, -16, 15, 39, -21, 74, -138, -32, 37, -67, -113, 58, -83, 14, 138, -143, 90, 177, -72, -126, 29, -13, 173, -97, -144}, spin = {-13, 105, 19, 41, 176, 94, -96, -120, -8, -47, 11, -89, -22, -166, -49, -128, 178, 98, -122, 70, 172, -152, 61, 28, 130, -25, -69, 160, -94, -52, 161, 148, 138, 1, 124, 178}, three = {-90, 0, 90, 136, -91, -24, -49, 155, -25, 83, -77, -65, -28, 14, 164, -175, -139, 33}},
            ticks = {25, 23, 28, 15, 28, 15, 8, 10, 18, 30, 24, 2, 25, 28, 24, 4, 16, 17, 22, 9, 27, 27, 22, 29, 8, 9, 18, 20, 29, 30, 10, 5}, confidence = {99, 32, 5, 46, 55, 28, 41, 70, 83, 56, 57, 2, 83, 60, 69, 54, 91, 24, 81, 50, 27, 44, 5, 22}, route = {12, 5, 2, 11, 12, 9, 10, 3, 8, 5, 6, 11, 8, 9, 10, 11, 8, 5, 6, 11},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Running", seed = 4609,
            pitch = {switch = {-89, 0, 89, -65, -58, -30, 86, -80, -11, -51, -62, -3, -80, 29, -53, 5, -49, 21, 3, 66, 32, -45, 52, -76, 12, -29, 40, 70}, jitter = {54, 46, -81, -44, 7, -32, 44, 82, 26, 85, -81, -79, 54, -18, -78, 48, -20, 6, -88, -41, -78, 15, -40, 37, 87, 29, 28, -23}, spin = {-11, -71, 79, -23, 72, -34, 2, 2, 0, 42, 16, -39, 72, -65, 13, -88, 9, -9, 63, -32, 54, -41, 47, 87, -80, 87, 79, 0}},
            yaw = {switch = {-60, 60, 0, -6, 138, 4, 71, 74, 153, 121, 105, -62, 36, -160, 177, -157, 4, -62, -17, -53, 111, 150, -149, 26, 77, 165, 24, -138, -34, 55, 128, -17, -11, -137, 98, 61}, jitter = {16, -47, 17, 89, -129, -174, 118, -12, 136, -110, 17, -98, 30, 20, 89, 97, 48, 174, -47, -20, -11, 111, -146, 137, 133, 2, 98, -68, 56, 135, 54, 162, 140, 52, 18, 22}, spin = {-68, 129, 140, -177, -35, 9, 165, -98, 119, 20, -11, -74, 24, -161, -59, -10, 152, 49, -137, 13, -133, 72, -143, -173, -112, -101, 172, 62, 146, 155, -20, -20, -10, -120, -122, -17}, three = {-90, 0, 90, -82, 59, -109, -149, -124, 102, 150, -99, -110, 18, 19, -147, -117, -165, -76}},
            ticks = {11, 23, 27, 17, 27, 19, 4, 20, 17, 3, 24, 9, 14, 23, 10, 27, 6, 13, 19, 16, 23, 17, 11, 5, 24, 25, 27, 24, 14, 9, 6, 20}, confidence = {52, 21, 74, 55, 8, 73, 98, 95, 20, 57, 74, 55, 4, 73, 18, 55, 44, 89, 26, 91, 24, 61, 98, 3}, route = {1, 6, 7, 8, 9, 2, 7, 12, 5, 6, 3, 8, 1, 10, 11, 4, 1, 10, 7, 8},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Running", seed = 4722,
            pitch = {switch = {-89, 0, 89, -85, 8, 53, -86, 33, 66, 89, -89, -30, -55, -58, 35, 68, -30, -3, 67, 57, 74, 89, 68, 59, -66, -64, 45, 41}, jitter = {-26, -3, -5, -64, 73, 51, 51, -47, 40, -70, 8, 10, -37, 74, 10, -68, -1, -18, -24, 66, 27, -30, -24, -70, 9, 57, -83, 64}, spin = {25, -4, 39, -43, -41, 49, 9, -64, 77, 66, -11, 50, -19, 27, -15, -25, 28, -33, -52, -41, -20, -86, 63, -20, 84, -64, -32, -29}},
            yaw = {switch = {-60, 60, 0, 77, -133, -81, -29, 96, -81, -173, 83, -107, 82, -155, 167, -99, -22, -171, -32, -110, 167, 13, -52, -115, -165, 29, -36, 125, -155, -99, -113, 116, -159, 163, -148, 167}, jitter = {-99, -23, -163, -129, 21, 102, 18, 10, -98, -43, -5, -143, 76, 25, 79, -146, 82, 65, -122, -77, -15, -26, -49, -64, -49, -74, 38, -166, -65, -79, 174, -66, -8, -9, 133, 128}, spin = {-123, -148, -40, -34, 115, -76, 65, -16, -115, 87, -33, -119, 70, -156, -9, 108, 126, -60, -152, -104, -137, -65, 14, 47, 67, 124, 112, -96, 25, 1, 100, 113, 143, 120, -7, 89}, three = {-90, 0, 90, 61, -152, 167, 112, -102, -132, -144, -121, -155, 64, 24, -157, 1, 170, 176}},
            ticks = {26, 23, 5, 19, 26, 23, 29, 9, 16, 13, 3, 24, 3, 18, 17, 13, 25, 17, 8, 23, 27, 7, 29, 10, 19, 4, 7, 7, 28, 17, 10, 14}, confidence = {53, 10, 91, 64, 61, 18, 55, 68, 57, 10, 43, 8, 25, 86, 15, 56, 97, 2, 19, 32, 21, 78, 91, 32}, route = {2, 7, 8, 1, 6, 7, 4, 1, 6, 7, 12, 1, 10, 11, 4, 9, 10, 11, 8, 9},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Running", seed = 4835,
            pitch = {switch = {-89, 0, 89, 74, 74, -43, -79, 83, -36, -66, 63, 59, -30, 34, 7, 68, -11, 89, 68, -15, 0, 44, 84, -48, -81, -36, -66, 12}, jitter = {73, 64, -45, -84, -40, -45, 58, 66, -62, 70, -19, -80, -12, -13, -18, -5, 18, 74, 40, 57, -47, -12, -8, 2, -69, 22, -15, 35}, spin = {-55, 63, -1, -63, 25, -47, 16, -14, -25, -89, -38, 23, 6, -60, 73, 38, 47, 59, 12, -50, 85, 48, 79, -64, 6, -36, 36, 58}},
            yaw = {switch = {-60, 60, 0, -141, 17, -166, -129, 178, 46, -106, 61, -152, -173, -150, -144, 19, -48, 81, -107, -167, 163, -124, 105, 45, 14, -47, -96, 27, 85, 108, 67, -112, 54, 42, -33, -88}, jitter = {-154, 1, 18, -46, 171, 17, -82, 92, 29, 24, -27, -128, -179, 30, 129, -88, 56, 16, -137, 167, 41, -163, 108, 156, 70, 151, -82, 97, 175, 128, -7, 67, -156, -130, -113, -127}, spin = {-178, -124, 141, 109, -96, -161, -35, 6, 12, 154, -115, -164, 116, -151, -19, -135, 100, -109, -167, -161, -81, 159, 111, -154, -175, 48, -8, 167, -96, -153, -81, -115, -5, 59, 108, -166}, three = {-90, 0, 90, -157, -2, 82, 12, -20, -5, -77, -143, 161, 110, 29, -107, 119, 144, 127}},
            ticks = {12, 2, 12, 21, 25, 27, 25, 19, 15, 23, 11, 2, 21, 13, 3, 7, 15, 13, 5, 30, 2, 26, 18, 23, 6, 20, 8, 19, 21, 17, 6, 29}, confidence = {54, 99, 8, 73, 14, 63, 12, 93, 94, 11, 60, 61, 46, 99, 64, 9, 98, 67, 12, 25, 70, 95, 84, 13}, route = {3, 4, 9, 6, 3, 12, 1, 10, 3, 8, 9, 10, 7, 12, 5, 2, 7, 4, 9, 6},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Running", seed = 4948,
            pitch = {switch = {-89, 0, 89, 54, -39, 40, -72, 17, -22, -42, 36, -31, -5, -53, -21, -48, 8, 2, -47, -24, -74, 62, -79, 24, 20, -71, -61, -80}, jitter = {-7, -48, 31, 75, 26, 38, 65, -63, 15, -85, -46, 72, 13, 79, 70, -5, 37, -13, -75, 48, -5, -57, 8, -42, -84, 50, -10, 6}, spin = {44, -49, 75, -83, -88, 36, 23, -80, 52, -65, 51, -67, 31, 32, 45, -78, 66, 35, 13, -59, -52, 3, -84, 8, -9, -71, 41, 29}},
            yaw = {switch = {-60, 60, 0, 2, 167, 110, 132, -161, 173, -39, 39, 164, -127, -145, -94, 137, -74, 32, -122, 77, -142, 100, -99, -96, 133, 178, 145, -131, -36, -46, -174, 21, -154, -79, 82, 18}, jitter = {152, 25, 139, 97, -40, -68, 179, 114, 156, 91, -49, -173, -133, 35, 119, 30, 30, -93, -152, 110, 97, 61, -96, -45, -112, 75, -142, -1, 54, -26, 113, -161, 57, 110, 2, -21}, spin = {128, -100, -99, -169, 54, 115, -135, 88, 139, -140, -137, 152, -139, -146, 31, -77, 74, 143, 179, 143, -25, 22, -93, 6, 4, -88, -68, 69, 144, -6, 99, 18, -153, -62, -138, -60}, three = {-90, 0, 90, -14, 148, -3, -88, 2, 122, -10, 136, 176, -145, 34, -57, -124, 118, 18}},
            ticks = {27, 2, 11, 23, 24, 2, 21, 8, 14, 4, 19, 9, 10, 8, 10, 30, 5, 9, 2, 29, 27, 16, 28, 28, 30, 28, 17, 2, 6, 25, 10, 15}, confidence = {55, 88, 77, 82, 67, 8, 69, 66, 83, 12, 77, 62, 67, 12, 61, 10, 51, 80, 5, 66, 67, 12, 29, 42}, route = {4, 5, 2, 11, 12, 5, 10, 11, 12, 1, 10, 7, 4, 1, 6, 11, 4, 5, 2, 3},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Running", seed = 5061,
            pitch = {switch = {-89, 0, 89, 34, 27, -56, -65, 67, 55, -18, 9, 58, 20, -77, 67, 15, 27, -22, 17, -33, -32, 17, -63, -20, 5, -43, 7, 70}, jitter = {-87, 19, -9, 55, -87, -58, 72, 50, -87, -61, -73, -18, 38, -8, 42, 58, 56, -37, -11, 39, -79, 77, 24, 30, 17, 15, 58, -86}, spin = {-36, 81, 35, 76, -22, -60, 30, -30, -50, 75, 24, 22, 56, -55, 17, -78, 85, -52, 77, 48, 53, -42, -68, 80, -87, -43, -70, 0}},
            yaw = {switch = {-60, 60, 0, 145, -44, 25, 32, -79, -61, 28, -43, 179, -81, -140, -104, -106, -40, -77, -137, 20, -86, -37, 58, 64, -49, 102, 85, 132, -157, 101, 6, 154, 59, 161, -164, 124}, jitter = {97, 109, -41, -121, 110, -153, 79, -165, -78, 158, -71, 143, -87, 40, 169, 148, 4, 159, -167, 53, 153, -76, 61, 115, 7, -61, 159, -159, -67, -180, -68, -28, -151, -11, 117, 85}, spin = {73, -76, 82, -26, -157, 30, 126, 110, -95, -73, -159, 167, -93, -141, 81, 41, 48, 94, 104, 86, -29, -115, 64, -135, 123, -164, -128, -29, 23, -160, -142, 151, 60, 178, -23, 46}, three = {-90, 0, 90, 129, -63, -88, 173, 84, -112, 57, 114, 131, -99, 39, -67, -66, 92, -31}},
            ticks = {13, 2, 18, 25, 23, 6, 17, 18, 5, 14, 27, 16, 7, 3, 25, 24, 24, 13, 28, 7, 2, 6, 17, 4, 17, 15, 18, 6, 20, 4, 6, 30}, confidence = {56, 77, 94, 91, 20, 53, 26, 91, 20, 13, 94, 15, 88, 25, 58, 11, 4, 45, 50, 7, 64, 29, 22, 23}, route = {5, 6, 3, 4, 9, 10, 7, 8, 9, 2, 7, 4, 1, 2, 11, 4, 1, 10, 3, 12},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Running", seed = 5174,
            pitch = {switch = {-89, 0, 89, 14, -86, 27, -58, 1, -47, 6, -81, 31, -71, 15, 39, 15, 46, 70, 81, -42, 73, -28, -47, 52, -73, -78, 75, 41}, jitter = {12, 86, 67, 35, -21, 25, 79, -79, -10, -37, 79, 71, 63, -32, 14, -58, 75, 55, -10, -33, 26, 32, 40, -77, 2, 43, 63, 64}, spin = {63, -31, -68, 56, 44, 23, 37, 83, 27, -80, -3, -5, 81, 37, -74, -15, -75, 40, -38, 39, -21, -87, -52, 36, 77, -78, -65, 87}},
            yaw = {switch = {-60, 60, 0, -73, 106, -60, -68, -57, 66, 35, -65, 134, -35, -135, -54, -48, -66, -126, -152, -37, -90, -174, -146, -137, 70, 26, -35, 34, 83, -53, 126, -74, -89, 100, -49, -131}, jitter = {42, 133, 80, 22, -101, 123, -21, -143, 49, -136, -93, 98, -41, 45, 159, -95, -22, 110, 119, -4, 149, 148, -143, -26, -175, -137, 39, 104, 173, 27, 52, 105, 62, -72, -129, -170}, spin = {18, -52, -158, 117, -7, -55, 26, -169, 32, -6, 180, 122, -47, -136, 71, 159, 22, -15, 89, -31, 27, 109, -140, 25, -119, 61, 113, 174, -98, 47, 38, -77, -148, 117, 92, 152}, three = {-90, 0, 90, -149, 87, -173, 73, 106, -45, 124, 92, 86, -53, 44, -17, 52, 66, -140}},
            ticks = {28, 2, 17, 27, 22, 10, 5, 7, 4, 24, 27, 2, 25, 27, 3, 10, 22, 9, 25, 14, 6, 25, 6, 17, 12, 23, 27, 18, 5, 12, 10, 16}, confidence = {57, 14, 63, 100, 73, 98, 83, 64, 57, 14, 11, 68, 57, 38, 7, 12, 57, 10, 43, 48, 13, 46, 15, 4}, route = {6, 7, 8, 9, 6, 3, 4, 9, 6, 3, 4, 9, 6, 3, 12, 9, 10, 11, 4, 1},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Running", seed = 5287,
            pitch = {switch = {-89, 0, 89, -69, -20, 47, -51, 51, 30, 30, 71, -59, -46, -72, -52, 78, 65, 46, 82, 65, -1, -73, 85, -55, -88, -50, 80, 12}, jitter = {-68, -26, 27, 15, 45, -71, 86, 34, 67, -13, -11, -19, -28, 60, -77, -58, -85, 31, 54, -42, -48, -13, 56, 58, -76, 8, -48, 35}, spin = {-17, 36, 71, 36, -69, -73, 44, -46, -75, -56, -30, 84, -73, 13, 77, 48, 7, 16, 26, 30, 21, 47, -36, -71, -1, -50, 3, 58}},
            yaw = {switch = {-60, 60, 0, 70, -105, -145, -168, 25, -168, 102, -87, 89, 11, -130, -64, 70, -92, 126, 134, -94, -34, 50, 11, 83, -112, -110, -95, -124, -38, 154, -55, 119, 124, -21, 126, -25}, jitter = {-13, 157, -100, 165, 49, 38, -121, -61, 176, -69, -175, 113, 5, 50, -152, -37, -48, 1, 104, -121, -156, 11, 14, 134, -56, 148, -21, 6, 52, 174, -129, -123, -86, 168, -14, -64}, spin = {-37, -28, 23, -101, 143, -140, -74, -147, 99, 61, 158, 77, -1, -131, 121, -144, -4, -124, 74, -88, 83, -28, 17, -176, 60, -15, 53, 76, 142, -107, 158, 56, 65, -4, -94, -103}, three = {-90, 0, 90, -6, -124, 103, -27, -173, 82, -170, 70, 101, -7, 49, -27, 170, 40, 112}},
            ticks = {14, 2, 24, 21, 21, 14, 30, 17, 3, 5, 6, 9, 14, 22, 18, 4, 12, 13, 14, 21, 2, 15, 24, 22, 28, 10, 7, 30, 19, 12, 6, 2}, confidence = {58, 3, 80, 9, 26, 43, 40, 89, 94, 15, 80, 21, 78, 51, 4, 65, 10, 23, 36, 41, 10, 11, 8, 33}, route = {7, 8, 9, 2, 3, 8, 1, 6, 3, 4, 1, 6, 3, 4, 5, 2, 7, 4, 5, 10},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Running", seed = 5400,
            pitch = {switch = {-89, 0, 89, -89, 46, -49, -44, -15, -72, 54, 44, 30, -21, 20, -80, -38, 84, -41, -33, 56, 41, 61, -78, 80, 13, -85, -31, -80}, jitter = {31, -75, -76, -68, -68, 12, -86, 84, -35, 11, -38, -46, -3, -27, 74, 5, -66, -56, -61, -51, -6, -58, 9, -49, 88, 36, 20, 6}, spin = {82, -76, -32, 16, -3, 10, 51, 67, 2, -32, -57, -6, 15, -74, -14, 48, 26, -71, -89, 21, -53, 2, -83, 64, -16, -85, 71, 29}},
            yaw = {switch = {-60, 60, 0, -148, 45, 71, 93, 47, -41, 169, -109, 44, 117, -65, -14, -173, -118, 17, 119, 150, 22, -87, 168, -118, 7, 175, -155, 139, -159, 0, 65, -109, -84, -142, -120, 141}, jitter = {-68, -180, 21, -53, -162, -47, 140, -39, -118, -62, 164, 68, 51, 55, -102, 81, -74, -48, 89, -178, -100, -126, 171, -67, 123, 12, -141, -152, -69, 20, -9, 70, 127, 47, 101, 42}, spin = {-92, 56, 144, 42, -68, 136, -174, -65, -135, 128, 76, 32, 45, -126, 111, -26, -30, -173, 59, -145, 79, -165, 174, 44, 179, -151, -67, -22, 21, 40, -23, -112, -83, -125, 21, 3}, three = {-90, 0, 90, 137, 26, 18, -127, -151, -152, -103, 48, 56, 39, 54, 23, -133, 74, 63}},
            ticks = {29, 10, 23, 23, 20, 18, 26, 6, 2, 15, 14, 16, 3, 17, 4, 27, 2, 9, 11, 20, 6, 13, 13, 6, 23, 18, 8, 5, 4, 20, 10, 17}, confidence = {59, 92, 49, 70, 79, 88, 97, 62, 31, 16, 97, 22, 99, 64, 53, 66, 63, 88, 29, 82, 7, 28, 1, 14}, route = {12, 9, 2, 7, 12, 1, 10, 7, 12, 5, 10, 3, 12, 5, 6, 11, 4, 9, 10, 7},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Running", seed = 5513,
            pitch = {switch = {-89, 0, 89, 70, -67, 34, -37, 35, 5, 78, 17, -60, 4, -67, 71, 25, -76, 51, 31, 47, -33, 16, -62, -27, -2, -57, -26, 70}, jitter = {-49, -8, 63, -88, -2, -84, -79, 18, 42, 35, -65, 43, 22, 65, -17, 68, 16, -80, 3, -60, -80, 76, 25, 86, 10, 1, 25, -86}, spin = {2, -9, -72, -67, 63, -86, 58, -62, 79, -8, 32, 83, 40, 18, -42, -68, 45, 84, -88, -51, 52, -43, -67, -43, 85, -57, 76, 0}},
            yaw = {switch = {-60, 60, 0, -5, -166, -14, -7, 129, 86, -125, -131, 59, 163, -60, 36, -115, -144, -32, 104, 93, 18, 137, -96, 42, -175, 39, 86, 41, 81, 147, -116, 24, 129, 158, -5, -114}, jitter = {-123, -156, -159, 90, -12, -132, 40, 43, 9, 5, 142, 23, 157, 120, -112, -162, -100, -157, 74, 126, -104, 98, -93, 153, -119, -64, 160, 111, 171, -134, 171, -158, -81, -14, -145, -153}, spin = {154, 80, -36, -176, 82, 51, 87, -43, -8, 135, 54, 47, 151, -121, 161, 92, -56, 79, -16, 159, 135, 59, -30, -157, -3, 134, -127, -180, -40, -114, 97, 21, 130, 115, 136, 169}, three = {-90, 0, 90, -81, 176, -127, 134, -69, -25, -36, -34, 11, 85, 59, 73, -15, 48, -46}},
            ticks = {7, 10, 30, 25, 19, 22, 22, 16, 30, 25, 22, 23, 21, 12, 11, 13, 21, 5, 8, 27, 10, 3, 2, 11, 10, 5, 17, 17, 18, 28, 6, 3}, confidence = {60, 81, 66, 79, 32, 33, 54, 87, 68, 17, 14, 75, 20, 77, 50, 67, 16, 1, 22, 23, 4, 45, 94, 95}, route = {1, 6, 3, 4, 9, 6, 7, 4, 9, 6, 11, 12, 9, 6, 7, 4, 1, 10, 11, 4},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Running", seed = 5626,
            pitch = {switch = {-89, 0, 89, 50, -1, -62, -30, -31, 82, -77, -10, -87, 29, 25, -20, 25, -57, 27, -84, 38, 72, -29, -46, -71, -80, 87, 42, 41}, jitter = {-13, 59, 23, 71, 64, -1, -72, 68, -60, 59, 87, -47, 47, -22, -45, -48, 35, 12, 4, 47, 25, 31, 41, -21, -5, 29, -86, 64}, spin = {-78, 58, 67, -87, -50, -3, 2, 51, -23, 16, 5, 56, 65, -69, -70, -5, 64, -3, -24, -60, -85, -88, -51, 29, 70, 87, -35, 87}},
            yaw = {switch = {-60, 60, 0, 78, -16, -99, -107, 151, 153, -58, 148, 14, -152, -55, 26, 3, -170, -141, 89, 36, 74, 0, 61, -99, -56, -37, 26, -57, -40, -7, 4, 157, -19, 37, 110, -8}, jitter = {-178, -132, 22, -128, 138, 144, -60, 65, 136, 72, 120, -22, -158, 125, -62, -104, -126, 95, 59, 69, -48, -39, 64, -48, 60, 161, 100, 13, 50, 73, -10, -25, 132, -135, -30, -47}, spin = {99, 104, 145, -33, -129, -34, -13, 39, 119, -159, 32, 2, -164, -56, -150, -151, -22, 30, -31, 42, -170, -18, 67, 63, 116, 58, 174, 83, -161, 93, -84, 154, -78, 54, -110, -86}, three = {-90, 0, 90, 62, -35, 149, 34, -47, 102, -29, -56, -34, -170, 64, 63, 103, 22, -95}},
            ticks = {22, 10, 8, 27, 18, 26, 18, 5, 29, 6, 30, 9, 18, 7, 26, 7, 11, 9, 5, 5, 6, 22, 20, 16, 5, 13, 18, 29, 3, 7, 10, 26}, confidence = {61, 70, 83, 88, 85, 78, 11, 60, 5, 18, 31, 28, 41, 90, 99, 20, 69, 66, 67, 64, 53, 62, 87, 24}, route = {2, 7, 4, 9, 6, 3, 4, 5, 6, 7, 8, 5, 6, 7, 12, 9, 10, 3, 12, 5},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Running", seed = 5739,
            pitch = {switch = {-89, 0, 89, 30, 65, 21, -23, 19, -20, -53, 79, 2, 54, -62, -48, 88, 25, -60, -83, -34, -65, -74, -30, 1, 84, -64, -69, -51}, jitter = {86, -53, -80, 51, -49, 82, -65, 2, 17, 83, 60, 42, 72, 70, 43, -48, 54, -75, 68, 38, 67, -14, 57, 51, -83, -6, -81, 35}, spin = {21, 9, -36, 72, 16, 80, 9, -78, -9, 40, -22, -34, -89, 23, 18, 58, 83, -27, 40, -69, 20, 46, -35, -15, -8, -64, -30, 58}},
            yaw = {switch = {-60, 60, 0, -140, 134, 177, 154, -128, -81, 9, 126, -31, -106, -50, 76, 121, 165, 171, 74, -21, 130, -137, -143, 61, 123, -173, -94, 146, -161, -161, -177, -71, -167, -84, -136, 98}, jitter = {128, -48, 143, -45, -133, 59, -160, 147, -98, 139, 98, -7, -112, 130, -72, 14, -152, 46, -16, -48, 8, -116, -140, 172, 179, 85, -20, -85, -71, -141, 110, 108, -16, 105, 85, 59}, spin = {44, 128, -95, 110, 21, -119, -113, 61, -115, -92, 10, -43, -118, -51, -160, -93, -48, -79, -46, -15, -174, -155, -137, -138, -66, -78, 54, -15, 79, -61, 36, -74, 135, -67, 5, 20}, three = {-90, 0, 90, -156, 115, 64, -66, 35, -132, 38, -78, -19, -124, 69, 113, -140, -4, 157}},
            ticks = {8, 10, 7, 29, 17, 30, 14, 15, 28, 16, 30, 16, 7, 2, 4, 30, 30, 5, 23, 12, 10, 12, 30, 29, 21, 29, 27, 12, 17, 15, 6, 12}, confidence = {62, 7, 52, 97, 38, 23, 68, 85, 42, 19, 48, 81, 10, 3, 96, 21, 22, 31, 60, 57, 50, 79, 80, 5}, route = {3, 8, 9, 2, 3, 8, 1, 2, 3, 8, 5, 2, 11, 8, 1, 6, 3, 4, 1, 2},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Running", seed = 5852,
            pitch = {switch = {-89, 0, 89, 10, -48, -75, -16, -47, 57, -29, 52, -88, -37, 30, 40, -28, 44, -84, -19, -43, 40, 60, -14, 73, 6, -36, -64, -80}, jitter = {6, 14, 59, 31, 17, -14, -58, 52, 31, -72, -30, 15, -19, -17, 15, 15, 73, 80, -47, 29, -7, -59, 73, 7, 81, 22, -13, -57}, spin = {-59, 76, -76, 52, 82, -16, 16, 35, 68, 64, -49, 55, -64, -64, -10, 58, -77, 65, -75, -78, -54, 1, -19, 57, -86, 80, 38, 29}},
            yaw = {switch = {-60, 60, 0, 3, -77, 92, 54, -106, 46, 76, 104, -16, -60, -45, 66, -122, 139, 62, -1, -138, -175, 87, 14, -80, -119, 112, -154, 48, 79, 46, -57, 62, -14, 156, -21, -157}, jitter = {73, -24, -37, 98, 17, -26, 101, 169, 29, -155, 16, -52, -66, 135, -22, 132, -118, -63, -31, -105, 4, 108, 17, -29, -3, -51, -80, 118, -132, 66, -71, -120, -164, -16, -161, 165}, spin = {-11, 152, 86, -168, 171, 157, 148, 143, 12, -25, -12, -88, -72, -46, -110, 25, -74, 173, -61, -72, -118, 69, 20, 22, 53, -154, -6, -113, -42, 146, -145, 59, -13, 173, 120, 126}, three = {-90, 0, 90, -13, -96, -21, -166, 57, -5, 105, -100, -64, -78, 134, 103, -82, -30, 108}},
            ticks = {23, 10, 14, 2, 16, 5, 10, 4, 27, 18, 9, 23, 25, 26, 19, 24, 20, 9, 20, 11, 14, 2, 19, 5, 16, 8, 7, 16, 2, 15, 10, 27}, confidence = {63, 96, 69, 6, 91, 68, 25, 58, 79, 20, 17, 82, 31, 16, 93, 22, 75, 44, 53, 98, 47, 96, 25, 34}, route = {4, 9, 10, 7, 12, 1, 10, 3, 4, 9, 2, 11, 8, 9, 6, 11, 12, 9, 2, 11},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Running", seed = 5965,
            pitch = {switch = {-89, 0, 89, -10, 18, 8, -9, 3, 71, -68, 25, 1, -12, -57, 12, 35, 63, 8, 45, -52, -34, 15, 2, 29, -9, -71, 4, 70}, jitter = {-74, -35, -44, 11, 83, 69, -51, -14, -71, -48, -57, -75, 6, 75, -13, 78, -87, -7, 17, -43, -81, 75, 89, 79, 3, -13, 55, -86}, spin = {40, -36, 0, 32, -31, 67, 23, 85, -34, 88, -76, -35, 24, 28, 78, -58, -58, -22, -74, 29, -12, -44, -3, 13, 78, -71, -73, -63}},
            yaw = {switch = {-60, 60, 0, 146, 73, 7, -46, -84, 173, 143, 82, -61, 46, -40, 116, -64, 113, 13, -16, 166, -179, 10, 171, 80, 60, -24, 147, -50, -42, -108, 123, -166, -162, 95, 94, -51}, jitter = {18, 0, 84, -120, 167, -111, 1, -110, 156, -88, -6, -97, -20, 140, 28, -111, -144, -112, -46, -162, 60, -29, 174, 131, 116, -127, 161, 20, 108, -88, 49, 13, -11, -77, -46, -90}, spin = {-66, 176, -154, -25, -40, 72, 48, 165, 139, 42, -94, -73, -26, -41, -120, 143, -100, 124, -76, -129, -62, -68, 177, -119, -129, 71, -126, 90, -163, -68, -25, -169, 140, 112, -126, -129}, three = {-90, 0, 90, 70, 54, -106, 95, 139, 122, 172, -122, -109, -32, 139, 153, 36, -56, -1}},
            ticks = {9, 10, 13, 4, 15, 9, 6, 14, 26, 28, 17, 9, 14, 29, 5, 10, 10, 5, 17, 18, 10, 21, 8, 18, 3, 24, 8, 28, 16, 23, 6, 13}, confidence = {64, 85, 38, 15, 44, 13, 82, 83, 68, 73, 34, 35, 52, 29, 42, 23, 76, 9, 46, 39, 96, 13, 18, 15}, route = {5, 10, 3, 12, 9, 6, 7, 12, 1, 10, 11, 8, 5, 10, 7, 4, 9, 2, 7, 8},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Running", seed = 6078,
            pitch = {switch = {-89, 0, 89, 86, 84, -88, -2, -63, -31, -44, -2, -26, 13, 35, -16, 35, 82, -79, -70, 55, 71, -30, -45, -78, -87, -43, 9, 41}, jitter = {25, 32, -84, -9, -30, -27, -44, 36, 6, -87, -84, 14, 31, -12, 75, -38, -68, -31, 81, -52, -39, 30, -74, 35, -12, 15, 60, 64}, spin = {-40, 31, -40, 12, 35, -29, 30, 19, 43, -67, 13, -62, 49, -59, 50, 5, -39, -46, -10, 20, -86, -26, 13, 85, 0, 73, -68, 87}},
            yaw = {switch = {-60, 60, 0, -72, -138, -78, -146, -2, -61, -151, 60, -106, 92, -35, 166, 54, 147, -96, -31, 109, -123, -127, -33, -121, 179, -100, 27, 153, -163, 39, -118, -33, 51, -26, -152, 55}, jitter = {-37, 24, -96, 23, -44, 165, -99, -88, -78, -21, -28, -142, 86, 145, 18, -53, -170, 140, -61, 142, 116, -166, -30, -10, -66, 98, 101, -78, -13, 119, -132, 146, -159, 163, 69, 16}, spin = {-121, -101, 27, 118, 110, -13, -52, -114, -95, 109, -116, -118, 80, -36, -70, -100, -126, 15, -151, 115, -6, 156, -27, 41, -10, -5, 175, -8, 77, 139, 155, -36, -8, -9, -11, -23}, three = {-90, 0, 90, -148, -157, 170, -5, 161, -112, -122, -144, -154, 14, 144, -158, 154, -82, -110}},
            ticks = {24, 18, 20, 27, 14, 13, 2, 24, 17, 9, 25, 16, 3, 24, 12, 4, 29, 9, 14, 25, 14, 11, 26, 23, 27, 3, 17, 11, 30, 2, 10, 28}, confidence = {65, 74, 55, 24, 97, 58, 39, 56, 5, 74, 51, 88, 73, 90, 39, 76, 29, 22, 91, 80, 93, 30, 11, 96}, route = {6, 7, 4, 5, 6, 11, 4, 1, 10, 11, 12, 1, 2, 11, 8, 9, 6, 3, 8, 9},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Running", seed = 6191,
            pitch = {switch = {-89, 0, 89, 66, -29, -5, 5, -13, 46, -20, -29, 63, 38, -52, 72, -81, -78, 76, -6, 46, -66, -75, -29, -6, 77, -78, 77, -51}, jitter = {-55, -80, -8, 87, 36, 56, -37, -30, 83, -63, 68, -76, 56, 80, 47, -38, -49, 61, 82, -61, 66, 48, 58, -72, 89, 43, -51, 35}, spin = {59, -81, 36, -8, -78, 54, 37, 69, -59, -43, -14, 27, 74, 33, -41, 68, -20, 46, 54, 11, 19, -71, -34, -22, -15, -78, 0, 58}},
            yaw = {switch = {-60, 60, 0, 71, 12, -163, 115, 20, 66, -84, -22, -151, 138, -30, 156, 172, 121, 156, -46, -8, -67, 97, 124, 99, -3, 125, -33, 55, 137, -115, 62, 160, -97, -147, -37, 161}, jitter = {-92, 48, 25, 166, 106, 80, 162, -6, 49, 46, -50, -127, 132, 150, 68, 65, 165, 31, -136, 25, 112, 58, 127, 150, 53, 22, 41, 125, -134, -35, -12, -22, 54, 42, -117, 122}, spin = {-176, -77, 148, -100, -101, -98, -152, -92, 32, 176, -138, -163, 126, -31, -80, -42, -152, -34, -166, 58, -10, 19, 130, -160, 169, -141, 115, -106, -44, -15, -86, 97, -156, -130, 104, 83}, three = {-90, 0, 90, -5, -7, 85, -105, -118, 15, -55, 135, -139, 120, 149, -168, -89, -108, -159}},
            ticks = {10, 18, 19, 29, 13, 17, 27, 13, 16, 19, 4, 23, 21, 19, 27, 27, 19, 5, 3, 3, 18, 30, 15, 28, 14, 19, 18, 15, 15, 10, 6, 14}, confidence = {66, 63, 24, 85, 50, 3, 96, 81, 42, 75, 68, 41, 94, 3, 88, 77, 82, 87, 84, 73, 90, 47, 4, 25}, route = {7, 8, 9, 10, 3, 4, 1, 10, 7, 4, 9, 10, 11, 8, 1, 6, 3, 8, 9, 6},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Running", seed = 6304,
            pitch = {switch = {-89, 0, 89, 46, 37, 78, 12, -79, -56, 4, 60, -27, 63, 40, 44, -18, -59, -11, -5, 37, 39, -57, -13, -50, -1, -50, -34, -80}, jitter = {44, -13, -48, 67, -77, -40, -30, 20, -19, -39, 41, 76, 81, -7, -44, 25, -30, -26, -33, -70, -8, 3, 74, 0, 74, 8, 17, -57}, spin = {-21, 49, -4, 88, -12, -42, 44, 3, 18, -82, -41, -63, -80, -54, -69, 68, -1, 22, -61, -61, -55, 63, -18, -66, 86, -50, 5, 29}},
            yaw = {switch = {-60, 60, 0, -147, 162, 113, 15, 102, -168, -17, -44, -136, -177, -25, -155, -71, 95, 107, -121, -65, -71, -40, -140, -102, 116, 49, -153, -43, 16, 92, -119, -68, 56, 153, 78, -34}, jitter = {-147, 72, -155, -52, -105, -5, 62, 16, 176, 113, -72, -172, 178, 155, 58, -178, 139, -18, -151, -32, 168, -79, -137, -51, -129, -114, -79, 27, 106, 112, 168, 111, -94, -19, -2, -133}, spin = {130, -53, -32, 43, 49, 178, 109, -10, 159, -118, -160, 153, 172, -26, -30, 76, -178, -143, 180, 1, 46, -118, -74, 60, -73, 144, -5, 157, -165, -169, 94, -71, 57, 110, -142, -172}, three = {-90, 0, 90, 138, 143, 0, 156, -96, 82, 12, 113, 177, 166, 154, -118, -31, -134, 93}},
            ticks = {25, 18, 26, 2, 12, 21, 23, 23, 15, 29, 4, 30, 18, 14, 5, 21, 17, 30, 29, 2, 22, 20, 4, 12, 9, 6, 27, 27, 29, 10, 10, 29}, confidence = {19, 52, 41, 94, 3, 48, 53, 54, 79, 76, 85, 42, 63, 16, 85, 78, 35, 100, 77, 14, 39, 64, 97, 6}, route = {8, 9, 10, 7, 12, 9, 10, 11, 4, 5, 6, 7, 8, 9, 2, 11, 12, 9, 10, 3},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Running", seed = 6417,
            pitch = {switch = {-89, 0, 89, 26, -76, -18, 19, -29, 21, 28, 33, -54, -28, -47, -47, 45, -40, -35, 59, 28, -35, 77, 3, 22, -16, -85, -29, 70}, jitter = {-36, 54, -88, 47, -11, -20, -23, -46, 58, -15, -49, -14, -10, 85, -72, 88, -11, -50, 31, 37, 34, -42, -89, -44, -4, 36, 22, -86}, spin = {15, -63, -44, 68, 54, 41, 51, 53, -84, -58, -68, 26, -55, 38, 82, -48, 81, -65, 3, -70, -13, 18, -2, 6, 71, -85, 73, -63}},
            yaw = {switch = {-60, 60, 0, -4, -49, 28, -85, 124, -41, -10, -66, 180, -131, -20, -165, -13, 69, -2, -136, -122, -15, -177, 17, 58, -66, -87, 148, -141, -105, -62, 1, 65, -92, 32, -168, 72}, jitter = {99, 156, 26, 91, 45, -90, -38, 98, -58, 180, -154, 144, -137, 160, 108, -60, 113, -127, -166, -89, -137, 145, 20, 169, -10, 171, -139, -71, -15, -42, -73, -117, 59, -140, 113, 33}, spin = {75, -29, 149, -175, -162, 93, 9, 12, -135, -51, 179, 168, -143, -21, 20, -167, 157, 109, 165, -116, 102, 106, 23, -141, 106, 8, -65, -1, 75, -22, -147, 62, -151, 49, -27, -6}, three = {-90, 0, 90, -80, -68, -85, -4, -14, -152, 79, 91, 132, -149, 159, -128, 87, -160, 44}},
            ticks = {11, 18, 4, 4, 11, 25, 19, 12, 14, 10, 12, 16, 7, 9, 20, 7, 7, 5, 26, 9, 18, 10, 22, 17, 25, 14, 7, 10, 14, 18, 6, 23}, confidence = {20, 89, 58, 3, 56, 93, 10, 79, 16, 77, 54, 95, 84, 29, 82, 79, 88, 65, 70, 55, 36, 81, 90, 87}, route = {9, 10, 11, 12, 9, 2, 7, 8, 1, 6, 3, 4, 1, 10, 7, 4, 9, 2, 3, 12},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Running", seed = 6530,
            pitch = {switch = {-89, 0, 89, 6, -10, 65, 26, 84, -81, 52, 6, 35, -3, 45, -75, 45, -21, 57, -56, -44, 7, 32, 19, -22, 85, -57, 39, -22}, jitter = {63, -58, -12, 27, 55, 63, -16, 4, -44, 9, -76, 75, 15, -2, 79, -28, 8, 42, -84, 28, -40, -87, -73, 28, -19, 1, -89, 64}, spin = {-65, 4, 32, 48, -59, -55, 58, -13, -7, -34, 84, -1, 33, -49, -9, 15, -79, 27, 4, -79, -87, -27, 14, 78, -7, -57, -38, 87}},
            yaw = {switch = {-60, 60, 0, 79, 101, -57, 176, -155, 86, 57, -88, 135, -85, -15, -115, 105, 43, -51, -151, -179, 41, 47, 174, -83, 53, -163, 88, 62, 135, 85, -180, -163, 121, -89, -53, 178}, jitter = {44, 180, 147, -127, -166, -175, -138, 120, 9, -114, -176, 159, -91, 165, 158, -2, 87, -176, 180, 155, -141, 8, 177, -32, 169, 35, 102, -169, -136, 165, 107, 16, -89, 100, -133, 139}, spin = {20, -5, -91, -32, -12, 8, -91, 94, -8, 16, 97, 123, -97, -16, 10, -49, 131, 60, 90, -173, 98, -31, 180, 79, -136, -68, 176, -99, -46, -176, 33, -166, 62, -72, 88, 100}, three = {-90, 0, 90, 63, 82, -170, -104, 8, -25, 146, 69, 87, -103, 164, -78, -156, -126, -65}},
            ticks = {26, 18, 3, 6, 10, 29, 15, 22, 13, 20, 20, 23, 25, 4, 6, 30, 26, 30, 23, 16, 22, 29, 3, 22, 20, 30, 8, 22, 28, 26, 10, 9}, confidence = {21, 78, 27, 12, 9, 38, 67, 52, 53, 78, 71, 48, 5, 42, 31, 32, 41, 30, 15, 96, 33, 98, 83, 16}, route = {10, 11, 4, 5, 6, 7, 4, 9, 10, 7, 12, 9, 10, 11, 8, 9, 6, 7, 4, 1},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Running", seed = 6643,
            pitch = {switch = {-89, 0, 89, -14, 56, -31, 33, -45, -4, 76, -21, -55, 22, -42, 76, -71, -2, 33, 8, -53, -67, -13, 35, 50, 70, 87, 44, -51}, jitter = {-17, 72, -52, 7, -58, -33, -9, -62, 33, 33, 76, -15, 40, -89, -12, -28, -89, 18, -83, 19, 65, 47, -57, -79, 82, 29, -84, -28}, spin = {34, 71, -8, 28, 7, 28, 65, 37, 70, -10, -6, 88, 58, 43, -37, 78, -60, 3, 68, -88, 18, -72, 30, 34, -22, 87, -33, 58}},
            yaw = {switch = {-60, 60, 0, -139, -110, -142, 76, -133, 153, 124, -110, 90, 21, -10, -125, -138, 17, -160, -166, 65, 37, -90, -30, 77, -129, 122, -32, -36, 14, -69, -60, -30, -27, -150, 62, -77}, jitter = {-11, -157, -33, -44, -16, 41, 123, -159, 136, -107, 163, 114, 15, 170, 148, 116, 61, 76, 105, 98, -85, -129, -27, -173, -73, -41, 42, 34, 104, 11, -134, 149, 124, -21, -18, -116}, spin = {-35, 19, 90, 111, 138, -77, 170, 116, 119, 83, 75, 78, -51, -11, 60, 9, 105, -49, 75, 131, 154, -168, -24, -122, 43, 157, 116, 164, -167, 31, 153, -33, -86, 168, -158, -155}, three = {-90, 0, 90, -155, -129, 106, 157, 90, 102, -148, 47, 102, -57, 169, -88, -38, -152, -174}},
            ticks = {12, 18, 10, 8, 9, 4, 11, 11, 12, 30, 28, 30, 14, 28, 13, 24, 16, 5, 20, 15, 26, 19, 21, 6, 7, 9, 17, 26, 13, 5, 6, 24}, confidence = {22, 67, 44, 21, 62, 83, 24, 77, 90, 79, 88, 49, 26, 55, 28, 33, 94, 43, 8, 89, 82, 63, 28, 97}, route = {11, 12, 5, 10, 3, 12, 1, 6, 7, 8, 1, 6, 7, 12, 1, 6, 3, 8, 5, 10},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Slowwalking"] = {
        [1] = {
            id = 1, state = "Slowwalking", seed = 4149,
            pitch = {switch = {-89, 0, 89, 26, -10, 2, -17, 45, -15, -45, -77, -36, 34, -79, -26, 62, -9, -58, -19, 73, -65, -50, 8, -5, -34, -15, 23, -61}, jitter = {72, 71, -31, 47, 55, 0, -59, 28, 22, -88, 20, 4, 52, 53, -51, -74, 83, -73, -47, -34, 67, 10, -84, -71, 41, -73, 74, -38}, spin = {7, 70, 13, 68, -59, 61, 15, -52, 59, 48, -62, -72, 7, -57, -76, -31, -67, -25, 41, -25, 20, 70, 3, -21, 53, -15, -54, -15}},
            yaw = {switch = {-60, 60, 0, 46, 110, 144, -146, 13, -99, -164, 115, 106, -100, -176, -162, 167, -3, 111, 102, 91, -40, 168, -139, -179, 177, -152, 153, -5, 31, 30, 60, -176, 95, -82, 157, -111}, jitter = {-54, -46, -127, 141, -157, -34, -99, -73, -116, -34, 27, 130, -106, 4, 111, 60, 41, -14, 72, 124, -162, -172, -76, -128, -128, 106, -134, 65, 121, 50, -14, 3, -115, 107, 17, -150}, spin = {-138, -171, -4, -125, -3, -152, -52, -159, -133, 96, -61, 94, -112, -177, 23, -47, 85, -139, 42, 157, 17, 150, -73, -77, -12, -57, -60, 135, -150, 130, -88, -179, 36, -65, -63, 172}, three = {-90, 0, 90, -30, 91, 31, -5, 176, 151, -75, -89, 58, -118, 3, -125, -154, -172, 97}},
            ticks = {23, 28, 24, 21, 23, 18, 17, 18, 6, 8, 7, 5, 14, 7, 11, 27, 21, 28, 28, 17, 18, 10, 27, 23, 27, 29, 18, 17, 25, 20, 8, 28}, confidence = {28, 73, 30, 63, 24, 29, 22, 11, 76, 9, 82, 87, 68, 69, 34, 59, 88, 1, 46, 79, 32, 21, 50, 51}, route = {5, 2, 3, 12, 1, 10, 11, 12, 9, 2, 11, 8, 1, 10, 7, 8, 9, 6, 3, 8},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Slowwalking", seed = 4262,
            pitch = {switch = {-89, 0, 89, -57, 56, 85, -10, -21, 62, -21, 75, 53, 59, 13, -54, -54, 10, -82, 45, 64, 40, 84, 24, -49, 67, 13, 28, 89}, jitter = {-8, -41, -71, 27, -58, 83, -52, 78, -80, -64, -7, -23, 77, -34, 37, -11, -77, 82, 17, 73, -7, -35, -68, 1, -37, 71, 79, -67}, spin = {-73, 21, -27, 48, 7, -35, 22, 61, -43, 72, -89, 17, -84, -81, 12, 32, -48, 67, -74, -34, -54, 25, 19, -65, 38, 13, -49, -44}},
            yaw = {switch = {-60, 60, 0, -172, -101, 59, 115, 35, 28, -97, 33, 61, 6, -171, -112, -136, -29, 2, 87, 34, 16, 91, 18, -19, -65, 133, 93, -103, -90, -124, -121, -43, -53, 158, -89, -5}, jitter = {-109, -22, 54, -77, -7, -119, 162, -51, 11, 33, 5, 85, -60, 9, 101, 178, 15, -123, 57, 67, -166, 52, 21, 32, 51, -30, 167, -33, 0, -104, 166, 136, 98, -14, -169, -44}, spin = {168, -147, 177, 18, 147, 124, -152, -77, -66, 163, -83, 49, -66, -172, 13, 71, 119, 113, -33, 40, 73, 13, 24, 143, 167, -133, -120, 37, 90, -24, 92, -46, -112, 175, 52, -83}, three = {-90, 0, 90, 113, -120, -54, -105, -163, -83, -8, -171, 73, -72, 8, -75, -36, 163, 48}},
            ticks = {9, 28, 2, 15, 22, 22, 13, 7, 5, 18, 15, 12, 3, 2, 18, 13, 11, 3, 25, 24, 22, 29, 16, 7, 22, 16, 27, 29, 10, 20, 12, 14}, confidence = {29, 62, 47, 72, 77, 74, 79, 84, 13, 10, 99, 88, 89, 82, 83, 60, 41, 14, 91, 20, 29, 38, 43, 32}, route = {6, 3, 4, 5, 10, 3, 8, 1, 6, 3, 8, 5, 10, 11, 8, 1, 6, 11, 4, 9},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Slowwalking", seed = 4375,
            pitch = {switch = {-89, 0, 89, -77, -57, -11, -3, 29, -40, 3, -15, -37, 84, -74, 34, -54, -87, 10, -70, -8, -34, 39, 40, 23, 52, -22, -83, -3}, jitter = {-88, 26, 5, -56, 8, -13, -45, 12, -3, -40, -34, 66, -77, 58, 9, 52, -58, -5, 18, 64, -81, -80, -52, -43, 64, -80, -32, 83}, spin = {26, 88, 49, 28, 73, 48, 29, -68, 34, -83, 63, -73, -59, 11, -16, -84, -29, -20, -10, -43, -12, 43, 35, 7, -40, -22, 19, -73}},
            yaw = {switch = {-60, 60, 0, -29, 49, -26, 15, 117, 155, -30, 11, 76, 52, -106, -122, -18, -55, -107, 72, -23, 12, -46, 175, 141, 114, 57, 33, 100, 150, 83, -1, 90, 100, 37, 26, 161}, jitter = {-164, 62, 175, 66, 143, 157, 62, 31, 78, 100, -17, 40, 46, 14, 151, -125, -11, -172, -18, -50, -110, -85, 178, -109, 170, -106, 107, -131, -121, 103, -75, -92, -50, -135, -54, 122}, spin = {113, -123, -63, 161, -64, 39, 109, -55, 61, -131, -105, 64, -20, -167, 63, -172, 93, 64, -48, -17, 129, -124, -180, -58, -75, 92, -180, -61, -31, 123, -149, 87, 101, 54, 167, 83}, three = {-90, 0, 90, -105, 30, -139, 156, -81, 44, -1, 168, 28, -26, 13, -85, 82, 137, -61}},
            ticks = {24, 28, 30, 17, 21, 26, 9, 17, 4, 28, 15, 19, 21, 26, 4, 7, 30, 28, 22, 2, 18, 19, 26, 12, 9, 24, 28, 4, 24, 28, 8, 29}, confidence = {30, 99, 16, 33, 30, 19, 36, 9, 50, 11, 16, 41, 10, 95, 80, 13, 94, 79, 84, 13, 78, 55, 36, 13}, route = {7, 4, 9, 10, 7, 8, 5, 10, 3, 4, 5, 2, 7, 12, 1, 6, 11, 4, 5, 6},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Slowwalking", seed = 4488,
            pitch = {switch = {-89, 0, 89, 82, 9, 72, 4, -37, 37, 27, -42, -64, -70, 18, 6, 9, -68, -77, -69, -17, 8, -6, 56, -21, -26, 6, -15, -32}, jitter = {11, -86, -35, -76, 74, 70, -38, 62, 74, -16, 55, -24, -52, -29, -19, 52, -39, -29, 82, 55, -39, -62, -36, 29, 49, 64, -27, -9}, spin = {-54, -24, 9, -55, -40, -48, 36, 45, -68, -59, 36, 16, -34, -76, 72, -21, -10, -44, 54, -52, -86, -2, 51, 79, -55, 6, 24, 77}},
            yaw = {switch = {-60, 60, 0, 114, -162, -111, -85, 139, -139, 37, -11, 31, 98, -101, -72, 100, -81, -156, -3, -140, 68, 178, -29, 0, -128, -79, -87, 2, 29, -131, 179, -138, -48, -24, 141, -94}, jitter = {142, 86, -5, -152, -68, 72, -38, 53, -156, 167, -99, -5, 92, 79, -160, -7, 23, 80, -33, -107, -54, 139, -26, 51, -12, 119, -13, 72, 119, -51, 105, 41, 103, 165, 61, -133}, spin = {58, -99, 118, -57, 86, -46, 9, 27, -173, -64, -127, 19, 86, -162, 53, -114, 67, -45, -63, -74, 125, 100, -23, 162, 44, 16, 61, -159, -152, -31, 31, -141, -107, -67, -79, -172}, three = {-90, 0, 90, 38, 180, 137, 56, -59, 171, 66, 146, -17, 80, 18, -35, -161, 111, -170}},
            ticks = {10, 28, 8, 19, 20, 30, 5, 6, 3, 30, 23, 5, 10, 21, 19, 30, 20, 3, 11, 30, 22, 9, 15, 17, 4, 11, 8, 16, 9, 7, 12, 15}, confidence = {31, 88, 33, 42, 83, 64, 93, 82, 87, 12, 33, 94, 31, 8, 29, 14, 47, 92, 77, 54, 75, 72, 81, 42}, route = {8, 5, 10, 7, 4, 1, 2, 11, 12, 5, 2, 7, 4, 1, 2, 3, 8, 5, 6, 3},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Slowwalking", seed = 4601,
            pitch = {switch = {-89, 0, 89, 62, 75, -24, 11, 13, -65, -12, -69, 25, -45, -69, -22, 72, -49, 78, -5, -26, -66, 12, 72, 51, -41, -29, -10, -61}, jitter = {-69, 44, -75, 83, -39, -26, -31, -4, -28, 8, 28, 65, -27, 63, 69, -64, -20, 63, -33, 46, 66, 72, -20, -78, -29, -87, 41, -38}, spin = {45, 43, -31, -75, 26, 35, 43, -84, -54, -35, 9, -11, -9, 16, 44, -21, 9, 48, -61, 55, 19, -47, 67, 35, 46, -29, -87, -15}},
            yaw = {switch = {-60, 60, 0, -164, -12, 165, 176, -140, -12, 104, -33, -14, 144, -96, -22, -143, -107, 96, -18, 164, 124, 41, 128, 160, 51, -155, -147, -96, -92, 76, -62, -5, 165, -145, -105, 12}, jitter = {87, 110, 176, -9, 82, -13, -138, 135, -29, -127, -121, 10, 138, 84, -170, 111, -3, -29, -48, -164, -58, 2, 131, -90, 107, 43, -73, -26, -2, 156, -136, 174, -45, 44, 176, -27}, spin = {3, -75, -62, 86, -125, -131, -91, 49, -46, 3, 152, -26, 132, -97, 103, 4, 41, -94, -78, -131, -180, -37, 134, -39, -138, -120, 1, 44, 88, 176, 151, -8, 106, -128, 36, -66}, three = {-90, 0, 90, -180, -31, 52, -44, 23, -63, 133, 124, -62, 126, 23, 15, -103, 85, 142}},
            ticks = {25, 28, 15, 21, 19, 5, 30, 16, 2, 11, 2, 12, 7, 16, 26, 24, 10, 28, 8, 8, 26, 28, 4, 30, 20, 19, 17, 28, 23, 15, 8, 30}, confidence = {32, 77, 50, 51, 36, 9, 50, 7, 24, 13, 2, 47, 100, 21, 26, 15, 48, 57, 70, 95, 72, 89, 74, 23}, route = {9, 6, 11, 12, 1, 6, 11, 8, 9, 6, 11, 4, 1, 2, 3, 8, 5, 10, 11, 12},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Slowwalking", seed = 4714,
            pitch = {switch = {-89, 0, 89, 42, -38, 59, 18, -53, 12, 12, 83, -65, 43, 23, 66, -44, -30, -9, 59, -35, 39, -33, 88, -56, 60, -1, 58, 26}, jitter = {30, -68, 1, 63, 27, 57, -24, 46, -14, 32, 1, 38, -2, -24, 41, -1, -1, -24, 31, -26, -8, 27, -4, 57, -44, 57, -70, -67}, spin = {-35, -69, 45, 84, -87, -61, 50, 29, 23, -11, -81, 78, 16, -71, 16, 42, 28, 24, -60, 46, 61, 87, 83, -72, 31, -1, -19, -44}},
            yaw = {switch = {-60, 60, 0, -21, 138, 80, 76, -118, 115, 171, -55, -59, -171, -91, -32, -85, -73, 47, -33, 107, 120, -96, -76, 19, 170, 70, 94, 107, 148, -78, 118, -173, 17, 95, 10, 118}, jitter = {32, 134, -64, 74, -129, -98, 123, 157, 98, -60, -143, -35, -177, 89, -120, -132, -29, -78, -63, 140, -2, -135, -73, 70, -75, -33, 168, -124, -123, -58, 44, 6, 168, -77, -70, 79}, spin = {-52, 9, 59, -132, 25, 145, 170, 131, 81, 70, 130, -71, 178, -92, 93, 122, 15, 158, -153, 113, -124, -174, -70, 121, -19, 165, -119, -54, -33, 22, -30, 125, -42, 112, 151, 40}, three = {-90, 0, 90, -37, 119, -33, 157, 45, 64, -161, 102, -47, 172, 88, 5, 15, 59, 33}},
            ticks = {11, 7, 14, 23, 18, 9, 26, 5, 30, 21, 10, 19, 25, 11, 12, 10, 29, 24, 5, 15, 22, 18, 22, 6, 15, 6, 18, 11, 8, 23, 12, 16}, confidence = {33, 66, 19, 60, 89, 54, 7, 80, 61, 66, 19, 48, 21, 34, 75, 16, 1, 70, 63, 36, 21, 6, 67, 52}, route = {10, 3, 4, 5, 10, 11, 8, 9, 10, 7, 12, 1, 6, 3, 8, 1, 2, 11, 12, 1},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Slowwalking", seed = 4827,
            pitch = {switch = {-89, 0, 89, 22, 28, -37, 25, -3, 89, 36, 56, 24, 68, -64, 38, -44, -11, -33, -56, 72, -35, -78, 41, 79, 45, -36, 63, -3}, jitter = {-50, -1, -39, 43, -86, -39, -17, -20, 63, -7, -26, -52, 86, 68, -50, 62, 18, -48, 32, -35, 34, -18, -51, -50, 57, 85, -65, 20}, spin = {64, -2, 5, 64, -21, 22, 57, 79, -79, 13, 71, -12, -75, 21, -75, -74, 47, -63, 4, 37, -13, 42, -80, 63, -47, -36, -14, -73}},
            yaw = {switch = {-60, 60, 0, 122, -73, -5, -24, -36, -119, -123, -137, -44, -125, -86, 18, 33, -99, -62, -48, 50, 176, 128, 81, 179, -12, -6, 34, 9, 27, 129, -123, -40, 170, -26, 125, -137}, jitter = {-23, 158, 117, -144, 21, 178, 23, -122, -136, 7, -165, -80, -131, 94, -130, -74, -55, 174, -78, 23, 54, 89, 84, -131, 44, -169, 108, 79, 117, 149, 164, 139, 20, 163, 45, -176}, spin = {-107, 33, -121, 11, 175, 60, 70, 153, -153, 137, 108, -56, -137, -87, 143, -121, -11, 49, -168, 56, -68, 50, 87, -20, 160, 29, -179, -152, -154, -132, 90, -43, 171, -9, -95, 146}, three = {-90, 0, 90, 106, -92, -118, 57, 127, -170, -94, 20, -92, -143, 93, 55, 133, 33, -16}},
            ticks = {26, 7, 21, 25, 17, 13, 22, 15, 29, 2, 18, 26, 14, 14, 19, 4, 27, 28, 2, 22, 26, 8, 11, 19, 2, 14, 27, 15, 22, 23, 16, 2}, confidence = {86, 55, 36, 69, 42, 99, 64, 5, 98, 67, 36, 1, 42, 47, 72, 69, 54, 35, 8, 29, 18, 23, 60, 33}, route = {11, 4, 5, 10, 7, 4, 5, 6, 7, 12, 9, 10, 3, 4, 9, 6, 11, 4, 1, 10},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Slowwalking", seed = 4940,
            pitch = {switch = {-89, 0, 89, 2, -85, 46, 32, -69, -76, 60, -34, -3, -86, 28, -53, 19, 8, 59, -55, 63, 7, 56, 57, -28, -33, -8, -48, -32}, jitter = {49, 66, 37, 23, -20, 44, -10, 30, -39, 17, -53, 37, -68, -19, -78, 62, 37, 44, -83, -44, -40, -63, -35, 22, 42, 50, 3, -9}, spin = {-79, -51, 81, 44, 45, -74, 64, 13, -2, -26, 44, -39, -50, -66, 76, -11, 66, 29, 68, 28, -87, -3, 52, -44, -62, -8, 54, 77}},
            yaw = {switch = {-60, 60, 0, -96, 77, -90, -124, -14, 8, -56, -159, -89, -19, -81, 8, 151, -125, -111, -63, -67, -129, -9, 178, -22, 107, -142, -26, -89, -94, -25, 57, 93, 22, -87, -121, -31}, jitter = {-138, -119, -123, -1, 171, 93, -77, -100, -9, 74, 174, -125, -25, 99, -80, 44, -81, 125, -153, -34, 50, -48, -120, 89, -138, 116, 48, -19, -4, -5, -17, -89, 173, 102, 160, -70}, spin = {-162, 57, 0, 94, -36, -25, -30, -126, -26, -157, 86, -101, -91, -82, -168, -63, -37, 0, 178, -1, -72, -87, -117, 140, -82, -47, 122, 51, 86, 15, -91, 90, -37, -70, 20, -109}, three = {-90, 0, 90, -112, 58, 158, -43, 149, -43, -27, -2, -137, -97, 98, 45, -110, 7, -125}},
            ticks = {12, 7, 20, 27, 16, 17, 18, 4, 28, 12, 18, 12, 3, 9, 5, 27, 17, 24, 20, 21, 30, 27, 29, 24, 26, 30, 28, 27, 15, 2, 12, 25}, confidence = {87, 44, 5, 78, 95, 44, 21, 78, 87, 68, 53, 54, 63, 60, 69, 70, 7, 100, 1, 70, 15, 88, 53, 14}, route = {12, 5, 10, 3, 4, 9, 2, 7, 4, 1, 6, 3, 12, 5, 2, 3, 8, 9, 2, 7},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Slowwalking", seed = 5053,
            pitch = {switch = {-89, 0, 89, -18, -19, -50, 39, -19, 1, 84, -61, 86, -61, -59, -81, 82, 27, 35, 9, 54, -67, 11, 73, 44, -48, -43, 20, -61}, jitter = {-31, -46, -3, 3, 46, -52, -66, -36, 38, 41, -80, -53, -43, 73, 73, -54, 56, 20, -19, -53, 65, 71, -19, -22, -36, 78, 8, -38}, spin = {20, 16, 41, 24, -68, -54, 71, 63, 75, -2, 17, 50, -25, 26, -15, -11, -31, 5, -47, -44, 18, -48, 68, 28, 39, -43, 59, -15}},
            yaw = {switch = {-60, 60, 0, 47, -134, -175, 137, 68, 135, -49, 180, -134, 27, -76, 58, -152, -151, 141, -138, -124, -133, -146, -26, -163, -75, 143, -146, 174, 146, 122, 177, -135, -126, 153, 54, 75}, jitter = {168, -95, 58, 142, -40, 8, -177, -18, 118, 141, 92, -110, 21, 104, -30, 162, -107, 16, -168, -91, 106, 176, -23, -112, -19, -20, -72, -117, -125, -159, 103, 44, 25, -19, -86, 36}, spin = {144, 81, -180, -124, 54, -110, -130, -104, 101, -90, 64, -146, 15, -77, -178, 55, -63, -109, 163, -58, -16, 137, -20, -61, 97, -123, 2, -47, -35, -139, 29, -138, 176, 170, 135, -3}, three = {-90, 0, 90, -29, -153, 73, -143, -130, 84, 40, -24, -122, 9, 103, 95, -52, -19, 127}},
            ticks = {27, 7, 27, 29, 15, 21, 14, 14, 19, 22, 26, 19, 21, 4, 20, 21, 7, 28, 17, 28, 5, 25, 18, 29, 13, 9, 8, 10, 29, 10, 16, 11}, confidence = {88, 81, 22, 87, 48, 89, 78, 3, 24, 69, 70, 7, 84, 21, 18, 71, 60, 13, 94, 11, 64, 5, 46, 43}, route = {1, 6, 11, 8, 1, 2, 11, 4, 1, 2, 3, 12, 9, 6, 3, 8, 5, 10, 3, 4},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Slowwalking", seed = 5166,
            pitch = {switch = {-89, 0, 89, 78, 47, 33, 46, -85, 78, -71, -88, -4, -36, 33, 70, 82, 46, -52, 73, -18, 38, -34, 89, 0, 53, -15, 25, 26}, jitter = {68, 21, 73, -17, -67, 31, -59, 14, -64, 65, 9, -80, -18, -14, -18, 9, 75, -67, 45, 54, -72, 26, -3, 50, -51, 43, 76, -67}, spin = {-60, 83, -62, 4, -2, 29, 78, -3, -27, 22, -10, -40, 0, -61, -43, 52, -12, -82, -46, -53, 60, 86, 84, -16, 24, -15, -52, -44}},
            yaw = {switch = {-60, 60, 0, -171, 16, 101, 37, 90, -99, 18, 158, -179, 73, -71, 108, -34, -177, 32, -153, 180, -77, 78, 131, -3, 44, 7, 155, 16, 25, -32, -4, -2, 87, 32, 169, -180}, jitter = {113, -71, 179, -76, 110, -77, 84, 4, -116, -153, 70, -155, 67, 109, -40, -141, -133, -33, 178, -148, 162, 39, 134, 48, 160, -96, -132, 146, 115, -12, -78, 177, -123, -140, 29, 142}, spin = {89, 105, -59, 19, -157, 106, 131, -22, -133, -23, -18, 170, 61, -72, -128, 173, -89, -158, 148, -175, 40, 0, 137, 159, -145, 102, -58, -145, -156, 68, -152, -5, 28, 49, -51, 103}, three = {-90, 0, 90, 114, -3, -12, 118, -108, 151, 107, -46, -167, 55, 108, 145, 66, 15, 78}},
            ticks = {13, 7, 26, 23, 14, 25, 10, 3, 18, 3, 5, 26, 18, 28, 27, 7, 26, 24, 14, 6, 30, 15, 28, 13, 8, 25, 17, 14, 14, 18, 12, 26}, confidence = {89, 70, 91, 96, 1, 34, 35, 76, 61, 70, 39, 8, 53, 34, 15, 24, 13, 78, 87, 52, 61, 22, 39, 24}, route = {2, 7, 4, 1, 10, 7, 8, 5, 10, 3, 12, 9, 6, 3, 4, 1, 2, 3, 8, 5},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Slowwalking", seed = 5279,
            pitch = {switch = {-89, 0, 89, 58, -66, -63, 53, -35, -24, -47, 64, 85, 52, -54, -21, -34, 65, 40, -42, -27, 80, -79, -74, 72, 38, 13, -86, -3}, jitter = {-12, -28, 33, 79, -1, -65, -52, -52, 13, 89, -18, 9, 7, 78, -46, 9, -22, 25, -70, 45, 33, -19, 13, 6, 50, 71, -35, 20}, spin = {39, -29, 77, -16, 64, -67, 85, 47, 50, 46, 79, 49, 25, 31, 45, -64, 7, 73, 18, -62, -14, 41, -79, 56, -54, -50, 16, -73}},
            yaw = {switch = {-60, 60, 0, -28, 166, 16, -63, 172, 28, 85, 136, -164, 119, -66, 98, 84, 158, -17, -168, 63, -21, -59, -73, 157, -138, -69, 95, -82, -96, 175, 116, 131, -121, -29, -77, -14}, jitter = {58, -47, -1, 67, -101, -162, -16, 86, 11, -146, 48, 161, 113, 114, 10, -23, -159, -142, 163, 96, -143, -98, -70, -93, -82, 129, 109, -12, -6, -166, 42, -51, 30, 160, 144, -53}, spin = {34, -172, 122, 162, -7, 21, 31, 0, -66, 44, -40, -176, 107, -67, -138, -130, -115, 94, 73, 129, 36, -137, -67, -42, 34, 26, -178, 118, 84, -86, -32, 128, -120, -72, 64, -92}, three = {-90, 0, 90, -104, 147, -97, 18, -26, -83, 174, -68, 149, 101, 113, 135, -177, -11, -31}},
            ticks = {28, 15, 4, 25, 13, 29, 6, 13, 17, 13, 13, 4, 7, 23, 13, 30, 16, 20, 11, 13, 5, 5, 17, 18, 24, 4, 18, 26, 28, 18, 16, 12}, confidence = {90, 59, 8, 57, 54, 31, 92, 1, 98, 71, 56, 61, 74, 47, 64, 25, 66, 91, 32, 45, 58, 39, 84, 5}, route = {3, 8, 5, 6, 7, 12, 5, 2, 7, 4, 1, 6, 11, 4, 9, 10, 11, 4, 9, 2},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Slowwalking", seed = 5392,
            pitch = {switch = {-89, 0, 89, 38, 0, 20, 60, 78, 53, -23, 37, 58, 77, 38, -49, 29, 84, 16, 22, -36, 6, 55, -58, 28, -40, -22, -81, -32}, jitter = {87, 39, -70, 59, 65, 18, -45, -2, -89, -66, -45, -81, -84, -9, 42, 72, -3, 1, -69, 36, -41, -64, 29, 78, 35, -80, -30, -9}, spin = {-41, 38, -26, 80, -49, 16, -87, -19, -52, 70, 52, 22, -66, -56, 17, -64, 26, -14, 82, 45, -88, -4, -63, -51, 47, -22, 21, 14}},
            yaw = {switch = {-60, 60, 0, 115, -45, -69, -163, -167, 155, 152, 54, 152, 165, -61, 148, -159, 132, -126, 178, 6, -25, 165, 84, 16, -19, 156, -25, -180, 144, 21, -65, -97, 92, -150, 38, 92}, jitter = {3, -23, 120, -151, 49, 114, -116, 108, 78, -79, 26, 116, 159, 119, 0, 95, 176, 110, 88, 39, -147, 126, 87, 67, 97, 53, 49, -110, -127, 41, -139, 82, -118, 39, -102, 53}, spin = {-21, -148, -118, -56, 143, -64, -69, 82, 61, 51, -62, 140, 153, -62, -88, -12, -81, 45, 58, 72, 92, 147, 90, 178, 153, -110, 123, -40, -37, 61, 148, -100, 33, -133, 179, 14}, three = {-90, 0, 90, 39, -64, 179, -82, -4, 44, -120, -150, 104, 147, 118, -176, -119, -37, -80}},
            ticks = {14, 15, 3, 27, 12, 4, 2, 2, 16, 23, 21, 19, 25, 18, 20, 24, 6, 24, 29, 12, 9, 24, 6, 23, 19, 20, 27, 9, 13, 26, 12, 27}, confidence = {91, 48, 77, 66, 7, 76, 49, 74, 35, 72, 73, 14, 95, 60, 61, 26, 19, 56, 25, 86, 7, 56, 77, 34}, route = {4, 5, 10, 3, 4, 5, 2, 3, 4, 5, 10, 11, 8, 5, 10, 3, 8, 9, 10, 11},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Slowwalking", seed = 5505,
            pitch = {switch = {-89, 0, 89, 18, 66, -76, 67, -51, -49, 1, -53, -32, -77, -49, 39, -87, -13, -71, 23, -45, -68, 10, -42, -79, -55, 6, -13, 55}, jitter = {7, -73, 69, 39, -48, -78, -38, -68, -12, -42, -72, 8, -59, 83, 14, -44, 16, -86, -5, -36, 1, 70, 45, -29, -43, 64, 38, -38}, spin = {58, -74, -66, 60, 17, -80, -80, 31, 25, -85, 25, -68, -41, 36, -11, -1, 45, 78, -33, 36, -46, -49, -47, 84, 32, -57, 89, -15}},
            yaw = {switch = {-60, 60, 0, -163, 105, -154, 98, -85, -79, -142, 32, 107, -90, -56, 138, -101, 106, -175, 103, -51, 31, 28, -120, 176, 160, 80, -85, 23, 23, 168, 55, 96, -56, 90, 153, -163}, jitter = {-52, 1, -60, -8, -162, 29, 145, -171, -156, -12, 4, 131, -156, 124, 50, -148, 150, 61, 73, -18, -91, 49, -117, -74, -145, -83, -11, 153, 113, -113, -19, -146, 95, -82, 13, 159}, spin = {-76, -124, 63, 87, -68, -149, -169, 104, -173, 118, -84, 95, -162, -57, -38, 106, -107, -64, 43, -45, 148, 10, -114, -23, -29, 175, 63, -138, -158, -93, -93, 33, -115, 107, -67, 120}, three = {-90, 0, 90, -179, 86, 94, 179, 78, 171, -53, -172, 119, -168, 123, 175, -1, -63, 172}},
            ticks = {29, 15, 10, 29, 11, 8, 27, 12, 15, 4, 21, 26, 14, 13, 6, 10, 25, 20, 26, 19, 5, 14, 24, 7, 6, 7, 28, 21, 27, 5, 16, 13}, confidence = {92, 37, 94, 75, 60, 21, 6, 99, 72, 73, 90, 67, 16, 73, 58, 27, 72, 21, 18, 27, 4, 73, 70, 15}, route = {5, 6, 11, 8, 1, 10, 11, 12, 1, 6, 7, 8, 5, 6, 3, 8, 1, 10, 11, 8},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Slowwalking", seed = 5618,
            pitch = {switch = {-89, 0, 89, -2, -47, 7, 74, 62, 28, 25, -80, 57, -52, 43, 11, -87, 6, 84, 87, 62, -26, -35, -89, -7, 46, -29, 55, 26}, jitter = {-73, -6, 29, 19, 18, 5, -31, -18, 65, -18, 80, -19, -34, -4, -14, 19, 35, 69, 59, -45, -73, 25, -2, -73, -58, -87, 43, -67}, spin = {-22, 56, 73, 40, 83, 3, -73, -35, -77, -61, -2, 21, -16, -51, 77, 62, 64, 54, 31, 27, 59, 85, -31, -23, -46, -29, -85, -44}},
            yaw = {switch = {-60, 60, 0, -20, -106, 122, -2, -63, -12, -75, 10, 122, -44, -51, -173, 17, 80, 77, 88, -108, 87, -49, 37, 35, -82, -56, 156, -75, -98, 14, -126, -132, 157, 29, -93, -57}, jitter = {-107, 85, 121, 75, -12, -56, 45, -149, -29, 55, -78, 86, -50, 129, 100, -90, -177, -48, 58, -135, -35, -88, 40, 86, 34, -159, -131, -5, -8, 94, 161, 47, -53, 158, 128, -96}, spin = {-131, -100, -117, -131, 82, 127, 92, -175, -46, -176, -106, 50, -56, -52, -48, -137, -133, -173, 28, -102, 144, -127, 43, 137, 90, 39, -57, 125, 142, 114, 87, 166, 98, -14, 48, -135}, three = {-90, 0, 90, -36, -125, 9, 79, 100, -63, -46, 167, 74, -122, 128, -136, 117, -89, 63}},
            ticks = {7, 15, 17, 2, 10, 12, 23, 30, 14, 14, 29, 4, 3, 8, 21, 4, 15, 24, 23, 26, 9, 4, 13, 12, 30, 15, 8, 25, 12, 13, 12, 28}, confidence = {93, 74, 11, 84, 13, 66, 63, 72, 9, 74, 7, 68, 37, 86, 7, 80, 25, 34, 11, 68, 1, 90, 63, 44}, route = {10, 7, 12, 1, 10, 3, 8, 1, 10, 7, 4, 5, 2, 7, 4, 1, 10, 3, 4, 9},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Slowwalking", seed = 5731,
            pitch = {switch = {-89, 0, 89, -22, 19, -89, 81, -67, -74, 49, 72, -33, -27, -44, -17, -24, 25, -3, -28, 53, 79, -80, -73, -51, 31, -1, 60, -3}, jitter = {26, 61, -74, -1, 84, 88, -24, -84, -37, 6, -10, 70, -9, 88, 74, 19, 54, -18, -56, -54, 32, -20, 14, -1, 43, 57, -68, 20}, spin = {77, -56, -30, 20, -30, 86, -66, 15, -63, -37, -29, -69, 9, 41, 49, -54, 83, -33, 32, 18, -15, -76, -78, -67, -61, -1, -17, -73}},
            yaw = {switch = {-60, 60, 0, 123, 44, 37, -102, -41, 115, -8, -12, 77, 2, -46, 178, 135, 54, -32, 73, 136, 83, 175, 134, -166, 97, -132, 96, -173, 142, -140, -6, 1, -51, -92, 22, 49}, jitter = {-162, 109, -119, -143, 138, -141, -55, -67, 98, 122, -100, 41, -4, 134, 90, 28, 158, -97, 43, 169, -39, 136, -164, -115, 153, 66, 170, -103, -129, -120, -80, 180, 100, 97, -118, 10}, spin = {115, -76, 4, -48, -129, 42, -8, -153, 81, -109, 173, 65, -10, -47, 2, -79, -159, 139, -47, -159, -161, 97, -161, -4, -92, -37, -117, -33, 21, -40, -154, -2, -50, -75, 163, -29}, three = {-90, 0, 90, 107, 25, -76, -21, -179, 64, 21, 145, 29, -16, 133, -146, -126, -115, 14}},
            ticks = {22, 15, 16, 4, 9, 16, 19, 11, 13, 16, 8, 19, 29, 3, 28, 27, 5, 20, 20, 25, 13, 23, 2, 25, 17, 2, 17, 8, 26, 13, 16, 14}, confidence = {94, 63, 80, 93, 66, 11, 20, 97, 46, 75, 76, 21, 58, 99, 4, 81, 26, 99, 56, 61, 50, 7, 56, 25}, route = {11, 8, 5, 6, 7, 8, 5, 10, 7, 8, 1, 2, 11, 8, 9, 10, 7, 8, 5, 6},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Slowwalking", seed = 5844,
            pitch = {switch = {-89, 0, 89, -42, 85, -6, 88, 46, 3, 10, 45, -60, -2, -68, 71, 39, 44, 89, 36, 44, 5, 54, -57, 21, -47, -36, -51, -32}, jitter = {62, -51, 65, -21, -29, -8, -17, -34, -23, 30, -37, -20, 16, 1, 46, 82, 73, -42, -55, -63, -42, -2, 30, -45, 28, 85, 0, -9}, spin = {-3, 11, -70, 0, 36, -10, -59, -51, 14, -13, 60, 83, 34, -46, -42, -54, -77, -57, -83, -54, 27, 58, -62, 5, 40, -36, 51, 14}},
            yaw = {switch = {-60, 60, 0, -95, -167, -48, 159, 41, -119, 59, -34, 32, 48, -41, -133, -108, 88, -81, 58, 79, 139, 38, -70, -6, -145, 93, 36, 90, 21, 67, 174, 134, 162, 148, 137, 155}, jitter = {144, 133, 62, 0, -73, 135, -155, -45, -136, -172, -122, -4, 42, 139, 140, 146, 132, 155, -32, 112, 17, -1, -67, 105, -29, -10, 50, 160, 111, 87, 100, -48, -48, -24, -3, 116}, spin = {60, -52, -176, 95, 21, -43, -108, -71, -153, -42, 151, 20, 36, -42, -8, 39, 176, 30, -62, 145, -105, -40, -4, 156, 27, -173, 124, -131, -100, 107, 26, 131, 103, 165, -83, 77}, three = {-90, 0, 90, -171, 175, -161, -121, -157, -170, 88, 123, -16, 30, 138, -96, -68, -141, -95}},
            ticks = {8, 15, 23, 6, 8, 20, 15, 21, 12, 26, 16, 26, 18, 27, 14, 21, 24, 16, 17, 3, 9, 13, 20, 30, 12, 10, 18, 20, 11, 21, 12, 8}, confidence = {95, 52, 97, 2, 19, 56, 77, 70, 83, 76, 93, 74, 27, 12, 53, 82, 79, 12, 49, 2, 47, 24, 49, 6}, route = {12, 9, 6, 11, 4, 1, 2, 11, 8, 9, 2, 7, 4, 9, 10, 3, 4, 9, 6, 3},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Slowwalking", seed = 5957,
            pitch = {switch = {-89, 0, 89, 54, -28, 77, -84, -83, 17, 34, 18, 29, 86, 24, 43, -77, 63, 65, 37, 35, 47, 9, -41, -23, -62, -8, -46, 55}, jitter = {-18, 79, -38, -41, 37, 75, -10, 79, 54, 54, -64, 69, -75, -23, -45, -34, -87, 50, 9, 44, 0, -47, 46, 27, -50, 50, 5, -38}, spin = {-83, 78, 6, -20, -77, 73, -52, -1, -88, 11, 33, -7, 59, 46, -70, 9, -58, 35, -19, -63, -47, 13, -46, 77, 25, -8, 56, -15}},
            yaw = {switch = {-60, 60, 0, 48, -17, -133, 59, 63, 8, 126, -56, -13, 94, -36, -83, -50, 62, 171, 43, 22, -166, -99, 87, -147, 34, 17, -84, -68, -100, -147, -67, -94, 14, 27, -109, -100}, jitter = {89, 157, -178, 143, 77, 50, 106, 37, -9, -105, -144, 11, 88, 144, 130, -97, 106, 46, -47, 55, 73, -138, 90, -96, 90, -146, -10, 62, 50, -67, -141, 85, 165, -145, 172, -139}, spin = {5, 32, -55, -123, 171, -128, 93, -49, -26, 25, 129, -25, 82, -37, 42, 157, 150, -19, -77, 28, -109, -177, 93, 15, -155, 112, 64, 132, 140, -47, 146, -97, -45, 44, 32, -178}, three = {-90, 0, 90, -28, -36, 115, 140, -75, -43, 155, 41, -1, 76, 143, -46, 50, -167, -144}},
            ticks = {23, 23, 22, 29, 7, 24, 11, 10, 11, 7, 24, 4, 7, 22, 21, 7, 22, 20, 6, 10, 13, 3, 9, 6, 28, 26, 27, 3, 25, 29, 16, 23}, confidence = {96, 41, 66, 11, 72, 1, 34, 95, 72, 29, 10, 27, 48, 25, 50, 83, 32, 77, 42, 43, 44, 41, 42, 35}, route = {1, 6, 11, 4, 1, 6, 11, 8, 5, 10, 11, 4, 1, 10, 11, 8, 1, 2, 7, 4},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Slowwalking", seed = 6070,
            pitch = {switch = {-89, 0, 89, 34, 38, -82, -77, 30, -85, 58, -72, -61, -68, -63, -48, -77, 82, -22, -78, -37, -27, 27, -25, 49, 39, -43, 22, 26}, jitter = {81, -33, -78, 55, -76, -21, -3, -50, -48, 15, 88, 42, -50, 69, -73, 29, -68, -37, 73, 35, -74, 87, 62, -80, -65, 78, 73, 49}, spin = {16, -34, -34, -40, -11, -23, -45, -67, -11, 35, 6, 82, -32, 22, 81, 72, 24, 11, 45, -72, 58, -32, -30, 33, -53, -43, -55, -44}},
            yaw = {switch = {-60, 60, 0, -170, 133, 143, -41, 145, 135, -168, -138, 2, -161, -31, -93, 68, 36, 122, -32, -35, -110, 125, -117, 13, 153, -59, -144, -166, 140, 60, 113, 39, 167, -34, 6, 6}, jitter = {34, -180, 3, -75, -134, -35, 6, 59, 118, -38, -166, -34, 134, 149, 180, -39, 80, -3, -62, -62, 69, 86, -114, 64, -92, 139, -70, -96, -71, 140, 39, -143, 17, 155, -74, -33}, spin = {-50, 56, 126, 20, -40, 148, -7, 33, 101, 92, 107, -70, 128, -32, 92, -86, 124, -128, -92, -29, -53, 47, -111, 175, -36, -24, 4, 34, 19, 160, -35, 36, 168, -17, 147, -72}, three = {-90, 0, 90, 115, 54, 30, 40, -53, 84, -139, 19, -46, 122, 148, -56, 168, 168, 108}},
            ticks = {9, 23, 29, 2, 6, 28, 7, 20, 2, 17, 24, 11, 25, 17, 7, 30, 12, 16, 3, 17, 17, 22, 19, 19, 23, 5, 28, 7, 10, 8, 12, 9}, confidence = {97, 30, 83, 72, 25, 46, 91, 68, 9, 30, 27, 28, 69, 38, 47, 36, 85, 42, 35, 36, 41, 58, 87, 16}, route = {2, 7, 12, 9, 10, 11, 8, 9, 2, 3, 8, 1, 10, 11, 4, 1, 10, 3, 8, 1},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Slowwalking", seed = 6183,
            pitch = {switch = {-89, 0, 89, 14, -75, 1, -70, 80, -8, 82, 80, -88, -43, 29, -76, -14, -78, -46, -14, -46, 78, -18, -9, -58, 24, -15, -89, -3}, jitter = {1, 34, -2, 35, -10, 62, 4, 63, 29, 39, 61, -48, -25, -18, 78, 29, -49, -61, -42, 26, 31, 42, 78, 55, 36, 43, 78, 20}, spin = {-64, 33, 42, -60, 55, 60, -38, -17, 66, -4, -21, -8, -7, -65, -10, -44, 43, -76, 46, -81, -79, -77, -14, -74, -68, -15, -50, 43}},
            yaw = {switch = {-60, 60, 0, -27, -78, -2, -141, 167, -99, -101, -160, -43, -115, 34, -43, -175, 10, 13, -47, -152, -114, -12, 40, 173, -29, 166, 97, 97, 19, -94, -128, 172, 19, -155, 121, 172}, jitter = {-21, -156, 124, 68, 16, -120, -94, 141, -116, 29, 113, -79, -121, 154, -131, 79, 54, -112, -77, -119, 125, -51, 43, -77, 27, 3, 171, 167, 169, -74, 159, -10, 170, 34, 41, 133}, spin = {-105, 80, -114, 163, 110, 63, -107, 55, -133, 159, 85, -55, -127, -27, 82, -28, 98, 124, -107, -86, 3, -90, 46, -26, 143, -100, -116, -124, -102, 6, 85, 169, 20, -138, -99, 94}, three = {-90, 0, 90, -103, -157, -55, -60, 29, -150, -72, -3, -91, 168, 153, -6, -75, 142, 59}},
            ticks = {24, 23, 28, 4, 5, 3, 3, 9, 30, 27, 3, 26, 14, 12, 14, 24, 2, 20, 29, 16, 13, 12, 8, 24, 10, 21, 8, 19, 24, 16, 16, 24}, confidence = {98, 19, 52, 81, 78, 91, 48, 93, 46, 31, 44, 81, 90, 51, 96, 37, 38, 55, 28, 77, 90, 75, 80, 97}, route = {3, 8, 5, 6, 7, 4, 5, 6, 11, 4, 5, 10, 7, 12, 5, 10, 7, 8, 1, 10},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Slowwalking", seed = 6296,
            pitch = {switch = {-89, 0, 89, -6, -9, 84, 53, 14, 69, -73, 53, 1, -18, -58, 12, 49, -59, 46, 50, -55, -59, -63, 7, 77, -54, -50, -84, -32}, jitter = {-79, -78, -42, 15, 56, -34, 11, -66, -73, 63, -29, 41, 0, 74, -13, -87, -30, 31, -41, 17, 73, -3, -85, -52, 21, 71, -33, -9}, spin = {35, -16, 2, 36, -58, -36, -31, -83, -36, 20, -48, -35, 18, 27, -38, -44, 62, 16, -69, 26, 26, 57, 2, -2, 33, -50, 18, 14}},
            yaw = {switch = {-60, 60, 0, 116, 72, -87, 120, -112, 28, -34, 179, -88, -69, 39, -53, -57, -16, -36, -62, 152, -58, -149, -164, 32, 90, 90, 37, -61, -42, 113, 52, -56, -129, 85, -125, -83}, jitter = {-76, -72, -56, -150, 166, 156, 167, 163, 11, 96, 91, -64, -75, -142, -141, -164, 28, -161, -92, -176, -180, 173, -161, 83, -155, -73, 111, 69, 48, 133, -22, 123, 22, -87, 156, -122}, spin = {-160, 104, 67, -55, -101, -22, 154, 137, -6, -135, 3, -100, -81, -22, 132, 90, 72, 75, 179, -143, -1, 134, -158, -167, -99, 125, -176, 139, 138, -148, -96, -59, 173, 102, 16, -161}, three = {-90, 0, 90, 40, -7, 161, -160, 51, -83, -5, -25, -136, -87, 158, -16, -17, 176, -50}},
            ticks = {10, 23, 6, 6, 4, 7, 28, 19, 29, 8, 11, 4, 11, 7, 29, 18, 21, 16, 26, 23, 17, 2, 26, 29, 5, 29, 17, 2, 9, 16, 12, 10}, confidence = {99, 56, 69, 90, 31, 36, 5, 66, 83, 32, 13, 34, 11, 64, 93, 38, 91, 20, 73, 18, 87, 40, 73, 26}, route = {4, 9, 6, 11, 4, 9, 2, 7, 8, 5, 2, 3, 4, 1, 10, 3, 4, 1, 2, 7},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Slowwalking", seed = 6409,
            pitch = {switch = {-89, 0, 89, -26, -6, -12, 60, 64, -33, -49, 26, -89, 7, 34, -16, 49, -40, -41, -65, -64, 46, 71, -40, -30, -69, -22, -16, 55}, jitter = {20, -11, -82, -5, -57, 49, 18, 47, 4, 87, -56, -49, 25, -13, -41, -24, 52, 7, 23, -55, -1, -48, 47, 20, -57, 36, 35, -38}, spin = {-45, 51, -38, 16, 8, 47, -24, -33, 41, 44, 41, 54, 43, -60, 50, 19, 81, -8, -5, 17, -48, 12, 18, -46, 18, -22, 86, -15}},
            yaw = {switch = {-60, 60, 0, -162, -139, -172, 20, -90, 155, -27, 157, -133, -23, 44, -3, 1, -42, -145, -77, 95, -2, 75, -7, -169, -152, -46, -23, -159, -163, -41, 172, 137, 84, 24, -10, 23}, jitter = {-131, -48, 125, -7, -45, 71, 67, -116, 138, 163, 69, -109, -29, -137, -91, -46, 2, 91, -167, 128, 177, 36, -4, -58, -36, -149, -9, -89, -73, -21, 98, -105, -126, 153, -90, -16}, spin = {146, 128, -113, 88, 49, -107, 54, 159, 61, -68, -19, -145, -35, -17, 122, -153, 46, -34, 164, 101, 55, -3, -1, -7, 80, 49, 65, 41, 17, -1, 84, 74, 25, -19, 131, -55}, three = {-90, 0, 90, -178, 143, 76, 101, 133, 44, 62, -47, -121, -41, 163, 34, 101, 150, -159}},
            ticks = {25, 23, 13, 8, 3, 11, 24, 8, 28, 18, 19, 11, 29, 2, 15, 4, 11, 20, 15, 30, 21, 21, 15, 13, 21, 16, 18, 6, 23, 24, 16, 25}, confidence = {100, 45, 86, 99, 84, 81, 62, 91, 20, 33, 30, 35, 80, 77, 42, 39, 44, 33, 66, 59, 84, 57, 66, 7}, route = {5, 10, 7, 4, 1, 6, 11, 4, 5, 6, 3, 12, 9, 2, 11, 8, 1, 2, 3, 8},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Slowwalking", seed = 6522,
            pitch = {switch = {-89, 0, 89, -46, 60, 71, 67, -2, 44, -25, -1, 0, -84, -53, -44, -67, -21, -65, -64, 43, -28, 26, -24, 42, 32, -57, -11, 26}, jitter = {-60, -60, -6, -25, 9, -47, 25, -82, 81, -68, -83, -76, -66, 79, 47, -24, 71, -80, 87, -64, -75, 86, 63, -24, -72, 64, 40, 49}, spin = {54, -61, 38, -4, 74, -49, -17, 80, -61, 68, 14, -36, 68, 32, 22, 82, -79, 84, 59, 8, -6, -33, -29, 26, -60, -57, -88, -44}},
            yaw = {switch = {-60, 60, 0, -19, 11, 104, -80, -8, -79, 40, 135, -118, 23, 49, 47, 119, -68, 107, -152, 38, -6, -62, 150, 51, 27, -122, -143, 104, 77, 106, -9, -91, -124, -97, 105, 129}, jitter = {175, -24, -115, 76, 105, -14, -33, -94, -156, 170, 47, -154, 17, -132, -101, 12, -24, -18, 179, 11, -128, -101, 153, 102, 143, 76, -69, 174, 167, -175, -83, 88, 87, 92, 25, 90}, spin = {91, 152, 8, -130, -162, 169, -46, -120, -173, -1, -41, 171, 11, 48, 172, -95, 80, -83, 149, 44, 111, -140, 156, 153, -162, -27, 5, -57, -104, -155, -157, -94, -123, -80, -115, 51}, three = {-90, 0, 90, -35, -68, -9, 1, 155, 171, 129, -129, -166, 5, 168, 84, -142, 124, 153}},
            ticks = {11, 23, 12, 10, 2, 15, 20, 18, 27, 28, 27, 18, 18, 26, 22, 27, 30, 16, 12, 8, 17, 19, 4, 18, 16, 24, 27, 18, 8, 3, 12, 11}, confidence = {53, 34, 55, 8, 37, 26, 19, 64, 57, 34, 47, 88, 1, 90, 39, 92, 97, 98, 59, 52, 33, 74, 59, 36}, route = {6, 11, 12, 9, 10, 11, 8, 5, 2, 7, 12, 9, 6, 3, 12, 1, 10, 7, 4, 5},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Slowwalking", seed = 6635,
            pitch = {switch = {-89, 0, 89, -66, -53, -25, 74, 48, -58, -1, 88, -27, -59, 39, 44, -4, 61, 27, 0, 34, 77, -19, -8, -2, 17, -29, 57, -3}, jitter = {39, 7, -46, -45, 75, 36, 32, 31, -21, -44, 69, 13, -41, -8, 19, 39, -89, 12, -28, -73, -33, 41, 79, 48, 29, 29, -71, 20}, spin = {-89, 6, -2, -24, -39, 34, -10, -49, 16, -87, -13, 53, -23, -55, -6, 82, -60, 60, -56, -1, -80, -78, -13, -18, -75, -29, -20, 43}},
            yaw = {switch = {-60, 60, 0, 124, 161, 19, -180, 14, -12, 107, 53, -163, 129, 54, 37, -124, -94, 58, -167, -79, 50, 162, -114, -150, 146, 103, 158, 6, -44, -48, 111, 42, 89, 143, -141, -126}, jitter = {60, 0, 66, -142, -106, -99, -133, -12, -29, -124, 25, 162, 63, -127, -51, 130, -50, -67, 164, -46, -72, 123, -111, -99, -99, 0, -129, 76, 46, 32, 37, -140, -121, -29, 140, -165}, spin = {36, -125, -172, -47, -12, 84, -146, -98, -46, 66, -63, -175, 57, 53, -139, 23, 54, 169, 134, -13, 167, 84, -48, 12, 17, -163, -55, 146, 136, 52, 23, 39, 90, 160, 0, 157}, three = {-90, 0, 90, 108, 82, -94, -99, -124, -63, -165, -151, 150, 51, -128, 74, -84, 98, 44}},
            ticks = {26, 2, 19, 12, 30, 19, 16, 7, 26, 9, 27, 4, 7, 21, 8, 21, 20, 12, 9, 7, 21, 9, 22, 2, 3, 11, 28, 30, 22, 11, 16, 26}, confidence = {54, 23, 72, 17, 90, 71, 76, 89, 94, 35, 64, 41, 22, 3, 36, 93, 50, 11, 52, 93, 30, 91, 52, 17}, route = {7, 8, 1, 2, 7, 4, 5, 2, 11, 8, 9, 6, 3, 4, 5, 10, 3, 8, 9, 2},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Slowwalking", seed = 6748,
            pitch = {switch = {-89, 0, 89, -86, 13, 58, 81, -18, 19, 23, 61, 62, -34, -48, 16, 59, 80, 3, 64, 25, -60, -64, 8, 70, -61, -1, -54, 84}, jitter = {-41, 74, 30, -65, -38, -60, 39, 81, 56, -20, 42, -77, -16, 84, -72, -77, -70, -12, 36, -82, 72, -4, -84, 4, 14, 57, -3, -9}, spin = {10, 73, 74, -44, 27, -62, -3, 64, 30, -63, -40, 26, 2, 37, 82, -34, -41, -27, -55, -73, 25, 56, 3, 54, 26, -64, -15, 14}},
            yaw = {switch = {-60, 60, 0, -94, -50, -66, 81, 96, 115, 174, 31, 153, 175, 59, 87, -66, -120, -51, 179, -136, 106, 25, 43, 10, -36, 27, 38, -152, -165, 159, -70, 175, -59, 22, -26, -20}, jitter = {5, 24, -174, 1, 44, 177, 128, 10, 98, -57, -57, 177, 169, -122, -61, -113, -16, -176, 149, -103, -76, -14, 46, 121, 80, -136, 112, -22, -75, 179, -144, -7, 92, -150, -106, -59}, spin = {-19, -101, -51, 96, 138, -1, 115, -16, 81, 73, -85, 141, 103, 58, -149, 141, 28, 60, 59, -70, 163, 7, 49, 172, 136, 122, -175, 48, 15, -102, 143, 172, -118, 39, 115, -98}, three = {-90, 0, 90, -170, -129, -179, 162, -102, 64, -98, -173, 105, 97, -123, 124, 34, 72, -5}},
            ticks = {12, 2, 18, 14, 29, 23, 12, 17, 25, 19, 6, 11, 25, 24, 15, 7, 10, 16, 6, 14, 25, 28, 11, 7, 19, 19, 8, 13, 7, 11, 12, 20}, confidence = {55, 12, 41, 26, 43, 16, 33, 62, 31, 36, 81, 94, 43, 16, 85, 94, 3, 76, 97, 34, 27, 8, 45, 98}, route = {8, 9, 6, 7, 4, 9, 6, 3, 8, 9, 6, 11, 12, 5, 6, 3, 12, 1, 10, 11},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Slowwalking", seed = 6861,
            pitch = {switch = {-89, 0, 89, 10, 79, -38, 88, 32, -83, 47, 34, -28, -9, 44, -75, 59, -80, -84, -51, 16, 45, 70, 24, 26, -76, -36, -49, 55}, jitter = {58, -38, -10, -85, 28, 23, 46, 15, 70, 4, -48, 75, 9, -3, 79, -14, -51, 80, 37, 25, -2, -49, -68, 76, -64, 22, 2, 78}, spin = {-70, 24, 34, -64, -86, 21, 4, -65, -72, -39, -67, -64, 27, -50, 54, 29, -22, 65, 9, -82, -49, 11, 19, -53, 11, -36, 53, -15}},
            yaw = {switch = {-60, 60, 0, 49, 100, -151, -19, 118, -119, -120, 9, 108, -140, 64, 77, 52, -146, -100, 164, 168, 102, -112, -161, -131, 83, -109, -22, 111, 75, 5, 50, -53, 154, -39, 149, 86}, jitter = {-50, 48, 7, 144, -167, 92, 28, 92, -136, 10, -79, 132, -146, -117, -11, -55, -42, 136, 74, -160, -20, -91, -158, -80, -162, 149, 52, -180, 165, 25, -24, 126, -56, 150, 9, 47}, spin = {-74, -77, 130, -122, -73, -86, 15, 6, -153, 140, -107, 96, -152, 63, -99, -102, 2, 11, 44, 174, -142, -130, -155, 31, -46, -14, 126, -50, -106, 45, -38, -56, 95, -22, -71, 8}, three = {-90, 0, 90, -27, 21, 97, 62, -20, -170, -91, 166, 120, -158, -118, 114, 152, 46, -114}},
            ticks = {27, 2, 25, 8, 28, 27, 8, 6, 24, 29, 14, 18, 14, 19, 30, 30, 29, 12, 3, 21, 29, 18, 21, 12, 14, 6, 17, 17, 21, 19, 16, 6}, confidence = {56, 1, 58, 35, 96, 61, 90, 87, 68, 37, 50, 95, 64, 77, 82, 47, 4, 41, 90, 75, 76, 25, 90, 27}, route = {9, 10, 7, 12, 1, 2, 3, 12, 5, 10, 3, 8, 9, 6, 11, 8, 9, 2, 11, 12},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Slowwalking", seed = 6974,
            pitch = {switch = {-89, 0, 89, -10, -34, 45, -84, -34, -6, 71, 7, 61, 16, -43, 76, -57, -61, 71, -50, -56, -29, 25, 40, -81, 25, -8, 19, 26}, jitter = {-22, 29, 66, 11, -85, -73, 53, 65, -32, 28, -75, -15, 34, 89, 51, -14, -32, 56, -78, 16, 40, 85, -52, -31, -79, 50, 70, 49}, spin = {29, -88, -69, -84, -20, -75, 11, 48, 5, -15, 22, 25, 52, 42, -37, -87, -3, 41, 73, 88, -7, -34, 35, 82, -67, -71, -58, 72}},
            yaw = {switch = {-60, 60, 0, -169, -111, 125, -119, -161, 8, -53, -13, 123, -94, 69, 127, 170, -112, 152, 149, 111, 158, 172, -4, 29, -99, 176, -82, 13, -46, 152, -131, 80, -54, -160, -97, -169}, jitter = {-105, 132, 128, -74, -17, 7, -72, 114, -9, 77, -101, 87, -100, -112, 39, 63, -68, 27, 59, 84, 36, 133, -1, 140, 17, 13, -68, 83, 44, -129, 156, -102, 157, 29, 124, 153}, spin = {-129, -53, -110, 21, 77, -171, -85, 88, -26, -154, 172, 111, -106, 68, -109, -44, -24, -98, 29, 117, -86, 94, 2, -170, 73, -90, 6, 153, 134, -109, 82, 77, -53, -143, 44, 114}, three = {-90, 0, 90, 116, 171, 12, -38, 2, -43, -24, 144, 75, -112, -113, 164, -91, 20, 138}},
            ticks = {13, 2, 24, 10, 27, 2, 4, 16, 23, 2, 22, 25, 11, 14, 16, 24, 19, 16, 21, 28, 25, 8, 10, 25, 30, 14, 18, 29, 6, 27, 12, 21}, confidence = {57, 38, 27, 96, 49, 6, 47, 60, 5, 38, 67, 48, 33, 90, 31, 48, 57, 54, 83, 68, 73, 42, 83, 8}, route = {10, 11, 12, 5, 10, 7, 12, 1, 6, 11, 4, 5, 6, 3, 12, 5, 6, 7, 12, 9},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Slowwalking", seed = 7087,
            pitch = {switch = {-89, 0, 89, -30, 32, -51, -77, 16, 8, 32, -20, 34, -75, 49, 48, 6, -42, -16, 14, -65, 13, -20, 56, -9, 10, -43, 24, -3}, jitter = {77, -83, 26, -9, -19, 10, 60, -1, 45, 52, 77, 74, 59, 2, -40, 49, -13, -31, -14, 7, -34, 40, -36, -75, 22, 78, 75, 20}, spin = {-51, -21, 70, 12, 46, 8, 18, -81, 82, 9, -5, -65, 77, -45, -65, -87, 16, -46, -42, 79, -81, -79, 51, -25, -82, -43, -53, 43}},
            yaw = {switch = {-60, 60, 0, -26, 39, 40, 142, -139, 135, 14, -35, 78, -48, 74, 177, -73, -138, 43, 74, -6, -147, 35, 153, -112, 20, 40, 159, -145, -167, -2, -11, -148, 159, 80, 18, -3}, jitter = {-160, 156, -52, 69, 133, -78, -172, -165, 118, 144, -123, 42, -54, -107, 29, -180, -94, -22, 44, 27, 32, -4, 156, -61, 136, -63, -128, -15, -77, 78, -25, 31, -51, -92, -122, -42}, spin = {177, -29, 71, 164, -134, 105, 176, 110, 101, -87, 150, 66, -60, 73, -59, 74, -50, -147, 14, 60, -90, -43, 159, -10, -109, 135, -54, 55, 13, 98, -99, -151, 100, 97, 159, -81}, three = {-90, 0, 90, -102, -40, -73, -138, 84, 84, 43, 62, 30, -66, -108, -147, -33, -6, 89}},
            ticks = {28, 2, 2, 12, 18, 6, 29, 5, 22, 12, 30, 11, 29, 9, 23, 18, 17, 12, 18, 27, 29, 27, 28, 30, 25, 30, 27, 12, 20, 6, 16, 7}, confidence = {58, 27, 44, 5, 2, 51, 4, 85, 94, 39, 84, 1, 54, 3, 28, 49, 10, 19, 76, 9, 70, 59, 76, 37}, route = {11, 12, 1, 2, 7, 12, 9, 10, 3, 12, 1, 10, 11, 4, 1, 10, 3, 12, 5, 6},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Slowwalking", seed = 7200,
            pitch = {switch = {-89, 0, 89, -50, -81, 32, -70, -50, 85, 56, 69, -56, -50, -38, -43, 69, -23, 76, 78, -74, -61, -65, 9, -53, -68, -15, -87, 84}, jitter = {-3, 47, -14, -29, 47, -86, 67, 49, -57, 76, 50, -16, -32, -85, -68, -67, 6, -55, 50, -2, 71, -5, -20, -3, 7, 43, -36, -9}, spin = {48, 46, 30, -8, -67, -88, 25, 32, -20, 33, -32, 87, -14, 47, 86, -24, -81, -70, -41, 7, 24, -61, 67, 47, 19, -78, 15, 14}},
            yaw = {switch = {-60, 60, 0, 57, -172, -45, 42, -57, -99, 81, -117, 33, -2, 79, 167, -15, -164, -6, 59, -63, -151, -102, -51, 48, -162, -36, 99, 118, 73, -156, 169, -15, 11, 19, 133, 103}, jitter = {146, 180, 129, -149, -78, -163, 29, -143, -116, -150, -145, 57, -8, -102, 79, -62, -120, -131, 29, -30, 88, -141, -48, 99, -46, 162, 173, -113, 163, -136, 95, 164, 162, 148, -7, 64}, spin = {122, -5, -109, -54, 16, 20, 76, -169, -133, -20, 128, 21, -14, 78, -69, -169, -76, 105, -61, 3, -34, -180, -45, -151, 10, 59, -114, -43, -108, -56, 21, -18, -48, -24, -87, 25}, three = {-90, 0, 90, 41, 110, -158, 123, 106, -150, 110, 40, -15, -20, -103, -157, 85, -32, -20}},
            ticks = {14, 2, 9, 14, 17, 10, 25, 15, 13, 22, 30, 18, 18, 4, 9, 4, 7, 8, 15, 5, 4, 17, 17, 14, 12, 17, 28, 16, 5, 14, 12, 22}, confidence = {59, 16, 61, 14, 55, 96, 61, 58, 31, 92, 1, 54, 75, 16, 77, 50, 63, 32, 69, 50, 19, 76, 69, 18}, route = {12, 1, 2, 7, 4, 5, 6, 11, 12, 1, 10, 7, 8, 5, 6, 3, 12, 1, 6, 3},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Slowwalking", seed = 7313,
            pitch = {switch = {-89, 0, 89, -70, -15, -64, -63, 0, -17, 80, 42, 33, -25, 54, -71, 69, -4, 52, -37, -83, 44, 69, 25, 19, 33, -50, -19, 55}, jitter = {-83, -65, 62, -49, -66, -66, 74, -17, 20, 37, 23, -43, -7, 7, 20, -4, 25, 37, 51, -74, -66, 13, -67, 69, -71, 71, 32, 78}, spin = {-32, -66, -73, -28, -1, -5, 32, 82, 57, 57, -59, -3, 11, -40, -5, 39, -62, 22, 23, -2, 66, 73, 20, 3, 4, -50, 20, -15}},
            yaw = {switch = {-60, 60, 0, -161, -22, -130, -58, -35, 28, 148, -139, -12, 104, 84, -144, 103, 171, -115, 44, -120, -95, 122, 106, -153, -43, -172, -21, 20, -48, 51, -72, 178, -137, -102, -113, -152}, jitter = {91, -157, -111, -66, 72, 113, -71, -61, 11, -83, 134, 12, 98, -97, 69, -4, -146, 121, 14, -87, 144, 83, 109, -42, 73, 86, 53, 90, 42, 71, -86, -4, 14, 87, 108, 170}, spin = {67, 79, 12, 89, 166, -65, -24, -147, -6, 47, 106, -24, 32, 83, -19, -51, -102, 56, -76, -114, 22, 44, 112, 9, -172, -77, 127, -141, 132, 151, -160, 115, 165, -85, 28, 131}, three = {-90, 0, 90, -177, -101, 118, 23, -173, -83, 177, 18, 0, 26, -98, -107, -158, -58, -69}},
            ticks = {21, 10, 8, 16, 16, 14, 21, 4, 12, 3, 9, 25, 7, 28, 16, 27, 26, 12, 12, 12, 29, 7, 6, 19, 7, 25, 8, 28, 19, 14, 16, 8}, confidence = {60, 5, 30, 23, 8, 41, 18, 83, 68, 93, 18, 55, 96, 29, 74, 3, 16, 97, 14, 91, 16, 93, 62, 99}, route = {5, 10, 7, 12, 1, 10, 3, 8, 9, 6, 7, 4, 5, 6, 7, 8, 9, 6, 7, 4},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Slowwalking", seed = 7426,
            pitch = {switch = {-89, 0, 89, 89, 51, 19, -56, -66, 60, -75, 15, -57, 0, -33, 17, -47, 15, -35, 27, 24, 86, 87, 41, -88, 18, -22, -14, 26}, jitter = {16, 2, 22, -69, -63, 17, 81, 33, -82, 61, -67, 46, 18, -80, -8, -4, 44, -50, -64, -83, 39, -32, -51, 25, -86, 36, 37, 49}, spin = {67, 1, 66, -48, 65, 78, 39, 16, -45, 18, -86, 86, 36, 52, -33, -77, -43, -65, 87, -11, -8, 28, 36, 75, -74, -22, 88, 72}},
            yaw = {switch = {-60, 60, 0, -18, 128, 146, -158, 47, 155, -146, -161, 3, 150, 89, -154, -140, 145, -164, 29, -177, -39, -15, -158, 67, 136, 113, -81, -78, -169, -103, 108, -50, 16, 138, 2, -46}, jitter = {36, -133, 70, 77, -139, -32, -171, -39, 138, -16, 112, -33, 144, -92, 119, 114, -172, 72, -61, 157, -161, -54, -155, 118, -169, -50, -7, -8, -79, -83, 34, 129, -134, -34, -138, -85}, spin = {-48, 103, -168, 172, -45, -150, -124, -65, 61, 114, 84, -9, 138, 88, 31, 7, -128, -53, -91, -171, 18, -93, -92, 169, -53, -153, 67, 62, 11, -63, -40, -53, 17, 155, 143, -124}, three = {-90, 0, 90, -34, 49, 33, -77, -151, 44, -117, -4, -45, 132, -93, -117, -40, -24, -178}},
            ticks = {7, 10, 15, 18, 15, 18, 17, 14, 11, 13, 17, 3, 25, 23, 2, 21, 16, 8, 30, 19, 4, 26, 24, 24, 23, 12, 17, 11, 4, 22, 12, 23}, confidence = {61, 94, 47, 32, 61, 86, 75, 56, 5, 94, 87, 8, 17, 42, 71, 4, 69, 62, 7, 84, 13, 10, 55, 28}, route = {6, 11, 8, 5, 10, 3, 12, 9, 6, 7, 4, 1, 2, 7, 12, 5, 6, 7, 8, 1},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Slowwalking", seed = 7539,
            pitch = {switch = {-89, 0, 89, 69, -62, -77, -49, -16, -42, -51, -12, -84, 25, 59, -11, 16, 34, -59, 28, 15, 12, 42, 57, 47, -60, -57, 54, -66}, jitter = {52, 69, -81, -89, 3, -79, 88, -33, -5, 85, 85, -44, 43, 12, -36, 59, -53, -74, 0, 87, -35, -77, -35, -82, 15, 64, -74, 20}, spin = {-13, -48, -37, -68, -48, -18, 46, 66, 32, 42, 3, 59, 61, -35, 55, -77, -24, -89, -28, -20, -82, -17, 52, 31, -89, -57, -23, 43}},
            yaw = {switch = {-60, 60, 0, 125, -83, 61, 103, 69, -79, -79, 178, -42, -165, 94, -104, -22, 119, 88, -46, 67, -43, -152, -1, -134, -106, 37, -141, 125, 71, 44, -133, 83, -132, 17, 117, 60}, jitter = {-19, -49, -170, -141, 11, -117, 90, 43, -156, 51, 90, -78, -171, -87, 169, -129, 163, -37, -76, 100, -165, 170, 2, -83, 10, -126, -67, -106, 161, 124, -147, -99, 19, -155, -23, 21}, spin = {-103, 127, -47, -46, 105, 126, 137, -43, -173, -180, 2, -54, -177, 93, 21, 125, -154, -162, -106, 133, 74, 131, 5, 28, 126, 72, -53, -36, -110, 144, 140, 80, 170, 34, -103, -18}, three = {-90, 0, 90, 49, -162, -52, -177, -69, 171, -50, -26, -90, 178, -88, -67, 18, -50, 134}},
            ticks = {22, 10, 14, 20, 14, 14, 13, 3, 10, 23, 25, 18, 22, 18, 17, 15, 6, 12, 27, 18, 8, 16, 13, 8, 18, 20, 18, 23, 26, 30, 16, 17}, confidence = {62, 83, 16, 41, 14, 31, 32, 81, 42, 95, 4, 61, 86, 55, 20, 5, 22, 75, 100, 25, 62, 27, 48, 9}, route = {7, 12, 1, 10, 7, 8, 9, 6, 3, 8, 5, 6, 11, 8, 1, 10, 3, 12, 9, 10},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Slowwalking", seed = 7652,
            pitch = {switch = {-89, 0, 89, 49, 4, 6, -42, -82, 35, -27, -39, 5, -66, 35, -39, 79, 53, 33, -87, 6, -62, -3, 73, -60, -75, -29, 59, 84}, jitter = {-28, -43, 58, 70, 69, 4, -84, 17, 72, -70, 58, 45, 68, -75, 52, -57, -34, 18, 64, 78, 70, 57, -19, 53, 0, 29, -69, -72}, spin = {86, 19, -77, -88, 18, 65, 53, -63, -70, 66, -24, -31, 86, 57, 27, -14, -5, 3, -27, 87, -40, -62, 68, -76, 12, -29, -18, 14}},
            yaw = {switch = {-60, 60, 0, -93, 67, -24, 3, 151, 48, -72, 156, -87, -119, 99, -54, 36, 93, -21, -61, 10, 13, 72, 156, 26, 73, -99, 100, 27, -50, -110, 47, -145, 81, -44, -129, 166}, jitter = {-74, -25, 11, 2, 161, 159, -10, 65, -29, 118, 68, -63, -125, -82, 159, -11, 137, -86, -91, 43, -109, 33, 159, 137, 129, 99, 174, 97, 40, -90, -27, 34, -129, 145, 92, 127}, spin = {-158, 151, 134, 97, -106, 41, 37, 39, -46, -113, -20, -99, -131, 98, 71, -118, -120, 150, -121, 76, 130, -6, 162, -173, -116, -4, -113, -134, 130, -10, -101, -148, 22, -27, 12, 88}, three = {-90, 0, 90, -169, -12, -137, 84, -47, -63, 17, -108, -75, -137, -83, -17, 136, -76, 25}},
            ticks = {8, 10, 21, 14, 13, 18, 9, 13, 9, 4, 4, 25, 11, 13, 24, 30, 25, 8, 24, 25, 4, 6, 23, 13, 5, 7, 27, 27, 11, 9, 12, 3}, confidence = {63, 20, 33, 50, 67, 76, 89, 54, 79, 96, 21, 14, 7, 68, 17, 6, 75, 40, 93, 66, 59, 44, 41, 90}, route = {8, 1, 2, 3, 4, 1, 6, 7, 12, 9, 2, 3, 4, 9, 6, 3, 12, 5, 2, 7},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Crouch"] = {
        [1] = {
            id = 1, state = "Crouch", seed = 5158,
            pitch = {switch = {-89, 0, 89, 26, -62, 39, 87, 8, 24, 31, 84, 24, 62, -65, 38, -30, 46, 5, 65, 69, -60, -40, 46, -52, 0, 48, 38, 74}, jitter = {-55, 19, 79, 47, 66, 37, 45, -72, 61, -12, 2, 64, 80, 67, 13, 76, -41, -10, 37, -38, 72, 20, -46, -2, 75, -73, 89, -82}, spin = {-4, 18, -56, -48, -48, -81, 3, -89, -81, -55, -80, -12, -81, 20, -12, -60, -12, -25, 9, 34, 25, 80, 41, 48, 87, 48, -39, -59}},
            yaw = {switch = {-60, 60, 0, 92, -74, -99, 142, -124, 97, 1, 20, -71, -180, -7, -151, -20, 73, -111, -94, 36, -64, -31, 107, 131, 18, 48, -16, 58, -33, -11, 167, 70, -158, 24, -34, -169}, jitter = {-177, 86, -83, -174, 20, 84, -172, 151, 80, 131, -68, -107, 175, 113, 122, -127, 117, 125, 177, 9, 115, -10, 110, -179, 134, -115, -2, 128, 57, 9, 93, -112, -7, -148, -174, 153}, spin = {160, -39, 40, -79, 114, -34, 176, 125, 63, -40, -156, -83, 169, -68, 34, -174, -140, 0, 147, 42, -7, -49, 113, -68, -171, 143, 72, -163, 147, 89, 19, 67, -157, 41, 107, 114}, three = {-90, 0, 90, 16, -153, 149, -138, 39, -14, 90, 117, -119, 163, 112, -114, 80, -96, -65}},
            ticks = {27, 12, 6, 27, 6, 11, 15, 28, 3, 11, 12, 29, 3, 21, 22, 4, 30, 10, 3, 27, 4, 26, 29, 30, 4, 27, 28, 18, 23, 24, 14, 28}, confidence = {21, 26, 19, 44, 29, 22, 87, 88, 65, 26, 15, 100, 1, 82, 23, 84, 69, 46, 83, 8, 9, 50, 15, 44}, route = {10, 7, 12, 5, 2, 11, 4, 1, 2, 3, 12, 5, 2, 7, 12, 5, 6, 3, 8, 9},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Crouch", seed = 5271,
            pitch = {switch = {-89, 0, 89, 6, 4, -57, -85, 58, -78, 55, -6, -66, 87, 27, 10, 33, -51, -82, -50, 60, 45, -85, 62, 20, -15, 13, 43, 45}, jitter = {44, 86, 39, 27, -47, -59, 52, 41, -41, 12, -25, -26, -74, -20, -15, 76, -22, 82, -78, -47, -2, -25, -30, 70, -3, -45, -85, 68}, spin = {-84, 85, 83, 48, 18, 2, 10, -39, -4, -31, 72, 77, -56, -67, 76, 3, 7, 67, 73, 25, 67, 35, 57, 4, 72, 13, -34, -88}},
            yaw = {switch = {-60, 60, 0, -126, 76, 177, 42, -42, -137, 68, -62, -116, -134, -2, -101, 98, 47, -160, -169, -81, -68, -108, -157, -70, -164, -28, -136, -40, -154, -165, -14, -158, 55, -97, 81, -63}, jitter = {129, 110, 98, -31, 170, -1, 89, -128, -154, -163, -90, -92, -140, 178, 172, -9, 91, 76, 162, -48, 171, -147, -154, 41, -108, 170, -62, 30, -64, -145, -88, 21, -155, 92, -59, -102}, spin = {105, -15, -140, 64, -97, -119, 76, 147, 130, 27, -178, -128, -146, -63, 24, -116, -166, -49, 132, -15, 49, 175, -91, 92, 8, 7, 12, 100, 26, -65, -162, -161, -4, -80, -139, -141}, three = {-90, 0, 90, 159, -3, 64, 123, 121, 113, 157, 95, -104, -152, 117, -64, -163, -122, -174}},
            ticks = {13, 20, 13, 29, 26, 15, 11, 9, 2, 21, 20, 7, 29, 16, 29, 27, 20, 6, 29, 26, 29, 16, 18, 14, 20, 6, 8, 30, 8, 24, 18, 22}, confidence = {22, 15, 36, 53, 82, 67, 44, 13, 2, 27, 32, 53, 70, 95, 72, 85, 22, 11, 76, 49, 58, 67, 8, 25}, route = {11, 4, 1, 2, 11, 4, 1, 10, 11, 4, 9, 2, 11, 8, 1, 2, 11, 8, 9, 6},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Crouch", seed = 5384,
            pitch = {switch = {-89, 0, 89, -14, 70, 26, -78, -8, -1, 79, -33, 23, -4, -60, -81, -83, -32, 73, 14, 51, -29, 49, 78, -87, 86, 41, -68, -47}, jitter = {-36, -26, -1, 7, 19, 24, 59, -88, 36, 36, -52, -53, -49, 72, 73, -40, -3, 58, -14, -56, 40, -70, -14, 26, -18, -80, -17, 39}, spin = {15, -27, 43, 28, 84, 85, 17, 74, 73, -7, 45, -13, -31, 25, 48, 3, 26, 43, 74, -47, -7, -10, 73, 76, -6, 41, 34, 62}},
            yaw = {switch = {-60, 60, 0, -43, -135, 92, -58, -20, -10, 135, -84, -101, -88, 3, -111, -145, 21, 92, 177, -138, -12, 116, 0, 150, -45, -164, 165, 163, 86, 42, 106, -25, -93, -158, -165, 43}, jitter = {74, 134, -82, 112, -41, -86, -71, -106, -87, -96, -172, -137, -94, -178, 162, 109, 125, -33, 147, -105, -134, 77, 3, -160, 71, 34, -122, -68, 176, 62, 32, 154, 58, -29, 56, 4}, spin = {50, 9, 41, -154, 53, 157, -24, -132, -104, 34, 161, -173, -100, 2, 74, 2, 169, -158, 117, -72, 105, 38, 6, -109, 127, -69, -48, 2, -95, 82, -42, -28, -152, 160, -24, -35}, three = {-90, 0, 90, -59, 147, -21, 23, 143, -121, -137, 73, -149, -106, 122, -74, -105, -148, 78}},
            ticks = {28, 20, 20, 2, 25, 19, 7, 27, 30, 2, 20, 14, 18, 11, 15, 21, 10, 10, 26, 4, 4, 6, 7, 19, 15, 22, 9, 5, 22, 3, 14, 8}, confidence = {23, 4, 53, 62, 35, 12, 1, 86, 39, 28, 49, 54, 91, 8, 69, 86, 75, 24, 69, 90, 55, 84, 1, 54}, route = {12, 5, 6, 7, 8, 9, 10, 11, 8, 5, 6, 11, 4, 9, 6, 7, 8, 9, 2, 3},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Crouch", seed = 5497,
            pitch = {switch = {-89, 0, 89, -34, -43, -70, -71, 42, 76, -76, -60, -67, 21, 32, 70, -20, -13, -14, 78, 42, 13, 4, -85, 48, 71, 6, 0, -76}, jitter = {63, 41, 75, -13, 85, -72, 66, 25, -66, 60, 37, 36, 39, -15, 45, 23, 16, -29, -13, 51, -34, 64, 2, -81, 83, -52, -12, -53}, spin = {-65, -76, -60, 8, -29, -11, 24, -55, -29, 17, 18, 76, 57, -62, -43, 66, 45, -44, -41, -56, -81, 8, 89, 32, -21, 6, 39, 33}},
            yaw = {switch = {-60, 60, 0, 100, 15, 7, -158, 62, 117, -159, -106, -146, -42, 8, -61, -87, -5, -17, 162, 166, 44, -21, 157, -51, 134, 121, 45, 65, -35, -172, -75, 108, 60, 82, -50, 149}, jitter = {19, -143, 39, -166, 109, -171, -171, -24, 40, -29, 167, 179, -48, -173, -149, -134, 99, -82, 132, -162, -138, -60, 160, 0, -171, -42, 119, 135, 55, -92, -149, -74, -90, -90, 171, 110}, spin = {-5, 33, 162, -11, -158, 72, -124, -110, 23, 101, 139, -158, -54, 7, 64, 120, 143, 154, 42, 172, 101, -99, 163, 111, -55, 156, -168, -96, 145, -72, 138, 105, 61, 99, 91, 71}, three = {-90, 0, 90, 84, -64, -106, -77, -136, 6, -130, 51, 167, -60, 127, -24, 13, -174, 29}},
            ticks = {14, 20, 19, 4, 24, 23, 3, 8, 29, 12, 28, 29, 7, 6, 30, 7, 29, 6, 23, 11, 8, 25, 17, 3, 2, 30, 18, 17, 7, 11, 18, 23}, confidence = {24, 93, 22, 71, 88, 57, 58, 11, 76, 29, 18, 7, 12, 21, 18, 87, 76, 89, 14, 31, 52, 1, 94, 35}, route = {1, 6, 7, 12, 5, 2, 7, 8, 5, 6, 3, 8, 1, 10, 7, 12, 5, 2, 3, 4},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Crouch", seed = 5610,
            pitch = {switch = {-89, 0, 89, -54, 23, 13, -64, -24, -26, -52, -87, 85, 46, -55, 42, -20, 6, 78, -37, -30, -61, -41, -69, -59, -7, 34, 5, 74}, jitter = {-17, -71, 35, -33, 88, 11, 73, 75, 11, 84, 10, -54, 64, 77, -46, 86, 35, 63, 51, 42, 71, 82, 18, 54, 68, -87, 56, -82}, spin = {34, -9, 79, -12, 37, 72, 31, 58, 48, 41, -72, 49, 82, 30, -71, -50, 64, -68, 23, -65, 24, -37, -74, -75, 80, 34, -72, -59}},
            yaw = {switch = {-60, 60, 0, -118, 165, -78, 103, 84, -177, -92, -128, 170, 64, 13, -11, 31, 29, -66, 147, 109, 40, -158, -47, 109, -108, -15, -15, -33, -156, 35, 45, -120, -88, -39, 65, -106}, jitter = {-36, -119, -141, -23, -102, 105, 90, -2, 167, 38, 145, 134, 58, -168, -159, -76, 73, 170, 57, 82, -82, 164, -44, -141, 8, -118, 59, 37, -66, 55, -29, 59, 63, 150, -75, -145}, spin = {-60, 57, -18, 72, -8, -13, 137, -28, 150, 168, 57, 158, -8, 12, 114, -123, 117, 45, 27, 115, 157, 125, -41, -90, 64, 80, 133, 107, 24, 135, -103, -123, -147, -22, -155, 177}, three = {-90, 0, 90, -134, 86, 170, -177, -114, 133, -63, 29, 122, -14, -169, 26, 131, 161, -80}},
            ticks = {29, 20, 26, 6, 23, 27, 28, 18, 28, 22, 7, 7, 25, 30, 8, 30, 19, 2, 12, 18, 12, 15, 6, 8, 26, 17, 27, 29, 21, 19, 14, 9}, confidence = {25, 30, 39, 80, 41, 2, 15, 84, 13, 30, 35, 60, 33, 34, 15, 40, 29, 2, 7, 24, 1, 18, 39, 16}, route = {2, 7, 8, 5, 2, 7, 4, 9, 2, 7, 12, 1, 10, 11, 8, 5, 2, 3, 4, 1},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Crouch", seed = 5723,
            pitch = {switch = {-89, 0, 89, -74, 89, -83, -57, 26, 51, -28, 65, -5, 71, 37, -49, 43, 25, 54, -36, -39, 44, -23, -53, 76, -22, -1, 73, -18}, jitter = {82, -4, -68, -53, -25, -85, 80, 9, 88, -71, -17, 35, 89, -10, -74, 86, 54, 39, -64, 33, -66, 37, 34, -53, -10, -59, -55, 68}, spin = {-46, 58, -24, -32, -76, -24, 38, -71, 62, 65, 80, -41, -72, -57, 80, 13, 83, 24, 87, -74, 66, -82, -58, -3, 65, -1, -4, -88}},
            yaw = {switch = {-60, 60, 0, 25, -46, -163, 3, 106, -50, -25, -150, 125, 110, 18, -21, 149, 3, -175, 72, -8, 96, 66, 110, -32, 71, -91, -75, 170, 84, -119, -136, 13, 125, -160, 180, 0}, jitter = {-91, -95, -20, 120, 48, 20, -10, 80, -67, 105, 123, 149, 104, -163, -109, 42, 47, 61, 42, 25, -26, 27, 113, 19, 127, 107, -61, -61, 174, -99, 151, -169, -85, 29, 40, -39}, spin = {-115, 81, 103, -146, 142, -98, 37, -6, -84, -126, 35, 113, 98, 17, 164, -65, 91, -4, 12, 58, -148, -12, 116, 130, -118, -56, 13, 9, -97, -19, 77, 10, 66, -143, -40, -78}, three = {-90, 0, 90, -51, -125, 85, 84, -32, -101, 4, -53, 137, 92, -164, 16, -112, 135, -129}},
            ticks = {15, 20, 25, 8, 22, 2, 24, 7, 27, 24, 15, 14, 14, 4, 23, 24, 17, 6, 9, 17, 8, 5, 24, 13, 13, 25, 28, 12, 6, 19, 18, 24}, confidence = {26, 19, 8, 89, 94, 47, 72, 9, 50, 31, 52, 13, 54, 47, 12, 41, 82, 67, 100, 65, 98, 35, 32, 45}, route = {3, 8, 1, 10, 11, 12, 1, 6, 11, 8, 1, 10, 7, 12, 1, 2, 11, 8, 5, 10},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Crouch", seed = 5836,
            pitch = {switch = {-89, 0, 89, 22, -24, 0, -50, -40, -51, -67, 38, 84, -83, -50, -77, -73, 44, -33, 28, -48, 86, -68, 79, -31, 79, 27, 78, -47}, jitter = {2, -53, 71, -73, 41, -2, 87, 59, -77, -47, -44, 8, -65, 82, 14, -30, 73, -48, 0, 24, 39, -8, 50, 19, -25, 85, -50, 39}, spin = {53, -54, -64, -52, -10, -4, 45, 42, -40, 89, 53, 48, -47, 35, -11, 13, -14, -63, -28, 33, -8, 52, -42, -47, -13, 27, 1, 62}},
            yaw = {switch = {-60, 60, 0, 168, 104, 113, -97, -173, 77, 42, 129, 140, 156, 23, 29, -94, -23, 137, 57, -65, 152, -71, -94, 128, -171, 134, 166, 72, -37, 88, -16, -155, -23, 140, -66, 106}, jitter = {-146, -71, 161, -98, -163, -65, -110, 102, 60, 172, 101, 104, 150, -158, -119, 160, 21, 12, 27, -32, 30, -110, -91, -122, -55, 31, -121, 142, 53, 108, -90, 24, 128, -32, -146, 67}, spin = {-170, 165, -77, -3, -69, 178, -63, 76, 43, -59, 13, 68, 144, 22, 154, 53, 65, -113, -3, 1, -152, -149, -88, -71, 1, -132, -47, -89, -158, 128, -164, 143, -82, 157, 75, 28}, three = {-90, 0, 90, 92, 25, 0, -16, -10, 26, 71, -75, 92, 138, -159, 66, -54, 109, 123}},
            ticks = {22, 28, 3, 2, 21, 6, 20, 17, 26, 5, 23, 21, 11, 28, 30, 18, 7, 2, 6, 24, 12, 24, 13, 26, 8, 12, 8, 16, 20, 27, 14, 10}, confidence = {27, 8, 25, 98, 47, 92, 29, 82, 87, 84, 69, 14, 75, 8, 61, 42, 35, 32, 93, 6, 95, 52, 25, 26}, route = {8, 9, 2, 3, 8, 5, 10, 7, 12, 9, 10, 7, 4, 1, 2, 7, 8, 9, 10, 7},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Crouch", seed = 5949,
            pitch = {switch = {-89, 0, 89, 2, 42, 83, -43, 10, -37, -43, -52, 57, 5, 42, 11, -10, 63, -57, -87, -57, 12, 66, -84, 41, 64, -8, -33, -76}, jitter = {38, 14, -32, 86, -72, 81, -85, -7, 0, -86, -71, -82, -40, -5, -14, 33, -87, -72, 64, -48, -35, -53, 3, -25, 76, -66, 18, -53}, spin = {-27, 13, 12, -72, 56, 79, 52, -87, 37, -66, 26, -42, -22, -52, -39, 76, 5, -87, -27, 24, -82, 7, -26, 25, -28, -8, 69, 33}},
            yaw = {switch = {-60, 60, 0, -50, -107, 28, 164, -151, -157, 109, 107, 95, -159, 28, 19, -36, -49, 28, 42, -122, 148, 153, 63, -13, -52, 58, 106, -26, -158, -126, 164, -22, 130, 19, 49, -89}, jitter = {160, -47, -79, 45, -13, -150, 151, -177, -174, -122, 19, 59, -165, -153, -69, -83, -5, -97, 12, -89, 26, 114, 66, 38, 64, -105, 180, 44, -68, -46, 90, 157, -20, -153, -31, -128}, spin = {76, -172, 44, 140, 81, 33, -163, 98, 170, 8, -9, 83, -171, 27, -157, 171, 39, 139, -78, -116, -96, 75, 69, 89, 180, 153, -107, 114, 82, -26, 16, -25, 131, 36, -171, 134}, three = {-90, 0, 90, -126, 175, -85, -116, 72, 153, 138, -97, 47, -177, -154, 56, 64, 143, 74}},
            ticks = {8, 28, 2, 4, 20, 10, 16, 6, 25, 15, 23, 7, 29, 23, 16, 4, 26, 6, 3, 2, 16, 14, 2, 2, 24, 20, 9, 28, 5, 6, 18, 25}, confidence = {28, 97, 94, 59, 100, 37, 86, 7, 76, 85, 86, 67, 44, 21, 58, 43, 88, 45, 38, 47, 44, 69, 18, 55}, route = {9, 6, 7, 8, 5, 10, 7, 4, 9, 10, 7, 4, 9, 10, 7, 12, 5, 2, 11, 8},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Crouch", seed = 6062,
            pitch = {switch = {-89, 0, 89, -18, -71, -13, -36, -56, 40, -19, -79, -33, 30, -45, -17, -10, 82, 35, -23, 50, -62, 21, -68, -3, -14, 20, 35, 74}, jitter = {-42, 81, -72, 3, -6, -15, -78, 43, 77, -62, 18, 7, 48, 87, -42, -83, -5, 20, 65, -57, 7, 81, 19, 47, 61, 78, 23, -82}, spin = {72, 80, -28, 87, -57, -17, 59, 26, -65, -42, -1, -69, 3, 40, 49, -40, 24, 5, 37, 15, -40, -38, -73, -82, 73, 20, 74, -59}},
            yaw = {switch = {-60, 60, 0, 93, 43, -57, 64, -69, -30, 176, 85, 50, -113, 33, 69, 82, -75, -81, 27, -179, -157, 16, 160, 147, 127, -78, -14, -124, 82, 81, -77, 111, -18, -102, 164, 17}, jitter = {105, -23, 102, -173, 137, 126, 51, -155, -47, -55, -3, 74, -119, -148, -19, -25, -31, -146, -63, 155, 82, -23, -138, -163, -118, 180, 60, -54, 172, 161, -151, -71, 133, 87, 84, -22}, spin = {21, -148, -136, -78, -130, -52, 98, 180, -64, 75, -31, 38, -125, 32, -167, -72, 13, 90, -93, -173, -40, -62, -135, -52, -62, 17, 134, 16, -39, -180, 136, 108, -77, -85, -56, -61}, three = {-90, 0, 90, 17, -36, -170, 145, 94, -81, -156, -119, 2, -131, -149, 106, -179, 117, -35}},
            ticks = {23, 28, 9, 6, 19, 14, 12, 16, 16, 25, 2, 14, 18, 18, 2, 27, 16, 2, 29, 9, 12, 4, 20, 7, 19, 7, 18, 11, 19, 14, 14, 19}, confidence = {29, 86, 11, 68, 53, 34, 43, 80, 13, 86, 55, 20, 65, 34, 7, 96, 41, 10, 31, 40, 41, 34, 11, 36}, route = {10, 7, 8, 5, 2, 3, 4, 5, 6, 3, 4, 9, 6, 11, 8, 5, 2, 7, 12, 5},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Crouch", seed = 6175,
            pitch = {switch = {-89, 0, 89, -38, -5, 70, -29, -6, -62, 5, 73, 56, 55, 47, -45, 53, -78, -52, -22, 41, -20, -24, -52, 69, -29, 48, 40, -18}, jitter = {57, -31, 4, -17, 60, 68, -71, -23, -25, -38, -9, -83, 73, 0, 46, -83, 14, -4, -50, -66, -67, 36, 35, -60, -17, -73, -88, 68}, spin = {-8, 31, 48, 4, 9, 66, 66, 76, 12, -81, 88, 20, -88, -47, 21, 23, 43, -19, -78, 6, 65, -83, -57, 53, 58, -15, -37, -88}},
            yaw = {switch = {-60, 60, 0, -125, -168, -142, -36, -47, 97, -118, 63, 5, -7, 38, 119, -161, -101, -130, 12, 65, -101, -121, -44, -54, -115, -154, -74, 79, -39, -73, 103, -117, -166, -163, -82, 123}, jitter = {50, 61, -138, -30, -74, 41, -49, -73, 80, 12, -25, 29, -73, -143, -29, 93, -57, 106, -78, 98, 138, -160, -41, 57, 1, 44, 0, -152, 111, -53, 29, 62, -15, 26, -162, 84}, spin = {-34, -124, -15, 65, 20, -137, -2, -159, 63, 142, -113, -7, -79, 37, -117, -14, -13, -19, -108, 131, -44, 162, -38, 108, 117, -59, 74, -82, -160, 27, -45, -120, 136, 155, 59, 45}, three = {-90, 0, 90, 160, 114, 106, 45, 176, 46, -89, -141, 17, -85, -144, 156, -61, 91, -144}},
            ticks = {9, 28, 8, 8, 18, 18, 8, 5, 15, 6, 10, 21, 7, 13, 9, 21, 6, 27, 18, 8, 16, 2, 9, 20, 6, 15, 27, 23, 4, 14, 18, 5}, confidence = {30, 23, 80, 77, 6, 79, 100, 5, 50, 87, 72, 21, 86, 47, 4, 97, 94, 23, 24, 81, 38, 51, 4, 17}, route = {11, 8, 1, 10, 11, 8, 1, 2, 3, 4, 1, 6, 3, 12, 9, 2, 11, 8, 1, 2},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Crouch", seed = 6288,
            pitch = {switch = {-89, 0, 89, -58, 61, -26, -22, -72, 15, 29, 46, -34, 80, -40, 43, -63, -59, -76, 42, 32, 85, -69, -36, -38, 72, 13, -71, -47}, jitter = {-23, 36, -36, -37, -53, -28, -64, 27, 52, -14, -36, 69, -81, -87, 18, -20, 33, 88, 14, -75, 38, -9, 51, 75, -32, -45, -20, -24}, spin = {-88, -81, 8, -16, 75, -30, 73, 10, 89, -57, 61, -70, -63, 45, -7, 23, 62, 73, -14, -66, -9, 51, -41, -54, -20, 13, 31, 62}},
            yaw = {switch = {-60, 60, 0, -42, -18, 134, -136, 35, -137, -111, 41, 20, 39, 43, 109, -103, -127, 122, -63, 8, -105, 103, 113, 166, 64, 71, -134, -19, -160, 134, -138, 16, 47, 77, 33, -132}, jitter = {-5, 85, 43, 113, 76, -44, -149, -51, -154, 79, -47, -16, 33, -138, 21, -150, -83, -3, -93, 41, 134, 64, 116, -144, 180, -32, -120, 51, -10, 154, 149, -166, -163, -95, -47, -171}, spin = {-89, -100, 166, -153, 170, 139, -102, -77, -171, -152, -135, -52, 27, 42, -127, 104, 21, -68, -123, 74, 12, 25, 119, -93, -125, 166, -46, -180, 80, 174, 75, 13, -12, 94, 174, 151}, three = {-90, 0, 90, -58, -97, 21, -55, -163, 113, -22, 138, -28, -39, -139, 146, -3, 65, 168}},
            ticks = {24, 28, 15, 10, 17, 22, 4, 15, 14, 16, 18, 28, 25, 8, 24, 15, 25, 2, 15, 15, 20, 21, 19, 25, 22, 2, 28, 27, 18, 22, 14, 20}, confidence = {31, 12, 97, 86, 59, 24, 9, 78, 87, 88, 89, 74, 7, 60, 53, 98, 47, 88, 17, 22, 87, 68, 97, 46}, route = {12, 9, 2, 3, 8, 1, 10, 3, 12, 5, 2, 3, 12, 1, 2, 7, 8, 1, 6, 11},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Crouch", seed = 6401,
            pitch = {switch = {-89, 0, 89, -78, -52, 57, -15, -22, -87, 53, 19, -61, -74, 52, 15, -63, 23, 16, -73, 23, 11, 65, -20, -82, 57, 41, -66, -76}, jitter = {76, -13, -76, -57, 13, 55, -57, -39, -50, 10, -63, -21, -56, 5, -73, 43, 52, 1, 78, 32, -36, -54, 67, -32, 69, -80, -15, -53}, spin = {11, -14, -32, -36, -38, 53, 80, 60, -13, -33, 34, 19, -38, -42, 81, 86, 81, 49, -13, -75, 33, 6, -25, 81, -35, -22, 36, -30}},
            yaw = {switch = {-60, 60, 0, 101, 132, 49, 125, 57, -10, -44, -41, -25, 85, 48, 159, 15, -153, 73, -78, -49, -49, -34, -91, -35, -178, -5, 107, -117, 80, -80, 42, 149, -161, -44, 148, -26}, jitter = {-60, 109, -137, -165, -135, -129, 112, 31, -27, 86, -69, -61, 79, -133, 11, -92, -109, -52, -108, -16, -171, -73, -88, 16, -62, -168, -180, -47, -131, 0, -32, -33, -10, 145, 68, -65}, spin = {-144, -76, -14, -10, -41, 54, 159, -55, -104, -85, -157, -37, 73, 47, -77, -139, -5, -177, 163, -43, 68, -52, -85, 127, 54, 90, -106, 23, -41, 20, -106, 146, -160, -27, -72, -104}, three = {-90, 0, 90, 85, 53, -64, -155, -81, -121, 45, 116, -73, 67, -134, -165, 115, 39, 59}},
            ticks = {10, 28, 22, 12, 16, 26, 29, 4, 13, 26, 26, 14, 22, 3, 2, 30, 15, 27, 12, 22, 16, 11, 8, 9, 17, 18, 8, 10, 3, 30, 18, 6}, confidence = {32, 1, 14, 95, 64, 69, 66, 3, 24, 89, 6, 27, 28, 73, 50, 51, 100, 53, 10, 63, 84, 85, 42, 27}, route = {1, 10, 3, 8, 5, 6, 7, 12, 9, 6, 11, 12, 9, 2, 3, 12, 1, 2, 7, 12},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Crouch", seed = 6514,
            pitch = {switch = {-89, 0, 89, 81, 14, -39, -8, -88, -10, 77, -71, 28, -49, -35, -76, 0, 42, -8, -9, -49, 53, 20, -4, -10, -21, 6, 2, 74}, jitter = {-4, 54, 0, -77, 79, -41, -50, 11, 27, 34, 89, 68, -31, -82, 78, 43, 71, -23, 79, 23, 6, 80, 83, -76, 54, -52, 53, -82}, spin = {-69, 53, 44, -56, 28, -43, 87, -6, 64, -9, 7, -8, -13, 50, 53, -30, -79, -38, 51, -84, -41, -39, -9, -26, 66, 6, -75, -59}},
            yaw = {switch = {-60, 60, 0, -117, -79, -36, 25, 139, 117, 23, -63, -70, 131, 53, 149, 133, -179, -36, -93, -106, 7, -171, 66, 125, 1, -141, 47, 86, 19, 127, 162, -79, 52, -165, -98, 80}, jitter = {-115, 133, -16, -22, 15, 147, 12, 53, 40, 153, -151, -46, 125, -128, 61, 26, -75, -161, -123, -133, -115, -150, 69, -125, 117, 117, 121, -145, 109, -154, 88, 100, -158, 24, -178, 41}, spin = {162, 8, 107, 73, 109, -31, 59, 27, 23, -18, -179, -82, 119, 52, -27, -81, -31, 75, 148, -100, 64, 172, 72, -74, 173, -46, -166, -75, -162, -134, 14, -82, -7, -148, 43, 2}, three = {-90, 0, 90, -133, -158, -149, 106, -59, 6, 112, 94, -118, 113, -129, -175, -128, 13, 10}},
            ticks = {25, 7, 21, 14, 15, 30, 25, 14, 12, 7, 26, 21, 11, 27, 17, 24, 5, 2, 9, 29, 20, 30, 26, 14, 4, 26, 9, 22, 17, 9, 22, 21}, confidence = {33, 90, 83, 4, 17, 14, 23, 76, 61, 90, 23, 80, 97, 86, 47, 52, 53, 66, 55, 56, 81, 2, 35, 8}, route = {2, 7, 8, 1, 2, 11, 4, 1, 6, 7, 8, 5, 2, 3, 8, 9, 10, 7, 8, 9},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Crouch", seed = 6627,
            pitch = {switch = {-89, 0, 89, 61, 80, 44, -1, -38, 67, -78, 81, -62, 39, -59, 75, 63, 61, 84, 55, -58, -21, -25, 12, -54, -36, 34, 70, -18}, jitter = {-84, -58, -40, 82, -34, 42, -43, -55, -75, 58, -1, 41, 57, 10, 50, -73, -89, 69, -36, 14, -68, 35, -80, -4, -24, -87, -58, 68}, spin = {30, -59, 4, -76, 31, 40, -85, 44, -38, 15, -20, 81, 12, -37, -38, -30, -60, 54, -64, 86, 64, -84, 7, 46, 51, 34, -70, -88}},
            yaw = {switch = {-60, 60, 0, 26, 71, -121, -135, 161, -177, 90, -85, -115, 177, 58, -162, -110, 156, -85, -108, 138, 63, 53, -138, -16, 120, 144, -73, -12, -102, -27, -19, 114, -96, 135, 77, -175}, jitter = {-170, 157, 165, 121, 165, 62, -88, 135, 167, -141, -173, -91, 171, -123, 111, 144, -101, 151, 163, 171, -119, 74, -135, 35, -125, -19, 1, 58, -12, -7, -93, -128, 55, -37, -63, 147}, spin = {107, 32, -73, -145, -102, -116, -41, 49, 150, -11, 160, -127, 165, 57, -37, 37, -57, 26, 133, -157, 120, 35, -132, 146, -9, -122, 75, -173, 78, 73, -167, 51, -155, 152, 158, 108}, three = {-90, 0, 90, -50, -8, 127, 6, 23, 133, 179, 72, -103, 159, -124, -125, -70, -13, -99}},
            ticks = {11, 7, 28, 16, 14, 5, 21, 3, 11, 17, 5, 28, 29, 22, 3, 18, 24, 27, 27, 28, 24, 20, 15, 19, 28, 13, 18, 26, 2, 17, 18, 7}, confidence = {86, 79, 100, 13, 70, 59, 80, 1, 98, 91, 92, 81, 18, 99, 96, 53, 54, 31, 48, 97, 78, 19, 28, 37}, route = {3, 8, 9, 6, 11, 4, 1, 10, 3, 8, 5, 2, 11, 4, 9, 2, 7, 12, 9, 6},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Crouch", seed = 6740,
            pitch = {switch = {-89, 0, 89, -22, -33, -52, 6, 75, -35, -54, 54, 27, 64, 33, 47, -53, 80, -3, 56, -67, 84, -70, -35, 18, 65, -1, 75, -47}, jitter = {15, 9, 36, 62, 32, -54, -36, -5, 2, 82, -28, -49, 82, -14, -41, -10, -70, 45, 28, 5, 37, -10, 52, 68, -39, -59, -53, -24}, spin = {-50, 71, 80, 83, -82, -56, -78, -22, -24, 39, -47, -9, -79, 55, -66, 33, -41, 30, 0, 14, -73, 50, 23, 2, -27, -1, -2, 62}},
            yaw = {switch = {-60, 60, 0, 169, -140, 155, 126, -118, -50, 157, -107, -100, -78, 63, -112, -52, -171, 167, 178, 81, 59, -24, 19, 144, -62, 8, -133, -110, 138, 180, 101, -114, 117, 14, -169, -69}, jitter = {76, -180, -75, -97, -46, -23, 173, 157, -67, -74, 166, -136, -144, -118, 101, -99, -127, 42, 148, 114, -63, -63, 22, -106, 54, -95, -59, -40, -133, -161, 27, 65, -93, -158, 52, -108}, spin = {52, 56, 48, -2, 48, 160, -141, 131, -84, 56, 78, -112, -150, 62, 13, 155, -83, -83, 118, 147, 176, -102, 25, -55, 110, 103, 15, 30, -43, -81, -47, -177, 58, 31, -28, -147}, three = {-90, 0, 90, 93, 142, 42, -94, 45, -101, -175, 50, -148, -156, -119, -75, 48, -39, 153}},
            ticks = {26, 7, 27, 10, 13, 9, 17, 13, 10, 27, 13, 6, 18, 17, 10, 4, 14, 2, 24, 6, 20, 10, 4, 3, 15, 21, 27, 9, 16, 17, 22, 22}, confidence = {87, 68, 69, 22, 23, 4, 37, 74, 35, 92, 9, 34, 39, 12, 93, 54, 7, 44, 41, 38, 27, 36, 21, 18}, route = {4, 9, 2, 11, 8, 9, 10, 11, 12, 9, 2, 11, 8, 5, 2, 7, 4, 1, 10, 3},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Crouch", seed = 6853,
            pitch = {switch = {-89, 0, 89, -42, 33, 31, 13, -54, 42, -30, 27, 0, 89, -54, -44, -53, -80, -27, -59, -76, -53, 64, -19, -89, -13, 27, -36, -76}, jitter = {-65, 76, -4, -21, -81, 29, -29, -71, 16, -73, -55, 40, -72, 78, -69, 53, -51, -42, -87, -67, 79, -55, 68, 24, 62, 85, 15, -53}, spin = {-14, -41, 40, 63, -16, 27, -71, 28, 53, 63, 42, 80, -54, 31, 22, -83, -22, -57, 1, 5, 32, 68, -24, 74, -42, 27, 66, -30}},
            yaw = {switch = {-60, 60, 0, -49, 10, 70, 26, -96, 77, -137, -129, -145, -32, 68, -122, 66, 164, 58, 163, 24, 115, -161, 116, 3, 57, -68, 168, 153, 17, 26, -80, 19, -91, -107, -54, 97}, jitter = {21, -96, 106, 46, 104, -108, 73, -122, 60, -7, 144, 180, -38, -113, 151, -41, -153, -7, 133, 57, -7, 161, 179, 54, 173, 130, -179, -138, 107, 46, -154, -163, 60, 82, 167, 58}, spin = {-3, 80, -132, 141, -163, 75, 120, 153, 43, 123, 56, -157, -44, 67, 3, -88, -109, -132, 103, 30, -129, 122, -179, 105, -72, 27, -105, -68, -164, 66, 133, 16, -90, -90, 87, 19}, three = {-90, 0, 90, -125, -69, -43, 167, 127, 26, -108, -32, 168, -110, -114, -85, 166, -65, 104}},
            ticks = {12, 7, 5, 12, 12, 13, 13, 2, 9, 8, 21, 21, 7, 12, 25, 27, 12, 27, 21, 13, 24, 29, 22, 8, 10, 8, 28, 21, 30, 25, 18, 8}, confidence = {88, 5, 86, 83, 76, 49, 94, 99, 72, 93, 26, 87, 60, 25, 42, 7, 60, 9, 34, 79, 24, 53, 14, 47}, route = {5, 10, 3, 4, 5, 2, 7, 8, 1, 10, 3, 4, 5, 6, 3, 12, 1, 6, 3, 4},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Crouch", seed = 6966,
            pitch = {switch = {-89, 0, 89, -62, -80, 51, 20, 59, -60, -6, 0, 89, -65, 38, -72, 10, -61, 65, 5, 31, 52, 19, -3, 46, -28, -8, -31, 11}, jitter = {34, -36, 72, -41, -15, -67, -22, -21, -86, -49, -82, -50, -47, -9, 19, 53, -32, 50, -23, -76, 5, -37, 84, -83, 47, -66, 20, -82}, spin = {85, 26, -63, -20, 50, -69, -64, -38, -49, 87, 15, 53, -29, -56, -6, -20, 60, -81, 65, -4, -42, 23, -8, 30, 59, -8, 71, -59}},
            yaw = {switch = {-60, 60, 0, 94, 160, -15, -74, -14, -157, -70, 150, 171, 14, 73, -72, -177, 138, 9, 148, -33, 171, 63, -88, 163, -125, -144, 48, -5, -104, 173, 40, 152, 122, -168, 61, -158}, jitter = {-34, -72, -134, -172, -107, 168, -27, -100, -174, 60, 122, -166, 8, -108, 141, 77, -179, -116, 118, -60, -11, 24, -85, -147, -69, 54, 122, 125, -14, -108, -34, -30, -88, 21, -79, 164}, spin = {-58, 104, -11, -77, -13, -10, 20, -126, 170, -171, 34, 159, 2, 72, 53, -30, -135, 120, 28, -27, -133, -15, -82, -36, 47, -109, -165, -166, 76, -88, -108, 149, 63, 150, -159, 125}, three = {-90, 0, 90, 18, 81, -128, 67, 149, 153, -41, -54, 123, -4, -109, -35, -77, -91, -5}},
            ticks = {27, 7, 4, 14, 11, 17, 9, 12, 8, 10, 29, 28, 4, 7, 3, 21, 2, 23, 18, 20, 28, 19, 11, 21, 26, 16, 8, 4, 15, 4, 22, 2}, confidence = {89, 94, 55, 92, 29, 94, 51, 72, 9, 94, 43, 40, 81, 38, 39, 8, 13, 22, 79, 72, 21, 70, 7, 28}, route = {6, 11, 8, 1, 2, 7, 4, 9, 10, 11, 12, 1, 2, 7, 4, 9, 10, 7, 4, 1},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Crouch", seed = 7079,
            pitch = {switch = {-89, 0, 89, -82, -14, -45, 27, -70, -46, -45, 89, -1, -40, -49, 16, 73, -42, 41, 69, 22, -22, 37, 13, -61, 73, 20, 37, -18}, jitter = {-46, -85, 32, -61, 51, 16, -15, -87, -9, -25, 70, -77, -22, 83, -9, -63, -13, 26, -22, -85, -69, -82, -79, 52, -31, 78, 88, 5}, spin = {5, -86, 76, -40, -63, 14, -57, 12, 28, -68, -12, -37, -4, 36, -34, -20, 79, 11, -50, -13, 0, -22, 8, -77, 44, 20, -40, -88}},
            yaw = {switch = {-60, 60, 0, 177, -51, -160, -174, 8, -30, -3, 128, 126, 60, 138, -82, -59, 112, -100, 133, -150, 167, -74, 69, -38, -6, 81, -12, -103, 136, 19, -141, -76, -26, 72, 176, -52}, jitter = {-89, -48, 47, -29, 43, 83, -127, -18, -47, 127, 40, 150, 54, -103, -170, -166, 156, 136, 43, -117, 45, -113, 72, 73, 110, -82, 62, -33, -135, 39, 146, 103, 125, -100, 36, -91}, spin = {-113, 128, 170, 66, 137, -95, -80, -104, -64, -104, 12, 114, 48, 77, 103, 88, -161, 11, 13, -84, -77, -152, 75, 124, -135, 176, 136, 97, -45, 119, 72, -79, -85, 89, -44, -130}, three = {-90, 0, 90, 161, -130, 148, -33, -130, -81, 26, -76, 138, 42, -104, -45, -19, -57, -54}},
            ticks = {13, 7, 11, 16, 10, 21, 5, 30, 7, 20, 29, 6, 22, 2, 18, 15, 21, 27, 15, 19, 24, 9, 21, 26, 21, 3, 9, 8, 29, 12, 18, 17}, confidence = {90, 83, 72, 1, 82, 39, 8, 97, 98, 47, 60, 41, 50, 51, 36, 9, 66, 87, 72, 13, 70, 87, 100, 9}, route = {7, 12, 9, 6, 11, 12, 1, 6, 7, 12, 9, 10, 11, 8, 9, 2, 7, 12, 5, 10},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Crouch", seed = 7192,
            pitch = {switch = {-89, 0, 89, 77, 52, 38, 34, 43, 31, -21, 62, 88, 48, 43, -12, -43, -23, -46, 70, 13, 83, -8, 29, 11, 58, -15, -74, -47}, jitter = {53, -18, -8, -81, -62, -80, -8, -37, 68, -64, -20, 12, 66, -4, -37, 0, 69, -61, 42, 22, -27, 52, -63, -55, -46, -73, -23, -24}, spin = {-75, -19, 36, -60, 3, -82, -50, -54, -74, -44, -39, 52, 21, -51, 54, 43, -81, -76, 14, -85, -74, -67, 24, -5, -34, -15, -35, -1}},
            yaw = {switch = {-60, 60, 0, -41, 99, 116, 87, 90, 97, 64, 106, 141, 106, 143, -32, -1, 86, -149, 58, 154, -138, 150, -135, -179, 173, 5, -132, 160, 15, -135, -21, 57, 127, -49, -70, 54}, jitter = {-144, -24, -133, 54, -168, -2, 134, 4, 80, -167, 18, 105, 100, -38, -120, -48, 130, 87, 28, -174, 101, 111, -132, -128, -132, -158, -58, -131, 105, -115, -95, -125, -23, 140, 151, 15}, spin = {-168, -149, -10, -152, -74, -180, -180, -22, 63, -37, -10, 129, 94, 82, 93, -155, 174, -38, -2, -141, -21, 72, -129, -77, -16, 40, 16, -61, -166, -35, -169, 54, 128, -32, 71, -24}, three = {-90, 0, 90, -57, 20, 3, -133, -108, 46, 93, -98, 93, 88, -99, 5, 99, -83, -163}},
            ticks = {28, 15, 18, 18, 9, 25, 30, 11, 27, 30, 8, 13, 11, 26, 4, 30, 11, 23, 4, 26, 28, 28, 10, 2, 8, 11, 18, 20, 14, 12, 22, 3}, confidence = {91, 72, 89, 10, 35, 84, 65, 70, 35, 48, 29, 94, 71, 64, 85, 10, 19, 52, 65, 54, 67, 4, 45, 38}, route = {8, 9, 10, 11, 8, 5, 10, 7, 4, 1, 6, 7, 4, 9, 10, 7, 4, 1, 6, 7},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Crouch", seed = 7305,
            pitch = {switch = {-89, 0, 89, 57, -61, -58, 41, -86, -71, 3, 35, 61, 73, -44, 76, -43, -4, -70, -45, -59, -54, -53, 45, -33, -20, 13, -69, -76}, jitter = {-27, 49, 68, 78, 4, 3, -1, 76, -34, -40, -47, -78, -88, 88, 51, 63, 88, -85, -73, 13, 78, 7, -47, 17, 55, 71, -18, -53}, spin = {24, 48, -67, -80, 69, 1, -43, -4, 3, -20, -66, 25, -70, 41, 26, -73, -62, 79, 78, 85, 31, 67, 40, -49, -49, 13, 33, -30}},
            yaw = {switch = {-60, 60, 0, 102, -112, 31, -13, 112, -137, 131, 84, 96, 152, 148, -42, 117, 60, 103, 43, 97, -82, 13, 22, -19, -69, -131, 169, 2, -106, 72, 159, -171, -21, -170, 45, 160}, jitter = {162, 0, -12, -164, -18, -87, 34, 86, -154, -100, -4, 60, 146, -33, -130, 10, 104, -22, 13, 130, 97, -26, 25, 32, 47, 127, -118, 132, -16, 92, 85, 8, 130, 19, -95, 121}, spin = {138, -125, 111, -69, 76, 96, 81, 0, -171, 30, -92, 84, 140, 147, 143, -37, -153, -147, -17, 103, -25, -65, 28, 143, 163, -36, -44, -159, 74, 112, 11, -174, -20, -153, -175, 82}, three = {-90, 0, 90, 86, 170, -82, 128, -26, 113, 160, -120, 48, 134, -94, -5, -144, -109, 89}},
            ticks = {14, 15, 17, 20, 8, 29, 26, 29, 26, 11, 16, 28, 29, 21, 11, 24, 30, 27, 30, 4, 3, 18, 28, 15, 3, 27, 27, 3, 28, 20, 18, 18}, confidence = {92, 61, 58, 19, 88, 29, 22, 95, 72, 49, 46, 47, 92, 77, 82, 63, 72, 65, 58, 95, 64, 21, 38, 19}, route = {9, 10, 3, 4, 5, 2, 7, 4, 1, 6, 3, 12, 1, 10, 3, 12, 1, 6, 11, 8},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Crouch", seed = 7418,
            pitch = {switch = {-89, 0, 89, 37, 5, 25, 48, 27, 6, 27, 8, -29, -81, 48, 48, 20, 15, 22, 19, -68, 51, 81, 61, 39, -35, -22, -1, 11}, jitter = {72, -63, 28, 58, 70, 86, 6, -53, 43, -16, -74, 11, -63, 1, 23, 63, -72, 7, -9, 4, 4, -38, -31, -27, 40, -80, 50, -82}, spin = {-56, -1, 72, 79, -44, 84, -36, -70, 80, -59, 23, -65, -45, -46, -65, -10, -43, -8, 79, 76, -43, 22, 56, 23, 52, -22, -78, -59}},
            yaw = {switch = {-60, 60, 0, -116, 38, -54, -113, -167, -10, -163, 62, 51, -103, 153, 8, -126, 34, -6, 28, -20, -86, -124, 179, 141, 110, 154, 109, -96, 134, -142, -82, -38, -169, 130, 160, -95}, jitter = {107, 84, 169, -21, 132, -172, -66, 108, -27, -33, -26, 75, -109, -28, -80, 128, 78, -71, -2, 13, 153, -163, -179, -109, 166, -9, -178, -26, -137, -62, -156, 141, -18, -42, 20, -134}, spin = {83, -101, -69, 74, -135, 11, -19, 82, -104, 97, -114, 39, -175, 152, 133, 21, -179, 165, -92, 46, 31, 159, -176, -58, -79, -112, -164, 104, -47, -42, 131, -41, 133, 147, -60, -173}, three = {-90, 0, 90, 169, -41, -167, 28, -4, -121, -134, 159, 63, 180, -29, 45, -26, -135, 40}},
            ticks = {29, 15, 24, 22, 7, 4, 22, 10, 25, 21, 24, 6, 18, 16, 26, 18, 20, 23, 27, 11, 7, 8, 17, 20, 19, 6, 28, 7, 13, 28, 22, 4}, confidence = {93, 50, 75, 28, 41, 74, 79, 68, 9, 50, 63, 100, 13, 90, 31, 64, 25, 30, 51, 88, 13, 86, 31, 100}, route = {10, 11, 4, 9, 6, 7, 4, 5, 10, 7, 4, 9, 10, 11, 4, 9, 10, 11, 12, 5},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Crouch", seed = 7531,
            pitch = {switch = {-89, 0, 89, 17, 71, -71, 55, 77, 83, 51, -19, 60, -56, -39, 20, 83, -82, -65, 83, -77, -23, 36, 14, -5, 66, 6, 4, -18}, jitter = {-8, 4, -75, 38, -43, -10, 13, 60, -59, 8, 78, -16, -38, -86, -68, -53, -53, -17, -8, -5, 46, -83, -78, 45, -38, 64, 55, 5}, spin = {43, 66, -31, 59, 22, -12, -29, -20, -22, -35, -4, 24, -20, 46, 86, -10, -24, -32, -36, 4, -1, -23, 72, -84, 37, 6, -73, -88}},
            yaw = {switch = {-60, 60, 0, 27, -173, -139, 148, -145, 117, -156, -20, 6, -57, 158, 58, -8, 8, -55, 13, -77, -30, 100, -25, 0, -132, 18, -11, 167, 13, 65, 98, 155, 44, 9, -86, 11}, jitter = {52, 108, -71, 122, -79, 104, -166, -171, 40, 34, -48, 30, -63, -23, -90, -115, 52, -180, -17, -44, -152, 61, -22, 51, -16, -85, 63, -124, 103, 145, 24, -87, -166, -163, -166, -28}, spin = {28, -77, 52, -144, 15, -74, -119, 104, 23, 164, -136, -6, -69, 157, -178, 139, 156, 56, -107, -11, 87, 22, -19, 162, 100, 113, 137, 6, -168, 165, -50, 92, -15, 26, 55, -67}, three = {-90, 0, 90, -49, 109, 109, -72, 18, 6, -67, 137, 18, -75, -24, 95, 32, -161, -69}},
            ticks = {7, 15, 23, 24, 6, 8, 10, 28, 24, 2, 3, 13, 7, 19, 4, 12, 10, 19, 24, 10, 3, 6, 6, 25, 14, 22, 8, 19, 27, 7, 18, 19}, confidence = {94, 87, 44, 37, 94, 19, 36, 93, 46, 51, 80, 1, 34, 3, 28, 65, 78, 43, 96, 29, 10, 3, 24, 29}, route = {3, 12, 9, 2, 3, 12, 1, 2, 7, 8, 1, 6, 7, 12, 5, 2, 3, 12, 1, 2},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Crouch", seed = 7644,
            pitch = {switch = {-89, 0, 89, -66, -42, 12, 62, 11, -19, 75, 70, -30, -31, 53, -71, -33, -63, -89, -32, -86, 19, -9, 30, 67, 51, 34, 72, -47}, jitter = {28, 71, 64, 18, 23, 73, 20, -69, 18, 32, 51, 73, -13, 6, 83, 10, -34, 75, 56, -77, -28, 51, -62, -62, -53, -87, -56, -24}, spin = {-37, -46, -71, 39, 88, 71, -22, 30, 55, -11, -31, -66, 5, -41, 58, 53, -5, 60, 28, -5, -75, -68, 25, 51, -41, -29, -5, -1}},
            yaw = {switch = {-60, 60, 0, 170, -23, 137, 48, -63, -117, -89, -42, 21, -11, 163, 48, 50, -18, -164, -2, -134, 26, -37, 72, 160, 47, -58, -71, 69, -108, -89, -143, -73, -164, -112, 29, 117}, jitter = {-3, 132, 110, -96, 71, 19, 95, -149, 167, 101, -70, -15, -17, -18, -40, 3, 86, 72, -92, -101, -96, -76, 135, -90, 103, 140, 3, 139, -18, -69, 144, 106, 47, 77, -51, 78}, spin = {-87, -53, -128, -1, 165, -159, 142, -175, 150, -130, -158, 9, -23, 162, -128, -104, 130, 7, -122, -128, 83, -115, 138, -39, -142, 37, 77, -152, 72, 11, 70, -76, -163, -95, 170, 39}, three = {-90, 0, 90, 94, -102, 24, -172, 100, 133, 0, 115, -27, -29, -19, 85, 150, 174, -118}},
            ticks = {22, 15, 30, 18, 5, 12, 6, 9, 23, 12, 3, 20, 4, 14, 19, 27, 29, 23, 13, 17, 7, 25, 24, 9, 30, 30, 9, 2, 20, 15, 22, 5}, confidence = {95, 76, 61, 46, 47, 64, 93, 66, 83, 52, 97, 54, 3, 64, 25, 66, 31, 8, 89, 70, 7, 20, 17, 10}, route = {4, 1, 10, 7, 12, 5, 10, 3, 4, 9, 10, 3, 4, 1, 10, 7, 12, 5, 2, 11},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Crouch", seed = 7757,
            pitch = {switch = {-89, 0, 89, -86, 24, -84, 69, 61, 58, -80, 43, -57, 57, -34, 80, -33, -44, 3, -31, 21, -55, -54, 46, -40, -27, -1, -39, 40}, jitter = {-52, 22, -39, -65, 89, -23, 27, 44, -84, 56, -39, -17, 12, -81, 55, 10, -15, -12, -59, -86, 77, 6, -46, 73, 48, 57, 12, -53}, spin = {62, 21, 5, 19, -25, -25, -15, -36, -47, 13, -58, 86, 30, 51, -33, -63, 14, -27, -87, -14, 30, 66, 41, -56, -56, -1, 0, -30}},
            yaw = {switch = {-60, 60, 0, -48, 67, 52, -52, -41, -50, -22, -64, -24, 35, 168, 98, 168, -44, 148, -77, 170, 22, -174, -132, 19, 166, 167, 170, -89, 132, 118, 37, 60, 49, -173, 144, -78}, jitter = {-58, 156, -130, 47, -140, -66, -5, -67, -67, 108, -152, -60, 29, -13, 10, 61, 60, 23, -107, 143, -100, 148, -129, 70, -79, 64, -117, 41, -139, 138, -37, -122, -161, 16, 64, -117}, spin = {-142, 31, -7, 142, -46, 117, 42, -153, -84, -63, -180, -36, 23, 167, -138, 14, 104, -102, -137, 176, 139, 109, -66, 121, 37, -99, -43, 111, -49, -143, -111, 57, 50, 145, -76, -156}, three = {-90, 0, 90, -124, 48, -61, 89, 122, -101, 67, 93, -72, 17, -14, 135, -93, 148, 134}},
            ticks = {8, 15, 29, 20, 4, 16, 2, 27, 22, 22, 11, 6, 22, 9, 26, 21, 19, 19, 10, 24, 11, 15, 13, 14, 25, 17, 18, 14, 5, 15, 18, 20}, confidence = {96, 65, 30, 7, 100, 9, 50, 91, 20, 53, 66, 7, 24, 77, 74, 19, 32, 73, 82, 11, 56, 37, 10, 39}, route = {5, 2, 3, 12, 9, 10, 7, 12, 1, 10, 7, 8, 9, 10, 11, 12, 9, 6, 3, 12},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Crouch", seed = 7870,
            pitch = {switch = {-89, 0, 89, 73, -89, -1, 76, -5, -44, -56, 16, 32, 82, 58, -11, 30, -25, -21, 33, 12, 50, 80, 62, -84, -42, 27, -34, 11}, jitter = {47, 89, -79, -85, -24, 60, 34, -85, -7, 80, -66, 72, -79, 11, -36, 73, 4, -36, 5, 84, -60, -39, -30, -34, -30, 85, 17, 34}, spin = {-18, 88, -35, -64, 41, 58, -71, 14, -33, 37, -85, -4, -61, -36, -61, -63, 33, -51, -86, -23, 72, 21, 57, 79, 45, -36, 68, -59}},
            yaw = {switch = {-60, 60, 0, 95, -144, -33, -152, 41, 77, 45, -86, -69, 81, 173, 88, -75, -10, 39, -92, 53, 78, 50, 25, 179, -16, 91, 110, 174, 11, -36, 157, -168, -99, 67, -102, 28}, jitter = {-113, 180, 51, -171, 10, -151, -105, -45, 60, 175, -174, -45, 75, -8, 0, 179, 34, -86, -122, 86, -44, 11, 28, -131, 40, -72, -177, -117, 101, -16, 83, 11, 52, -105, 179, -11}, spin = {164, 55, 174, -76, 104, 32, -58, -71, 43, -56, 99, -81, 69, 172, -88, 72, 78, 150, -152, 119, -166, 32, 31, -20, 156, -175, -103, 13, -170, 4, 69, -171, -158, 84, 39, -50}, three = {-90, 0, 90, 19, -163, -146, -11, -157, 26, 134, 71, -57, 63, -9, 125, -35, 122, 85}},
            ticks = {23, 23, 7, 22, 3, 20, 27, 8, 21, 3, 19, 13, 11, 4, 12, 15, 9, 23, 7, 23, 7, 5, 2, 27, 12, 25, 27, 18, 19, 23, 22, 14}, confidence = {97, 54, 47, 16, 53, 54, 7, 64, 57, 54, 83, 60, 45, 90, 71, 20, 85, 86, 75, 4, 53, 54, 3, 20}, route = {6, 11, 4, 9, 6, 3, 4, 1, 10, 11, 4, 5, 6, 11, 4, 9, 6, 11, 8, 9},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Crouch", seed = 7983,
            pitch = {switch = {-89, 0, 89, 53, -23, 82, 83, 45, 33, -32, -11, -58, -72, -29, -39, -86, -6, 71, -82, 3, -87, 35, 78, -12, 59, -8, 34, -18}, jitter = {-33, -23, 60, 74, 42, -36, 41, 28, 7, -75, 86, 45, -54, -76, -64, -43, 23, 56, 69, 75, 45, -84, -14, -78, -45, -66, 85, 5}, spin = {81, -24, -75, -84, -72, -38, -64, -52, 44, 61, 4, 85, -36, 56, 27, 0, 52, 41, -22, 84, -2, -24, 73, -28, 30, -8, -43, 28}},
            yaw = {switch = {-60, 60, 0, 178, 6, -118, 109, 63, -157, 112, -108, -54, -174, 178, 138, -17, -36, -70, -107, -4, 134, -87, -179, -22, 103, -45, 50, 76, -110, 111, -24, -35, 114, -54, 13, 134}, jitter = {-168, -157, -129, -28, 160, 125, 156, 37, -174, -119, 165, -90, -180, -3, 50, -64, 8, -135, -137, 29, 12, -66, -176, 89, -142, -148, 124, 146, -20, -170, -98, 144, -96, 135, -67, 95}, spin = {109, 79, -6, 67, -107, -53, -158, -49, 170, 11, 77, -126, 115, 177, -98, -171, 52, 101, 134, 62, -170, -105, -173, 140, -86, 50, 138, -145, 70, -150, -172, -38, 55, -37, 154, 56}, three = {-90, 0, 90, 162, -13, 130, -111, -135, 153, 141, -11, -102, 109, -4, 175, 83, 96, -24}},
            ticks = {9, 23, 14, 24, 2, 24, 23, 26, 20, 13, 27, 20, 29, 28, 27, 30, 7, 19, 4, 30, 11, 24, 12, 3, 7, 12, 28, 30, 4, 2, 18, 29}, confidence = {98, 43, 64, 25, 6, 99, 64, 89, 94, 55, 100, 61, 66, 3, 20, 21, 38, 51, 20, 45, 50, 71, 48, 1}, route = {7, 12, 5, 2, 3, 8, 1, 10, 11, 12, 5, 2, 3, 12, 5, 2, 3, 4, 9, 6},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Crouch", seed = 8096,
            pitch = {switch = {-89, 0, 89, 33, 43, -14, -89, -21, 47, -8, -38, 31, -47, 63, -67, -86, 13, -16, -18, -6, 18, -10, -85, -56, 44, 20, 39, -47}, jitter = {66, 44, -43, 54, -71, -16, 48, 78, 84, -51, 59, -45, -29, 16, 24, 20, 42, 32, 70, 3, -29, 50, 2, -6, 56, 78, -89, -24}, spin = {1, -73, 1, 75, -6, 45, -57, -2, -58, 85, -23, -5, -11, -31, -1, 63, -45, 17, 42, 75, -76, -69, 89, 44, -48, -43, -38, -1}},
            yaw = {switch = {-60, 60, 0, -40, 156, 158, 9, 145, -30, 179, 171, -99, -128, -178, -173, 101, -62, -119, -122, -61, 130, -164, -22, -163, -79, -121, -70, -82, 130, -43, 96, 98, -94, -175, 128, -121}, jitter = {138, -73, -8, 55, -51, 40, 56, 59, -47, -52, 143, -135, -134, 2, 40, -6, -18, 117, 149, -28, 8, 158, -19, -112, -23, 77, 4, 48, -141, -23, 22, -84, 117, 14, 48, -160}, spin = {54, 103, 115, -151, 43, -138, 103, 33, -64, 78, 55, -111, -140, -179, -48, -53, 26, -8, 119, -55, -114, 119, -16, -1, 93, -26, 78, 118, -51, 57, 8, 95, -93, -158, -92, 162}, three = {-90, 0, 90, -56, 137, 45, 150, -53, -81, -153, -33, -147, -146, 1, -136, -160, 70, -133}},
            ticks = {24, 23, 13, 26, 30, 28, 19, 7, 19, 23, 6, 6, 18, 23, 5, 24, 26, 23, 22, 8, 15, 14, 30, 8, 23, 28, 8, 13, 18, 10, 22, 15}, confidence = {99, 32, 33, 34, 59, 44, 21, 62, 83, 56, 17, 14, 87, 16, 17, 74, 91, 64, 13, 86, 99, 88, 41, 30}, route = {8, 1, 10, 7, 12, 1, 10, 11, 8, 1, 2, 11, 12, 1, 6, 7, 12, 5, 10, 7},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Crouch", seed = 8209,
            pitch = {switch = {-89, 0, 89, 13, -70, 69, -82, 29, -55, 16, 51, 4, -22, -24, 21, -23, 32, -40, -17, -78, -56, -55, -69, 16, -34, -15, -72, 40}, jitter = {-14, -68, -83, 34, -5, 67, 55, 12, -18, -27, 32, 44, -4, -71, -4, 20, 61, -55, -45, -6, 76, 5, 18, 66, 41, -73, -21, -53}, spin = {-79, -6, -39, 55, 60, -51, -50, -68, 19, -70, -50, -32, 14, 61, -29, -53, -26, -70, -73, 66, -34, -51, -74, 0, -63, -15, 30, -30}},
            yaw = {switch = {-60, 60, 0, 103, -55, 73, -91, 167, 97, -115, 149, -144, -82, -173, 178, -142, -88, 133, 164, -118, -175, 60, 135, -3, 40, 104, -130, -180, 9, 164, -85, -130, 119, 125, -118, -15}, jitter = {83, -49, 173, -163, 99, -105, -44, 141, 80, 15, 121, -180, -88, 7, 90, 112, -44, 8, 134, -145, 64, 21, 138, 108, 156, 1, -56, -50, 99, -177, -159, 49, -91, -47, 163, -54}, spin = {-1, 127, -65, -68, -168, 138, 3, 55, 63, 145, 33, -156, -94, -174, 2, 5, 0, -57, 104, -112, -58, -18, 141, 159, -149, -162, 18, 20, -172, -97, 128, -133, 60, 142, 23, -93}, three = {-90, 0, 90, 87, -74, -40, 50, -31, 46, -86, -55, 169, -100, 6, -146, -42, 104, 179}},
            ticks = {10, 23, 20, 28, 29, 3, 15, 25, 10, 25, 6, 13, 15, 18, 20, 18, 16, 19, 19, 15, 11, 4, 19, 21, 18, 7, 17, 17, 3, 10, 18, 30}, confidence = {100, 69, 50, 43, 12, 89, 78, 87, 20, 57, 34, 67, 8, 29, 14, 75, 44, 29, 6, 79, 96, 5, 34, 11}, route = {9, 2, 11, 12, 9, 6, 7, 8, 5, 2, 11, 4, 9, 2, 11, 4, 9, 10, 11, 4},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Crouch", seed = 8322,
            pitch = {switch = {-89, 0, 89, -7, -4, -27, -75, -37, 22, -23, 24, -86, 66, 68, -7, 40, 51, 52, 47, -87, -14, 79, 63, 88, -49, 13, -4, 11}, jitter = {85, -1, -7, 14, 61, -29, 62, 62, 59, -3, -58, -46, 21, 21, 84, 83, -36, 37, 19, -15, -61, -40, -29, 22, -37, 71, 47, 34}, spin = {20, 61, 37, 35, -53, 32, -43, -18, -83, -46, -77, 57, 39, -26, 59, -53, -7, 85, -9, 57, 71, 83, -58, 72, 38, 13, 35, -59}},
            yaw = {switch = {-60, 60, 0, -115, 95, -12, 170, -112, -137, -48, 127, 172, -36, -168, -133, -24, -114, 84, 149, 126, -119, -77, -69, 157, -142, 28, 111, 83, -112, 10, 35, 3, -29, 4, -3, 91}, jitter = {28, -25, -67, -20, -112, 171, -144, 163, -154, 82, 39, -165, -42, 12, 80, -131, -70, -41, 119, 159, 120, -116, -66, -93, -86, -135, -176, 153, -22, 30, -39, -179, 122, -168, -83, 52}, spin = {-56, 151, 56, 75, -18, 53, -97, 137, -171, -149, 11, 160, -48, -169, -8, 123, -26, -166, 89, -169, -62, -155, -63, -42, 30, 123, -102, -78, 128, 50, -53, 0, -88, 21, 138, 13}, three = {-90, 0, 90, 170, 76, -125, -50, 51, 173, -19, -77, -177, -54, 11, -96, 16, 78, 70}},
            ticks = {25, 23, 19, 30, 28, 28, 11, 6, 9, 6, 14, 20, 4, 13, 27, 12, 6, 15, 16, 14, 15, 23, 8, 26, 5, 23, 18, 29, 17, 18, 22, 16}, confidence = {53, 58, 19, 52, 65, 34, 35, 60, 57, 10, 3, 20, 77, 42, 63, 76, 97, 94, 99, 20, 93, 22, 27, 40}, route = {10, 3, 4, 5, 6, 11, 4, 9, 2, 3, 8, 1, 2, 3, 12, 9, 6, 11, 4, 1},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Crouch", seed = 8435,
            pitch = {switch = {-89, 0, 89, 89, 62, 56, -68, 13, -80, 1, -3, 3, -88, -19, 81, -76, 70, 28, -68, 83, -88, 34, 79, 44, 52, -22, 1, -18}, jitter = {5, -50, -47, -6, -52, 54, 69, -4, -43, -42, -85, -73, -70, -66, 56, -33, -17, 13, 83, -24, 44, -22, -13, -85, -52, -80, 52, 5}, spin = {-60, -51, -3, 15, 13, -64, -36, -84, -6, -22, 75, -33, -52, 66, 31, 10, 12, -2, -8, -15, -3, 38, 74, -35, 23, -22, -76, 28}},
            yaw = {switch = {-60, 60, 0, 28, -116, -97, 70, -90, -10, 19, 105, -174, 10, -163, -143, 34, -140, -25, 134, 69, -63, 147, 88, 16, -23, -108, 51, -15, 128, 157, -146, -165, -177, -117, 172, -164}, jitter = {-87, -1, 114, 123, 38, 86, 117, -116, -27, 149, 17, 151, 4, 17, 130, -13, -96, -150, 104, 102, 116, 108, 91, 67, 93, 150, 125, 55, -143, -124, 141, 14, -26, 72, 32, 158}, spin = {-111, -126, -124, -143, 132, -32, 164, 159, -44, -82, -71, 115, -2, -164, 42, -120, 8, 86, 14, 135, -6, 69, 94, 178, 149, -13, -162, 125, 7, -104, 67, 133, 125, -100, -48, 119}, three = {-90, 0, 90, -48, -135, 151, -150, 73, -121, 48, -99, 139, -8, 16, -106, 134, 52, 21}},
            ticks = {11, 2, 26, 24, 27, 3, 7, 24, 8, 16, 22, 27, 22, 8, 13, 27, 25, 19, 13, 21, 19, 13, 26, 2, 29, 2, 27, 12, 2, 26, 18, 2}, confidence = {54, 47, 36, 61, 18, 79, 92, 85, 94, 11, 20, 21, 98, 55, 60, 77, 50, 7, 92, 61, 90, 39, 20, 21}, route = {11, 4, 5, 10, 3, 4, 1, 6, 11, 4, 5, 10, 11, 4, 5, 2, 3, 4, 5, 10},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Crouch", seed = 8548,
            pitch = {switch = {-89, 0, 89, 69, -51, -40, -61, -53, -3, 25, -30, -24, -63, -43, 53, -76, 89, -59, -4, 74, 17, 52, -84, -63, 37, 6, 69, 69}, jitter = {-75, 17, 29, -89, 14, -42, 76, 46, 34, -18, 67, 16, -45, 26, 28, 30, 2, -74, 84, 83, -30, -67, 3, -13, 49, 64, -59, -24}, spin = {-24, 16, 73, -5, 79, 19, -29, -34, 71, 2, -15, 56, -27, -21, -60, 73, 31, -89, 56, -24, 39, -7, -89, -79, -55, 6, -8, -1}},
            yaw = {switch = {-60, 60, 0, 171, 34, 179, -30, -8, 117, 86, 83, 142, 116, -158, -93, 152, -166, -74, 119, 12, -67, 10, -176, 176, 156, 177, -9, -173, 7, 3, -26, -32, -24, -178, -74, -58}, jitter = {-142, 23, -126, -95, -173, 1, 17, -94, 100, -145, -5, 106, 50, 22, 180, 45, -122, 162, 29, 45, 172, -29, -173, -74, -149, 14, 65, -43, 97, 83, -100, 147, -174, 11, 147, -97}, spin = {-166, -102, -3, 0, -79, -117, 64, -120, 23, -15, -93, 130, 44, -159, 32, -2, -18, 37, -1, 18, 50, -68, -110, -23, -33, -89, 79, 27, -114, 103, -114, -35, -23, 140, 67, -136}, three = {-90, 0, 90, 95, 15, 66, 111, 155, 6, 115, -121, 94, 38, 21, -56, -109, 26, -88}},
            ticks = {26, 2, 25, 26, 26, 7, 3, 5, 7, 26, 30, 13, 11, 3, 28, 21, 15, 15, 10, 28, 15, 3, 15, 15, 16, 18, 28, 24, 16, 5, 22, 17}, confidence = {55, 36, 5, 22, 71, 24, 49, 58, 31, 12, 37, 74, 19, 68, 9, 30, 3, 72, 37, 2, 39, 56, 13, 2}, route = {12, 1, 10, 3, 12, 9, 10, 7, 8, 9, 6, 7, 8, 5, 6, 7, 12, 9, 6, 11},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Crouch", seed = 8661,
            pitch = {switch = {-89, 0, 89, 49, 15, 43, -54, -3, 74, 49, -57, 65, -38, 49, 25, -13, -8, 33, -3, 2, 59, 7, -68, 9, -41, -29, 74, 40}, jitter = {24, 84, -11, 70, 80, 41, 83, -20, -68, 6, 40, -74, -20, 2, -63, 30, 21, 81, -31, 74, 12, 67, 19, -57, 34, -87, -54, 63}, spin = {75, 83, 33, -88, -34, -77, -22, 79, -31, -37, -42, 29, -2, 71, -88, -43, 50, 66, -59, -33, -35, -52, -73, -7, -70, -29, -3, -30}},
            yaw = {switch = {-60, 60, 0, -47, -177, 94, -130, 14, -117, 153, 1, 97, 162, -153, -43, -91, 169, 178, 104, -45, -11, -127, -19, 35, -86, 101, -129, 90, -114, -151, 154, 101, -172, 62, 41, 108}, jitter = {164, 47, 55, 48, -23, -84, -83, -12, 167, -78, -27, 121, 156, 27, 170, 163, -148, 53, 14, -72, -133, -166, -16, 86, 30, -62, -55, 160, 36, -131, 80, -81, -21, -110, -99, 69}, spin = {140, -78, 178, 143, 71, 159, -36, -98, 150, 52, -115, 85, 150, -154, 82, 56, -44, -72, -16, -39, 106, 156, -13, 137, 86, 136, 19, -71, 126, -51, 6, 98, 130, 79, -179, 30}, three = {-90, 0, 90, -123, 165, -19, -49, 177, 133, -179, 158, 49, 84, 26, -6, 9, 0, 164}},
            ticks = {12, 2, 3, 28, 25, 11, 28, 23, 6, 7, 9, 20, 29, 27, 6, 15, 5, 19, 28, 6, 19, 22, 4, 20, 11, 26, 8, 28, 30, 5, 18, 11}, confidence = {56, 25, 22, 31, 24, 69, 6, 83, 68, 13, 54, 27, 40, 81, 6, 31, 56, 85, 30, 95, 36, 73, 6, 31}, route = {1, 2, 11, 12, 9, 2, 7, 4, 5, 10, 3, 12, 5, 6, 7, 4, 5, 10, 7, 8},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Crouch Move"] = {
        [1] = {
            id = 1, state = "Crouch Move", seed = 6167,
            pitch = {switch = {-89, 0, 89, 89, -51, 76, 75, 87, 63, -72, 66, 84, -26, -51, -77, -59, -15, 5, 33, -51, -55, -30, 84, 17, 34, 48, 53, 30}, jitter = {-66, 83, 73, -69, 14, 74, 33, 70, -79, 64, -16, -55, -8, 81, 77, -16, 14, -10, 5, 21, 77, 30, 55, 67, -70, -10, -75, 53}, spin = {48, -34, -62, -48, 79, -44, -72, -10, -42, 21, 81, -15, 10, 34, 52, 27, 43, -25, -86, -86, 30, -89, -37, 1, 5, 48, -24, -40}},
            yaw = {switch = {-60, 60, 0, 78, 43, 19, 9, 100, -68, 166, -135, 113, 41, 102, -140, -147, 149, 88, 11, -79, -148, 131, -68, 80, -141, -173, 116, 121, -97, -52, -87, -45, -50, 130, 76, 74}, jitter = {121, -143, 21, -128, -164, -159, 56, 74, -85, -5, -163, 77, 35, -79, 133, 107, -168, -37, -19, -46, 91, 92, -65, 131, -25, 85, 130, -170, -7, -32, -161, 134, 161, -42, -4, 35}, spin = {37, 33, 144, -33, -70, 84, 103, -12, -102, 125, 110, 101, 29, 41, 45, 0, -64, -162, -109, -13, -31, 113, -62, -119, 91, -78, -157, -100, 143, 48, 126, -48, -49, 147, -144, -4}, three = {-90, 0, 90, 62, 24, -94, 150, -38, -179, -106, 22, 65, 23, -140, -103, -107, -20, 74}},
            ticks = {23, 4, 25, 12, 10, 4, 5, 30, 29, 14, 17, 24, 29, 6, 4, 18, 10, 13, 15, 29, 19, 13, 2, 16, 2, 17, 9, 19, 13, 20, 20, 7}, confidence = {62, 79, 8, 73, 86, 15, 4, 17, 54, 43, 48, 13, 82, 95, 12, 57, 50, 43, 20, 85, 38, 79, 80, 37}, route = {7, 8, 9, 2, 7, 12, 5, 10, 7, 4, 1, 6, 11, 4, 5, 6, 11, 8, 5, 6},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Crouch Move", seed = 6280,
            pitch = {switch = {-89, 0, 89, 69, 15, -20, 82, 21, -39, -48, -24, -6, -1, 41, 74, 4, 4, -19, -82, -60, 50, -75, -79, 89, 19, 76, 58, 1}, jitter = {33, 34, -30, -89, 80, -22, 40, -59, -2, 88, -43, 34, 17, -6, 49, 47, 33, -34, 6, 12, -60, -15, 8, 23, -85, -45, -70, 24}, spin = {-32, 33, 14, -68, -34, 39, -65, -76, 35, 45, 54, -42, 35, -53, -39, -89, 62, -49, -22, 21, 72, 45, -84, 73, -73, 76, -19, 47}},
            yaw = {switch = {-60, 60, 0, -140, -168, -66, -91, -179, 59, -128, -157, 68, 147, 107, -90, -89, 123, -21, -4, -136, -92, -6, 89, -121, 38, 112, -4, 23, 143, 155, 33, 88, 163, 9, -170, 180}, jitter = {66, -119, 142, -45, -14, 117, -44, 96, 42, 62, 176, 92, 141, -74, -178, -136, -134, -146, -94, -103, 147, 15, 92, -10, 154, -51, 70, 93, -68, 175, 19, -94, -47, -163, 111, 141}, spin = {-18, 57, -96, 110, 80, -1, 3, 70, 25, -169, 88, 56, 75, 106, 35, 118, -90, 90, -124, -70, 25, -24, 95, 41, -151, -154, 144, 163, 22, -166, -55, 85, 164, 26, -29, 102}, three = {-90, 0, 90, -156, 174, -179, 50, -16, -52, -39, 0, 20, 69, -135, -53, 11, -46, 25}},
            ticks = {9, 4, 24, 14, 9, 8, 30, 11, 28, 24, 17, 2, 18, 30, 19, 4, 29, 17, 12, 7, 15, 3, 20, 21, 18, 4, 18, 2, 27, 28, 24, 22}, confidence = {63, 68, 25, 82, 39, 60, 61, 90, 91, 44, 65, 66, 3, 8, 61, 58, 3, 56, 13, 26, 35, 96, 73, 18}, route = {8, 9, 10, 7, 4, 5, 2, 11, 4, 5, 10, 11, 8, 5, 6, 11, 8, 1, 6, 3},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Crouch Move", seed = 6393,
            pitch = {switch = {-89, 0, 89, 49, 81, 63, 89, 71, 38, -24, -51, 83, 24, -46, -17, 4, 23, 73, -81, 47, -87, 59, -63, 45, -59, 41, -53, 88}, jitter = {-47, -78, -70, 70, -33, 61, 47, 54, 75, -67, 46, -56, 42, 86, -42, -69, 52, 58, 70, -60, 45, -60, 24, -84, 16, -17, -2, -5}, spin = {67, -79, -26, -88, 32, -57, -58, -26, -67, 69, 27, 47, 60, 39, -67, -26, 81, 43, 42, 12, -2, 0, -68, -34, -88, 41, 49, 18}},
            yaw = {switch = {-60, 60, 0, 3, -18, -151, 170, -157, -175, -61, -179, 23, -168, 112, -100, 29, 97, -130, -19, 168, -36, -83, -175, 99, 157, 36, -64, -135, 22, -59, -148, -140, 15, -52, -55, -75}, jitter = {11, -95, -38, 98, 136, 32, -144, 178, 169, 69, 94, 47, -174, -69, 173, -78, -160, 166, -109, -160, -158, -122, -172, 150, -88, -127, 10, -5, 172, 21, 139, 39, 166, 137, -135, -114}, spin = {-73, 141, 85, -168, -131, -86, -97, 92, 92, -102, 66, 11, -180, 111, 85, -125, -116, 41, -139, 174, 21, -161, -109, -100, 28, 71, 84, 65, -99, 41, 65, -143, -44, -35, 86, -153}, three = {-90, 0, 90, -13, -37, 97, -50, 66, 75, 28, -22, 35, 115, -70, -63, 129, -72, -84}},
            ticks = {24, 12, 2, 16, 8, 12, 26, 29, 27, 5, 25, 9, 7, 25, 26, 27, 19, 13, 30, 14, 19, 22, 9, 26, 13, 12, 19, 6, 12, 7, 20, 16}, confidence = {64, 57, 42, 91, 92, 5, 18, 15, 28, 45, 82, 67, 24, 21, 58, 11, 4, 21, 6, 67, 32, 13, 66, 47}, route = {9, 6, 11, 12, 1, 10, 11, 8, 1, 6, 7, 8, 5, 6, 11, 4, 5, 6, 7, 4},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Crouch Move", seed = 6506,
            pitch = {switch = {-89, 0, 89, 29, -32, -33, -83, 5, -64, 0, -78, -7, 49, 46, -45, 67, 42, -14, -17, 38, 18, 14, -47, -62, -74, 69, 15, 59}, jitter = {52, -11, 6, 50, 33, -35, 54, -75, -27, -43, 19, -83, 67, -1, -70, -69, 71, 34, -45, -69, -29, 74, 40, -12, 1, -52, 3, 82}, spin = {-13, -12, 50, 71, -81, 26, -51, 87, 10, -86, 0, -43, 85, -48, 21, 37, -79, 19, -73, 3, -76, 18, -52, -78, 13, 69, 54, -11}},
            yaw = {switch = {-60, 60, 0, 146, 132, 125, 70, -75, -48, 6, 160, 38, -122, 117, -50, 147, 131, -179, -94, 51, -40, 141, -18, -102, -25, -100, 177, 128, -99, 148, 32, -7, -133, -173, 120, 31}, jitter = {-44, -71, 83, -120, -75, -53, 117, -161, -125, 136, 72, 2, -128, -64, -138, 40, 175, 57, -124, 84, -162, 102, -15, 9, 31, 158, -110, -163, 51, -133, -42, 172, 18, 16, -20, -8}, spin = {-128, 165, -155, -25, 19, -171, 164, 174, -142, -95, -16, 26, -134, 116, 75, -67, -142, -68, -154, 117, 77, 63, -12, 60, 147, -5, -36, -33, 141, -113, -116, -10, 169, -156, -100, -47}, three = {-90, 0, 90, 70, 113, 12, -150, 88, -159, 95, -44, -10, -140, -65, -13, -114, -98, 168}},
            ticks = {10, 12, 30, 18, 7, 16, 22, 10, 26, 15, 4, 16, 4, 28, 12, 21, 9, 9, 27, 21, 23, 12, 27, 10, 29, 28, 28, 18, 26, 15, 24, 2}, confidence = {65, 46, 11, 100, 45, 50, 75, 88, 65, 46, 51, 20, 45, 34, 7, 12, 57, 34, 99, 60, 81, 30, 59, 28}, route = {10, 7, 4, 5, 10, 3, 8, 9, 10, 7, 4, 5, 2, 7, 12, 1, 2, 7, 12, 1},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Crouch Move", seed = 6619,
            pitch = {switch = {-89, 0, 89, -54, 34, 50, -76, 55, 13, 24, 74, -34, 74, -41, -73, -49, 61, -38, 47, 29, -56, -31, -31, 10, 27, 34, 20, 30}, jitter = {-28, 56, -34, 30, -80, 48, 61, 38, 50, -19, -8, 6, -87, -88, 18, -6, -89, -53, 19, -78, 76, -87, 56, -56, -77, -24, 71, 53}, spin = {86, -61, 10, 51, -15, -70, -44, -42, 87, -62, 89, 46, -69, 44, -7, 37, -60, -68, -72, -69, -34, -27, -36, -6, -2, 34, -57, 76}},
            yaw = {switch = {-60, 60, 0, -72, -79, 40, -30, -53, 19, 73, 138, -7, -76, 122, 0, -96, 105, 73, -109, -6, 16, 4, 139, 118, 94, -176, 117, 30, -160, -6, 152, 126, 20, 67, -126, -164}, jitter = {-99, -47, -97, 23, 75, -138, 17, -79, 2, -158, 50, -43, -82, -59, -148, 158, 149, -52, -139, 27, -106, -35, 142, 169, -151, 22, -170, 100, -70, 14, 78, -56, -130, -105, 95, 98}, spin = {178, -172, 26, 118, 169, 105, 64, -165, -15, -28, -38, -19, -88, 121, 125, 51, -168, -117, 132, 60, 133, -74, 145, -141, -35, -141, -96, 170, 20, 94, 4, 123, 21, 84, 15, 59}, three = {-90, 0, 90, -148, -98, -73, 111, 170, -32, 162, -66, -55, -94, -60, 37, -56, -124, 119}},
            ticks = {25, 12, 8, 12, 6, 20, 18, 28, 25, 25, 12, 2, 22, 23, 19, 15, 7, 13, 24, 20, 19, 2, 8, 15, 24, 7, 8, 30, 11, 15, 20, 17}, confidence = {66, 35, 28, 9, 98, 95, 32, 13, 2, 47, 68, 73, 14, 95, 4, 13, 10, 99, 92, 1, 78, 47, 52, 57}, route = {11, 8, 5, 10, 7, 8, 5, 6, 7, 8, 5, 10, 7, 8, 1, 6, 11, 12, 1, 10},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Crouch Move", seed = 6732,
            pitch = {switch = {-89, 0, 89, -74, -79, -46, -69, -11, -89, 48, 47, 55, -17, 51, 15, 14, 80, 54, -68, 20, -14, -76, -15, -34, 12, 62, 88, -62}, jitter = {71, -56, 42, -53, -14, -48, 68, 88, -52, 5, -35, -84, 1, 4, -10, 57, -70, 39, 20, 29, -61, 47, 72, 16, 87, -59, -40, 24}, spin = {6, 6, 86, 31, 51, -50, -37, 71, -78, -38, 62, 19, -44, -43, -35, -79, 22, 87, -8, -78, 71, -72, -20, -50, -80, 62, 11, 47}},
            yaw = {switch = {-60, 60, 0, 71, 71, -45, -130, 29, 146, 140, 56, -52, -30, 127, -10, -38, 79, 24, -124, -63, 72, -133, -65, -83, -88, 49, 57, -128, 80, -160, -29, -102, -128, 6, -11, -58}, jitter = {-154, 37, 24, 166, -136, 138, -83, -57, 129, -91, 28, -28, -36, -54, -98, -85, 123, -101, -154, -30, -50, -172, -62, -32, -32, -54, 71, 2, 170, -140, -103, 77, 23, -166, -151, -97}, spin = {123, -148, 147, -100, -42, 20, -36, -83, 112, 39, -60, -64, -42, 126, 175, 169, 167, 135, 117, -57, 129, 150, -59, 79, 84, 144, 145, 72, -101, -120, -177, -105, 174, -37, 130, -136}, three = {-90, 0, 90, -5, 52, -158, 11, -169, 95, 169, -148, -100, -48, -55, 27, 62, -150, 10}},
            ticks = {11, 12, 7, 14, 5, 24, 14, 9, 24, 6, 20, 9, 11, 18, 5, 30, 26, 9, 21, 27, 23, 21, 26, 28, 11, 23, 9, 13, 25, 23, 24, 3}, confidence = {67, 72, 97, 70, 51, 40, 89, 86, 39, 48, 85, 26, 35, 8, 1, 14, 63, 64, 37, 42, 75, 64, 97, 38}, route = {12, 9, 10, 3, 4, 1, 2, 7, 4, 9, 2, 7, 4, 5, 6, 11, 8, 1, 2, 7},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Crouch Move", seed = 6845,
            pitch = {switch = {-89, 0, 89, 85, -13, 37, -62, 39, -12, 72, -43, -35, 8, -36, -13, 14, -80, 30, -4, -52, -88, -58, 1, 38, -66, 27, -86, 88}, jitter = {-9, 11, 2, -73, 52, 35, 75, 22, -38, 29, -62, 68, 26, -83, -38, -59, -51, 15, 84, 20, 44, 2, 88, -28, 9, -31, -35, -5}, spin = {-74, 73, 46, -52, -62, 33, -30, -58, -1, -14, 35, -71, 44, 49, 53, -16, 41, 0, 56, -87, -3, 62, -4, 22, 84, 27, 16, 18}},
            yaw = {switch = {-60, 60, 0, -147, -140, -130, 131, 51, -88, -154, 34, -97, 76, 132, 40, 80, 53, -85, -139, -120, 68, 91, 92, 77, 31, -27, -63, 135, -41, -13, 91, 91, 85, -115, 104, 48}, jitter = {152, 61, -156, -52, 14, 53, 178, 25, -105, -24, 6, -73, 10, -49, -108, -27, 97, 151, 132, -147, -54, 52, 95, -173, 147, 171, 11, -156, 49, 67, 17, -151, -125, 74, -36, 9}, spin = {68, -124, -33, 43, 108, -125, -136, -61, -122, 106, -82, -109, 4, 131, 165, -74, 141, 26, 102, -114, -176, 13, 98, -122, -98, 68, 85, -26, 139, 87, -57, 28, 26, -98, -116, -30}, three = {-90, 0, 90, 138, -159, 118, -89, -87, -139, -125, -170, -85, -2, -50, 77, 180, -116, -39}},
            ticks = {26, 12, 14, 16, 4, 28, 10, 27, 23, 8, 20, 16, 29, 13, 12, 24, 16, 13, 10, 5, 27, 11, 15, 4, 6, 2, 18, 17, 10, 2, 20, 18}, confidence = {20, 61, 14, 79, 4, 85, 46, 11, 76, 49, 2, 27, 56, 21, 50, 67, 16, 77, 30, 83, 24, 81, 90, 19}, route = {1, 10, 11, 12, 1, 6, 11, 4, 5, 10, 11, 4, 1, 6, 7, 4, 5, 6, 3, 8},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Crouch Move", seed = 6958,
            pitch = {switch = {-89, 0, 89, 65, 53, -59, -55, -27, 65, 33, -70, 54, 33, 56, 75, 77, -61, -57, -3, -61, 17, 76, -46, -6, -81, 55, -18, 59}, jitter = {-89, -38, 78, 86, -61, -61, 82, 72, 39, 53, 27, -22, 51, 9, 50, -59, 31, -72, -31, 11, -30, -43, -75, 44, -6, -66, 33, 82}, spin = {-38, -39, -57, -72, 4, -63, -23, 55, 76, 10, 8, 18, 69, -38, 25, 47, 60, -87, -59, 83, 39, 17, 12, -85, 6, 55, 84, -11}},
            yaw = {switch = {-60, 60, 0, -64, 10, 146, 31, 133, 39, -87, 12, -82, 122, 137, 30, -163, 27, -134, 147, 124, 124, -46, -112, -64, -151, -163, -123, 37, -162, -167, -90, -137, -63, 125, -142, 154}, jitter = {37, 85, -35, 91, 104, -32, 78, 47, 22, 43, -76, -118, 116, -44, -58, 91, 71, 102, 117, 157, 2, -85, -109, -13, -95, 95, -49, 107, -72, -87, -164, 42, 88, -47, 79, 115}, spin = {13, -100, 88, -175, -103, 151, 125, 21, 5, 173, -104, -94, 110, 136, -146, -16, 115, -23, 87, -171, -120, -124, -106, 98, 21, -68, 25, 177, 18, -67, 123, 161, -122, 142, -1, 76}, three = {-90, 0, 90, -80, -9, 33, 112, -65, -12, -58, 169, -130, 44, -45, 67, -63, -142, -148}},
            ticks = {12, 12, 13, 18, 3, 3, 6, 8, 22, 18, 28, 23, 18, 8, 27, 18, 6, 9, 7, 4, 23, 30, 4, 9, 22, 18, 19, 29, 24, 10, 24, 4}, confidence = {21, 50, 83, 88, 57, 82, 3, 84, 13, 50, 19, 80, 77, 34, 47, 68, 69, 42, 23, 76, 21, 98, 83, 48}, route = {2, 11, 4, 5, 10, 11, 8, 5, 2, 11, 8, 1, 10, 7, 12, 1, 2, 11, 4, 5},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Crouch Move", seed = 7071,
            pitch = {switch = {-89, 0, 89, 45, -60, 24, -48, 23, 79, 57, 82, 27, 58, -31, 47, -39, -42, 35, 61, -70, 59, 31, -30, 66, 20, 83, 50, 30}, jitter = {10, 29, 38, 66, 5, 22, 89, 6, -63, 77, 0, 67, 76, -78, 22, 4, 50, 83, 33, 2, 12, -88, 57, -63, -84, -38, -78, 53}, spin = {61, 28, 82, 87, 70, 20, -16, -74, -26, 34, -19, -72, -85, 54, -66, 47, 79, 68, -58, 11, -35, -28, -35, 50, -9, 20, 89, 76}},
            yaw = {switch = {-60, 60, 0, 79, 160, 61, -69, 155, 166, -20, -10, -127, 168, 142, 80, -45, 1, 118, 132, 67, 180, 178, 45, 96, -32, 122, 118, -61, 78, 40, 30, -4, 90, 64, -27, -101}, jitter = {-18, 109, 146, 174, -107, -117, -22, 129, 149, 110, -98, -163, 162, -39, -8, -152, 45, -7, 102, 100, 58, 139, 48, 147, 84, -41, -169, 9, 168, 60, -44, 175, -60, -168, -167, -140}, spin = {-42, -16, -92, -32, 47, 66, 25, 43, 132, -121, 175, -139, 156, 141, -156, 102, 149, -132, 72, 133, -124, 100, 51, -103, -161, -144, -95, 79, -103, 140, -118, -7, 91, 21, 114, -179}, three = {-90, 0, 90, 63, 141, -52, 12, 17, 115, 9, 147, -175, 150, -40, 117, -5, -168, 104}},
            ticks = {27, 20, 20, 20, 2, 7, 2, 26, 21, 28, 7, 9, 15, 3, 13, 12, 25, 13, 4, 11, 27, 20, 22, 22, 17, 26, 28, 12, 9, 18, 20, 19}, confidence = {22, 39, 100, 97, 10, 27, 60, 9, 2, 3, 88, 33, 98, 47, 96, 69, 22, 55, 16, 17, 18, 63, 76, 29}, route = {3, 8, 5, 10, 7, 4, 5, 2, 11, 12, 5, 6, 7, 8, 1, 6, 11, 12, 9, 2},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Crouch Move", seed = 7184,
            pitch = {switch = {-89, 0, 89, 25, 6, -72, -41, -43, -23, 81, 55, -63, 83, 61, 19, 24, 40, 11, -54, -79, -15, -14, -14, -41, 5, 48, 55, -62}, jitter = {-70, -83, -2, 46, 71, -74, -83, 56, 14, 38, -27, -23, -78, 14, -69, 67, 69, -4, -82, -70, -62, 46, 73, 72, 80, -73, -73, 24}, spin = {-19, -84, 42, 67, -43, -76, -9, 39, 51, 58, 70, 80, -60, -33, 85, -69, -81, -19, 6, 2, 70, -73, -19, -57, -87, 48, -22, 47}},
            yaw = {switch = {-60, 60, 0, -139, -51, -24, -169, -124, -68, 47, -32, -172, -147, 147, 130, 13, -25, 9, 117, 10, -125, 41, 142, -105, 147, -14, 58, 142, -43, -114, -151, 129, -58, -57, 88, 5}, jitter = {-73, 133, -34, -44, 43, 159, -122, 151, -85, 177, -120, -148, -153, -34, -18, -34, 19, -56, 87, 43, 54, 2, 145, 6, -158, -117, 132, -89, 47, -94, 136, -53, 93, 132, -52, -34}, spin = {-97, 8, 89, 51, -164, -19, -75, 125, -102, -54, 153, 177, -159, 146, -106, -141, 123, 180, -3, 16, -68, -37, -153, 57, -42, 81, -155, -19, 137, -14, 62, 126, -117, -40, -132, -73}, three = {-90, 0, 90, -155, -70, -137, -88, 39, -119, 76, 125, -160, -165, -35, 167, 113, 167, 55}},
            ticks = {13, 20, 27, 22, 30, 11, 27, 7, 12, 9, 15, 16, 4, 27, 20, 27, 15, 9, 30, 18, 2, 10, 11, 27, 4, 13, 8, 24, 23, 18, 24, 13}, confidence = {23, 28, 17, 6, 63, 72, 17, 82, 39, 4, 5, 86, 67, 60, 93, 70, 75, 20, 61, 58, 15, 80, 69, 10}, route = {4, 9, 6, 3, 4, 9, 2, 3, 8, 5, 6, 3, 12, 9, 2, 11, 4, 5, 10, 3},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Crouch Move", seed = 7297,
            pitch = {switch = {-89, 0, 89, 5, 72, 11, -34, 7, 54, -74, 28, 26, -8, -26, -72, 24, 59, -76, 10, 28, -89, -59, 2, -85, -73, 76, -56, 88}, jitter = {29, -16, 74, 26, -42, 9, 40, -10, -88, 62, -54, -50, 10, -73, 82, -49, 88, 88, -81, -79, 43, 1, 89, -35, 2, -45, -5, -68}, spin = {80, 46, -61, 47, 23, 7, -2, 89, -51, 19, 43, -10, -35, 59, 57, -6, -62, -43, 70, -7, -67, 61, -3, 15, 77, 13, 46, 18}},
            yaw = {switch = {-60, 60, 0, 4, 99, -109, 92, -102, 59, 114, -114, 144, -101, 152, 120, 131, -51, -40, 102, -47, -129, -96, -62, 115, -95, -90, -2, 44, -164, 93, -31, -99, 155, -178, -158, 111}, jitter = {-128, -144, 87, 99, -168, 74, 139, -128, 42, -117, -142, 168, -107, -29, 32, 24, 53, -165, 12, -74, 110, -135, -59, 166, 21, 108, 12, 114, -74, 113, -105, 80, -55, 11, 123, 72}, spin = {-152, 32, -151, -167, -14, -104, -175, 147, 25, 13, 131, 132, -113, 151, -56, -23, 97, 71, -18, -41, -12, -174, -56, -84, 137, 5, 86, -117, 16, 133, -179, -102, 96, -161, -17, 33}, three = {-90, 0, 90, -12, 80, 139, 173, 121, -52, 143, 43, 156, -119, -30, 157, -130, 141, -54}},
            ticks = {28, 20, 26, 24, 29, 15, 23, 25, 11, 19, 23, 23, 22, 22, 6, 21, 5, 5, 19, 25, 27, 8, 29, 3, 28, 21, 9, 28, 8, 26, 20, 28}, confidence = {24, 17, 86, 15, 16, 17, 74, 7, 76, 5, 22, 87, 88, 73, 42, 23, 28, 33, 54, 51, 64, 97, 62, 39}, route = {5, 10, 11, 8, 1, 2, 11, 12, 5, 6, 3, 12, 9, 10, 7, 4, 1, 6, 11, 12},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Crouch Move", seed = 7410,
            pitch = {switch = {-89, 0, 89, -15, -41, -85, -27, -59, -48, -50, -62, -64, 17, -50, 79, 87, 78, 79, 11, 19, 16, 75, 18, -13, -88, 41, -51, 59}, jitter = {-51, 51, 34, 6, 24, -87, 47, 40, -11, 86, -81, 39, 35, 19, -9, -49, -72, 64, -17, -88, 85, -44, -74, 37, -76, -17, 0, 82}, spin = {0, -66, 78, 27, 89, -89, 5, -40, 26, 43, 16, 79, 53, -28, -34, 57, -43, 49, -45, -16, 38, 16, 13, -29, -1, 41, 51, -74}},
            yaw = {switch = {-60, 60, 0, 147, -112, 167, -8, -20, -175, 121, -136, 159, 5, 157, 170, -112, -77, -149, 27, -164, -73, 128, 95, -86, 84, 135, -122, -54, 76, -121, 149, 34, 7, 62, -43, -144}, jitter = {178, -120, -93, -119, -18, -11, 39, -106, 169, -50, -164, 123, -61, -24, 22, 142, 27, 87, -3, -131, 166, 89, 98, 25, 140, 32, -48, 16, 166, -41, 75, -148, 158, -110, -123, 178}, spin = {154, 56, 30, -24, 136, 172, 86, -132, 92, 80, 109, 147, -67, 156, -66, 35, 71, -38, -33, -98, 44, 50, 101, 76, -105, -131, 26, 86, -105, -21, 1, 31, -52, 79, 98, 139}, three = {-90, 0, 90, 71, -131, 54, 73, 143, 75, -151, 21, 111, -73, -25, -154, -12, 115, -103}},
            ticks = {14, 20, 4, 26, 28, 19, 19, 6, 10, 29, 23, 30, 11, 17, 13, 15, 24, 9, 16, 24, 2, 27, 10, 16, 15, 8, 18, 11, 22, 5, 24, 14}, confidence = {25, 54, 3, 24, 69, 62, 31, 80, 13, 6, 39, 40, 9, 86, 39, 24, 81, 98, 47, 92, 61, 14, 55, 20}, route = {6, 11, 12, 1, 10, 7, 8, 1, 2, 7, 12, 9, 6, 11, 8, 1, 10, 11, 12, 9},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Crouch Move", seed = 7523,
            pitch = {switch = {-89, 0, 89, 81, 25, -2, -20, -9, 29, -26, -89, 88, 42, 42, -12, -29, -82, -8, 75, 10, 58, 30, 34, 59, 13, 69, 17, 30}, jitter = {48, -61, -69, -14, -89, -4, 54, -26, 66, -69, 71, -51, 60, -5, -37, 14, -53, -23, 47, 82, 11, -89, -58, -7, 88, -52, 68, 53}, spin = {-80, 1, -25, 7, -24, -6, 12, 73, -76, 67, -11, 52, 78, 64, -62, 57, -24, -38, 19, -88, -36, -29, 29, 43, -16, 69, -60, 76}},
            yaw = {switch = {-60, 60, 0, -71, 38, 82, -108, 2, -48, -173, -158, 114, 51, 162, 160, 6, -103, 163, 12, 140, -17, -9, -109, 134, -158, 59, 179, 149, -45, 86, -92, 167, 160, 1, 72, 22}, jitter = {123, -96, 28, 24, 132, -96, -61, -24, -125, 17, 115, 78, 45, -19, 72, -101, 1, 38, -18, 173, 162, -48, -106, -176, -42, -104, -108, -82, 45, 106, -166, -15, -50, -171, -8, -77}, spin = {99, 80, 151, 119, -75, 87, -14, -110, -142, 147, 87, 102, 39, 161, -16, 153, 45, -87, -48, -155, 40, -27, -103, -125, 14, 154, -34, -12, 135, -175, 121, 164, 161, 18, -148, -116}, three = {-90, 0, 90, -147, 19, -31, -27, 165, -159, -84, -1, 66, -27, -20, -164, 46, 89, 149}},
            ticks = {29, 20, 3, 20, 27, 23, 15, 24, 9, 10, 2, 16, 29, 12, 28, 9, 14, 5, 13, 2, 6, 17, 28, 21, 10, 24, 19, 23, 7, 13, 20, 29}, confidence = {26, 43, 72, 33, 22, 7, 88, 5, 50, 7, 56, 93, 30, 99, 36, 25, 82, 63, 40, 33, 58, 31, 100, 49}, route = {7, 12, 5, 6, 7, 12, 5, 10, 11, 8, 9, 2, 3, 12, 1, 6, 7, 12, 5, 6},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Crouch Move", seed = 7636,
            pitch = {switch = {-89, 0, 89, 61, -88, 81, -13, -75, -73, -2, 63, -2, 67, -45, -40, -29, -63, -32, -40, 1, -16, -15, 50, 15, -2, 34, 85, -62}, jitter = {-32, 69, 70, 82, -23, 79, 61, 24, -36, -45, -19, 38, 85, 87, -65, 77, -34, -47, -68, 10, -63, 45, -42, 65, 10, -24, -43, 24}, spin = {19, 68, -65, -13, 42, 77, 19, -56, 1, -88, -38, -38, -76, -23, 26, -59, -5, -62, 20, 82, 6, -74, 45, -1, 85, 34, -55, 47}},
            yaw = {switch = {-60, 60, 0, 72, -173, -3, 153, 84, 79, -106, -180, 69, 97, 167, -151, 64, -69, 54, -3, 83, -21, -146, 48, -67, 21, -77, 59, 51, -166, -68, 88, -61, 12, -120, -174, 128}, jitter = {68, -72, -152, 167, -79, 180, -161, -2, 2, 24, 93, 93, 91, -14, 122, -43, -25, -71, -33, 116, -143, -125, 51, -16, 77, -180, 133, 121, -76, -48, 14, 118, 163, 69, 107, 89}, spin = {44, 164, -29, -99, 75, 2, -114, -28, -15, -147, 5, 57, 85, 166, -26, -90, 19, 165, -123, 89, 96, -164, 54, 95, -168, 18, -154, -110, 14, 32, -60, -64, -47, -103, -33, 50}, three = {-90, 0, 90, -4, 169, -116, -127, -114, -32, -17, -23, 81, 79, -15, -114, 164, 63, 40}},
            ticks = {15, 20, 10, 22, 26, 27, 11, 5, 8, 20, 10, 23, 18, 7, 14, 24, 4, 9, 10, 9, 10, 7, 17, 5, 26, 3, 28, 27, 21, 13, 24, 15}, confidence = {27, 32, 89, 94, 75, 52, 45, 78, 87, 8, 25, 46, 51, 12, 85, 26, 35, 76, 33, 74, 7, 48, 93, 30}, route = {12, 1, 6, 11, 4, 5, 2, 11, 8, 9, 6, 11, 12, 1, 2, 11, 4, 5, 6, 7},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Crouch Move", seed = 7749,
            pitch = {switch = {-89, 0, 89, 41, -22, -78, -6, -25, 4, 22, 36, 87, -87, 47, -68, 34, -44, 60, 24, -71, 89, -60, 3, 87, -80, 62, -89, 88}, jitter = {67, -43, -33, 62, 43, -17, 68, -42, 41, -21, -46, 11, -69, 0, 23, 77, -15, 45, -67, 1, -21, 0, -26, 21, -5, -59, -38, -68}, spin = {-61, -44, 11, 83, -71, -19, 26, 57, 78, -64, 51, 51, -51, -47, -2, 4, 14, 30, 84, 73, -68, 60, 61, 71, 70, 62, 13, 18}},
            yaw = {switch = {-60, 60, 0, -146, -23, -88, 53, 106, 146, -39, 159, 84, 143, 172, -101, -179, -95, -55, -18, 26, 35, 138, -156, 93, 140, -153, -1, -47, 74, 139, -153, 132, -136, 120, -59, -127}, jitter = {13, -48, -31, -51, 71, 95, 100, 80, 129, 91, 71, 48, 137, -9, 112, 75, -51, -120, -108, -1, -87, 99, -153, -157, -105, 45, 73, 23, 164, 159, 134, -110, 15, -52, -139, -166}, spin = {-71, -173, 92, 44, -136, -83, 147, -6, 112, -140, -17, 12, 131, 171, 24, -32, -7, 116, -138, 32, 152, 60, -150, -106, -49, -58, 147, 93, -107, 179, 60, 69, 166, 137, 82, 156}, three = {-90, 0, 90, 139, -42, 160, 134, -92, 95, 50, -45, 36, 125, -10, -64, -79, 37, -9}},
            ticks = {22, 28, 9, 24, 25, 2, 7, 23, 7, 30, 18, 30, 15, 2, 21, 18, 2, 5, 7, 16, 6, 26, 6, 10, 21, 19, 8, 10, 6, 21, 20, 30}, confidence = {28, 21, 58, 3, 28, 97, 2, 3, 24, 9, 42, 47, 20, 25, 82, 79, 88, 41, 78, 67, 4, 65, 86, 11}, route = {1, 10, 11, 8, 1, 10, 11, 8, 5, 10, 7, 8, 9, 2, 3, 8, 1, 10, 7, 4},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Crouch Move", seed = 7862,
            pitch = {switch = {-89, 0, 89, 21, 44, 5, 1, 88, 81, 46, 9, -3, 1, -40, 20, -82, -25, -27, 25, -80, -48, 74, 19, 43, 84, 27, -21, 59}, jitter = {-76, 24, -73, 42, -70, 66, 75, 8, -61, 3, -73, -79, -44, -87, -5, -39, 4, 21, -3, -8, 84, -45, -73, -86, -83, -31, 30, 82}, spin = {38, 23, -29, 63, -5, 64, 33, -72, -87, -40, 24, -39, -26, 45, 86, 4, -83, 6, -31, 64, 37, 15, 77, -36, -8, 27, 81, -74}},
            yaw = {switch = {-60, 60, 0, -63, 127, 128, -47, -173, -88, 28, 77, 39, -172, -124, -111, -61, -121, -104, -33, -91, 91, 1, 1, -48, -42, 132, -61, -145, -47, -75, 27, -96, 77, 59, 56, -21}, jitter = {-42, -24, 150, 92, -140, 10, 0, 102, -105, 158, 49, 3, -178, -4, 162, -168, -77, 132, -123, -58, -91, -38, 4, 3, 14, -31, 13, -75, 43, 5, -47, 83, -133, -173, -24, -60}, spin = {-126, -149, -88, -174, 14, -168, 47, 76, -122, -73, -39, 27, 177, 176, 14, 86, -33, 7, -153, -25, 148, -77, 7, 114, 130, 167, 27, -5, 133, 25, -121, -159, 18, 16, -164, -99}, three = {-90, 0, 90, -79, 108, 75, 34, -10, -139, 117, -127, -9, 171, -5, -74, -21, 11, -118}},
            ticks = {8, 28, 16, 26, 24, 6, 3, 4, 6, 11, 26, 16, 4, 26, 7, 12, 21, 30, 25, 15, 10, 16, 24, 15, 8, 27, 9, 22, 28, 29, 24, 16}, confidence = {29, 10, 75, 12, 81, 42, 59, 76, 61, 10, 59, 100, 41, 38, 31, 80, 41, 54, 71, 8, 1, 82, 79, 40}, route = {2, 11, 12, 1, 10, 3, 8, 9, 2, 11, 4, 5, 2, 3, 8, 1, 10, 11, 8, 1},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Crouch Move", seed = 7975,
            pitch = {switch = {-89, 0, 89, 1, -69, 88, 8, -41, -21, 70, -81, -30, 26, 52, -8, -19, -6, -51, 89, -89, 57, 29, 35, -64, 6, 55, -16, -33}, jitter = {23, -88, 66, 22, -4, -30, 82, -58, -47, 27, 79, 10, 44, 5, 83, 24, 23, -66, 61, -17, 10, 89, -57, -14, 81, -66, 35, 53}, spin = {-42, -26, -69, 43, 61, -32, 40, 41, -10, -16, -3, -66, 62, -42, 58, 67, -64, -81, 33, -8, -37, 33, 30, -80, -23, 55, 86, 76}},
            yaw = {switch = {-60, 60, 0, 80, -84, 43, -147, -151, 39, 95, 55, -6, -126, -119, -61, -3, -147, 148, -108, -148, 87, -136, 98, 112, 77, -4, 180, 58, -168, 132, 147, 37, -131, -62, 171, 85}, jitter = {-97, 60, -30, 175, 10, -75, -100, -177, 22, -136, 27, -42, -132, 61, 152, -50, -103, 23, -138, -115, -35, -175, 161, -138, -168, -167, -107, -173, -78, -149, 73, -145, 20, 127, 91, 46}, spin = {180, -125, 93, -31, 104, 108, -53, 98, 5, -6, -61, -18, -138, -180, 64, -157, -59, -42, -168, -82, -157, 147, 164, -87, -112, 91, -33, -103, 12, -129, -1, 34, -130, -45, -49, 7}, three = {-90, 0, 90, 64, -103, -70, -66, 12, -12, 124, -149, -54, -144, 0, -24, 97, 45, -167}},
            ticks = {23, 28, 23, 28, 23, 10, 28, 22, 5, 21, 26, 23, 22, 21, 14, 27, 11, 5, 22, 22, 14, 6, 13, 28, 3, 14, 18, 5, 13, 8, 28, 2}, confidence = {30, 99, 92, 21, 34, 87, 16, 1, 98, 11, 76, 53, 62, 51, 28, 81, 94, 19, 64, 49, 50, 99, 72, 21}, route = {3, 12, 1, 6, 7, 8, 5, 6, 3, 12, 1, 10, 11, 4, 9, 6, 7, 4, 9, 10},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Crouch Move", seed = 8088,
            pitch = {switch = {-89, 0, 89, -19, -3, -8, 15, 72, -7, -85, 71, 59, 51, -35, 80, -19, 13, 41, -26, 81, -17, -16, 51, 8, -9, 20, 52, -62}, jitter = {-57, -21, -37, 2, 62, 53, 89, -8, 30, 51, 52, -80, 69, -82, 55, 87, -74, 26, -54, -89, 52, -72, -41, -58, 3, -38, -76, -39}, spin = {57, 41, 7, 23, -52, 51, 47, -88, 67, 8, -30, 23, 87, 50, 30, -49, -45, 74, 34, -17, 5, -12, 46, -8, 78, 20, -25, 47}},
            yaw = {switch = {-60, 60, 0, -138, 66, -42, 114, -69, 166, 162, 33, -51, -20, -114, -71, 115, -173, 99, -123, 156, 143, 88, -106, -29, -105, -80, 120, -40, 72, -22, -34, 170, 82, 178, -75, -170}, jitter = {-152, 84, 91, -43, 160, -160, 161, -155, 149, -69, -55, -27, -26, 66, -159, 8, -129, -26, -153, -172, 21, 49, -103, 22, -49, 118, -167, 30, 162, -2, -108, -12, -128, 6, -155, 152}, spin = {125, -101, -147, 52, -107, 23, -153, 180, 132, 61, -83, -63, -92, -115, 114, -39, -85, -151, 178, 162, -101, 10, -100, 73, 67, -45, -93, 160, -109, 78, 179, 167, 23, -166, 66, 113}, three = {-90, 0, 90, -154, 47, -155, -166, 94, 115, -170, -171, -39, -98, 5, -34, -146, 19, 85}},
            ticks = {9, 28, 22, 30, 22, 14, 24, 3, 4, 23, 5, 30, 11, 16, 29, 21, 30, 30, 19, 29, 10, 25, 2, 4, 19, 22, 27, 9, 27, 16, 24, 25}, confidence = {31, 36, 61, 30, 87, 32, 73, 74, 87, 12, 93, 6, 83, 64, 25, 34, 47, 84, 57, 90, 47, 16, 65, 50}, route = {4, 1, 6, 11, 4, 5, 2, 7, 12, 1, 10, 7, 8, 5, 2, 11, 4, 5, 2, 11},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Crouch Move", seed = 8201,
            pitch = {switch = {-89, 0, 89, -39, 63, 75, 22, -57, 70, 55, 44, -31, 76, 57, 52, 44, 32, 17, 38, 9, 25, 2, 67, -36, -87, 48, -59, 88}, jitter = {42, 46, -77, -18, -51, -43, -83, -74, -72, 75, -38, 72, -85, 10, 27, 87, -55, 2, -53, 81, -22, 62, -25, 14, -12, -73, -8, -68}, spin = {-23, -71, -33, 3, 14, -45, 54, 25, -35, 32, -57, -67, -67, -37, -61, 14, -26, -13, -81, -26, -69, -57, 62, 64, 63, 48, -20, -45}},
            yaw = {switch = {-60, 60, 0, 5, -145, -127, 14, -47, -68, -132, 11, -36, 26, -109, -21, -128, 162, -10, -138, 99, -162, -49, 51, 131, 14, 145, 0, -138, -49, -176, 86, -58, -66, 57, 100, -64}, jitter = {154, 108, -89, 100, -51, 116, 61, -73, -85, -2, -77, -72, 20, 71, -109, 126, -155, -135, -168, 72, 77, -88, 54, -179, 130, 42, 74, -68, 41, -156, 12, 121, 85, -115, -40, -103}, spin = {70, -77, 34, -166, 43, -62, 48, -159, -102, 128, -165, -108, 14, -110, 104, 19, -51, 101, 103, 105, -105, -127, 57, -68, -175, -121, 148, 2, 131, -76, -62, -61, -125, 74, -120, -142}, three = {-90, 0, 90, -71, -164, 121, 95, 116, -119, -103, 168, -84, 8, 70, 16, -28, -7, 36}},
            ticks = {24, 28, 29, 3, 21, 18, 20, 21, 24, 4, 13, 8, 29, 11, 15, 15, 20, 5, 16, 7, 14, 15, 12, 17, 14, 9, 28, 21, 12, 16, 28, 11}, confidence = {32, 25, 78, 39, 40, 77, 30, 99, 24, 13, 62, 7, 4, 77, 74, 35, 100, 97, 2, 83, 44, 33, 58, 31}, route = {5, 2, 7, 4, 1, 10, 11, 4, 9, 2, 7, 4, 5, 6, 3, 8, 1, 10, 3, 8},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Crouch Move", seed = 8314,
            pitch = {switch = {-89, 0, 89, 57, -50, -21, 29, 56, -32, 79, 17, 58, -78, -30, 24, -72, -65, -70, -77, 0, -49, -43, 83, 36, 77, 13, -54, 59}, jitter = {-38, -3, -1, -38, 15, 40, -76, -24, 5, -80, -65, -18, -60, -77, -64, -29, -36, -85, 11, 72, 83, 17, -9, 86, 89, -45, -3, 82}, spin = {76, -4, 43, -17, 80, 38, 61, 75, 42, 56, 32, 22, -42, 55, -89, 14, -7, 79, -17, -35, 36, 77, 78, 20, -15, 13, 48, -74}},
            yaw = {switch = {-60, 60, 0, 148, 5, 149, -86, 35, 59, -65, -11, -81, 72, -104, 29, -10, 136, -119, -153, -18, -166, 175, -153, -70, -168, 69, -60, 65, -170, 31, -95, 75, 87, -4, -146, 42}, jitter = {99, 132, 32, -118, 99, 31, -39, -51, 42, 65, -99, -117, 66, 76, -119, -117, 180, 177, 118, 15, 73, 136, -150, 41, -112, -94, 14, -166, -80, 51, -169, -107, -63, -176, 75, 3}, spin = {15, 7, 155, -23, -168, -147, -52, -77, 25, -166, 174, -93, 60, -105, 154, 137, -77, 52, 88, 48, -49, 97, -147, 92, 4, 104, 88, -96, 10, 71, 118, 72, 88, 13, -5, -36}, three = {-90, 0, 90, 72, -14, 36, -5, -163, 8, -36, 146, -129, 54, 75, 6, 30, -33, -73}},
            ticks = {10, 7, 28, 26, 20, 22, 16, 2, 23, 14, 21, 23, 26, 14, 22, 9, 10, 30, 5, 6, 18, 5, 30, 22, 30, 17, 8, 4, 26, 24, 24, 26}, confidence = {33, 14, 47, 48, 93, 22, 87, 72, 61, 66, 79, 60, 73, 90, 71, 36, 53, 62, 95, 24, 93, 50, 3, 12}, route = {6, 3, 12, 9, 10, 3, 8, 5, 6, 3, 8, 1, 2, 7, 8, 1, 6, 3, 4, 5},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Crouch Move", seed = 8427,
            pitch = {switch = {-89, 0, 89, 37, 16, 62, 36, -73, 45, -76, -10, 31, 10, 62, -67, -9, -46, 22, -76, -9, 56, -88, -80, -71, -1, 41, 14, -33}, jitter = {61, 64, -41, 58, 81, -56, -69, 89, 82, 60, 87, 71, -35, 15, 87, 34, -17, 70, 75, 63, -54, -28, 7, 42, 74, -80, 65, 53}, spin = {-4, 63, 3, -37, -33, -58, 68, 9, -60, 80, 5, -5, -17, -32, -1, 77, 12, 55, 47, 72, 78, 32, -85, -87, 86, 41, -63, 76}},
            yaw = {switch = {-60, 60, 0, -70, 155, 64, 175, 57, -175, 2, -33, -126, 118, -99, 19, 48, 110, -168, 133, -75, -110, 38, 4, 150, -49, -67, -120, -33, 70, 178, 25, -153, -61, -125, -31, -153}, jitter = {44, 156, -148, 25, -112, -54, -139, 31, 169, 132, -121, -102, 112, 81, -69, 1, -147, 68, 103, -42, 129, -1, 7, -160, 67, -170, -46, 97, 160, -103, -49, 26, 90, 64, -171, 169}, spin = {-40, 31, -25, 120, -18, 129, -152, -55, 152, -99, 152, -138, 106, -100, 144, -106, -103, -57, 73, -9, 7, -40, 10, -109, 123, 28, -32, 167, -111, -83, -123, -156, -60, -108, 110, 70}, three = {-90, 0, 90, -146, 136, -49, -105, -141, 75, 31, 64, -174, 100, 80, 56, 148, -59, 179}},
            ticks = {25, 7, 6, 28, 19, 26, 12, 20, 22, 24, 29, 30, 15, 9, 8, 24, 29, 5, 2, 13, 14, 24, 19, 27, 25, 4, 9, 8, 11, 3, 28, 12}, confidence = {34, 3, 64, 9, 46, 67, 44, 97, 98, 67, 96, 13, 94, 3, 20, 37, 6, 75, 88, 65, 90, 67, 96, 41}, route = {7, 12, 1, 2, 7, 8, 5, 2, 3, 8, 5, 6, 7, 8, 9, 6, 3, 4, 5, 2},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Crouch Move", seed = 8540,
            pitch = {switch = {-89, 0, 89, 17, 82, -34, -20, 40, -57, -52, 79, -59, 35, -25, 84, -9, -27, -2, -12, -18, -81, 46, -64, 64, -16, 69, 19, -62}, jitter = {-19, -48, 35, 38, -32, 27, -62, -40, -20, 84, 60, -19, 53, -72, -4, -82, 2, -17, -40, -9, 51, -73, 23, -65, -4, -52, 70, -39}, spin = {-84, -49, 79, 59, 33, 25, 75, 59, 17, 41, -22, 84, 71, 60, -29, -39, 31, -32, -68, 63, 4, -13, -69, 48, 71, 6, -58, 47}},
            yaw = {switch = {-60, 60, 0, 73, -56, -21, 75, 139, -48, 69, -115, -171, 164, -94, 69, 166, 84, 84, 118, -132, -54, -99, 161, -51, 130, -143, 121, -131, -51, 24, -156, -20, 152, 115, 84, -47}, jitter = {-11, 180, -27, 168, 38, -139, 122, 53, -65, -162, -143, -147, 158, 86, -79, 59, -173, -41, 88, -99, -176, -138, 164, 0, -175, 55, -166, -61, 39, 44, 131, 159, -58, -57, -56, -86}, spin = {-95, 55, 96, -98, 132, 44, 109, 27, -142, -32, 130, 178, 152, -95, -167, 12, -129, -106, 58, -126, 3, -177, 167, 111, -59, -48, -92, 69, -172, 124, 57, -23, 93, 132, -136, -125}, three = {-90, 0, 90, -3, -75, -134, 156, -59, -159, 98, 42, -159, 146, 85, 106, -95, -85, 130}},
            ticks = {11, 7, 5, 30, 18, 30, 8, 30, 21, 5, 29, 8, 4, 4, 15, 18, 19, 30, 28, 20, 18, 14, 8, 11, 12, 12, 18, 20, 25, 11, 24, 27}, confidence = {87, 92, 33, 18, 99, 12, 1, 70, 35, 68, 13, 14, 15, 64, 17, 90, 59, 40, 81, 6, 87, 32, 89, 22}, route = {8, 1, 6, 11, 4, 1, 2, 3, 12, 9, 2, 3, 4, 9, 10, 11, 12, 9, 10, 3},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Crouch Move", seed = 8653,
            pitch = {switch = {-89, 0, 89, -3, -31, 49, -13, -89, 20, -28, 52, 30, 60, 67, -7, 54, -8, -89, 52, 89, 24, 1, 68, -43, 85, 34, 87, 88}, jitter = {80, 19, -5, 18, 34, -69, -55, 73, 57, -71, 33, -46, 78, 20, -32, -82, 21, 75, 24, -18, -23, 61, -24, 70, -19, -87, -41, -68}, spin = {-48, 81, 39, 39, -80, -71, 82, -7, -85, 65, -49, -6, -83, -27, -57, 24, 50, -56, -67, 54, -70, -58, -53, -59, -7, 34, 10, -45}},
            yaw = {switch = {-60, 60, 0, 156, 94, -106, -25, 161, 79, 136, -137, -156, -91, -89, 59, -77, 58, 35, 103, 172, -58, 125, -43, 109, -112, 82, 61, 132, -172, -130, -36, 173, 4, 54, -162, 59}, jitter = {-126, -97, 154, -50, -173, 137, 22, 135, 2, -95, 136, 169, -97, 91, -29, 177, 162, -90, 73, 145, -180, 86, -40, -141, 4, -21, 135, -159, -82, -110, -110, -69, 155, -178, 59, 20}, spin = {-150, 79, -84, 45, -79, -41, 9, 49, -15, 35, 108, 133, -163, -90, -117, 70, -155, 146, -17, 178, 59, 47, -37, -90, 60, 177, -152, -89, 68, -30, 177, 110, -55, 11, -21, -19}, three = {-90, 0, 90, 140, 75, 142, 56, -37, -32, 165, 20, 157, -169, 90, 96, 23, -111, 21}},
            ticks = {26, 7, 12, 3, 17, 5, 4, 19, 20, 15, 8, 15, 22, 28, 30, 12, 9, 26, 25, 27, 22, 12, 26, 16, 7, 28, 27, 3, 10, 11, 28, 13}, confidence = {88, 29, 50, 27, 52, 57, 58, 95, 72, 69, 30, 67, 36, 77, 14, 91, 60, 5, 26, 99, 36, 49, 82, 3}, route = {9, 2, 7, 4, 1, 6, 11, 12, 9, 10, 11, 12, 1, 6, 3, 8, 9, 10, 11, 12},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Crouch Move", seed = 8766,
            pitch = {switch = {-89, 0, 89, -23, 35, -47, -6, 24, -82, -4, 25, 3, 85, -20, -35, -62, 11, 66, -63, 80, -50, -44, 84, -87, 70, 62, -24, -4}, jitter = {0, 86, -45, -2, -79, 14, -48, -56, -45, -47, -57, 43, -76, -67, -60, -19, 40, 51, 25, -27, 82, 16, -8, -37, 82, -59, 27, 82}, spin = {51, -31, -1, 19, -14, 12, 89, 43, -8, 89, -76, 83, -58, 65, 31, 24, 69, 36, -3, 45, -28, 76, 79, 13, -22, -1, 15, -74}},
            yaw = {switch = {-60, 60, 0, -62, -117, 170, -125, -118, 146, 143, -159, 160, -45, -84, 109, 41, 92, -74, 88, 55, -2, -12, 54, -32, 67, 6, -59, -26, 68, 77, 144, -55, 157, -67, -47, 165}, jitter = {180, -73, -26, 93, -23, 52, -78, 157, 129, -28, 114, 124, -51, 96, 21, -66, 136, 162, -2, 88, -124, -51, 117, 19, 123, -157, 15, 104, 158, 97, 70, 124, 7, 122, 174, 126}, spin = {156, 103, 97, -173, 71, -126, -91, 131, 112, 102, 26, 148, -57, -85, -127, -173, 180, 37, -32, 121, 115, -90, 120, 130, -122, 101, 89, 174, -53, 117, -4, -58, 158, -50, 94, 87}, three = {-90, 0, 90, -78, -136, 57, -44, 45, 95, -129, -2, 112, -123, 95, 146, 81, -137, -28}},
            ticks = {12, 7, 19, 5, 16, 9, 29, 29, 19, 25, 16, 30, 11, 23, 16, 6, 28, 30, 22, 26, 18, 2, 15, 21, 23, 7, 28, 15, 24, 19, 24, 28}, confidence = {89, 18, 67, 36, 5, 2, 15, 68, 9, 70, 99, 20, 57, 90, 63, 92, 13, 18, 19, 40, 33, 66, 75, 32}, route = {10, 3, 8, 9, 10, 11, 8, 1, 6, 11, 8, 9, 10, 7, 4, 1, 6, 3, 12, 9},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Crouch Move", seed = 8879,
            pitch = {switch = {-89, 0, 89, -43, -78, 36, 1, 74, -5, 20, -2, -87, -69, 72, 53, 1, 30, -21, -62, 71, -8, -89, -79, -15, -8, 27, -19, -33}, jitter = {-80, 37, 31, -22, -13, 34, -41, 57, 32, -23, -84, -47, -51, 25, 28, 44, 59, -36, 89, -36, -55, -29, 8, 35, 67, -31, 32, -10}, spin = {-29, 36, 75, -1, 52, -84, -83, -23, 6, -66, 13, 56, -33, -22, 3, 87, 88, -51, 61, -27, 77, 31, -84, -31, 79, 27, 83, 76}},
            yaw = {switch = {-60, 60, 0, 81, 33, 85, 136, -96, -88, -151, 180, 115, 1, -79, 99, 99, 66, -123, 73, -2, 54, -149, -150, 128, -175, -130, -119, -124, -53, -137, -97, 78, 9, 173, 68, -90}, jitter = {125, -49, 95, 176, 127, -33, -178, -122, -105, -21, 92, 139, -5, 101, 11, 52, 110, 113, -17, 31, -68, 173, -147, -122, -59, 128, -45, -54, 97, -57, -171, -104, 160, 1, -72, -129}, spin = {101, 127, -143, -30, -140, 150, 170, 153, -122, 169, 4, 103, -11, -80, -77, -55, 154, -12, -47, 64, 111, -167, -144, -71, -3, -35, 29, 76, -174, -37, 116, 75, 10, -171, -152, -168}, three = {-90, 0, 90, 65, 14, -28, -144, 67, -139, -62, -24, 67, -17, 100, 136, -162, -163, -137}},
            ticks = {27, 7, 18, 7, 15, 13, 25, 18, 18, 6, 24, 8, 8, 18, 23, 21, 26, 26, 11, 4, 22, 21, 4, 5, 18, 23, 8, 19, 9, 27, 28, 14}, confidence = {90, 7, 36, 45, 58, 47, 72, 93, 46, 71, 16, 73, 78, 3, 60, 93, 66, 83, 12, 81, 30, 83, 68, 13}, route = {11, 4, 1, 2, 7, 4, 5, 10, 3, 12, 9, 2, 7, 8, 9, 6, 3, 8, 1, 6},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Crouch Move", seed = 8992,
            pitch = {switch = {-89, 0, 89, -63, -12, -60, 8, 8, 72, 44, -29, 2, 19, -15, 25, 1, 49, -45, 2, 62, -82, 45, -63, 57, -23, 55, 49, -62}, jitter = {19, -75, -9, -42, 53, -62, -34, -72, -70, 1, 68, 42, -26, -62, 0, 44, 78, -60, -26, 71, 50, -74, 24, -9, -11, -66, -79, -39}, spin = {70, -76, 35, -21, -61, -1, -76, 27, 83, -42, -14, -34, -8, 70, -88, -29, -9, -75, -54, -36, 3, -14, -68, 41, 64, -8, -28, -16}},
            yaw = {switch = {-60, 60, 0, -137, -178, 0, 36, -14, 39, -84, 158, 70, 47, -74, 149, -144, 40, 129, -2, -59, 110, 75, 7, -13, 4, 155, -179, 139, -174, 70, 83, -150, -139, 52, -178, 16}, jitter = {70, -25, -85, -42, -84, -178, 83, -100, 22, 46, 70, 94, 41, 106, 61, 110, 84, 4, -32, -26, -72, 36, 10, 38, 60, -8, -105, -152, -24, 150, 9, 29, 12, -120, 43, -23}, spin = {46, -150, 38, 53, 10, 65, 70, -126, 5, -125, -18, 58, 35, -75, -87, 63, 128, -121, -62, -53, 167, 57, 13, 89, 176, -111, -91, -82, 66, 170, -65, -153, 163, 69, -37, -62}, three = {-90, 0, 90, -153, 104, -113, 117, 149, -12, 5, -106, 82, 29, 105, -175, -44, 172, 115}},
            ticks = {13, 15, 25, 9, 14, 17, 21, 28, 17, 16, 3, 15, 26, 13, 9, 15, 16, 30, 8, 11, 26, 11, 14, 10, 5, 10, 9, 2, 23, 6, 24, 8}, confidence = {91, 96, 53, 54, 11, 92, 29, 66, 83, 72, 33, 74, 47, 16, 9, 46, 19, 96, 5, 22, 27, 100, 61, 42}, route = {12, 1, 2, 7, 4, 9, 2, 11, 12, 1, 6, 11, 12, 9, 10, 11, 12, 9, 6, 7},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Crouch Move", seed = 9105,
            pitch = {switch = {-89, 0, 89, -83, 54, 23, 15, 58, -30, 68, 60, -88, 44, 77, -3, 64, 68, 47, 66, -10, 23, 0, -47, 13, 78, 20, 54, 88}, jitter = {-61, -8, 67, -62, -60, 21, -27, 41, -56, 25, 41, 15, 62, 30, 88, -72, -82, 32, 38, 62, -24, 60, 40, 63, -26, -38, -74, -68}, spin = {-10, -9, -68, -41, 5, 82, -69, -39, -19, -18, -41, 55, 17, -17, 63, -29, 10, 17, -53, -45, 45, -59, -52, -3, -14, 20, -23, -45}},
            yaw = {switch = {-60, 60, 0, 6, -28, -85, -64, 8, 166, -17, 76, 85, 93, -69, -162, -26, 14, 20, -17, -116, 106, -62, 164, 147, 123, 19, 62, 41, 66, -84, -158, -17, 74, -9, -63, 122}, jitter = {15, -1, 36, 101, 66, 98, -17, -18, 149, 113, 48, 49, 87, 111, 51, -133, 58, -45, -47, -143, -16, -41, 167, -163, -122, -84, 136, 111, -145, -64, 129, 162, -136, 180, -143, 83}, spin = {-9, -126, 159, -165, 160, -20, -30, -104, 132, -118, -40, 73, 81, -70, -37, 121, 102, -170, -137, -110, -138, -80, 170, -52, -66, 114, -151, -180, -55, 16, 55, -20, 15, 8, 78, 44}, three = {-90, 0, 90, -70, -107, 163, 17, 171, 115, 72, -128, 37, 75, 110, -125, 14, -155, 66}},
            ticks = {28, 15, 24, 11, 13, 13, 17, 17, 16, 26, 3, 22, 15, 8, 16, 9, 6, 26, 5, 18, 22, 30, 3, 23, 29, 18, 18, 14, 8, 6, 28, 23}, confidence = {92, 85, 22, 63, 64, 37, 86, 91, 20, 73, 50, 27, 68, 29, 6, 47, 72, 61, 98, 15, 76, 17, 6, 23}, route = {1, 2, 7, 12, 1, 2, 3, 8, 1, 2, 3, 8, 9, 10, 11, 8, 9, 2, 7, 4},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Crouch Move", seed = 9218,
            pitch = {switch = {-89, 0, 89, 13, -59, -73, 22, -8, -16, -87, 33, 64, 69, -10, 85, -52, 87, -40, -49, -19, -51, -45, -31, 85, 63, 48, -57, -4}, jitter = {38, 59, 27, -82, 6, -75, -20, -88, 21, 49, 14, -75, 87, -57, 60, -9, 0, -55, 39, 53, 18, 15, 56, 19, 75, -73, -6, 82}, spin = {89, -58, 71, -61, 71, -14, -62, 11, 58, 6, -68, -35, -74, 75, 35, 34, 29, -7, 11, -54, -29, 75, -36, 69, -29, 48, 45, -74}},
            yaw = {switch = {-60, 60, 0, 149, 122, -170, -164, 90, -68, 50, 54, 40, -162, -64, -172, 32, -12, -29, -32, 128, 162, -139, -40, -54, -59, -57, 2, -117, 5, 123, 22, 116, -134, -130, 52, -133}, jitter = {-40, 23, -144, -117, -145, 13, -117, 4, -85, 180, -34, 4, 133, 116, 101, -15, 32, -154, -62, 161, 40, -178, -37, 57, -3, 141, 76, 13, 95, 143, -52, -66, 77, 59, -28, -172}, spin = {-64, -102, -21, -22, -51, -105, -130, -22, -102, -51, -62, 28, 127, -65, 13, -122, 76, 82, -152, -167, -82, 144, -34, 108, 113, 38, 150, 83, -176, 163, -126, 113, -133, -113, -168, 150}, three = {-90, 0, 90, 73, 43, 78, -83, -108, -119, 79, -150, -8, 121, 115, -135, 132, 180, -43}},
            ticks = {14, 15, 2, 5, 12, 17, 13, 27, 15, 7, 11, 8, 4, 3, 2, 24, 25, 22, 2, 17, 26, 20, 21, 28, 16, 5, 27, 18, 22, 14, 24, 9}, confidence = {93, 74, 39, 72, 17, 82, 43, 64, 9, 74, 67, 80, 89, 42, 3, 48, 25, 74, 43, 56, 73, 34, 99, 4}, route = {2, 3, 8, 5, 10, 7, 12, 9, 10, 3, 12, 1, 6, 11, 4, 1, 6, 3, 8, 1},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Crouch Move", seed = 9331,
            pitch = {switch = {-89, 0, 89, -7, -56, 10, 29, 42, 61, -63, 6, -26, -85, -34, 57, -52, -73, -64, 15, -28, -9, 89, -15, 41, -15, 13, 11, -33}, jitter = {-42, -53, -76, 14, 72, 8, -13, -38, -81, 73, -76, 14, -67, 35, 32, 54, 19, -79, -76, -19, -56, -30, 72, -88, 60, -45, 62, -10}, spin = {9, 9, -32, -81, -42, 69, -55, -55, -44, 30, 84, -62, -49, -12, -56, -82, 48, 85, 75, 53, 76, -86, -20, -38, 72, 13, -66, 76}},
            yaw = {switch = {-60, 60, 0, -69, -89, 106, 97, 112, 59, 117, 32, -5, -116, -59, -122, 150, -38, -138, -47, 71, -143, 85, 117, 166, 60, 168, -118, 146, -116, -91, 142, -112, 79, 110, 167, 33}, jitter = {-95, 107, -23, 26, 5, -72, 144, 86, 42, -114, -56, 19, -122, 121, 91, 43, 6, 98, -137, 104, 36, 46, 120, -144, 176, 65, -44, -145, -26, -11, 68, 67, -131, -62, 87, -6}, spin = {-119, -78, 100, 121, 99, 171, 131, 0, 25, 16, -84, -17, -128, -60, 3, -4, 110, 33, -167, 137, -86, 7, 123, -33, -129, -98, 30, -15, 64, 9, -6, -115, 20, 127, -53, -105}, three = {-90, 0, 90, -145, -168, -7, 178, -86, 8, 146, -172, -53, 167, 120, -85, -111, 154, -92}},
            ticks = {29, 15, 30, 7, 11, 21, 9, 16, 6, 9, 19, 15, 22, 27, 9, 18, 15, 26, 20, 24, 30, 10, 10, 4, 11, 13, 28, 30, 7, 22, 28, 24}, confidence = {94, 11, 8, 33, 70, 27, 100, 89, 46, 75, 36, 33, 10, 55, 52, 1, 78, 39, 36, 97, 70, 51, 92, 33}, route = {7, 4, 1, 10, 7, 12, 9, 6, 7, 4, 9, 10, 3, 12, 5, 6, 3, 8, 9, 10},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Crouch Move", seed = 9444,
            pitch = {switch = {-89, 0, 89, -27, 10, -86, 36, -24, -41, 77, -21, 63, -60, 58, -34, 11, 9, 28, 16, 79, -83, 44, -62, -66, -30, 41, 16, -62}, jitter = {57, 14, 63, -6, -41, -88, -6, 75, -4, -82, 76, -13, -42, 11, -59, 54, 38, 13, -12, -28, 49, -12, 25, -16, -18, -80, 67, -39}, spin = {-71, 76, -72, 15, 24, -27, -48, -5, 33, 54, -6, 27, -24, 80, -84, -19, 67, -2, -40, 44, -61, 48, -4, -82, 57, 41, -61, -16}},
            yaw = {switch = {-60, 60, 0, 74, 61, 21, -3, -167, -175, -177, 10, -50, -70, -54, -132, -93, -64, 174, -122, 14, -147, -52, -87, -35, 179, 92, -178, 48, 124, 116, -39, 21, -69, 49, -79, 139}, jitter = {-150, 131, 158, 169, 155, -157, -16, 108, 169, -47, -78, -26, -76, 126, 141, 161, -20, 49, -152, 47, 92, -91, -84, 16, -66, -71, -104, 118, -147, -165, -113, -161, 82, -123, -159, 100}, spin = {127, -54, -80, -97, -112, 86, 31, 22, 152, 83, -166, -62, -82, -55, 53, 54, 84, -76, 179, 20, -30, -130, -81, 127, 50, -174, -30, -173, -57, -145, 174, 18, -128, 6, 62, 61}, three = {-90, 0, 90, -2, -18, -92, 78, -4, 75, -148, 167, -38, -88, 125, -95, 7, 128, 160}},
            ticks = {7, 15, 8, 9, 10, 25, 5, 26, 5, 19, 27, 22, 19, 22, 24, 12, 5, 22, 17, 2, 26, 29, 28, 17, 27, 29, 8, 13, 21, 30, 24, 10}, confidence = {95, 100, 25, 42, 23, 72, 57, 62, 83, 76, 53, 34, 31, 68, 49, 2, 31, 4, 29, 38, 19, 68, 85, 14}, route = {8, 5, 2, 7, 4, 5, 6, 7, 4, 5, 10, 7, 12, 1, 10, 3, 8, 9, 10, 11},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Crouch Move", seed = 9557,
            pitch = {switch = {-89, 0, 89, -47, 76, -3, 43, 26, 36, -78, -48, -27, -35, -29, -62, 74, 28, 4, 80, 70, 22, 62, -46, 6, 71, 6, 84, 25}, jitter = {-86, -35, 23, -26, 25, -5, 1, -54, 73, -58, 49, 76, -17, -76, -87, -62, 57, -11, 52, -37, -88, -57, 41, -60, -33, -52, -44, -68}, spin = {28, -36, 67, -5, -89, 56, -41, -71, -69, 78, -33, -63, 1, 56, 4, -19, 86, -26, -39, 35, 44, 3, -51, -10, -21, 6, 7, -45}},
            yaw = {switch = {-60, 60, 0, 157, -150, -64, -103, -145, -48, -110, -12, -35, -24, -49, -82, 25, -90, 65, -137, -103, -91, 172, 10, 125, -3, 16, 123, -110, 3, -38, 81, -147, 144, -72, 36, -116}, jitter = {156, 155, -22, -49, -56, 119, -116, -171, -65, 20, -100, -71, -30, 131, -170, -82, 14, -60, -167, -70, 148, 133, 73, -125, 113, -147, -164, 20, 93, -18, 7, 32, -66, 117, -44, -155}, spin = {72, -30, 101, 46, 38, 1, -69, 104, -142, 150, 173, -47, -36, -50, 43, 172, 58, 176, 164, -37, 26, 94, 76, -74, 169, 51, -90, 90, -178, 62, -7, 151, 85, -55, 177, 167}, three = {-90, 0, 90, 141, 132, -177, -22, 18, -159, -81, 85, -83, -42, 130, -45, 65, 102, 51}},
            ticks = {22, 15, 7, 11, 9, 29, 30, 15, 4, 29, 6, 29, 8, 17, 10, 6, 24, 26, 14, 9, 30, 19, 17, 22, 14, 8, 9, 25, 6, 9, 28, 25}, confidence = {96, 89, 94, 51, 76, 17, 14, 87, 20, 29, 70, 87, 100, 81, 98, 3, 84, 17, 22, 31, 16, 85, 78, 95}, route = {9, 6, 7, 12, 1, 10, 3, 8, 1, 6, 7, 4, 5, 2, 11, 8, 5, 2, 3, 8},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Crouch Move", seed = 9670,
            pitch = {switch = {-89, 0, 89, -67, -37, 80, 50, -40, -66, -54, 41, -54, 53, 63, 89, -42, 47, -83, -35, 61, 64, 17, -30, -38, 56, 34, 89, -4}, jitter = {13, 32, -80, -46, -88, 78, 8, 59, -29, 82, 22, -14, 71, 16, 1, 1, 76, 81, -63, -46, 17, 77, 57, 12, 68, -87, -39, 19}, spin = {-52, 31, -36, -25, -23, -40, -34, -21, 8, -77, -60, 89, 26, -31, -24, 44, -74, 66, 25, -37, -30, -42, -35, 62, -36, 34, 12, -74}},
            yaw = {switch = {-60, 60, 0, -61, 0, -149, 158, -63, 79, -43, -94, -80, 22, 16, -32, 83, -116, -44, -152, -160, -35, 35, 167, -16, 116, -120, 3, 153, -118, 169, -100, -14, -64, 168, 151, -10}, jitter = {101, 179, 99, 34, 94, 34, 145, -149, 62, 87, -122, -116, 16, 136, -180, 36, -12, -109, 179, -127, 144, -4, 170, 35, -129, 138, 77, -138, -28, -172, -174, 165, 147, -4, 71, -49}, spin = {17, 54, -139, -172, -173, -84, -169, 126, -15, -144, 151, -92, 10, -45, 93, -71, 32, 127, 89, -94, 22, -43, -128, 146, -13, -25, 151, -8, 62, -92, 113, -17, -63, -176, -69, -88}, three = {-90, 0, 90, -77, -79, 99, -122, 100, -32, -14, 63, -128, 4, 135, 5, -178, 76, 2}},
            ticks = {8, 23, 14, 13, 8, 4, 26, 25, 3, 10, 6, 15, 26, 12, 17, 21, 14, 22, 11, 8, 5, 9, 6, 27, 9, 24, 18, 29, 20, 9, 24, 11}, confidence = {97, 78, 11, 60, 29, 62, 71, 60, 57, 30, 87, 40, 21, 94, 95, 4, 85, 82, 67, 72, 13, 2, 71, 24}, route = {10, 3, 8, 5, 10, 3, 12, 5, 10, 11, 4, 9, 2, 3, 12, 1, 2, 7, 4, 5},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Jumping"] = {
        [1] = {
            id = 1, state = "Jumping", seed = 7176,
            pitch = {switch = {-89, 0, 89, -27, -40, -66, 0, 50, -77, 4, -15, 81, 2, -37, -13, -88, 40, 68, -62, 8, -50, -20, 6, 86, -48, -68, 68, -14}, jitter = {-14, 31, 4, -6, 25, -68, -42, -30, -40, -39, -34, 5, 20, -84, -38, -45, 69, 53, 89, 17, 82, 40, -86, -43, -36, -10, -60, 9}, spin = {37, -86, 48, 15, -89, -7, -84, 69, -3, -82, 63, 45, 38, 48, -63, -2, -81, 38, 61, 89, -28, -79, 1, 70, 39, -68, -9, -84}},
            yaw = {switch = {-60, 60, 0, 124, -141, 137, -64, 23, 128, 30, 131, -64, -39, -150, -129, 27, -136, -134, 116, -134, -172, -68, 118, 29, 121, 27, -113, -177, -101, -93, 20, -160, 118, -125, -115, -44}, jitter = {-2, -11, 65, -142, -47, -41, -17, -63, 111, 160, 103, -100, -45, 30, 144, -20, -32, 102, 86, -101, 67, -107, 121, 140, 177, -136, -99, -107, -11, -73, -54, 19, -92, 64, 166, -83}, spin = {-26, 165, -173, -47, 47, -159, -30, -89, 94, -71, 15, -76, -51, -151, 56, -127, 12, -23, 56, -128, -55, -86, 124, -170, -68, 122, -25, -37, 79, -53, -128, 138, 59, -108, 26, -122}, three = {-90, 0, 90, 108, 141, 24, 17, -175, 77, 59, -73, -112, -57, 29, -92, 127, 56, -88}},
            ticks = {27, 25, 7, 26, 22, 26, 3, 3, 26, 17, 22, 11, 26, 20, 15, 24, 19, 24, 19, 10, 26, 29, 4, 23, 29, 15, 19, 20, 3, 24, 26, 15}, confidence = {55, 84, 45, 2, 91, 8, 69, 94, 43, 60, 81, 26, 15, 8, 1, 30, 79, 88, 5, 62, 15, 8, 45, 30}, route = {12, 9, 2, 7, 8, 1, 6, 11, 12, 5, 2, 3, 12, 1, 10, 3, 8, 5, 10, 7},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Jumping", seed = 7289,
            pitch = {switch = {-89, 0, 89, -47, 26, 17, 7, -79, 0, 28, -42, 54, 27, 55, -41, -88, 59, -19, 2, -64, -8, -65, -41, -21, 53, 76, 73, -43}, jitter = {85, -81, 80, -26, -88, 15, -35, 83, 37, -15, -61, -85, 45, 8, -66, -45, 88, -34, -26, 8, -55, -5, 46, -87, -51, 18, -55, -20}, spin = {-43, -19, -55, -5, -23, 76, -77, 3, 74, -58, 36, 18, 63, -39, 25, 61, -62, -49, 62, 80, 77, 55, 17, -37, 24, 76, -4, 3}},
            yaw = {switch = {-60, 60, 0, -94, 9, 52, -164, 45, -106, 97, 109, -109, 7, -145, -79, 145, -102, 178, 101, 170, -116, 156, -86, -112, -121, -49, 128, 86, 139, 54, 140, -27, -90, 175, 0, 62}, jitter = {-57, 13, -175, 1, 103, -126, -117, 19, -123, -134, 21, -145, 1, 35, -167, 38, -58, 53, 71, 143, 123, 117, -83, -61, -5, 149, -159, 156, -132, 134, 126, 152, 121, 3, -80, 23}, spin = {-81, -172, -52, 96, -164, 117, -130, -67, -140, -4, -7, -121, -5, -146, 46, -9, -14, -72, 41, 176, -59, 138, -80, -10, 51, -14, -85, -135, -42, 154, 52, -30, -89, -169, 141, -16}, three = {-90, 0, 90, -170, -70, -61, -83, -153, 144, 126, -95, -157, -11, 34, -42, -116, 30, 164}},
            ticks = {13, 25, 6, 28, 21, 30, 28, 21, 25, 27, 22, 26, 15, 23, 30, 18, 9, 20, 16, 17, 30, 19, 22, 28, 24, 23, 28, 3, 17, 3, 30, 30}, confidence = {56, 21, 14, 11, 44, 53, 26, 19, 80, 61, 98, 79, 84, 21, 50, 83, 32, 53, 98, 55, 12, 25, 38, 59}, route = {1, 10, 7, 12, 5, 6, 7, 8, 9, 6, 11, 8, 5, 2, 11, 8, 5, 10, 3, 4},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Jumping", seed = 7402,
            pitch = {switch = {-89, 0, 89, 49, -87, -79, 14, 34, 77, 52, -69, -36, -64, -32, -69, -25, 78, 73, 66, -73, -82, 69, -25, -65, 38, -75, -38, 44}, jitter = {5, -14, 40, -46, -22, -81, -28, -46, -65, 9, 28, 4, -46, -79, 22, 18, -72, -58, -25, -1, 50, -50, 62, -15, 50, -17, 13, -49}, spin = {56, 48, 84, -25, 43, -20, -70, 53, -28, -34, 9, -72, 88, 53, -3, 61, -43, -73, -53, 71, 3, 10, -30, -81, -54, -75, 64, -26}},
            yaw = {switch = {-60, 60, 0, 49, 159, -33, 97, 127, 21, 104, 87, -154, 53, -140, -29, -98, -128, 69, 86, 53, -120, 19, 71, 48, 58, 176, 68, -72, 18, -100, -41, 106, 123, 54, 115, -133}, jitter = {-112, 37, 6, 144, -108, 150, 144, 41, 4, -67, -1, -130, 47, 40, -177, 156, -84, -56, 56, 86, 119, 40, 74, 99, 114, 73, 142, 58, 108, -20, -115, -76, -87, -118, 35, -172}, spin = {-136, -148, 129, -122, -14, 32, 131, 15, -73, 63, -29, -166, 41, -141, 96, 49, -40, 180, -34, 119, -3, 1, 77, -151, -131, -90, -145, 128, -163, 0, 172, 103, 64, 71, -105, 150}, three = {-90, 0, 90, -27, 80, -146, 178, -71, -90, -168, -117, -142, 35, 39, -52, -58, 4, 55}},
            ticks = {28, 25, 13, 22, 20, 5, 24, 2, 24, 8, 30, 4, 4, 18, 8, 12, 28, 24, 13, 16, 5, 9, 11, 12, 11, 10, 29, 7, 2, 11, 26, 24}, confidence = {57, 10, 31, 20, 97, 98, 83, 92, 17, 62, 67, 32, 5, 82, 47, 84, 85, 66, 43, 96, 9, 42, 31, 40}, route = {2, 11, 8, 5, 2, 11, 4, 9, 6, 7, 8, 5, 2, 3, 4, 5, 2, 11, 4, 1},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Jumping", seed = 7515,
            pitch = {switch = {-89, 0, 89, 29, -84, 4, 21, 84, -25, 76, 83, 53, -39, 60, 19, 38, -82, 49, -49, -82, 23, 24, -9, 7, -40, 69, 30, 15}, jitter = {-75, -63, -63, 50, 44, 2, -21, 67, 12, 33, 1, -23, -21, 13, -6, 81, -53, 34, 39, -10, -24, 84, 78, -59, 35, 11, 81, 38}, spin = {-24, -64, -19, -45, -70, 0, -63, -13, 49, -10, -81, 17, -3, -34, 85, -55, -24, 19, 11, -1, 45, -35, -14, -9, -69, 69, 69, -55}},
            yaw = {switch = {-60, 60, 0, -169, -52, -118, -3, 149, 148, 171, 65, 162, 159, -135, -39, -40, -154, -40, 71, -4, -64, -58, 168, -153, 177, 100, -52, -170, -103, 107, 79, -122, -25, -67, -131, -27}, jitter = {-167, 61, 127, -74, 42, 65, 44, 123, 71, -60, -23, -175, 93, 45, -127, -87, -110, -105, -19, 29, 175, -97, 171, -42, -68, -63, 22, -100, -13, 127, 65, 57, 126, 122, 150, -66}, spin = {170, -64, -111, 21, 136, -53, 31, 37, 54, 130, -111, 150, 87, -136, 86, 167, -66, 131, -49, 62, 53, -136, -127, 9, -12, 135, 96, 30, 77, -154, -9, -125, -84, -50, 10, -105}, three = {-90, 0, 90, 116, -131, 130, 78, -49, 37, -101, -139, 174, 81, 44, -2, 60, -22, 6}},
            ticks = {14, 25, 12, 24, 19, 9, 20, 20, 23, 18, 9, 11, 22, 13, 23, 27, 26, 20, 2, 23, 30, 28, 29, 17, 6, 18, 9, 19, 16, 19, 30, 10}, confidence = {58, 99, 100, 81, 50, 43, 40, 17, 54, 63, 84, 33, 26, 95, 96, 85, 38, 31, 36, 37, 58, 59, 24, 21}, route = {3, 12, 1, 10, 11, 4, 1, 6, 3, 8, 5, 2, 11, 12, 5, 10, 11, 4, 5, 10},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Jumping", seed = 7628,
            pitch = {switch = {-89, 0, 89, 9, -18, 87, 28, 18, 52, -79, 56, -37, -14, -27, -9, 38, -63, -38, -48, 88, 65, -21, 7, -37, -55, -82, 35, -14}, jitter = {24, 4, 76, 30, -69, 85, -14, -62, 89, 57, -26, 66, 4, -74, 82, -35, -34, -53, -76, -82, 18, 39, -85, 13, -43, -24, 86, 9}, spin = {75, 3, -59, 51, -4, 83, -56, 37, -53, 14, 71, -73, 22, 58, 57, 8, 58, -5, 75, -10, -29, -17, 2, 63, 32, -82, -42, 32}},
            yaw = {switch = {-60, 60, 0, -26, 98, 158, -103, -130, -86, -123, 43, 177, -156, -130, 11, 78, -180, -89, -4, -61, -8, 166, -36, 67, -5, -36, -112, 93, 137, -47, -102, 11, -173, -128, -16, 79}, jitter = {139, 85, -53, 69, -169, -20, -56, 145, -163, 7, -45, 141, -162, 50, -137, -29, -136, 147, -34, -28, -130, 127, -33, 118, 51, -139, -38, 163, -134, -27, -176, -171, -22, 1, -96, 40}, spin = {115, -40, 70, 164, -75, 163, -69, 119, -180, -164, -133, 165, -168, -131, 136, -76, -92, 22, -64, -55, 49, 88, -30, -132, 167, 59, 36, -128, -44, 53, 111, 8, 129, -171, 125, 1}, three = {-90, 0, 90, -102, 19, 45, -22, 33, 164, -34, 140, 129, 127, 49, 48, 178, -48, -103}},
            ticks = {29, 4, 19, 26, 18, 13, 16, 30, 22, 28, 17, 18, 11, 8, 30, 21, 16, 16, 28, 30, 5, 18, 18, 22, 22, 5, 18, 2, 30, 19, 26, 25}, confidence = {59, 88, 17, 90, 3, 88, 97, 90, 91, 64, 1, 86, 47, 8, 93, 38, 91, 44, 29, 78, 55, 76, 17, 50}, route = {4, 9, 2, 7, 8, 9, 10, 7, 12, 9, 6, 11, 8, 1, 6, 3, 8, 5, 6, 11},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Jumping", seed = 7741,
            pitch = {switch = {-89, 0, 89, -11, 48, -9, 35, 68, -50, -55, -34, -64, 11, 65, 79, -78, -44, -62, 16, 16, -9, -66, 23, 35, 46, 62, -76, -43}, jitter = {-56, 71, -27, 10, -3, -11, -7, 51, -13, 81, -53, -24, 29, 18, 54, -35, -15, -77, -12, 88, -56, 57, -69, 85, -58, 4, -25, -20}, spin = {-5, 70, 17, 31, 62, -13, -49, -29, 24, 38, 44, 79, 47, -29, 29, 71, 77, 87, -40, -19, 76, -62, 18, 19, 17, 62, 26, 3}},
            yaw = {switch = {-60, 60, 0, 57, -113, 73, 158, -108, -19, -56, -39, 132, -110, -125, 1, -165, 155, 163, -19, -118, 48, 29, 121, -134, 114, -112, -172, -65, 16, 160, 18, 144, -20, 112, 99, -176}, jitter = {84, 109, 68, -149, -19, -105, 145, -134, -36, 74, -67, 96, -116, 55, -87, 89, -162, 38, -49, -145, -134, -10, 124, -23, -131, 86, -98, 65, 106, 180, 4, -38, -170, -60, 19, 146}, spin = {60, -16, -170, -54, 75, 78, -169, 141, -53, -157, -155, 120, -122, -126, -175, -18, -118, -87, -79, -112, 105, -49, 127, 28, -75, -17, -84, 135, -165, -161, -70, 141, -19, 129, -121, 107}, three = {-90, 0, 90, 41, 169, -40, -122, 55, -70, 33, 118, 84, -128, 54, 38, -65, -14, -152}},
            ticks = {15, 4, 18, 28, 17, 17, 12, 19, 21, 9, 25, 4, 8, 3, 16, 15, 6, 20, 25, 8, 9, 8, 28, 6, 17, 13, 19, 14, 15, 27, 30, 11}, confidence = {60, 77, 86, 99, 56, 85, 54, 15, 28, 65, 18, 39, 68, 21, 90, 39, 44, 9, 22, 71, 52, 93, 62, 31}, route = {5, 10, 7, 12, 5, 2, 7, 4, 9, 10, 3, 4, 5, 2, 11, 12, 5, 10, 11, 8},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Jumping", seed = 7854,
            pitch = {switch = {-89, 0, 89, -31, -65, 74, 42, 2, 27, -31, -61, 25, 36, -22, 51, -15, -25, 30, 80, 7, -83, -48, 39, -72, 31, -89, -71, 44}, jitter = {43, -41, -67, -10, 63, 72, 0, -78, 64, -74, -80, 65, 54, -69, 26, 28, 67, 15, 52, 79, 49, 12, -53, 41, 43, -31, -20, -49}, spin = {-85, 21, -23, 11, -51, 70, -42, 21, 38, 62, 17, -11, 72, 63, -62, 71, -83, 0, -39, -28, -61, 72, 34, -88, -61, -89, 31, -26}},
            yaw = {switch = {-60, 60, 0, -161, 37, -12, 58, -26, 108, 11, -61, 87, -64, -120, 51, -47, 129, 114, -34, 126, 44, -108, -83, 86, -68, 113, 69, -163, -105, -54, -163, -84, -168, -9, -147, -70}, jitter = {29, -168, -112, -66, 131, 171, 45, -112, 91, 141, -149, 111, -70, 60, -37, -154, 173, -11, -64, 159, -78, -147, -80, 137, -12, 10, 143, -93, -15, 26, 124, 95, -17, 180, 134, -109}, spin = {5, 8, 11, 89, -136, -7, 92, -138, 74, -90, -177, 75, -76, -121, 176, 100, -144, -136, -154, -169, 161, 175, -77, -173, 104, -153, -144, 37, 75, 46, 50, -87, 134, 8, -6, -148}, three = {-90, 0, 90, -177, -42, -125, 139, 137, 57, 40, 96, 99, -82, 59, 88, -7, -40, 100}},
            ticks = {22, 4, 25, 30, 16, 21, 8, 29, 20, 19, 25, 11, 26, 27, 2, 9, 25, 16, 22, 7, 5, 27, 17, 11, 4, 29, 28, 18, 29, 6, 26, 26}, confidence = {61, 66, 3, 8, 9, 30, 11, 88, 65, 66, 35, 92, 37, 34, 39, 40, 97, 74, 67, 12, 1, 10, 55, 60}, route = {10, 11, 8, 5, 2, 7, 4, 5, 6, 11, 12, 1, 2, 3, 12, 5, 2, 11, 12, 5},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Jumping", seed = 7967,
            pitch = {switch = {-89, 0, 89, -51, 1, -22, 49, 52, -75, -7, -88, -65, -55, 70, -40, 48, -6, 6, -35, -2, 22, 86, 55, 63, -47, -61, -3, 15}, jitter = {-37, 26, 72, -30, -50, -24, 7, 35, 78, -50, 9, 38, -37, 23, -65, -88, 86, -9, 53, 70, -88, -33, -37, -66, 28, -3, 48, 38}, spin = {14, 88, -63, -9, 15, -26, -35, -45, -64, 86, -10, 78, -82, -24, 89, -45, -64, -24, 25, 79, 44, 27, 50, 47, 40, 55, -80, -55}},
            yaw = {switch = {-60, 60, 0, -18, -174, -97, -42, -4, -126, 78, -83, 102, -18, -115, 41, 11, 103, 5, -49, 69, 100, 116, 74, -115, 51, 37, 9, 100, 135, 153, 17, 109, 45, -130, 28, 36}, jitter = {-26, -144, 69, 77, -80, 86, -55, -30, -143, -153, -171, 66, -24, 65, -47, -36, 147, -120, -139, 102, -22, 77, 77, -64, 167, -126, 83, 170, -136, 173, -57, -133, -165, 59, -112, -3}, spin = {-110, 32, -169, 172, 14, -92, -8, -116, -160, -23, 162, 30, -30, -116, -135, -143, -110, 116, -169, 135, -144, 38, 80, 47, -138, 132, 157, -121, -46, -108, -131, 46, -14, -113, 109, -42}, three = {-90, 0, 90, -34, 108, 151, 39, 159, -177, 107, 74, 54, -36, 64, 78, 111, -66, -9}},
            ticks = {8, 4, 3, 3, 15, 25, 4, 18, 19, 29, 4, 18, 15, 22, 9, 24, 15, 20, 19, 14, 9, 17, 6, 24, 28, 8, 29, 30, 22, 14, 30, 12}, confidence = {62, 3, 20, 17, 62, 75, 68, 13, 2, 67, 4, 93, 58, 47, 36, 41, 50, 87, 60, 53, 98, 27, 48, 41}, route = {11, 12, 9, 10, 11, 12, 1, 2, 7, 12, 9, 10, 7, 4, 5, 10, 11, 4, 1, 2},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Jumping", seed = 8080,
            pitch = {switch = {-89, 0, 89, -71, 67, 61, 56, -14, -61, 17, 64, 24, -30, -17, -68, 48, 76, -81, -34, -11, 64, 41, 8, -44, -62, 83, 65, -14}, jitter = {-1, -86, -31, -50, 16, 59, 14, 85, -24, -26, -18, -52, -12, -64, 86, -25, -74, 83, -62, -2, 17, -78, -21, 69, -50, -38, -63, 9}, spin = {-66, -24, 13, -29, 81, 57, -28, 5, 13, -69, 79, -12, 6, 68, -2, 18, -45, 68, 89, 70, -30, -18, 66, -60, 25, 83, -75, 32}},
            yaw = {switch = {-60, 60, 0, 125, -24, 179, -142, 78, 1, 145, -105, 57, 88, -110, 91, 129, 77, -104, -64, 12, 156, -21, -130, 45, -131, -99, -111, 2, 14, -1, 137, -119, -103, 170, 143, 142}, jitter = {-81, -120, -171, -141, 70, 1, -155, -8, -16, -86, 168, 21, 22, 70, 3, 22, 121, -169, -154, 45, -26, -60, -127, 156, -75, 159, -37, 72, 104, 19, 63, 60, 48, -2, 3, 103}, spin = {-165, 56, -48, -46, 164, -177, -108, -34, -33, 44, 80, 45, 16, -111, -145, -25, -136, 67, 177, 18, -148, -99, -124, -154, 41, -4, 37, 142, -167, 99, -11, 179, -162, -174, -77, 64}, three = {-90, 0, 90, 49, -103, 66, -61, -120, -50, 174, 52, 9, 10, 69, 128, -132, -92, -58}},
            ticks = {23, 4, 2, 5, 14, 29, 29, 28, 18, 2, 12, 4, 4, 17, 24, 18, 5, 16, 8, 21, 13, 7, 24, 29, 15, 24, 9, 13, 7, 14, 26, 27}, confidence = {63, 92, 89, 26, 15, 20, 25, 86, 91, 68, 21, 46, 79, 60, 85, 94, 3, 52, 53, 94, 95, 44, 41, 22}, route = {12, 1, 2, 3, 8, 5, 10, 3, 4, 1, 6, 7, 4, 5, 6, 3, 4, 9, 2, 3},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Jumping", seed = 8193,
            pitch = {switch = {-89, 0, 89, 25, -46, -35, 63, 36, 16, -22, 37, -3, -5, -41, 83, -68, -84, 11, 30, -83, -10, -4, 24, 28, 39, -68, 70, 73}, jitter = {-81, 44, -71, -70, 82, -37, 21, 19, 53, -2, -45, 37, 13, 28, -5, -25, -55, 59, 2, -11, -57, 56, -68, -38, -65, -10, -58, -20}, spin = {33, 43, -27, -49, -32, -39, -21, -61, -89, -45, 52, -39, 31, -19, -30, 81, -26, 44, -26, 61, 75, -63, 19, 12, -53, 48, -7, 3}},
            yaw = {switch = {-60, 60, 0, -93, 126, 94, 119, 100, 128, -149, -127, 12, 134, -105, 141, -114, 51, -153, -139, -45, 152, -158, 27, -96, -12, -175, -171, -156, -107, -155, -44, 14, 50, 49, -103, -113}, jitter = {-136, -96, 10, 2, -141, -84, 106, 74, 111, -19, 146, -24, 128, 75, -7, 140, 155, 83, -169, -72, 30, 164, 30, -45, 104, 23, -97, -26, -17, -135, -118, -168, -160, -123, 118, -152}, spin = {141, 140, 133, 97, -47, 99, 153, -12, 94, 111, 58, 0, 62, -106, -95, 33, -162, -42, 162, -39, -92, 125, 33, 6, 160, -80, -23, 44, 73, -115, 169, 11, 51, 66, 38, 170}, three = {-90, 0, 90, -169, 47, -19, -161, -98, 77, -120, -30, -36, 56, 74, 178, -14, -118, -167}},
            ticks = {9, 12, 9, 28, 13, 4, 25, 17, 9, 12, 20, 11, 22, 12, 2, 12, 24, 12, 5, 28, 17, 26, 13, 5, 10, 3, 18, 25, 21, 22, 30, 13}, confidence = {64, 81, 6, 35, 68, 65, 82, 11, 28, 21, 38, 99, 100, 73, 82, 95, 56, 65, 46, 87, 44, 9, 34, 51}, route = {1, 2, 3, 8, 5, 10, 7, 12, 1, 2, 7, 12, 1, 6, 7, 12, 1, 10, 7, 12},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Jumping", seed = 8306,
            pitch = {switch = {-89, 0, 89, 5, 20, 48, 70, -30, -86, 2, 10, 86, 20, 51, -8, -5, -65, -13, -85, 87, -84, -49, 40, -16, 24, 76, -41, 44}, jitter = {18, -68, 5, 26, -31, 46, 28, 69, -49, -41, -72, -53, 38, -59, -33, 38, -36, -28, 66, -20, -15, 11, -52, 34, 36, 18, 10, 67}, spin = {-47, -69, 49, -69, 34, 44, -14, -11, -12, -21, 25, 50, 56, 73, -58, 81, -7, -43, -25, 52, -62, 71, 35, -32, -68, 76, 61, -26}},
            yaw = {switch = {-60, 60, 0, 50, -85, 9, 19, -179, -106, -82, 152, -33, 180, -100, 131, 4, 25, 99, -154, -162, -153, 66, 124, 64, 167, 50, 130, 107, 133, -8, 76, 147, -98, -72, 12, 53}, jitter = {170, -72, 131, 145, 9, -169, 6, 96, -123, 48, 124, -9, 174, 80, 43, -103, 129, -26, 177, -129, 86, 27, 127, 115, -138, -53, -157, 177, -138, 72, 2, -35, 53, 117, -128, 14}, spin = {86, 164, -107, -121, 103, 14, 53, 70, -140, 178, 36, -45, 168, -101, -45, 151, 173, -91, 87, -96, -36, -12, -171, -135, -22, 145, -143, -54, -48, 92, -72, 144, -157, -55, 153, -25}, three = {-90, 0, 90, -26, -164, -104, 100, -16, -157, -53, -52, -21, 162, 79, 168, 44, -144, 145}},
            ticks = {24, 12, 8, 30, 4, 8, 21, 27, 8, 22, 28, 18, 11, 7, 17, 6, 14, 16, 2, 27, 13, 24, 2, 18, 26, 19, 19, 29, 6, 30, 26, 7}, confidence = {65, 70, 75, 96, 21, 10, 39, 84, 65, 22, 55, 52, 21, 86, 79, 96, 57, 30, 39, 28, 41, 26, 27, 32}, route = {2, 11, 8, 1, 2, 3, 4, 1, 10, 3, 4, 9, 10, 7, 12, 5, 10, 3, 8, 9},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Jumping", seed = 8419,
            pitch = {switch = {-89, 0, 89, -15, 86, -48, 77, 20, -9, 26, -80, -4, 45, -36, -36, 58, -46, 79, -21, 78, -42, 85, 56, 56, -54, -75, -36, 15}, jitter = {-62, -1, -35, 6, 35, -50, 35, 3, 28, -17, 80, -80, 63, -83, -61, -78, -17, 64, 67, 87, -89, -34, -36, -10, 21, -17, 15, 38}, spin = {52, -2, 9, 27, -79, -52, -7, -77, 65, -60, -2, -40, 81, -14, 30, -35, 12, -67, 39, -20, 43, 26, 51, 40, 33, 41, 66, 61}},
            yaw = {switch = {-60, 60, 0, -168, 65, -76, -81, -157, 21, -15, 130, -18, -135, -95, -180, 62, 59, 50, -169, 142, -97, -71, -80, -137, -75, -26, 10, 9, 12, -162, -105, -81, 115, -133, 127, 159}, jitter = {115, -48, -49, -73, 159, 107, -94, 178, 4, 115, 42, -54, -141, 85, 33, 15, 103, -75, 162, 175, 82, -110, -77, -26, 41, 172, 84, 79, 102, -82, -179, 98, -95, 56, -13, 120}, spin = {31, -173, 74, 22, -108, -71, -47, 92, -13, -116, 14, -90, -147, -96, -55, -92, 147, 161, 72, -153, -40, -149, -74, 25, 97, 69, 158, 149, -169, -62, 108, -84, 56, -176, -93, 81}, three = {-90, 0, 90, 117, -14, 172, 0, 6, -90, 14, -74, -66, -153, 84, -143, 162, -170, 36}},
            ticks = {10, 12, 15, 3, 3, 12, 17, 16, 7, 3, 28, 25, 8, 2, 24, 21, 4, 12, 28, 5, 17, 14, 20, 23, 21, 6, 28, 12, 20, 9, 30, 22}, confidence = {66, 59, 92, 5, 74, 55, 96, 9, 2, 23, 72, 53, 90, 99, 28, 97, 10, 95, 84, 69, 38, 43, 20, 13}, route = {3, 12, 9, 10, 11, 8, 1, 10, 7, 8, 1, 6, 7, 8, 1, 10, 7, 4, 9, 6},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Jumping", seed = 8532,
            pitch = {switch = {-89, 0, 89, -35, -27, -28, 84, -46, 68, 50, 72, -31, -46, 56, 52, 58, -27, 55, 43, 6, 63, 40, 72, 12, -69, 69, 32, -14}, jitter = {37, 66, 41, -14, 38, 33, 42, 53, -74, 7, -10, 9, 88, 9, 27, -15, 2, 40, -48, 78, 16, -79, -20, 62, -57, 11, 83, 9}, spin = {-28, -51, 85, 7, -13, 31, 0, -27, -37, -36, -29, 49, -73, -38, 2, 28, 31, 25, -76, -29, -31, -19, 67, -67, 18, 69, -45, 32}},
            yaw = {switch = {-60, 60, 0, -25, -146, -161, 180, -75, 148, 52, 108, -63, -89, -90, 171, 180, 33, -59, 177, 85, -101, 153, 77, 83, 104, -162, -50, -149, -109, 45, 15, 52, -33, 107, -119, -96}, jitter = {60, 36, 72, 70, -52, 22, 167, -161, 131, -179, 20, -99, -95, 90, 83, 73, 77, 177, 87, 118, 138, 114, 80, 134, 160, 96, 24, -19, -19, 65, -59, -130, 118, -65, 102, -135}, spin = {-24, -149, -166, 165, 42, -156, -147, 174, 54, -49, -8, -75, -101, -91, -5, 26, 121, 52, 57, 91, 16, 75, 83, -116, -85, -67, 98, 51, 71, 145, -133, 49, -92, 124, 22, -174}, three = {-90, 0, 90, -101, 136, 87, -100, 88, 37, 81, -96, -111, -107, 89, -153, -81, 165, -13}},
            ticks = {25, 12, 14, 5, 2, 16, 13, 26, 6, 13, 7, 11, 26, 26, 10, 15, 23, 16, 17, 12, 21, 4, 30, 28, 8, 14, 8, 24, 5, 17, 26, 8}, confidence = {67, 96, 61, 14, 27, 100, 5, 82, 39, 24, 41, 6, 11, 12, 25, 50, 63, 8, 77, 10, 87, 60, 13, 42}, route = {4, 1, 2, 3, 8, 1, 10, 11, 4, 9, 10, 3, 12, 9, 6, 3, 4, 9, 10, 7},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Jumping", seed = 8645,
            pitch = {switch = {-89, 0, 89, -55, 39, 55, -88, 4, -34, 74, 45, 58, -21, -31, 24, -58, -8, -32, 44, -3, -11, -5, 88, 84, 32, -82, -79, 73}, jitter = {-43, -46, 1, -34, -75, -63, 49, -13, 3, 31, -37, -81, -3, -78, -1, -15, 21, -47, 16, 69, 58, 55, -4, -45, -72, -24, -28, -20}, spin = {71, 16, 45, -13, 53, -65, 7, 86, 40, -12, 60, 22, 15, 54, -89, -88, 50, -62, -12, -38, 11, -64, 83, 68, -60, -82, -40, 3}},
            yaw = {switch = {-60, 60, 0, 58, 4, 55, 80, -53, -86, 59, 86, -108, -43, -25, -140, -63, 7, -168, 102, -32, -45, 16, -127, -118, -138, 123, -170, 114, 131, -109, -166, -176, 120, -14, -4, 10}, jitter = {5, 60, -108, -148, 98, -63, 67, -79, -163, -112, -2, -84, -49, 95, 133, -170, 51, 128, 72, 1, -167, -23, -124, -7, -22, -40, -96, -177, -140, -89, 121, 3, -90, 175, -144, -29}, spin = {-79, -125, 15, -53, -169, 120, 114, -165, -180, 18, -90, -120, -55, -86, -15, 84, 95, 3, 42, 34, 72, -2, -121, 44, 34, -143, -22, -47, 10, -9, 47, -179, 121, 3, 137, -68}, three = {-90, 0, 90, 42, -75, 2, 161, 110, 164, 148, -118, -156, -61, 94, -103, 37, 139, -122}},
            ticks = {11, 12, 21, 7, 30, 20, 9, 15, 5, 23, 15, 18, 15, 21, 25, 9, 21, 12, 14, 19, 17, 23, 19, 12, 3, 30, 9, 28, 19, 17, 30, 23}, confidence = {68, 85, 78, 23, 80, 45, 62, 7, 76, 25, 58, 59, 32, 25, 74, 51, 16, 73, 70, 3, 84, 77, 58, 23}, route = {5, 2, 3, 8, 5, 6, 7, 8, 1, 10, 7, 8, 9, 10, 7, 12, 1, 2, 11, 4},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Jumping", seed = 8758,
            pitch = {switch = {-89, 0, 89, -75, -74, -41, -81, -62, 43, -81, 18, -32, 4, 61, -4, 5, 11, 60, -71, -12, 31, -50, -75, -23, 17, 62, -74, 44}, jitter = {56, 84, -39, -54, -9, 20, 56, 37, 80, 55, -64, 8, 22, 14, 87, 48, 40, -71, 80, 60, -16, 10, 12, -89, 29, 4, -23, 67}, spin = {-9, 83, 5, -33, -60, 18, 14, -43, -62, 12, 33, -68, 40, -33, 62, -88, -47, -86, -11, 69, -63, 70, -80, -39, -75, 62, 28, -26}},
            yaw = {switch = {-60, 60, 0, -160, 154, -30, -20, 29, -19, 126, 64, -153, 63, -20, -90, 55, -19, 144, 87, -89, 11, -121, 30, 102, 41, 47, 131, 16, 10, 98, -46, -43, -28, -135, 111, 116}, jitter = {-50, 84, 73, -65, -113, -148, -33, -57, -36, -105, -24, -129, 57, 160, 123, -52, 25, 19, 57, -56, -111, -100, 33, 153, 97, -116, -156, 86, 100, 118, -120, 136, 123, 54, -29, 77}, spin = {-134, -101, -165, 90, -19, 35, 14, -83, -53, 85, -112, -165, -9, -81, 35, -159, 69, -106, 27, -23, 68, -139, 36, -157, -148, 82, -82, -145, -111, 138, 167, -46, -87, -118, -109, 38}, three = {-90, 0, 90, -176, 75, -143, 61, -169, -70, -146, 161, -141, -15, 99, -53, 95, 113, 130}},
            ticks = {26, 12, 28, 9, 29, 24, 5, 25, 4, 4, 23, 25, 4, 16, 3, 3, 11, 16, 11, 18, 21, 13, 8, 17, 19, 9, 18, 11, 4, 25, 26, 9}, confidence = {21, 74, 95, 32, 33, 90, 19, 80, 13, 26, 75, 60, 53, 38, 71, 52, 69, 86, 63, 44, 81, 94, 51, 52}, route = {6, 3, 4, 1, 2, 11, 4, 9, 10, 11, 8, 5, 6, 11, 8, 5, 10, 3, 4, 1},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Jumping", seed = 8871,
            pitch = {switch = {-89, 0, 89, 84, -8, 42, -74, -12, -59, -57, -9, 57, 29, -26, 84, 5, 30, 36, -7, -21, -43, 84, 57, -67, -61, -89, -6, 15}, jitter = {-24, -28, 37, -74, 57, -76, 63, -29, -22, 79, 88, -19, 47, -73, 59, -68, 59, 21, -35, -12, 89, -35, 28, -17, 14, -31, 45, 38}, spin = {27, -29, 81, -53, 6, -78, 21, 70, -48, 36, 6, 21, 65, 59, 34, -25, -28, 6, 53, 60, 42, 25, -64, -83, 26, -89, -83, 61}},
            yaw = {switch = {-60, 60, 0, -17, -57, -115, -180, 51, 108, -168, -18, -138, 109, -15, -100, 113, -45, 35, 72, -146, 7, 163, -174, -99, 160, -89, 71, -82, -111, -116, 134, 150, -176, 165, -135, -139}, jitter = {-165, 108, -167, 78, 37, 128, -133, 25, 91, -38, -46, -174, 103, 165, 173, 6, -1, -90, 42, -113, -115, 124, -171, -48, -85, 109, 145, -12, -21, -36, 60, -92, -25, -7, 146, -178}, spin = {172, -17, -44, 173, 131, -50, -86, -61, 74, 152, -134, 151, 97, -16, 85, -41, 43, -155, -48, -140, 124, 85, -168, 63, -29, 6, 159, 58, 129, -16, -14, 87, 126, -179, 6, 144}, three = {-90, 0, 90, -33, -136, 133, -39, -147, 57, -79, 139, 175, 91, 104, -63, -148, 147, 81}},
            ticks = {12, 20, 27, 11, 28, 28, 30, 14, 3, 14, 2, 3, 22, 11, 18, 18, 30, 12, 8, 25, 25, 3, 26, 30, 14, 25, 19, 23, 18, 4, 30, 24}, confidence = {22, 63, 64, 41, 86, 35, 76, 5, 50, 27, 92, 13, 74, 51, 20, 53, 22, 51, 8, 85, 30, 11, 44, 33}, route = {7, 12, 9, 6, 11, 8, 1, 6, 7, 12, 5, 2, 3, 12, 1, 10, 7, 8, 5, 10},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Jumping", seed = 8984,
            pitch = {switch = {-89, 0, 89, 64, 58, -54, -67, -78, 18, -33, 80, 30, 54, 66, 56, 68, 49, -51, 57, 86, 62, 39, 73, 5, -76, 55, -1, -77}, jitter = {75, 39, -3, 85, -56, 7, 70, 21, 55, -76, 61, 70, 72, 19, -32, -68, -38, -66, -34, -21, 15, -80, -19, -61, -64, -3, 50, 9}, spin = {-53, 38, 41, -73, 72, 5, 28, -59, 29, 60, -21, -69, -89, -28, -57, 38, -9, -18, -62, 51, 84, 43, 68, -11, 11, 55, -78, 32}},
            yaw = {switch = {-60, 60, 0, 126, 93, 161, 81, 133, -126, -101, -40, 178, 155, -10, -50, -130, -71, -14, 57, 158, 63, 26, -17, 61, -82, -165, -49, 121, 129, 91, -107, -78, -23, 44, -20, -33}, jitter = {141, 132, 14, -140, -174, 43, 128, 47, -143, 29, -128, 142, 149, 170, 163, 124, -27, -139, -33, 131, -59, -13, -14, 172, 34, 33, 25, -110, -82, 111, 180, 101, -173, -128, -100, -72}, spin = {117, 7, 137, -45, -80, -135, 175, 21, -160, 159, -156, 166, 143, -11, 75, 17, 17, 97, -63, 164, 180, -52, -11, -138, 150, -130, 99, -40, 8, -170, 106, -141, -22, 61, 121, -111}, three = {-90, 0, 90, 50, 14, 48, -139, -65, -177, -12, 117, 130, 137, 169, -13, -30, 121, -28}},
            ticks = {27, 20, 5, 13, 27, 3, 26, 24, 2, 24, 2, 18, 19, 6, 25, 12, 20, 8, 5, 3, 21, 22, 15, 6, 30, 4, 28, 6, 3, 12, 26, 10}, confidence = {23, 52, 81, 50, 39, 80, 33, 78, 87, 28, 9, 66, 43, 64, 17, 6, 75, 64, 1, 26, 27, 28, 37, 14}, route = {8, 1, 10, 11, 8, 1, 10, 7, 4, 1, 2, 11, 12, 1, 2, 7, 4, 9, 6, 11},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Jumping", seed = 9097,
            pitch = {switch = {-89, 0, 89, -19, -55, 29, -60, -28, -84, -9, 53, -60, -37, -21, -35, -48, 68, -75, 58, 77, -75, -6, 89, -39, 25, 83, 67, 73}, jitter = {-5, -73, 73, 65, 10, -89, 77, 71, 69, -52, -29, -20, -82, -68, -60, -5, -19, 89, 30, -30, 57, 54, -3, 11, -79, -38, -61, -83}, spin = {46, -11, -62, 86, -41, 88, 35, 54, -73, 84, -48, 83, -64, 64, -85, 38, 10, 74, 2, 42, 10, -2, 84, 61, -67, 83, -10, 3}},
            yaw = {switch = {-60, 60, 0, -92, -118, 76, -19, 155, 1, -34, -62, 133, -160, -5, -60, -12, -97, -123, 42, 41, 119, -111, 80, -80, 97, 60, -109, 23, 8, -63, 73, 55, -171, -77, 95, 73}, jitter = {86, 156, 135, 3, -24, -42, 28, 129, -16, 96, -150, 157, -166, 175, -148, -119, -53, 113, -48, 74, -3, -150, 83, -29, -148, -43, -35, 93, 158, -43, -1, -127, -20, 112, 15, 34}, spin = {62, 31, -103, 98, 70, 141, 75, 43, -33, -135, -178, 121, -172, -6, 125, 135, 51, -12, -78, 107, 176, 172, 146, 82, -92, 155, 39, -138, -113, 37, -75, 52, -170, -60, -125, -5}, three = {-90, 0, 90, -168, 164, -37, 122, -43, -50, -5, 95, 85, -178, 174, -23, 28, 95, -77}},
            ticks = {13, 20, 4, 7, 26, 7, 22, 13, 30, 5, 10, 25, 8, 30, 11, 6, 10, 12, 23, 2, 25, 12, 4, 11, 17, 20, 8, 10, 17, 12, 30, 25}, confidence = {24, 41, 50, 59, 92, 25, 90, 3, 24, 29, 78, 19, 64, 77, 14, 7, 28, 29, 94, 19, 24, 45, 30, 43}, route = {9, 2, 3, 4, 5, 6, 7, 4, 5, 2, 11, 4, 5, 2, 7, 12, 1, 2, 7, 8},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Jumping", seed = 9210,
            pitch = {switch = {-89, 0, 89, -39, 11, -67, -53, 85, -70, 15, 26, 29, -12, 71, -63, 15, -29, 17, -57, 68, 30, -51, -74, 33, 10, 48, -44, 44}, jitter = {-85, -6, 33, -18, 76, -6, 84, 5, -33, -28, -56, -47, 6, 24, -88, 58, 0, 2, -85, -39, -17, 72, 13, 83, 22, -10, 7, 67}, spin = {-34, 56, 77, 66, 25, -8, 42, -75, 4, -71, -75, -7, 24, -23, 3, -78, 29, -13, 66, -30, -64, -47, -79, 17, -82, 48, 58, -89}},
            yaw = {switch = {-60, 60, 0, 51, 32, -9, -119, -124, 128, 33, -84, 88, -114, 0, -10, 46, -123, -172, -33, -16, 115, 113, -124, 80, -145, -16, 132, -75, -113, 144, -168, -173, 42, -138, -151, -122}, jitter = {31, -121, -45, 146, 126, -127, -72, 151, 111, 163, -172, 112, -120, 180, -98, -1, -79, 64, -63, 17, -7, 74, -121, -170, -29, -179, -155, -5, 37, 164, 119, 6, -168, 51, 130, -161}, spin = {7, 55, 78, -120, -141, 56, -25, 65, 94, -68, 101, 76, -126, -1, 115, -108, 25, -61, -93, 50, -129, 35, -118, -119, 87, 19, -81, 65, 127, -177, 45, -176, -17, 180, -10, 161}, three = {-90, 0, 90, -25, -47, -122, 22, 39, 77, 62, 73, 100, -132, 179, 27, 146, 69, 175}},
            ticks = {28, 20, 11, 9, 25, 11, 18, 23, 29, 15, 18, 3, 26, 4, 26, 21, 29, 8, 20, 9, 29, 2, 22, 24, 12, 28, 9, 22, 2, 20, 26, 19}, confidence = {25, 78, 67, 20, 45, 70, 47, 76, 13, 30, 95, 20, 85, 90, 63, 8, 81, 94, 87, 60, 21, 62, 23, 24}, route = {10, 3, 4, 9, 2, 11, 4, 5, 2, 3, 8, 1, 2, 3, 8, 5, 6, 7, 12, 5},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Jumping", seed = 9323,
            pitch = {switch = {-89, 0, 89, -59, 77, 16, -46, -44, 7, 39, -1, -61, 13, -16, 88, 15, -10, -7, 7, 59, -44, -33, -58, -74, -68, 76, -39, 15}, jitter = {14, 61, -70, -38, -37, 77, -88, 55, 44, -4, -83, 42, 31, -63, 0, -58, 19, -22, -21, 68, 88, 27, 29, 39, 7, -45, 12, 38}, spin = {65, -56, -26, -17, -88, 75, 49, 38, 81, -47, 14, 82, 49, 69, -25, -15, 48, -37, 67, -39, -22, 87, -63, 89, 19, 76, 63, 61}},
            yaw = {switch = {-60, 60, 0, -167, -179, -94, 142, -102, -106, 100, -106, 103, -8, 5, 40, 164, -149, 80, -48, -73, 171, -24, 33, -121, 34, -152, 72, 128, -174, -70, 12, -40, -106, 102, -36, -16}, jitter = {-24, -97, 76, -72, -85, 149, -172, -128, -123, -131, 167, 67, -74, -176, -108, 57, -45, -45, -78, -40, 49, -63, 36, -10, 150, 106, 146, -103, -84, 10, -62, 139, 45, -70, -116, -55}, spin = {-48, 79, -162, 23, 9, -29, -125, 147, -140, -1, 79, 91, -80, 4, 165, 10, -1, -170, -168, -67, -73, -102, 39, 41, -155, -57, -141, -33, 6, 30, -136, -43, -165, 119, 105, -94}, three = {-90, 0, 90, 118, 103, 154, -78, 61, -157, 129, -9, 55, -86, -177, 77, -97, 43, 66}},
            ticks = {14, 20, 10, 11, 24, 15, 14, 12, 20, 17, 26, 10, 15, 28, 4, 15, 19, 12, 17, 16, 25, 21, 3, 29, 28, 15, 18, 5, 16, 28, 30, 5}, confidence = {26, 67, 36, 29, 50, 15, 4, 1, 50, 31, 12, 73, 6, 51, 60, 61, 34, 7, 80, 1, 70, 79, 16, 53}, route = {11, 4, 9, 6, 11, 4, 1, 6, 11, 4, 9, 10, 11, 4, 9, 10, 3, 8, 1, 6},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Jumping", seed = 9436,
            pitch = {switch = {-89, 0, 89, -79, -36, -80, -39, 69, 84, 0, -28, -88, 38, 76, -3, 78, 9, 85, 71, -13, -2, -78, -42, 61, -83, 41, 29, -77}, jitter = {-66, 12, 69, -58, 29, -19, -81, -11, -58, 20, 69, -48, 56, 29, -28, -58, 38, 70, -20, 59, -49, -18, 45, -68, -71, -17, 80, 9}, spin = {-15, 11, -66, -37, -22, -21, 56, 88, -21, -23, -13, -8, 74, -18, 63, 48, 67, 55, -48, -48, 83, 42, -47, -18, 4, 41, -48, 32}},
            yaw = {switch = {-60, 60, 0, -84, -29, -179, 42, -20, 21, 167, 173, 58, 38, 10, 30, -79, -175, -29, -63, -130, -134, -161, -171, 99, 153, 133, 12, 30, 66, 137, 132, 93, 47, -19, 79, 90}, jitter = {-79, -73, -104, 71, 65, 64, 89, -106, 4, -64, 145, 22, 32, -171, -58, 175, -71, -94, -93, -157, 105, 161, -168, 150, -92, -30, 86, 160, 156, -144, 58, -89, -103, 170, -1, 51}, spin = {-103, 103, 19, 166, 159, -114, 136, 169, -13, 66, 57, 46, 26, 9, 155, 68, -27, 142, 178, -124, -77, 122, -165, -100, 24, -133, 100, -131, -115, -124, -16, 90, 48, -2, -141, 12}, three = {-90, 0, 90, -100, -108, 69, -178, 143, -90, -165, -31, 10, -40, -172, 67, 21, 17, 17}},
            ticks = {29, 20, 17, 13, 23, 19, 10, 22, 19, 27, 5, 25, 4, 23, 19, 9, 9, 8, 14, 23, 29, 11, 21, 5, 23, 23, 19, 9, 30, 7, 5, 20}, confidence = {27, 56, 53, 38, 3, 60, 61, 74, 87, 84, 29, 26, 27, 64, 9, 62, 35, 72, 25, 94, 67, 96, 61, 34}, route = {12, 5, 10, 11, 8, 9, 10, 3, 8, 5, 6, 3, 8, 1, 2, 7, 12, 1, 2, 3},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Jumping", seed = 9549,
            pitch = {switch = {-89, 0, 89, 80, 30, 3, -32, -60, -18, 24, 61, 1, 63, -11, -31, -38, 28, -2, -44, -22, -76, 56, -26, -46, 18, 69, 34, 73}, jitter = {33, 79, 29, -78, -84, 64, -74, 39, 19, -19, 42, 41, 81, -58, 60, 5, 57, -17, 44, 50, 56, -63, 61, 4, -86, -52, 85, -83}, spin = {84, 78, 73, -57, 44, 62, 63, 22, 56, 1, -40, -35, -80, 74, 35, 48, 86, 31, 16, -57, 9, -3, -31, -62, -74, 69, -43, 3}},
            yaw = {switch = {-60, 60, 0, 59, 121, 97, -58, 2, 148, -127, 151, 13, 84, 15, 80, 39, -141, -78, -78, 114, -78, 63, -14, -102, -29, -3, -108, -68, -55, -17, -49, -135, -101, -140, -167, -165}, jitter = {-134, -49, 77, 154, -146, -21, -11, -24, 131, 3, 63, 37, 78, -166, -68, -68, -97, 158, -168, 147, 101, 24, -11, 9, 87, -106, -34, 2, 35, 3, -123, 44, 50, 49, 114, 157}, spin = {-158, -174, -161, -52, -52, 162, 36, -110, 54, 133, 35, 1, 72, 14, -156, -175, -53, 33, 163, 180, -21, -15, -8, 60, 143, 92, 40, 132, 125, 83, 164, -138, -100, -123, -26, 118}, three = {-90, 0, 90, 43, 42, -16, 83, 165, 37, -98, -53, -35, 66, -167, 117, 79, -9, -92}},
            ticks = {7, 28, 24, 15, 22, 23, 6, 11, 18, 8, 5, 3, 30, 18, 26, 3, 28, 4, 3, 22, 4, 30, 10, 18, 10, 10, 28, 21, 15, 7, 30, 6}, confidence = {28, 45, 70, 47, 56, 5, 18, 99, 24, 85, 46, 79, 48, 77, 6, 63, 88, 85, 18, 35, 64, 61, 54, 15}, route = {5, 2, 11, 4, 5, 2, 7, 4, 5, 6, 3, 12, 5, 2, 3, 12, 9, 2, 3, 12},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Jumping", seed = 9662,
            pitch = {switch = {-89, 0, 89, 60, -83, 86, -25, 53, 59, 48, 34, -89, 88, 81, 57, 25, 47, -26, -43, -31, 29, 11, -73, 26, -60, -82, -77, 44}, jitter = {-47, -33, -74, 81, -18, 84, -67, -27, -83, 5, -48, 14, -73, 34, 32, 68, 76, -41, -71, 41, -18, 71, 77, -40, 15, -24, -26, 67}, spin = {4, -34, -30, -77, 47, -34, 70, 72, -46, 25, -67, 54, -55, -13, 7, -68, -74, -56, 80, 50, 51, -48, -15, 10, -89, 34, 25, -89}},
            yaw = {switch = {-60, 60, 0, -159, -90, 12, -158, 84, -86, -60, 129, -32, 130, 20, 70, 97, -167, 174, -153, 57, -82, -74, 143, 118, 90, -79, -168, -166, -176, -171, 71, -2, 112, 160, -52, -59}, jitter = {172, -25, -163, -64, 4, -106, -111, -2, -103, 70, 41, -8, 124, -161, -18, 50, -123, 49, 178, 90, 157, -113, 146, 169, -155, 119, -94, -96, -86, -151, -3, 177, -98, -12, -132, -98}, spin = {88, -150, -40, 31, 98, 77, -64, -88, -180, -161, 13, -44, 118, 19, -106, -57, -79, -16, 148, 123, 35, -152, 149, -141, -39, 16, -20, -26, 4, -131, -77, -5, 53, 177, 89, -137}, three = {-90, 0, 90, -175, -169, -101, -17, -114, 164, -31, -75, -20, 112, -162, 107, -164, -35, -141}},
            ticks = {22, 28, 23, 17, 21, 27, 2, 21, 17, 18, 13, 10, 19, 13, 12, 18, 26, 8, 29, 29, 29, 20, 28, 23, 5, 18, 8, 4, 29, 15, 5, 21}, confidence = {29, 34, 39, 56, 9, 50, 75, 72, 61, 86, 15, 80, 17, 90, 3, 64, 41, 50, 11, 76, 13, 78, 47, 44}, route = {6, 3, 4, 9, 2, 7, 4, 1, 2, 11, 12, 9, 10, 3, 8, 5, 6, 7, 4, 9},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Jumping", seed = 9775,
            pitch = {switch = {-89, 0, 89, 40, -17, -10, -18, -76, -43, 72, 7, 0, -3, -6, 29, 25, 66, 66, 21, -40, -45, -34, -57, -18, -75, 62, -9, -48}, jitter = {-11, 34, 65, 61, 48, -12, -60, 23, -6, 29, -75, -76, 15, -53, 4, -48, -84, 51, -7, -31, 24, 26, 30, 32, 0, 4, 42, 38}, spin = {-76, -83, -70, 82, -66, 49, 77, 6, 31, -14, 85, -36, -30, 79, -84, -5, -55, 36, 81, 41, -23, 86, 1, -34, 12, 62, -86, 61}},
            yaw = {switch = {-60, 60, 0, -16, 60, -73, 103, 106, 41, 7, 107, -17, 176, 25, 120, -146, 168, 125, -168, 0, -26, 150, -61, -83, -92, 146, 73, 37, 64, -24, -110, -170, -36, 39, 123, 47}, jitter = {117, 59, 18, 79, 154, 170, 150, 80, -36, 137, 19, -53, 170, -156, 32, 108, -149, 0, 163, 33, -148, 111, -58, -32, 24, 43, 147, 167, 154, 56, 177, -51, 115, -133, -17, 8}, spin = {33, -126, 141, 174, -113, -8, -164, -6, -53, -94, -69, -29, 164, 24, -116, 61, -105, -125, 133, 6, 91, 72, -55, 79, 80, -120, -140, -124, -117, 76, 103, 128, -95, 56, -97, -31}, three = {-90, 0, 90, -92, -19, 175, -117, -92, -70, 36, -97, -65, 158, -157, 157, -46, -61, 111}},
            ticks = {8, 28, 30, 19, 20, 2, 19, 10, 16, 28, 21, 17, 8, 8, 27, 12, 16, 4, 26, 7, 4, 18, 17, 7, 21, 5, 9, 16, 14, 23, 30, 7}, confidence = {30, 23, 56, 65, 62, 95, 32, 97, 98, 87, 32, 33, 38, 3, 52, 17, 94, 15, 4, 17, 10, 95, 40, 25}, route = {7, 4, 5, 2, 11, 12, 1, 2, 11, 12, 9, 6, 7, 4, 9, 10, 3, 8, 9, 10},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Jumping", seed = 9888,
            pitch = {switch = {-89, 0, 89, 20, 49, 73, -11, 37, 34, -83, -20, -27, 22, 86, 1, 88, 85, 42, 85, 67, -3, -79, -41, 54, 26, -89, -4, -77}, jitter = {88, -78, -38, 41, -65, 71, -53, -43, 71, 53, 77, 13, 40, 39, -87, -48, -65, 27, 57, -40, -50, -19, 46, -12, -78, -31, 47, -54}, spin = {23, -16, 6, 62, 0, -47, 84, 56, -71, 10, -5, -63, 58, -8, 67, 58, 27, 12, -34, 32, 82, 41, -46, 38, -3, 27, -81, 32}},
            yaw = {switch = {-60, 60, 0, 127, -151, -158, 3, -173, 108, 14, 85, -62, -79, 30, 170, -28, 142, 16, 178, -57, 30, 13, 36, 77, 27, 70, 13, -61, -57, -178, 10, -37, 117, -82, -123, 153}, jitter = {62, 83, 139, -139, -57, 25, 50, 102, 91, -157, -3, -98, -145, -151, 22, -135, -175, -109, 148, -84, -152, -26, 99, -173, 143, -93, 87, 9, 33, -98, -64, 142, -33, 107, 98, 114}, spin = {-22, -102, -99, -44, 37, -93, 97, 16, 74, -27, -91, -74, -151, 29, -66, 119, -131, 127, 58, -51, 87, -65, 102, -122, -102, 165, 161, 139, 123, -78, -138, -40, 118, -65, 18, 75}, three = {-90, 0, 90, 51, 131, 90, 144, -10, 57, 103, -179, -110, -157, -152, 147, 72, -87, 2}},
            ticks = {23, 28, 29, 13, 19, 6, 15, 20, 15, 9, 29, 3, 26, 3, 5, 6, 6, 8, 23, 14, 8, 8, 6, 12, 16, 21, 18, 20, 28, 2, 5, 22}, confidence = {31, 60, 25, 74, 15, 40, 89, 70, 35, 88, 49, 86, 59, 16, 49, 18, 47, 28, 49, 10, 7, 12, 33, 6}, route = {8, 5, 10, 7, 8, 5, 10, 11, 8, 1, 10, 11, 4, 5, 2, 7, 12, 1, 10, 7},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Jumping", seed = 10001,
            pitch = {switch = {-89, 0, 89, -63, -64, -23, -4, 87, -68, -59, -47, 62, 47, -1, 89, -28, -75, -45, -30, 58, -77, 55, -25, 10, 11, 55, 64, 73}, jitter = {8, -11, -78, 21, 1, -25, -46, 7, -31, 77, 50, -77, 65, -48, 64, 15, -46, -60, 58, -49, 55, -64, 62, 60, 86, -3, -64, -83}, spin = {-57, 51, -34, 42, 66, 36, -88, -10, -57, 34, -32, 26, 83, 84, -24, 58, 46, -75, 30, 23, 8, -4, -30, -69, -81, 55, -13, -60}},
            yaw = {switch = {-60, 60, 0, -91, -1, 118, -97, -151, -126, 81, 3, -107, -33, 35, 160, 90, 116, -93, 163, -174, 26, -124, -168, -64, -155, -66, -47, -159, -178, 29, -171, 96, -31, -143, -8, -102}, jitter = {7, 107, -41, 4, 93, -60, -50, -177, -143, -90, -25, -83, -39, -146, 72, -17, 160, -158, 73, -141, -96, -163, -165, -13, -99, -169, 27, -89, -88, 49, 116, -86, 120, 46, -148, -141}, spin = {-77, -78, 82, 99, -174, -178, -3, 98, -160, 40, -113, -119, -45, 34, -76, -124, -157, 78, 43, -108, 143, -142, -162, 98, 17, 29, 101, -19, 2, 129, 42, 93, -90, 175, 133, -180}, three = {-90, 0, 90, -167, -80, 5, 44, 12, -177, 170, 160, -95, -111, -147, -164, 130, -53, -47}},
            ticks = {9, 28, 7, 15, 18, 2, 11, 9, 14, 19, 8, 10, 15, 27, 20, 29, 25, 4, 12, 13, 12, 27, 24, 17, 3, 29, 19, 3, 13, 10, 30, 8}, confidence = {32, 49, 42, 35, 68, 85, 46, 95, 72, 89, 66, 39, 80, 29, 98, 19, 100, 93, 42, 51, 56, 29, 26, 35}, route = {9, 6, 11, 12, 5, 10, 7, 12, 5, 2, 7, 8, 1, 6, 3, 12, 9, 6, 11, 4},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Jumping", seed = 10114,
            pitch = {switch = {-89, 0, 89, -83, 2, 60, 3, 21, 9, -35, 42, -28, 72, -25, 61, 35, -56, 47, -29, 49, 28, 10, -9, 82, -67, 83, 69, 44}, jitter = {-72, -60, -2, -62, 67, 58, -39, -59, -17, -78, 23, 75, -89, 44, -27, 78, 36, -84, -57, -58, -82, 70, 78, -47, 8, -38, -59, 67}, spin = {42, -61, 42, 22, -47, -60, 35, 40, 20, 58, -59, -64, -71, -3, -52, -58, 65, 80, -85, -49, 50, -49, -14, 66, 83, 83, -8, -89}},
            yaw = {switch = {-60, 60, 0, 52, 149, 33, 164, -69, 1, 148, -19, -152, 13, 40, -151, 148, 90, -142, 88, 130, 82, 100, -11, 96, -36, -142, -167, 104, 62, -125, -51, -132, -179, 97, 107, 64}, jitter = {-48, 131, 80, 147, -118, -145, -150, -155, -16, -83, -47, -128, 7, -141, 62, 101, 134, 94, 58, 163, -40, 121, -8, -154, 80, 56, -93, 174, 152, -105, -125, 47, -28, -75, -33, 25}, spin = {-132, 6, -158, -119, -24, 98, -103, 120, -33, 107, -135, -164, 1, 39, -26, -6, 178, -31, 28, -165, -162, 82, -5, -103, -165, -47, -19, -117, -119, -25, 162, -135, 123, 114, -113, -14}, three = {-90, 0, 90, -24, 70, -80, -56, 94, -50, -124, 138, -140, -5, -142, -114, -113, -79, -156}},
            ticks = {24, 28, 6, 17, 17, 6, 7, 19, 13, 29, 8, 17, 12, 22, 27, 15, 15, 29, 9, 20, 8, 17, 5, 30, 27, 16, 28, 15, 27, 10, 5, 2}, confidence = {33, 38, 11, 44, 21, 30, 3, 68, 9, 90, 83, 40, 1, 42, 95, 20, 53, 6, 35, 92, 53, 46, 19, 16}, route = {10, 7, 4, 5, 2, 3, 4, 9, 6, 3, 4, 5, 10, 7, 4, 5, 6, 7, 12, 1},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Jumping", seed = 10227,
            pitch = {switch = {-89, 0, 89, 76, 68, -36, 10, 71, 23, -11, 15, 61, -82, 67, -30, 35, -37, 23, 35, 40, 70, -35, 7, -25, -82, 48, -42, -48}, jitter = {27, 7, -42, -82, -46, -38, -32, -9, 60, -54, -67, -15, -64, 20, -55, -38, 55, 8, 7, 49, 23, 25, -85, 88, -7, -10, 9, 38}, spin = {-38, 6, 2, -61, 19, 23, 42, -26, -82, 82, -86, 25, -46, 89, -80, 5, 84, -7, -21, -58, -24, 85, 2, -41, 5, 48, 60, 61}},
            yaw = {switch = {-60, 60, 0, -166, -62, -52, 64, -47, 128, -146, -41, -137, 59, 45, -161, -95, 64, 110, 73, 73, 138, -37, 146, -45, 143, 83, 134, -54, -59, 82, 129, 1, 34, -24, -139, 170}, jitter = {-103, 155, -100, -71, 32, 131, 111, -73, 111, -16, -129, -173, 53, -136, 112, 159, 108, -15, 43, 106, -44, -16, 149, 6, -162, -20, -153, 76, 31, 102, 55, 180, -176, 165, 82, 131}, spin = {174, 30, 23, 24, 126, 13, 158, -159, 94, 114, -157, -149, 47, 44, 24, 112, -149, -80, 13, 79, -166, -55, 152, 57, -46, 178, -79, 146, 121, 122, -19, -2, -25, -7, 2, 92}, three = {-90, 0, 90, 119, -141, -165, -156, 116, 77, -57, 116, 176, 41, -137, -124, 5, -105, 156}},
            ticks = {10, 7, 13, 19, 16, 10, 3, 8, 12, 10, 16, 24, 30, 17, 13, 9, 5, 4, 6, 27, 12, 7, 23, 6, 14, 24, 8, 19, 12, 18, 30, 17}, confidence = {34, 27, 28, 53, 74, 75, 60, 93, 98, 91, 52, 93, 70, 55, 92, 73, 6, 71, 28, 33, 50, 63, 64, 45}, route = {11, 4, 5, 2, 11, 8, 1, 10, 3, 4, 1, 2, 3, 8, 9, 10, 3, 12, 5, 2},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Jumping", seed = 10340,
            pitch = {switch = {-89, 0, 89, 56, -45, 47, 17, 5, -79, 13, -12, 34, 6, -20, -58, -81, 45, -64, -80, -32, -4, -80, 23, -69, 19, 76, 26, -77}, jitter = {-53, 74, -82, 77, 20, 45, -25, -75, -42, -30, 85, 74, 24, -67, -83, -38, 74, -79, 71, 40, -51, -20, -69, -19, -85, -45, 77, -54}, spin = {61, 73, -38, -81, 85, -73, 49, 24, -5, -73, 66, -2, -21, 65, 8, 5, -76, -31, -20, -67, 81, 40, 18, -85, -10, 76, -51, 32}},
            yaw = {switch = {-60, 60, 0, -83, 88, -137, -36, 35, -106, -79, -63, 179, 105, 50, -111, 23, 38, 61, 58, 16, 134, -114, -58, 115, -99, 7, 14, -152, -180, -132, -112, 134, -174, -85, -24, -85}, jitter = {-158, 179, 21, 72, -179, 46, 11, -51, -123, 51, -151, 143, 99, -131, 162, -84, 82, -64, 28, -11, 12, -153, -55, 166, 17, -156, 88, -82, -90, -52, 175, -48, 37, 44, -164, -124}, spin = {119, 54, 144, 167, -85, -72, 58, -137, -140, -180, 122, 167, 93, 49, 14, 170, -175, 172, -62, 22, -110, 169, -52, -84, 133, 102, 162, 48, 0, -32, 101, 131, -173, -128, 117, -163}, three = {-90, 0, 90, -99, 9, 111, 105, -163, -157, -50, 94, 131, 87, -132, -74, 123, -131, 47}},
            ticks = {25, 7, 12, 21, 15, 14, 28, 18, 11, 20, 24, 10, 19, 12, 28, 3, 24, 29, 3, 5, 16, 26, 12, 19, 9, 11, 9, 2, 26, 26, 5, 3}, confidence = {35, 16, 97, 62, 27, 20, 17, 66, 35, 92, 69, 46, 91, 68, 41, 74, 59, 36, 21, 26, 99, 80, 57, 26}, route = {12, 5, 10, 7, 12, 1, 10, 7, 12, 5, 10, 7, 12, 9, 10, 7, 8, 1, 6, 11},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Jumping", seed = 10453,
            pitch = {switch = {-89, 0, 89, 36, 21, -49, 24, 55, -2, 37, -39, -56, 31, 72, 30, -18, 64, -88, -16, -41, -78, 54, 39, 3, 4, 41, 31, 73}, jitter = {46, -38, -6, 57, 86, -51, -18, -25, 35, -6, 58, -16, 49, 25, 5, 25, -86, 76, 72, 31, -9, -65, -53, 53, 79, -17, 82, -83}, spin = {-19, 24, 38, 78, -28, 10, 56, -42, 72, -49, -24, 87, 67, -22, -20, 68, -57, 61, 44, -76, -56, 58, 34, -13, -88, 41, -46, -60}},
            yaw = {switch = {-60, 60, 0, 60, -123, 139, -136, 57, 21, -12, -85, 134, -150, 115, -121, 81, 12, -48, 43, -101, -171, 110, 99, -86, 80, -69, -46, 111, 60, 75, 68, -94, 39, 155, 91, 21}, jitter = {148, -98, -159, 155, -29, -39, -89, 31, 4, 118, -173, 158, 145, -126, 152, 34, 116, -173, -47, -68, 68, 71, 102, 25, 136, 129, 28, -180, 150, 155, -6, 85, -171, -17, -49, -18}, spin = {64, 78, -36, -51, 65, -157, -42, -55, -13, -113, 100, 122, 139, 54, 64, -73, 160, 63, -77, -35, -54, 32, 105, 76, -109, -34, 102, -110, -121, 175, -80, -97, -20, 172, -129, -57}, three = {-90, 0, 90, 44, 159, 26, 5, -141, -30, 17, 12, 146, 133, -127, -84, -180, -157, -2}},
            ticks = {11, 7, 19, 23, 14, 18, 24, 7, 2, 30, 3, 17, 8, 7, 6, 18, 14, 4, 29, 4, 12, 16, 30, 24, 25, 19, 18, 14, 11, 5, 30, 18}, confidence = {88, 5, 14, 71, 80, 65, 74, 91, 72, 93, 86, 99, 12, 81, 38, 75, 12, 49, 66, 67, 96, 97, 50, 7}, route = {1, 6, 11, 12, 9, 6, 7, 8, 9, 6, 11, 4, 9, 10, 3, 12, 5, 6, 7, 8},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Jumping", seed = 10566,
            pitch = {switch = {-89, 0, 89, 16, 87, 34, 31, -11, 75, 61, -66, 33, 56, -15, 2, -18, 83, 4, -15, -50, -36, 9, -8, 75, -74, 69, -80, -19}, jitter = {-34, 29, -46, 37, -27, 32, -11, 88, -67, 18, 31, -43, 74, -62, -23, 88, -67, -11, -43, 22, -83, -47, 79, 9, 1, -52, -29, 67}, spin = {17, -88, -2, 58, 38, -86, 63, 8, -30, -25, -51, -3, -87, 70, 68, -48, -38, -26, -71, 31, 49, 13, 50, 59, 76, 69, 22, -89}},
            yaw = {switch = {-60, 60, 0, -158, 27, 54, 125, 139, 148, 55, -167, 149, -104, 120, -71, -162, -14, -97, 28, -158, -115, -27, -105, 134, -162, 156, -106, -47, -61, -79, -173, 39, -109, 34, -155, 127}, jitter = {33, -74, 22, -63, 121, -124, 172, 53, 131, -176, 166, 113, -110, -121, -159, 92, 90, 139, -62, -125, 124, -66, -102, -176, -46, -7, -32, 83, 29, -59, 114, -143, 42, -138, 66, 88}, spin = {9, 102, 145, 32, -146, 119, -142, -33, 114, -46, 78, 77, -176, 59, 54, 45, 134, 14, -92, -92, -58, -105, -99, -125, 70, -110, 42, 153, 119, 21, 40, 36, -168, 51, -14, 49}, three = {-90, 0, 90, -174, -52, -59, -95, -59, 37, 84, -10, 101, 179, -122, -34, -62, 178, -111}},
            ticks = {26, 7, 26, 25, 13, 22, 20, 17, 30, 3, 11, 24, 26, 2, 21, 12, 4, 29, 18, 11, 16, 6, 19, 29, 20, 6, 19, 26, 4, 5, 5, 4}, confidence = {89, 42, 31, 80, 33, 10, 31, 64, 9, 94, 3, 100, 33, 94, 87, 28, 13, 14, 59, 8, 93, 14, 43, 36}, route = {2, 7, 12, 5, 6, 11, 4, 5, 6, 7, 8, 1, 6, 11, 4, 5, 2, 11, 8, 5},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Jumping", seed = 10679,
            pitch = {switch = {-89, 0, 89, -4, -26, -62, 38, 39, -27, 22, 23, -57, 81, 77, -26, 45, -77, -83, 49, -59, 69, 27, 8, 31, -89, 34, -12, -48}, jitter = {65, -83, 30, 17, 39, -64, -4, -41, 10, 42, 4, 46, -80, 30, 65, 88, -48, -35, 21, -50, 22, 87, -84, 81, -77, -24, -24, 38}, spin = {-63, -21, 74, 38, -75, -3, 70, -58, 47, -1, -78, 86, -62, -17, 40, 15, -19, -50, -7, 22, -25, -32, 3, 15, -2, 34, 27, 61}},
            yaw = {switch = {-60, 60, 0, -15, 117, -31, 25, 161, -86, 122, 172, 104, -58, 125, -21, -44, 20, 155, -47, 146, -119, -164, -8, -67, 17, 80, 135, -145, 179, 128, 7, -129, 104, -87, -40, -128}, jitter = {-22, -50, 143, 80, -90, 152, 72, 135, -103, -109, 144, 68, -64, -56, -169, -151, 64, 30, -77, 179, 120, 158, 55, -16, 73, -83, -152, -75, -92, 148, -67, 50, -106, 102, -120, -167}, spin = {-46, 126, -95, 175, 4, 34, 119, 49, -180, 21, 56, 92, -70, 64, 104, 103, 108, -95, -107, 152, -2, 119, 58, 95, -172, 115, -78, 55, -2, 168, -141, 169, 45, -70, 101, 155}, three = {-90, 0, 90, -91, 98, -144, 166, -37, 164, 151, -32, 56, -76, -117, 16, 56, 152, 141}},
            ticks = {12, 7, 25, 27, 12, 26, 16, 6, 29, 13, 11, 10, 15, 26, 28, 6, 23, 4, 15, 18, 20, 25, 8, 13, 7, 14, 28, 30, 18, 13, 30, 19}, confidence = {90, 31, 100, 89, 86, 55, 88, 89, 46, 47, 20, 53, 54, 7, 84, 29, 66, 27, 52, 49, 42, 31, 36, 17}, route = {3, 8, 5, 10, 3, 4, 1, 6, 3, 8, 5, 10, 3, 12, 5, 2, 11, 12, 9, 6},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Crouching Air"] = {
        [1] = {
            id = 1, state = "Crouching Air", seed = 8185,
            pitch = {switch = {-89, 0, 89, -27, 87, -29, -12, -50, -38, 80, -33, -38, -86, -23, 51, -1, -84, 68, 85, 4, 71, -10, 44, -24, -14, -68, 83, -58}, jitter = {-25, -21, -65, -6, -27, -31, -54, -67, -1, 37, -52, 65, -68, -70, 26, 42, -55, 53, -6, 76, 24, 50, -48, 89, 61, 53, -45, -35}, spin = {89, -22, -21, 78, 38, 30, 83, 32, 36, 57, 45, -74, -50, 62, 1, -31, -26, 38, -34, -31, -23, -69, 39, -40, 73, -68, 6, 51}},
            yaw = {switch = {-60, 60, 0, 170, 36, -106, 164, -114, -37, -166, 36, 120, -119, -41, -118, -100, 0, 65, -80, 112, 165, 94, -57, -22, -38, -134, 19, -114, -165, -134, 127, 26, -135, 41, 55, -102}, jitter = {-65, 61, 109, -96, 130, 77, -150, -140, -54, -36, 8, 84, 176, 139, 155, 154, 44, -60, -170, 145, 43, 55, -54, 89, 78, 64, 93, -44, -75, -114, 53, -156, 16, -131, -85, -141}, spin = {-149, -64, -129, -1, -137, -41, -103, 135, -71, 94, -80, 48, 170, -42, 67, 47, 88, 176, 161, 178, -139, 16, -51, 140, 134, -99, 107, 26, 15, -94, -21, 23, 167, -2, -165, -180}, three = {-90, 0, 90, 94, -43, 142, -56, 49, -88, -137, -168, 72, 164, 138, -81, 0, 132, 51}},
            ticks = {23, 17, 18, 3, 26, 19, 22, 13, 23, 20, 19, 6, 15, 13, 26, 9, 28, 27, 2, 12, 12, 16, 6, 30, 6, 5, 29, 21, 30, 28, 3, 23}, confidence = {96, 37, 34, 83, 48, 1, 86, 23, 32, 77, 14, 39, 96, 69, 90, 55, 60, 85, 42, 91, 92, 37, 10, 23}, route = {9, 10, 11, 12, 9, 2, 11, 8, 5, 2, 3, 12, 9, 10, 3, 4, 5, 10, 7, 4},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Crouching Air", seed = 8298,
            pitch = {switch = {-89, 0, 89, -47, -26, 54, -5, 63, 39, -75, -60, -65, -61, 69, 23, 62, -65, 44, 86, -5, -3, -55, 60, -68, -29, -40, 88, -87}, jitter = {74, 46, 11, -26, 39, 52, -47, -17, 76, 61, 37, -25, -43, 22, -2, -74, -36, 29, 58, 67, -50, 5, -32, -18, -17, 18, -40, -64}, spin = {9, 45, 55, 58, -75, 50, -89, 82, -66, 81, 18, 15, -25, -25, 89, -31, -7, 14, 30, 76, 82, 65, 55, 32, 58, -40, 11, -41}},
            yaw = {switch = {-60, 60, 0, -48, -175, 170, 64, -32, 90, -99, 14, 75, -73, -36, -68, 18, -26, -44, -95, 55, -140, -43, 100, -163, 141, 91, -101, 149, 75, 13, -114, -142, 78, -80, 170, 4}, jitter = {-120, 85, -131, 47, -81, -8, 111, -118, 73, 31, -74, 39, -79, 144, -156, -89, 18, -169, 176, 88, 39, -82, 103, -112, -164, -72, -27, -142, 165, 93, 173, 37, -132, 109, 30, -35}, spin = {157, -40, -8, 142, 13, -126, 158, -144, 56, 161, -102, 63, -85, -37, 57, 165, 62, 67, 146, 121, -83, -61, 106, -1, -48, -175, 47, -72, -106, 113, 159, 156, 19, -63, -50, -74}, three = {-90, 0, 90, -124, 107, 57, -156, 131, 39, -70, 171, 27, -151, 143, -31, 58, 106, -58}},
            ticks = {9, 17, 17, 5, 25, 23, 18, 23, 22, 30, 27, 21, 4, 8, 12, 3, 26, 2, 20, 19, 16, 6, 24, 6, 22, 21, 9, 4, 15, 7, 7, 9}, confidence = {97, 26, 3, 92, 1, 46, 43, 96, 69, 78, 31, 92, 17, 82, 39, 56, 13, 98, 35, 32, 89, 54, 3, 52}, route = {10, 11, 4, 9, 6, 7, 8, 9, 2, 7, 12, 9, 6, 11, 4, 9, 2, 3, 8, 1},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Crouching Air", seed = 8411,
            pitch = {switch = {-89, 0, 89, -67, 40, -42, 2, -66, -63, -51, -87, 24, -36, -18, -5, -54, -46, -43, -29, -14, -77, 79, 13, 4, 72, -75, -23, 0}, jitter = {-6, -66, -29, -46, -74, -44, -40, -83, -26, 85, 10, 64, -18, -65, 86, -11, -17, -58, -57, -5, 55, -40, -79, 54, -32, 46, 28, 86}, spin = {-71, -4, 15, -25, -9, -46, 34, 16, 11, 42, -9, -12, 0, 67, 61, 32, 75, -73, -85, 67, -55, 20, 71, -12, -20, -75, 79, -70}},
            yaw = {switch = {-60, 60, 0, 95, -25, 85, -36, -10, -144, -32, -8, 30, -27, -31, -18, 76, -52, -153, -170, -2, -144, -180, -104, -3, -101, 15, -161, -9, -46, -141, 66, -9, -130, 160, -76, 110}, jitter = {-175, 169, 50, -171, 69, -93, 11, -36, -161, 98, -96, 54, -33, 149, -166, 29, -8, 143, 161, 31, 95, -159, -101, 108, 15, -148, -87, 121, 44, -121, -8, 170, 81, -12, 145, 71}, spin = {102, -16, 173, -76, 163, 90, 58, -122, -178, -133, 177, 18, -39, -32, 107, -78, 36, 18, 131, 4, -27, 163, -98, 159, 71, 50, -13, -170, 134, -41, -82, -12, -129, 177, 65, 32}, three = {-90, 0, 90, 19, -104, -28, 105, 153, 106, -3, 149, -18, -45, 148, 19, 176, 80, -107}},
            ticks = {24, 17, 24, 7, 24, 27, 14, 12, 21, 11, 6, 28, 22, 3, 19, 18, 16, 27, 17, 26, 12, 25, 13, 19, 17, 29, 18, 16, 29, 15, 3, 24}, confidence = {98, 63, 20, 1, 54, 91, 100, 21, 6, 79, 100, 45, 38, 95, 36, 57, 66, 63, 28, 73, 38, 71, 96, 33}, route = {11, 12, 5, 2, 3, 12, 5, 6, 11, 8, 9, 2, 3, 8, 5, 2, 11, 8, 1, 2},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Crouching Air", seed = 8524,
            pitch = {switch = {-89, 0, 89, -87, -73, 41, 9, 47, 14, -27, 65, -66, -11, 74, 83, -54, -27, 49, 35, -86, 28, 34, 29, 76, 57, -47, 45, -29}, jitter = {-86, 1, 47, -66, -8, 39, -33, -33, 51, -70, -17, -26, 7, 27, 58, 52, 2, -82, 7, -14, -82, -85, -63, 10, 69, 11, -83, -6}, spin = {28, 63, -88, -45, 57, 37, 41, 66, 88, 66, 80, 77, 25, -20, -30, -84, -85, 82, -84, 58, 50, -25, 24, 60, -35, -47, 84, 80}},
            yaw = {switch = {-60, 60, 0, 178, 125, 0, -136, 72, -17, -25, -30, -15, 19, -26, -28, -167, -78, 159, 176, -59, -88, 104, -7, -144, 18, -121, 80, -107, -167, 66, -175, 124, 83, 39, 39, -145}, jitter = {131, -168, 171, -28, -142, -178, -89, -14, -34, 165, -118, 9, 13, 154, -116, 87, -34, 34, 146, -86, 151, 65, 56, -93, 134, 137, 154, -37, -77, 86, 112, -58, -127, -133, -101, 177}, spin = {47, 8, -67, 67, -48, 5, -42, -40, -111, -66, 155, -27, 7, -27, 97, 40, 10, -91, 56, -53, 29, 26, 59, -42, -111, -26, -133, 93, 13, 166, 98, 121, 24, 56, 180, 138}, three = {-90, 0, 90, 162, 46, -113, 5, -126, -128, 64, 127, -3, 1, 153, 9, -67, 54, 145}},
            ticks = {10, 17, 23, 9, 23, 2, 10, 22, 20, 21, 14, 6, 19, 27, 5, 12, 6, 23, 14, 4, 16, 15, 2, 24, 4, 16, 19, 20, 14, 15, 7, 18}, confidence = {99, 52, 89, 10, 7, 88, 57, 94, 43, 80, 17, 46, 7, 8, 85, 10, 19, 76, 21, 66, 35, 88, 89, 62}, route = {12, 1, 10, 7, 4, 5, 2, 7, 8, 9, 10, 11, 12, 9, 10, 7, 8, 9, 2, 11},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Crouching Air", seed = 8637,
            pitch = {switch = {-89, 0, 89, 72, -7, -55, 16, -82, -88, -3, 38, 23, 77, -13, 55, 9, -8, 25, -80, 84, 70, -11, 45, 32, -21, -82, 50, -58}, jitter = {13, 68, 7, -86, 58, -57, -26, 80, -51, -46, -44, -53, -84, -60, -33, 52, 21, 10, 8, -23, 23, 49, -47, 82, 54, 39, -78, -35}, spin = {-52, -49, 51, -65, -56, -59, 48, 0, -14, -89, 53, -13, 50, 72, -58, -84, -66, -5, -20, 49, -24, -70, 40, 16, 66, -82, -27, -12}},
            yaw = {switch = {-60, 60, 0, -40, -86, -85, 125, 94, 110, 42, -112, 0, 65, -21, 22, -49, -104, 50, 161, -176, -32, -33, 150, 16, -164, 164, 20, 156, 73, -88, 5, -104, -65, -22, 154, -39}, jitter = {76, -144, -9, 55, 8, 98, 172, 68, 33, -129, -140, -36, 59, 159, -126, -156, -60, -75, 131, -143, 147, -72, 153, 67, -48, 1, 94, -135, 163, -68, -69, 75, 86, 167, 14, -78}, spin = {-8, 32, 114, -151, 102, -80, -142, -18, 16, 1, 133, -72, 53, -22, 147, 98, -16, -140, 41, -110, 25, -111, -145, 178, 8, -102, 168, -65, -108, -48, -143, -107, -124, -5, -66, -117}, three = {-90, 0, 90, -56, -165, 163, -95, -104, -1, 131, 45, -48, 47, 158, 59, 51, 88, 96}},
            ticks = {25, 17, 30, 11, 22, 6, 6, 11, 19, 2, 22, 13, 8, 22, 12, 6, 25, 27, 11, 3, 20, 5, 20, 8, 20, 24, 28, 3, 28, 23, 3, 4}, confidence = {100, 41, 6, 19, 60, 33, 14, 19, 80, 81, 34, 99, 28, 21, 82, 11, 72, 41, 66, 7, 32, 5, 82, 43}, route = {1, 2, 11, 12, 1, 10, 11, 4, 5, 10, 7, 8, 5, 10, 11, 4, 5, 2, 3, 8},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Crouching Air", seed = 8750,
            pitch = {switch = {-89, 0, 89, 52, 59, 28, 23, 31, -11, 21, -52, -4, -77, 79, -36, 72, 11, -62, -16, 75, -4, -56, 61, -75, -36, -54, -61, -87}, jitter = {-67, 19, -33, 73, -55, 26, -19, -49, 26, -22, -71, 36, -59, 32, -61, -64, -76, -77, 72, -32, -51, 4, -31, 38, -24, 4, -10, -64}, spin = {47, 18, 11, -85, 10, 24, 55, 50, 63, -65, 26, 76, -41, -15, -86, -21, -47, -29, 44, -23, 81, -52, 56, 88, 51, -54, 41, -41}},
            yaw = {switch = {-60, 60, 0, 103, 64, -170, 25, 176, 177, 109, -134, -45, 111, -16, 12, 9, -130, 1, 146, 128, -36, -170, -54, 176, -45, 28, -40, -2, -48, 59, 125, 29, 148, -143, -92, 67}, jitter = {21, -120, 172, -163, 158, 13, 72, 90, 160, -122, -162, -81, 105, 164, -76, -38, -86, -124, 56, 161, -158, 152, -51, -74, 71, -75, 34, 128, 42, 139, 111, -153, -62, 46, -172, 28}, spin = {-63, 116, -66, -68, -109, -165, 119, 64, 143, 68, 111, -57, 99, -17, -164, -145, -42, 112, 26, -167, 81, 113, -48, -23, -174, 123, 48, -163, -169, 159, 37, 26, 89, -126, 49, -11}, three = {-90, 0, 90, 87, -15, 78, 166, -22, 126, -163, 23, -93, 93, 163, 49, 109, 62, -13}},
            ticks = {11, 25, 8, 13, 21, 10, 2, 21, 18, 12, 22, 28, 26, 17, 27, 21, 15, 23, 29, 10, 24, 24, 9, 13, 15, 11, 29, 15, 13, 2, 7, 19}, confidence = {1, 30, 23, 28, 13, 78, 71, 92, 17, 82, 51, 52, 49, 34, 79, 12, 25, 6, 59, 48, 81, 22, 75, 24}, route = {2, 11, 12, 5, 10, 3, 8, 5, 2, 11, 4, 5, 2, 11, 4, 9, 2, 3, 4, 5},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Crouching Air", seed = 8863,
            pitch = {switch = {-89, 0, 89, 32, -54, -68, 30, 81, 66, 45, -79, 85, -52, -8, -64, 72, 30, -86, -15, 66, -78, 78, 77, 60, 65, -26, -56, 0}, jitter = {32, 86, 43, 53, 11, -70, -12, 64, -76, 2, 18, -54, -34, -55, -89, -1, -57, 78, -43, 75, -9, 22, -15, -69, -39, 32, -5, 86}, spin = {-33, 85, 87, 74, 76, -72, 62, -16, 77, -41, -1, 49, -16, 77, 2, 42, -28, 63, -71, -32, -56, 82, 72, -19, -27, -89, 46, -70}},
            yaw = {switch = {-60, 60, 0, -115, 154, 106, -75, -163, -57, 176, -156, -90, -144, -11, 62, 127, -156, -108, 71, 71, 20, 54, 103, 35, 134, -48, -160, -100, -169, -95, -56, 162, -60, 97, 23, 173}, jitter = {-34, -96, -68, -20, -53, -72, -28, 172, -74, -55, 117, -66, -150, 169, -26, 20, -112, 128, 41, 104, -102, 15, 106, 86, -111, 150, -86, -30, -79, -15, -130, -20, 151, -75, -57, 134}, spin = {-118, 140, 55, 75, 41, 111, 19, 86, -91, 75, 89, -102, 145, -12, -174, -27, -8, 3, 11, 77, 137, -24, 109, -164, -55, 47, -12, 100, 71, 5, 157, 159, -59, 114, 164, 95}, three = {-90, 0, 90, 170, 135, -7, 66, 0, -108, -96, 1, -138, 139, 168, 99, -134, 36, -62}},
            ticks = {26, 25, 7, 15, 20, 14, 27, 10, 17, 22, 30, 6, 15, 12, 13, 15, 5, 27, 26, 17, 20, 14, 19, 18, 2, 19, 9, 19, 27, 10, 3, 5}, confidence = {54, 19, 92, 37, 66, 23, 28, 17, 54, 83, 68, 5, 70, 47, 28, 65, 78, 19, 52, 89, 78, 39, 20, 53}, route = {3, 12, 5, 10, 7, 8, 5, 2, 11, 12, 1, 10, 11, 12, 5, 2, 11, 8, 5, 6},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Crouching Air", seed = 8976,
            pitch = {switch = {-89, 0, 89, -51, 12, 15, 37, 15, -36, 69, 73, -5, -27, 84, 87, -44, -67, 6, 49, -6, -36, -83, -86, -47, 50, -61, 12, -29}, jitter = {-48, -26, 3, 33, 77, 13, -5, -65, 1, 26, -9, -81, -9, 37, -1, -1, -38, -9, 21, 66, -83, -23, 1, 3, 62, -3, 63, -6}, spin = {66, -27, 47, 54, -37, 11, 69, 34, -25, -17, -28, -41, 9, -10, -26, -74, -9, -24, -70, -41, 49, 37, 88, -63, -42, -61, -65, 80}},
            yaw = {switch = {-60, 60, 0, 28, -57, 21, -175, -81, 70, -118, -178, -135, -98, -6, 52, -116, 179, 144, 56, 14, 76, -83, -101, -166, -108, 177, 141, 163, 71, 112, 64, -66, 153, 36, 138, -22}, jitter = {-149, -72, 113, 123, 97, -157, -128, -167, 53, 12, 95, -111, -104, 174, -36, 138, -138, 79, 26, -13, -46, -122, -98, -55, 8, 74, -146, -128, 161, 132, 50, 113, -57, -136, 58, -61}, spin = {-173, 164, -125, -143, -170, 26, -81, 168, 36, 142, 7, -147, -110, -7, -124, 31, -34, -46, -4, 20, 133, -161, -95, -4, 124, -89, -72, -58, -50, -149, -24, -69, 94, 53, -82, -100}, three = {-90, 0, 90, -48, -76, -92, -34, 82, 19, -29, -21, -123, -116, 173, 89, -16, 10, -171}},
            ticks = {12, 25, 14, 9, 19, 18, 23, 20, 16, 3, 9, 13, 4, 7, 20, 9, 24, 23, 23, 24, 24, 4, 8, 2, 26, 6, 18, 2, 12, 18, 7, 20}, confidence = {55, 8, 9, 46, 19, 68, 85, 90, 91, 84, 37, 6, 91, 60, 25, 66, 31, 84, 45, 82, 75, 56, 13, 34}, route = {4, 1, 6, 3, 4, 1, 2, 3, 8, 1, 10, 7, 8, 1, 10, 11, 4, 1, 10, 3},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Crouching Air", seed = 9089,
            pitch = {switch = {-89, 0, 89, -71, 78, -81, 44, 65, 41, -86, 46, 84, -2, 60, -4, 19, -48, -81, -66, -15, 69, 51, -70, 25, -28, -33, 80, -58}, jitter = {51, 41, 79, -50, -36, -83, 2, -15, 15, 50, -36, 8, 16, -50, -29, 62, -19, -33, 85, 57, 22, -68, 17, -41, 47, 25, -48, -35}, spin = {-77, -76, -56, 34, 29, -85, 76, -32, 52, 7, 61, 48, 34, 82, 62, -74, 10, -48, -6, -50, -25, -8, -75, 9, 59, 83, -60, -12}},
            yaw = {switch = {-60, 60, 0, 171, 93, -64, 86, -59, -164, -51, 161, -120, -52, -1, 102, 2, 153, 95, 41, -103, 72, 141, 56, 54, 71, 101, 21, 65, -50, -42, -117, 127, 5, -85, -108, 84}, jitter = {157, 12, -127, -95, -114, 119, 133, -85, 180, 79, 73, -156, -58, 179, 14, -105, -104, -30, 11, -70, -50, 102, 59, 105, -174, -62, 95, 135, 100, -22, 170, -115, 156, 104, 173, 45}, spin = {133, -173, -4, 0, -20, -59, 180, -171, 163, -152, -15, -132, -64, -2, -134, 149, -60, -155, -79, -37, -172, 63, 62, 156, -118, -165, 169, -156, -171, 58, 96, 64, -54, -68, 33, 6}, three = {-90, 0, 90, 95, 74, -177, -134, 104, 146, -22, -43, -168, -70, 178, 139, 42, -16, 81}},
            ticks = {27, 25, 13, 11, 18, 22, 19, 9, 15, 13, 17, 20, 30, 2, 6, 3, 14, 27, 20, 23, 28, 23, 26, 7, 13, 14, 19, 14, 26, 18, 3, 6}, confidence = {56, 45, 78, 7, 72, 13, 42, 15, 28, 85, 54, 59, 60, 73, 74, 67, 84, 97, 90, 23, 24, 73, 6, 63}, route = {5, 2, 11, 8, 1, 6, 11, 4, 9, 2, 11, 4, 5, 2, 11, 4, 1, 2, 11, 12},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Crouching Air", seed = 9202,
            pitch = {switch = {-89, 0, 89, 88, -35, 2, 51, -1, 55, -62, 19, 57, 86, -27, -32, 82, -29, 74, -2, -24, -5, 6, 62, -19, 73, -68, 85, 29}, jitter = {-29, -71, 39, -70, 30, 0, 9, -81, -87, 74, -63, -82, 41, -74, 59, -54, 0, 59, 86, 48, 64, 66, -30, 31, -31, 53, -43, -64}, spin = {22, -9, 83, -49, -84, -2, 83, 18, -50, 31, 34, -42, 59, -5, 34, -11, 29, 44, 58, 57, 17, -53, -59, -35, 44, -68, 8, -41}},
            yaw = {switch = {-60, 60, 0, -47, -118, -149, -14, 23, -37, 16, 79, -165, -6, 4, 152, 60, 127, -14, 26, -160, 128, 4, -148, -147, -171, -35, -39, -93, -171, 165, 3, -101, -143, 155, 7, -171}, jitter = {102, 36, 54, 48, 36, 34, 33, -63, -54, 146, 51, 160, -12, -177, 4, 13, -130, -139, -64, -127, 6, -35, -145, -96, -55, -138, 35, 37, -21, -176, -11, 78, 8, -17, -73, 151}, spin = {78, -149, 177, 143, 130, -144, 80, -149, -71, -85, -37, -177, -18, 3, -84, -94, -86, 157, -94, -94, -116, -74, -142, 15, 61, 60, 109, 107, 69, -156, -85, -164, 159, 172, 148, 112}, three = {-90, 0, 90, -123, -137, 99, 127, -175, -88, 45, -125, 148, -24, -178, -172, 160, -42, 32}},
            ticks = {13, 25, 20, 13, 17, 26, 15, 19, 14, 15, 25, 6, 19, 26, 13, 18, 4, 23, 9, 30, 24, 13, 15, 20, 8, 30, 28, 26, 11, 26, 7, 21}, confidence = {57, 34, 95, 16, 25, 58, 99, 88, 17, 86, 71, 12, 81, 86, 71, 68, 85, 62, 83, 64, 21, 90, 99, 44}, route = {6, 3, 12, 5, 10, 11, 8, 1, 6, 3, 8, 9, 10, 3, 12, 9, 10, 7, 12, 9},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Crouching Air", seed = 9315,
            pitch = {switch = {-89, 0, 89, 68, 31, 22, 58, 49, -47, 78, -71, -33, -68, 65, 56, 82, -10, -13, -1, -33, 37, -39, 78, 53, 58, -40, -26, 0}, jitter = {70, 59, -64, 89, -83, 83, 16, -31, -10, -81, 89, 7, -50, 18, 31, 9, 19, -28, -29, -24, -10, 21, -14, -76, -46, 18, 25, 23}, spin = {-58, 58, -20, -69, -18, 81, -89, -48, 27, 55, 7, -69, -32, -29, 6, 52, 48, 20, -57, 48, -57, 81, 73, 37, -34, 76, 76, -70}},
            yaw = {switch = {-60, 60, 0, 36, 32, 127, -114, 45, 90, 83, 57, 151, 40, 9, 142, 178, 161, -63, -49, 144, -177, -133, 9, 13, 8, -111, -99, 170, 69, -49, -178, 32, 10, 94, 122, -65}, jitter = {47, 60, 175, -170, -175, -51, -67, 19, 73, -148, 29, 175, 34, -172, 54, 71, -156, 173, -79, 177, 62, -172, 12, 124, 124, 87, -25, -121, -142, 31, 109, -150, 161, -138, 42, -104}, spin = {23, -125, -63, -75, -81, 132, -20, -67, 56, -18, -59, 139, 28, 8, -34, 24, -112, 48, -109, 150, -120, 150, 15, 175, 180, -16, -11, 9, -52, 51, 35, 29, 11, 51, -98, -143}, three = {-90, 0, 90, 20, 13, 14, -33, -153, 39, 112, -147, 103, 22, -173, 179, -83, -68, -77}},
            ticks = {28, 25, 19, 15, 16, 30, 11, 8, 5, 25, 25, 13, 8, 21, 28, 12, 23, 19, 6, 8, 28, 3, 4, 25, 24, 17, 29, 30, 25, 5, 3, 7}, confidence = {58, 23, 64, 25, 78, 3, 56, 13, 54, 87, 88, 65, 2, 99, 68, 21, 38, 75, 76, 5, 18, 55, 92, 25}, route = {7, 4, 5, 10, 7, 4, 5, 2, 3, 4, 5, 6, 7, 4, 5, 2, 7, 8, 1, 10},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Crouching Air", seed = 9428,
            pitch = {switch = {-89, 0, 89, 48, -82, -74, 65, -17, 30, -77, 81, 56, -43, -22, 28, -34, 9, -37, 63, 74, -37, -84, -85, -54, -20, -75, -21, -29}, jitter = {-10, -53, 75, 69, -17, -13, 23, 82, 67, -57, -1, -20, -25, -69, 3, 9, 38, -52, 35, -33, -84, -24, 2, 59, 55, 46, 30, -6}, spin = {41, -54, -60, -89, 48, -15, -82, 2, -75, 79, -20, 20, -7, 63, -85, -64, 67, -67, 7, 39, 48, 36, 89, -70, -49, -75, 81, 17}},
            yaw = {switch = {-60, 60, 0, 179, -179, -18, 147, 127, -144, 150, 35, 106, 146, 74, -169, -65, 135, -172, -64, 87, 180, 91, 106, -128, 127, 114, 142, 72, 8, 158, -58, 165, -138, -27, -124, 41}, jitter = {-8, 84, -5, -87, -25, -136, -167, 41, -161, -81, -53, 130, 140, -167, 104, -172, 179, 64, -94, 60, 58, 52, 109, -77, -118, 11, -145, 142, 98, 178, -72, -17, 13, 162, 157, 2}, spin = {-32, -41, 118, 68, 69, 47, -120, -45, -178, 49, -81, 94, 74, 13, -44, 82, -138, -61, -124, 93, -64, 13, 172, -26, -2, -152, -71, -149, -173, -103, -146, 162, 164, -10, 17, -37}, three = {-90, 0, 90, 163, 163, -71, -133, -71, 106, 179, -169, 118, 68, -168, -132, 35, -94, -126}},
            ticks = {14, 4, 26, 17, 15, 5, 7, 18, 4, 6, 4, 20, 26, 16, 6, 6, 21, 23, 3, 15, 3, 30, 22, 30, 19, 25, 9, 13, 10, 13, 7, 30}, confidence = {59, 12, 81, 34, 31, 48, 13, 86, 91, 40, 5, 66, 23, 12, 17, 22, 91, 40, 69, 98, 67, 72, 85, 54}, route = {8, 1, 6, 3, 4, 9, 2, 11, 12, 5, 2, 3, 4, 5, 6, 11, 4, 1, 6, 7},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Crouching Air", seed = 9541,
            pitch = {switch = {-89, 0, 89, 28, -16, 9, 72, 33, -72, -53, 54, -34, -18, 70, -63, 29, 28, 55, -52, 65, 68, 50, -69, 81, -35, -47, 47, -58}, jitter = {89, 14, 35, 49, 49, 70, 30, -47, -35, 83, -28, 69, 0, 23, -88, 72, 57, 40, -80, -42, 21, -69, 18, -48, 40, 11, -81, -35}, spin = {-39, 13, 79, 70, -65, 68, -75, -64, 2, -76, -47, -70, 18, -24, 66, -64, -30, 25, 8, 30, -89, -9, -74, 65, 52, -47, -30, -12}},
            yaw = {switch = {-60, 60, 0, -39, -29, -103, 47, 149, -17, -144, 13, 121, -169, 79, -179, 53, 109, 140, -79, -30, -125, -46, -98, 32, -55, 38, 82, -86, -113, 4, 122, -63, 75, -148, 51, 147}, jitter = {-63, 108, 176, 56, 125, 140, 94, 123, -34, -14, -75, 85, -175, -102, 94, -54, 153, 15, -109, 3, 114, -85, -95, 83, 1, -125, 156, 44, -23, 24, 48, 116, -135, 41, -89, 108}, spin = {-87, -17, -62, 151, -142, -38, 141, 37, -111, 116, -163, 109, 180, 18, 6, -161, -164, -110, 162, 36, -8, -124, -92, -167, 117, 133, -131, 114, 67, 104, -26, -66, 16, -131, 132, 69}, three = {-90, 0, 90, -55, -48, 145, 128, -49, -128, -115, 170, 73, 174, -163, -142, 93, -120, 126}},
            ticks = {29, 4, 4, 19, 14, 9, 3, 7, 3, 16, 12, 27, 15, 11, 21, 29, 11, 19, 29, 14, 28, 20, 11, 14, 6, 12, 18, 25, 24, 13, 3, 16}, confidence = {60, 1, 98, 43, 84, 93, 70, 11, 28, 41, 74, 19, 44, 25, 14, 23, 44, 5, 62, 39, 64, 89, 78, 35}, route = {9, 2, 7, 8, 1, 2, 11, 12, 9, 10, 11, 12, 1, 6, 11, 4, 1, 6, 7, 4},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Crouching Air", seed = 9654,
            pitch = {switch = {-89, 0, 89, 8, 50, -87, 79, -33, 5, -29, 27, -61, 7, -17, 88, -87, 47, 31, 12, 56, -69, 5, -53, -26, 66, -82, -64, 29}, jitter = {9, 81, -68, 29, -64, -26, -26, 66, 42, -72, -55, -21, 25, -64, 63, -44, 76, 16, -79, -51, 63, 65, 34, 87, -38, 39, -13, -64}, spin = {60, -36, -24, 50, 1, -28, -68, -14, 79, 64, 42, 82, 43, 68, -25, -1, -11, 1, 72, -42, 16, -54, -58, -42, 37, -82, 38, -41}},
            yaw = {switch = {-60, 60, 0, 104, 121, 173, -53, -130, 110, -77, -9, 76, -123, 84, -129, 111, 83, 31, -94, -87, -69, 178, 59, -169, 64, -38, -38, 177, 127, -150, -59, 70, -73, 92, 166, -108}, jitter = {-118, 132, -64, -162, -86, 55, -6, 145, 93, 53, -97, 40, -129, -97, 144, 64, 127, -94, -124, -54, 170, 139, 62, -58, 180, 160, 36, -114, -144, -130, -133, -112, 78, -80, 26, -147}, spin = {-142, 7, 59, -67, 8, -123, 41, 59, 16, -178, 176, 64, -135, 83, -4, -43, 171, 142, 147, -21, -12, 160, 65, -7, -65, -3, 110, 16, -54, -110, 154, 67, -132, 109, -54, 175}, three = {-90, 0, 90, 28, 102, 60, 28, 33, -1, -48, 148, 28, -141, -158, -92, -150, -86, 17}},
            ticks = {15, 4, 3, 21, 13, 13, 28, 17, 2, 26, 20, 13, 12, 6, 7, 15, 30, 23, 26, 21, 3, 10, 21, 19, 30, 20, 19, 29, 9, 21, 7, 2}, confidence = {61, 90, 67, 52, 37, 38, 27, 84, 65, 42, 91, 72, 65, 38, 63, 24, 97, 18, 7, 80, 61, 6, 23, 16}, route = {10, 3, 12, 1, 10, 11, 8, 9, 6, 11, 12, 5, 10, 7, 12, 9, 10, 7, 8, 1},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Crouching Air", seed = 9767,
            pitch = {switch = {-89, 0, 89, -12, -63, -4, 86, 17, 82, -5, 0, 28, -84, 75, 60, -87, 66, -56, 13, 47, 36, -40, -37, -70, 51, -54, -59, 0}, jitter = {-71, -31, 71, 9, 2, 57, -19, -63, -60, -48, -82, 68, 50, 28, -28, 19, -84, -71, -15, 56, -11, 20, 50, -20, -53, 4, -8, 23}, spin = {-20, 31, -64, 30, 67, 55, -61, -80, -23, 88, 15, -8, 68, -19, -53, 62, 8, -86, -43, -51, -58, 80, -42, 30, -41, -54, 43, -70}},
            yaw = {switch = {-60, 60, 0, -114, -90, 88, -153, -108, -124, -70, -91, 31, -77, 89, -79, -132, 57, -78, -109, -144, -13, 41, -145, 51, -118, -174, -98, 79, 6, -3, 61, -158, 80, 31, -80, -2}, jitter = {-173, -145, 117, -19, 64, -30, -106, -134, 160, 120, -119, 55, -83, -92, 134, 122, 101, -143, 162, -111, 166, 2, -142, 102, -62, 24, -24, 149, 96, 77, -13, 21, -130, -141, 141, -41}, spin = {164, 31, -121, 76, 158, 153, -59, 141, 143, -111, 154, 19, -89, 88, 46, 75, 145, 93, 132, -138, 44, 23, -139, -148, 54, -79, 50, -82, -175, 97, -87, -161, 81, 48, 61, -80}, three = {-90, 0, 90, 171, -109, -25, -72, 55, 126, 19, 66, 43, -95, -153, -42, -32, -112, -32}},
            ticks = {22, 4, 10, 15, 12, 17, 24, 6, 30, 7, 28, 20, 30, 30, 14, 9, 20, 19, 15, 28, 7, 29, 10, 24, 17, 7, 28, 12, 23, 29, 3, 17}, confidence = {62, 27, 84, 61, 90, 83, 84, 9, 2, 43, 8, 25, 34, 51, 60, 77, 50, 83, 100, 21, 58, 23, 16, 45}, route = {3, 4, 1, 6, 7, 4, 5, 10, 3, 12, 9, 2, 3, 8, 1, 2, 7, 12, 9, 2},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Crouching Air", seed = 9880,
            pitch = {switch = {-89, 0, 89, 84, 3, 79, -86, -49, -20, 19, 89, -62, -59, -12, -31, -24, 85, 36, 77, -25, -38, -85, -21, 2, -27, -89, 9, -29}, jitter = {-35, 36, -32, -11, 68, -39, -12, 50, 17, -24, 70, 41, -41, -59, -56, 19, -2, 21, 49, 47, -85, -25, 66, 52, 48, 32, 60, -6}, spin = {79, -81, 12, 10, -46, -41, -54, -30, 54, -67, -12, 81, -86, 73, -81, -54, 27, 69, 21, -60, -16, 35, -26, -14, -56, -89, -68, 17}},
            yaw = {switch = {-60, 60, 0, 29, 60, 3, 108, -26, -57, -3, -113, -14, -31, 94, -89, -14, 31, -127, 177, 160, -17, -96, 12, -150, 1, 111, -158, -19, -115, -157, -120, -25, -68, -90, 35, 164}, jitter = {133, -121, -123, 124, 154, -115, 155, -112, -74, -174, -141, 10, -37, -87, -177, -121, 75, 109, 147, 133, -139, -75, 15, -39, 117, -52, -84, 51, -25, -77, 167, 154, 83, 99, -105, 125}, spin = {49, 55, 0, -142, -53, 68, -159, 163, -91, -44, 132, -26, -43, 93, 96, 133, 119, -16, 117, 166, 100, -114, 18, 12, -128, 146, -10, 121, 65, -57, 93, -28, -127, -73, 176, 86}, three = {-90, 0, 90, -47, 41, -110, -172, 137, -108, 86, 44, -2, -49, -88, -52, 86, -138, -141}},
            ticks = {8, 4, 9, 17, 11, 21, 20, 16, 29, 17, 28, 27, 19, 25, 29, 3, 10, 15, 12, 6, 3, 19, 28, 8, 12, 15, 29, 24, 8, 8, 7, 3}, confidence = {63, 16, 53, 70, 43, 28, 41, 82, 39, 44, 25, 26, 55, 64, 57, 78, 3, 96, 93, 14, 7, 40, 9, 26}, route = {4, 5, 6, 11, 4, 9, 2, 7, 12, 1, 6, 11, 12, 9, 6, 11, 4, 1, 10, 11},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Crouching Air", seed = 9993,
            pitch = {switch = {-89, 0, 89, 64, 69, -17, -79, 1, 57, 43, 62, 27, -34, 80, -59, 39, -75, 12, -38, -34, 4, 49, -68, 74, -42, -61, 14, 58}, jitter = {64, -13, -72, 85, -45, 44, -5, -79, -85, 0, 43, -49, -16, 33, 32, 82, 17, -3, -66, 38, -43, -70, 82, 8, 33, -3, 65, -35}, spin = {-1, -14, -28, -10, 20, 42, -47, 83, 68, -43, -39, -9, 2, -14, 7, -54, 46, -18, 22, -69, 89, -10, -10, 58, 45, -61, -63, -12}},
            yaw = {switch = {-60, 60, 0, 172, -151, -82, 8, -4, 70, 64, -135, 1, 75, 99, -39, 104, 5, 125, 162, 43, 39, -173, 169, 70, 180, -25, 83, -177, 125, 50, 0, 168, 145, 150, 150, -91}, jitter = {78, -97, 58, -94, -57, 161, 55, -30, 53, -167, 138, -35, 9, -82, 174, -3, 49, 0, 132, 76, -83, 149, 172, 121, -125, -128, 157, -47, -146, 70, -74, -74, -65, -22, 10, -130}, spin = {-6, 79, -180, 1, 97, -17, 102, -116, 36, 23, 110, -11, 3, 98, 86, -110, 153, -65, 102, 109, 96, 110, 175, 172, -9, 70, -130, 23, -56, 150, -148, 105, 86, 167, -70, -169}, three = {-90, 0, 90, 96, -170, 166, 89, 159, 19, 153, 22, -47, -3, -83, -2, 144, -164, 171}},
            ticks = {23, 4, 16, 19, 10, 25, 16, 5, 28, 27, 7, 5, 8, 28, 7, 26, 29, 19, 9, 5, 7, 9, 17, 13, 28, 2, 9, 7, 22, 8, 3, 18}, confidence = {64, 5, 70, 31, 96, 73, 98, 7, 76, 45, 42, 79, 76, 77, 6, 79, 56, 61, 86, 55, 4, 57, 2, 55}, route = {5, 6, 7, 4, 1, 2, 11, 8, 9, 2, 3, 8, 9, 10, 7, 4, 1, 6, 3, 8},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Crouching Air", seed = 10106,
            pitch = {switch = {-89, 0, 89, 44, -44, 66, -72, -65, -45, 67, 35, 0, -9, -7, 29, 39, 7, -75, 26, -43, -70, 4, -52, 30, 59, 83, 82, 29}, jitter = {-16, 54, 4, 65, 21, -52, 2, 34, -71, 24, -47, 40, 9, -54, 4, -34, 36, 89, -2, 29, 62, 64, 35, 80, -45, 25, -46, 52}, spin = {-81, 53, 48, 86, 86, -54, -40, -46, -34, -19, -66, -36, 27, 78, -21, 9, 65, 74, 86, 38, 15, 8, -57, 14, 30, 83, 5, -41}},
            yaw = {switch = {-60, 60, 0, -46, -1, -167, -92, 78, -164, 131, -157, -44, 121, 104, -49, 162, -21, 76, 147, -14, 95, 51, -35, -131, -62, -101, 23, 86, 4, -104, 180, -60, -63, 89, -96, 15}, jitter = {23, -73, 179, 49, 93, 76, -45, -8, 180, -100, 116, -80, 115, -77, -137, 115, 23, -49, 117, 19, -87, 12, -32, -80, 54, 97, 97, 156, 94, -84, 106, 119, 148, -143, 125, -24}, spin = {-61, 163, -59, 144, -114, -102, 2, -94, 163, 30, 28, -56, 109, 103, 136, 8, 127, -174, 27, 52, 152, -27, -29, 31, 170, -66, 171, -75, -177, -64, 32, -123, -62, 46, 45, -63}, three = {-90, 0, 90, -122, -20, 81, -11, -120, 146, -141, 0, -92, 43, -78, -12, -99, 171, 62}},
            ticks = {9, 12, 15, 21, 9, 29, 12, 15, 27, 8, 15, 20, 26, 23, 22, 12, 19, 15, 6, 12, 11, 28, 6, 26, 23, 10, 18, 11, 7, 16, 7, 4}, confidence = {65, 94, 39, 40, 49, 18, 55, 80, 13, 46, 11, 32, 97, 38, 3, 80, 9, 26, 31, 96, 1, 74, 95, 36}, route = {6, 3, 12, 1, 10, 7, 8, 5, 10, 3, 12, 1, 6, 11, 12, 9, 6, 7, 4, 5},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Crouching Air", seed = 10219,
            pitch = {switch = {-89, 0, 89, 24, 22, -30, -65, -15, -31, -88, 8, 89, 16, 85, 1, -77, 26, 80, -89, -52, 35, -41, -36, -77, 44, -68, -29, 0}, jitter = {83, -58, -36, 45, 87, 31, 9, 84, 6, 48, -74, -50, 34, 38, -24, -34, 55, 65, -1, -43, -12, 82, 51, 36, 56, -10, 22, 23}, spin = {18, -59, 8, 66, -27, 29, -33, 67, 43, 5, 23, 53, 52, -9, 67, 72, 84, 50, -29, 29, 57, -37, -41, 86, -48, -68, 73, 46}},
            yaw = {switch = {-60, 60, 0, 37, 149, 109, 169, 100, -37, -163, -179, -89, 167, 109, 1, -81, -47, -33, 132, -71, 91, -86, 62, 29, 117, 124, -97, -12, -117, 43, -61, 73, 150, -32, 19, 121}, jitter = {-32, -49, -1, -169, -118, -9, -145, 74, -54, -33, 94, -65, 161, -72, -87, 173, 57, -158, 42, -38, -31, -125, 65, 140, 173, 21, -23, 58, -27, 123, -135, -109, -60, 157, -121, 82}, spin = {-116, -174, 122, -74, 36, 174, -98, -12, -71, 97, 6, -101, 155, 108, 126, 66, 101, 78, 12, -65, -153, -164, 128, -170, -72, -142, 51, 128, 63, 143, 152, 70, 151, -15, 160, 43}, three = {-90, 0, 90, 21, 130, -4, -111, -98, -88, -74, -22, -77, 149, -73, 38, 19, 145, 13}},
            ticks = {24, 12, 22, 23, 8, 4, 8, 4, 26, 18, 23, 27, 23, 18, 8, 6, 9, 19, 24, 19, 7, 18, 24, 2, 10, 26, 19, 23, 21, 24, 3, 19}, confidence = {66, 83, 56, 49, 2, 63, 12, 5, 2, 47, 28, 85, 18, 51, 52, 33, 62, 39, 24, 37, 50, 91, 88, 17}, route = {7, 4, 1, 6, 7, 12, 5, 6, 7, 4, 1, 10, 3, 8, 1, 2, 3, 12, 5, 6},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Crouching Air", seed = 10332,
            pitch = {switch = {-89, 0, 89, 4, 88, 53, -58, -81, 46, -64, -19, -1, 41, -2, -27, -14, 45, -7, -88, 55, -39, -23, -20, 58, -34, 76, -24, -29}, jitter = {3, 9, -76, 25, -26, -65, 16, 18, 83, 72, 78, -77, 59, -49, 64, 29, 74, -22, 63, -52, 30, 37, 67, -71, 41, 18, 27, -6}, spin = {-62, 71, -32, 46, 39, -67, -26, -62, -59, 29, -4, -37, 77, 83, 39, 72, -76, -37, 35, 20, -17, -82, -25, -21, -63, 76, 78, 17}},
            yaw = {switch = {-60, 60, 0, 180, -62, 24, 69, -179, 90, -96, 100, -74, -148, 114, 51, 37, -73, -142, 57, -128, 147, 138, -142, -112, -125, 48, -157, -110, 123, -111, 119, -155, 2, -153, 134, -134}, jitter = {-87, 35, 180, -86, 32, -94, 116, 96, 73, 34, 72, -110, -154, -67, -97, -70, 31, 154, 27, -155, 25, 99, -139, -61, -9, -115, -83, -40, -148, -31, 45, 24, 153, 36, -6, -173}, spin = {-171, -150, -58, 69, -175, 89, 163, 10, 56, 164, -16, -146, -160, 113, 176, -177, 75, 29, -3, -122, -97, 60, -136, 50, 107, 143, -9, 30, -58, -11, -29, -158, -57, -136, -86, 149}, three = {-90, 0, 90, 164, -81, -89, 150, -16, 39, -67, -104, -122, -166, -68, 88, 77, 119, -96}},
            ticks = {10, 12, 29, 25, 7, 8, 4, 14, 25, 28, 2, 5, 12, 13, 15, 29, 28, 15, 21, 26, 11, 8, 13, 7, 5, 5, 28, 6, 6, 3, 7, 13}, confidence = {67, 72, 73, 58, 55, 8, 69, 78, 39, 48, 45, 86, 87, 64, 49, 34, 63, 4, 17, 30, 47, 8, 81, 46}, route = {8, 5, 2, 11, 4, 5, 2, 3, 4, 5, 10, 7, 8, 9, 2, 11, 12, 5, 6, 3},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Crouching Air", seed = 10445,
            pitch = {switch = {-89, 0, 89, -16, -25, -43, -51, -31, -56, -40, 70, 88, -50, -89, 61, 49, 64, 85, -24, 46, 3, -68, -4, -49, -49, -75, 44, 58}, jitter = {-77, 76, 0, 5, 40, 18, 23, 68, -19, -83, 51, 12, -32, 43, 36, -87, -86, -46, -52, -61, -44, -8, 83, 1, -37, -17, -84, -35}, spin = {37, -41, 44, 26, -74, 16, -19, 51, 18, 53, -31, 52, -77, -4, 11, -44, -57, -61, -80, 11, 88, 52, -9, -65, 38, -75, -33, -12}},
            yaw = {switch = {-60, 60, 0, -38, 88, -61, -31, -157, -144, -29, 78, -119, -102, 119, 41, 95, -39, 170, 42, 116, -158, 1, 15, 48, 54, -88, 144, 93, 2, 96, -122, -22, -146, 87, -112, -28}, jitter = {-142, 59, -60, 57, -179, -179, 16, 178, -161, 101, 50, -155, -108, -62, -47, 48, 5, 45, 12, 149, 21, -38, 18, 99, 110, 170, -143, -138, 92, 116, 165, 157, 5, -85, 169, -67}, spin = {135, -126, 63, 152, -25, 4, 3, 92, -178, -130, -38, -131, -114, 118, 166, -59, 49, -80, -18, -179, -101, -77, 21, -151, -135, 7, -69, -68, -179, -165, 91, -25, 156, 104, 29, -106}, three = {-90, 0, 90, -54, 69, -174, 50, 6, 166, 0, -126, -167, -120, -63, 78, -166, 93, 156}},
            ticks = {25, 12, 28, 27, 6, 12, 29, 3, 16, 30, 2, 20, 30, 8, 30, 15, 18, 11, 18, 25, 15, 27, 23, 20, 21, 21, 29, 10, 20, 11, 3, 28}, confidence = {68, 9, 42, 67, 8, 53, 26, 3, 76, 49, 62, 39, 8, 77, 98, 35, 16, 17, 10, 71, 44, 25, 74, 27}, route = {9, 6, 7, 4, 1, 10, 11, 4, 1, 6, 7, 4, 5, 10, 7, 4, 9, 6, 11, 12},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Crouching Air", seed = 10558,
            pitch = {switch = {-89, 0, 89, -36, 41, 40, -44, 82, 21, -79, 43, 61, -25, 3, 33, 49, 83, 61, 40, 37, -71, 66, 12, 23, 52, -47, 49, 29}, jitter = {22, -36, -40, -15, -73, 38, 30, 2, 58, -59, 24, -78, -7, -44, -55, -24, -67, 46, 12, 46, 61, -53, -80, -43, -52, 11, -79, 52}, spin = {-43, 26, 4, 6, -8, -80, -12, -78, -84, 77, -58, 25, 11, 88, -80, 19, -38, 31, -79, -61, 14, 7, 7, 7, 23, 69, -28, -41}},
            yaw = {switch = {-60, 60, 0, 105, -123, -146, -131, -75, -17, 38, 56, -164, 4, 124, 91, -148, -65, 61, 27, 59, -162, -136, 172, -153, 173, -164, 24, -5, -119, -58, 58, 111, 7, 26, 3, 78}, jitter = {164, 83, 121, -161, -29, 97, -84, -161, -34, 168, -32, 161, -62, -57, -57, 106, -21, -64, -3, 92, 77, -175, 175, -42, -72, 34, 98, 65, -29, -38, -16, -71, -143, -146, -77, 39}, spin = {80, -102, -117, -66, 125, -81, -97, 114, -51, -63, -60, -176, -68, 123, -145, 59, 23, -129, -93, 125, -45, 147, 178, 9, -16, -69, 172, -166, 61, 42, -90, 108, 8, 43, 144, 0}, three = {-90, 0, 90, 29, -142, 102, -50, 88, -128, 67, -148, 149, -74, -58, 128, -48, 67, 107}},
            ticks = {11, 12, 6, 29, 5, 16, 25, 13, 15, 11, 10, 27, 19, 3, 8, 9, 16, 15, 15, 3, 19, 17, 12, 25, 16, 29, 9, 22, 5, 11, 7, 14}, confidence = {21, 98, 59, 76, 61, 98, 83, 76, 13, 50, 79, 92, 29, 90, 95, 88, 69, 82, 55, 12, 93, 42, 19, 8}, route = {10, 7, 8, 9, 10, 3, 8, 1, 10, 7, 4, 9, 2, 11, 8, 9, 6, 11, 12, 9},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Crouching Air", seed = 10671,
            pitch = {switch = {-89, 0, 89, 60, -72, -56, -37, -47, -81, -55, 16, -29, 0, -84, -58, -67, -77, -26, -75, -35, 34, 21, 28, -21, 37, -82, -62, 0}, jitter = {-58, -85, 36, -35, -7, -58, 37, 52, -44, -35, -66, 11, 18, 48, -83, -24, -48, -41, 13, 37, -76, 81, -64, 29, 49, -24, -11, 23}, spin = {56, -86, 80, -14, 58, 3, -5, 35, -7, -78, -85, -65, 36, 1, 71, 82, 44, 7, -15, -70, 56, -38, 23, 79, -55, -82, 40, 46}},
            yaw = {switch = {-60, 60, 0, -113, 27, 130, 130, -53, 110, 105, 34, 152, 50, 129, 81, -30, -91, 12, 12, 2, -106, 88, -32, 67, -9, 61, -36, -103, 121, 149, 178, -117, -141, -95, 118, -177}, jitter = {49, 107, -119, -18, 121, -48, 177, -79, 93, -126, -54, 176, 44, -52, -7, -137, -47, -113, -78, 35, 133, 49, -29, 118, 47, -42, 38, -33, -150, 169, 104, 62, 10, 94, 38, 145}, spin = {25, -18, 4, 77, -86, -166, 164, -165, 16, 4, -142, 140, 38, 128, -95, 117, -3, 123, -108, 8, 11, 10, -26, -132, 163, 156, 112, 37, -60, -172, 30, -120, -140, -78, -102, 106}, three = {-90, 0, 90, 172, 8, 17, -150, 110, -1, 134, -170, 164, -28, -53, 118, 70, 41, -2}},
            ticks = {26, 12, 5, 23, 4, 20, 21, 2, 14, 21, 18, 5, 8, 27, 23, 3, 6, 11, 12, 10, 15, 7, 30, 30, 3, 16, 18, 5, 27, 19, 3, 29}, confidence = {22, 87, 28, 85, 14, 43, 40, 1, 50, 3, 48, 45, 50, 3, 92, 89, 22, 47, 48, 53, 90, 7, 12, 37}, route = {11, 8, 1, 2, 7, 8, 5, 2, 7, 8, 1, 6, 11, 12, 1, 6, 3, 12, 1, 10},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Crouching Air", seed = 10784,
            pitch = {switch = {-89, 0, 89, 40, -6, 27, 86, 66, -4, -31, -11, 60, 25, 8, -86, -4, -58, -50, -74, -44, 76, -24, -19, 51, -41, -54, 6, 87}, jitter = {41, -18, -4, 61, 59, 25, 44, -14, 33, -74, 86, -16, 43, -39, 68, 39, -29, -65, 77, 28, 29, 36, -48, -78, 34, 4, 57, -6}, spin = {-87, -19, 40, -34, -55, 86, 2, 85, 70, -54, 4, 24, 61, -86, -20, 82, 63, -80, 49, -79, -18, -83, 39, 35, -70, 62, -71, 17}},
            yaw = {switch = {-60, 60, 0, 30, 177, 45, 30, 29, -124, 172, 12, 167, 96, 134, 131, 88, -117, -97, -3, -115, -50, -49, 125, -134, 110, -15, -156, 100, 0, -65, -3, 16, 72, 145, -128, -11}, jitter = {-6, 131, 62, 125, -90, -133, 77, -57, 160, -59, -76, 131, 90, -47, 43, -19, -73, 139, -93, -82, 129, -88, 128, -23, -135, -178, -82, -131, 90, 15, -77, -166, -138, -27, 153, -50}, spin = {-30, 6, -176, -141, 64, 110, 64, -143, 143, 71, -164, 95, 84, 133, -105, -126, -29, 14, -123, -49, 7, -127, 131, 28, -79, 80, -8, -61, 180, 35, -151, 13, 13, 162, 13, -89}, three = {-90, 0, 90, -46, 158, -68, 111, -169, 126, -160, 169, 119, 78, -48, 168, 128, 75, -51}},
            ticks = {12, 20, 12, 25, 3, 16, 17, 12, 13, 2, 26, 12, 26, 22, 9, 26, 25, 15, 30, 17, 19, 5, 19, 14, 27, 3, 19, 17, 12, 27, 7, 15}, confidence = {23, 76, 45, 46, 67, 88, 97, 74, 87, 4, 65, 46, 71, 16, 41, 90, 75, 60, 41, 46, 87, 24, 5, 18}, route = {12, 5, 2, 7, 4, 1, 2, 11, 4, 1, 2, 3, 8, 1, 2, 11, 12, 5, 2, 7},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Crouching Air", seed = 10897,
            pitch = {switch = {-89, 0, 89, 20, 60, -69, -86, -63, 73, -7, -38, 33, 50, -16, 65, 59, -39, 42, -10, -53, 2, -69, -3, -56, -56, -89, 11, 58}, jitter = {-39, 49, 72, 41, -54, -71, 51, 36, -69, -50, 59, 73, 68, 53, -23, -77, 53, 27, -38, 19, -45, -9, 84, 57, -44, 32, 62, 81}, spin = {12, 48, -63, 62, 11, -10, 9, 19, -32, 86, -23, -66, 86, 6, -48, -34, 82, 12, -66, 28, 87, 51, -8, -72, 31, -89, -66, -12}},
            yaw = {switch = {-60, 60, 0, 173, -34, -40, -70, 51, -57, -122, -10, 122, 142, 139, -180, 146, -143, -146, -78, -172, -54, 175, -79, 86, -72, -151, 145, 2, -121, 142, 117, -152, -76, 84, -13, 95}, jitter = {-61, 155, -178, -93, 60, 143, -23, 25, -74, 8, -98, 86, 136, -42, 33, 99, -99, 90, -108, -139, -176, 136, -76, 137, -16, 107, -142, 72, -31, -139, 43, -33, 75, -148, -93, 56}, spin = {-85, 30, -55, 2, -147, 25, -36, -61, -91, 138, 175, 110, 130, 138, -55, -8, -55, -35, -138, -106, 63, 97, -73, -173, 100, -56, -68, -159, 59, -119, -31, 146, -135, 41, 128, 17}, three = {-90, 0, 90, 97, -53, -153, 11, -147, -108, -93, 87, 74, 124, -43, -143, -115, 49, -160}},
            ticks = {27, 20, 11, 27, 2, 20, 13, 30, 12, 12, 5, 27, 23, 17, 16, 12, 15, 11, 27, 16, 23, 24, 8, 19, 14, 11, 28, 21, 26, 6, 3, 30}, confidence = {24, 65, 14, 55, 20, 33, 54, 99, 24, 5, 82, 99, 40, 29, 38, 91, 28, 25, 34, 87, 36, 41, 98, 47}, route = {1, 6, 7, 4, 1, 6, 11, 12, 1, 2, 11, 12, 5, 2, 7, 4, 9, 10, 3, 4},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Crouching Air", seed = 11010,
            pitch = {switch = {-89, 0, 89, 0, -53, 14, -79, -13, -29, 17, 51, -57, -41, 76, -26, 59, -20, -45, 54, -62, -72, 65, 13, 79, 45, -61, 79, 29}, jitter = {60, -63, 32, 21, 12, 12, 58, -30, 8, -26, 32, -17, -23, 29, -51, -14, 72, 3, 26, -53, -3, -54, -79, -50, -59, -3, -49, 52}, spin = {-68, -1, 76, 42, 77, 73, 16, 69, 45, -69, -50, 86, -68, -81, 40, 29, -78, -12, -65, 19, -50, 6, 8, 63, 16, -61, 2, -41}},
            yaw = {switch = {-60, 60, 0, -105, 116, -125, -170, 133, 70, -55, -92, 77, -173, 144, 171, -97, -169, 106, -93, 132, 2, 38, 18, -115, 47, 134, 85, -96, 119, -12, -64, -19, 77, -37, 102, -160}, jitter = {-116, -122, 3, 50, -151, 58, -123, 47, 53, 75, -120, 101, -179, -37, 83, 157, -125, -19, -123, 165, -120, -1, 21, -64, 163, -29, 159, -26, -152, 8, -138, 160, -73, 152, 22, 162}, spin = {-140, 54, 126, 145, -57, -60, -136, -39, 36, -156, 153, 65, 176, 143, -65, 110, -81, -144, 148, 138, 119, -40, 84, 47, -142, -132, -128, 44, -62, 88, 149, -22, 78, -20, -118, 123}, three = {-90, 0, 90, -121, 97, 123, -89, -65, 19, -26, 65, 29, 170, -38, -153, 3, 23, 92}},
            ticks = {13, 20, 18, 29, 30, 24, 9, 11, 11, 22, 5, 5, 12, 12, 2, 6, 5, 15, 24, 23, 19, 14, 26, 3, 9, 27, 29, 4, 11, 6, 7, 16}, confidence = {25, 54, 31, 64, 73, 78, 11, 24, 61, 6, 99, 52, 61, 42, 87, 44, 81, 38, 27, 28, 33, 58, 91, 28}, route = {2, 7, 8, 9, 10, 11, 8, 9, 10, 3, 8, 5, 10, 3, 8, 9, 6, 11, 8, 1},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Crouching Air", seed = 11123,
            pitch = {switch = {-89, 0, 89, -20, 13, -82, -72, -79, 48, 41, 24, 32, -16, -11, -54, -57, -1, -69, -61, 45, -30, 20, 29, -28, 30, 83, -32, 0}, jitter = {-20, 4, -8, 1, 78, -84, 65, 20, 85, -2, 5, 72, 2, -58, 37, -14, -88, -84, 27, -62, -77, 80, -63, 85, 42, 25, -44, 23}, spin = {31, 66, 36, 22, -36, -23, 23, 3, 59, -45, -77, -4, 20, 74, 12, -87, -59, 80, -1, 10, 55, -39, 24, -44, -62, 83, 7, 46}},
            yaw = {switch = {-60, 60, 0, 38, -95, 151, 91, 155, -164, -48, -114, 32, -127, 149, -140, 21, 166, -3, -108, 75, 58, -99, 175, 45, -135, -2, -35, 167, -2, -166, 56, 114, -71, -158, -144, -54}, jitter = {-171, -98, 124, 133, -1, -27, 138, 69, 180, 142, 159, 56, -133, -32, 73, -86, -151, -128, -138, 48, -64, -138, 178, 156, -79, -105, 39, -124, 88, -146, -18, -68, 80, 31, 137, -93}, spin = {166, 78, -114, -73, 93, -145, 125, 43, 163, -89, 131, 20, -139, 148, -15, 168, -47, 168, 133, 81, 115, -117, -180, -154, 37, 93, 113, -54, 178, -126, -92, 111, -130, -141, -3, -132}, three = {-90, 0, 90, 22, -114, 38, 172, -43, 146, 41, 43, 44, -145, -33, -103, 121, -3, 43}},
            ticks = {28, 20, 17, 2, 29, 28, 5, 29, 10, 3, 13, 12, 30, 7, 9, 29, 24, 11, 21, 30, 23, 4, 15, 8, 25, 6, 9, 16, 25, 14, 11, 2}, confidence = {26, 91, 100, 73, 26, 23, 68, 97, 98, 7, 16, 53, 82, 55, 84, 45, 34, 3, 72, 21, 30, 75, 84, 9}, route = {3, 8, 1, 2, 7, 4, 5, 10, 7, 4, 5, 2, 7, 4, 9, 6, 3, 4, 9, 2},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Crouching Air", seed = 11236,
            pitch = {switch = {-89, 0, 89, -40, 79, 1, -65, -29, -54, 65, -3, -58, 9, 81, 34, 6, 81, 23, 3, 36, 75, -25, 45, -72, -48, -68, -27, 87}, jitter = {79, 71, 68, -19, -35, -1, 72, -46, -80, 22, -85, 45, 27, 34, 9, 49, -69, 8, -88, -71, 28, 35, -47, -22, 27, -10, 24, -6}, spin = {-49, -46, -67, 2, 30, 60, 30, 53, -43, -21, 75, 85, 45, -13, -16, -87, -40, 56, 63, 1, -19, -84, 40, 28, 39, -68, 75, 17}},
            yaw = {switch = {-60, 60, 0, -180, 55, 66, -9, -124, -37, 19, -136, 47, -21, 154, -150, 139, 140, -52, -123, -42, 54, 125, -29, -96, -16, -78, -95, 9, -123, -19, -125, -114, 142, 82, -29, 52}, jitter = {135, -74, -56, -85, 149, -112, 38, 151, -54, 149, 137, 11, -27, -27, 123, 32, -177, -177, 148, -9, -68, 146, -26, -45, 100, 120, -21, 139, -33, 61, 162, 65, -68, -90, -109, 13}, spin = {111, 102, 67, 70, -118, 131, 25, 65, -71, -22, 49, -25, -93, 153, 35, -75, -73, 59, 118, 24, 171, 107, -23, 66, 156, 17, 53, -152, 57, 81, 88, -117, 83, 99, 112, -26}, three = {-90, 0, 90, 165, 36, -47, 72, 39, -88, 108, 21, -1, -99, -28, -113, 179, -29, -66}},
            ticks = {14, 20, 24, 4, 28, 3, 30, 10, 9, 13, 21, 19, 19, 2, 24, 23, 14, 7, 10, 29, 27, 23, 25, 13, 20, 22, 18, 20, 10, 22, 7, 25}, confidence = {27, 80, 17, 82, 79, 68, 25, 22, 35, 8, 85, 6, 3, 68, 81, 46, 87, 16, 65, 62, 79, 92, 77, 38}, route = {4, 9, 2, 7, 4, 9, 2, 7, 8, 5, 2, 11, 4, 5, 2, 11, 8, 5, 10, 11},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Crouching Air", seed = 11349,
            pitch = {switch = {-89, 0, 89, -60, -34, 84, -58, 84, -40, 89, -30, -85, 34, -6, 6, 69, -79, -1, 4, 27, 1, -70, 61, 0, -63, 76, 41, 58}, jitter = {-1, 22, 28, -39, 31, 82, 79, 4, -3, 46, 67, -45, 52, -53, -19, -67, -50, -16, -24, -80, -46, -10, -31, 50, -51, 18, -87, 81}, spin = {50, 21, 72, -18, -83, -36, 37, -13, 34, 3, -15, -5, 70, 79, 72, -24, -21, -31, -52, -71, 23, 50, 56, -16, 24, 76, -36, -12}},
            yaw = {switch = {-60, 60, 0, -37, -156, -19, -109, -102, 90, 86, -158, 2, 25, -142, -100, -164, 114, -161, 163, -99, 110, 48, 128, 64, 163, -154, 146, -89, 117, -173, -5, 19, -6, 21, 146, 158}, jitter = {80, -50, 125, 58, -62, 164, -62, 173, 73, -145, 115, -34, 19, -22, 173, 150, -143, 75, 133, -66, -12, 9, 131, 175, -142, 44, -141, -19, -154, -93, -79, -163, 145, -151, 6, 119}, spin = {56, -175, -113, 153, 32, 46, -75, 147, 56, -15, 27, -10, 13, 158, 25, 43, -99, -50, 103, -33, -134, -30, 134, -135, -26, -119, -67, 111, -4, -73, -153, 16, -65, 38, -74, 80}, three = {-90, 0, 90, -53, -175, -132, -28, 61, 39, 175, -1, -46, 7, -23, -63, -64, -55, -115}},
            ticks = {29, 28, 2, 6, 27, 7, 26, 28, 8, 23, 29, 5, 8, 26, 10, 9, 4, 11, 7, 7, 23, 13, 14, 26, 7, 30, 19, 3, 24, 30, 11, 11}, confidence = {28, 69, 34, 91, 32, 13, 82, 95, 24, 9, 2, 59, 24, 81, 30, 47, 40, 81, 58, 3, 76, 9, 22, 19}, route = {5, 10, 3, 12, 1, 2, 3, 8, 5, 6, 3, 8, 1, 6, 3, 4, 5, 10, 11, 8},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Crouching Air", seed = 11462,
            pitch = {switch = {-89, 0, 89, -80, 32, -12, -51, -45, 37, -66, -57, 4, 59, 86, -22, 69, -60, -88, 68, 18, 43, 64, 77, 72, 38, -75, 46, 29}, jitter = {-81, 89, -75, -59, -82, -14, 86, -62, 74, 70, 40, 44, 77, 39, 69, -4, -31, 76, 40, 27, -4, -55, -15, 6, -66, -17, -82, 52}, spin = {-30, 88, -31, -38, -17, 47, 44, 37, -68, 27, -42, -32, -84, -8, 44, 39, -2, 61, -51, -80, -51, 68, 72, 56, -54, -75, -31, 75}},
            yaw = {switch = {-60, 60, 0, 106, -6, -104, 152, -20, -144, 153, -180, -43, 71, -137, -110, -46, 88, 151, 148, -156, 166, -89, -76, -77, -79, 71, 86, 174, -4, 34, 175, 152, 147, -100, -100, -97}, jitter = {25, -26, -115, -160, 88, 79, -162, -106, -161, -78, 93, -19, 65, 43, 163, -153, -169, 26, 118, -123, 44, -128, -73, -26, 37, -92, 160, -117, 86, 54, 101, -30, -3, 89, 121, -136}, spin = {1, -151, 8, -65, -179, -39, -175, 169, -178, 52, 5, -55, 59, 163, 75, 161, -125, -99, 88, -150, -138, -167, -70, 25, 93, 166, -127, -47, -125, 134, 27, 149, 148, -83, 41, -175}, three = {-90, 0, 90, 30, -25, 144, -128, 143, 166, -119, -83, -91, 53, -18, -73, 54, -81, 137}},
            ticks = {7, 28, 30, 8, 26, 11, 22, 9, 28, 4, 8, 12, 5, 21, 17, 3, 23, 7, 4, 14, 27, 3, 3, 2, 2, 17, 28, 15, 9, 9, 7, 26}, confidence = {29, 58, 3, 100, 85, 58, 39, 20, 61, 10, 19, 12, 93, 94, 27, 100, 41, 46, 51, 44, 73, 26, 15, 48}, route = {10, 7, 8, 5, 10, 7, 12, 5, 2, 7, 12, 1, 10, 7, 8, 9, 2, 11, 4, 9},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Crouching Air", seed = 11575,
            pitch = {switch = {-89, 0, 89, 16, -81, 71, -44, 68, -65, -42, 32, -86, -32, -1, 66, -47, -41, 67, -47, -54, -31, 19, 30, 28, 23, 69, -65, -63}, jitter = {-45, -23, 64, -79, -16, 69, -86, -12, -28, -85, 13, 17, -77, -48, 41, -4, -12, 52, -75, 18, -78, 79, 1, 78, 35, 11, -14, 23}, spin = {69, -24, -71, -58, 49, -49, 51, -29, 9, 51, -69, 57, -59, 84, -47, 39, 17, 37, 13, -89, 54, 23, 88, -51, -69, 69, 37, 46}},
            yaw = {switch = {-60, 60, 0, -112, 144, 172, 52, 2, -17, -141, 99, -88, 117, -132, -60, 72, 122, 42, 133, 148, -139, 135, 81, 83, 100, -5, 26, 16, -125, -120, -66, -76, -1, 140, 15, 9}, jitter = {-30, -2, 66, -17, -123, -6, 99, -84, -34, -11, 71, -64, 111, 48, -148, -35, 166, -83, 103, 121, 40, 96, 84, 134, 156, -168, 100, 146, -35, -100, -140, 103, 150, -32, -125, -30}, spin = {-114, -127, -172, 78, -29, -124, 86, -110, -51, 119, -17, -100, 105, -133, 65, -142, -151, 153, 13, 154, -82, 57, 87, -116, -89, 30, 174, -145, 115, -20, 147, -79, -60, 157, 156, -69}, three = {-90, 0, 90, 173, 125, 59, 133, 165, -128, -112, -105, -76, 99, -13, -23, 172, -107, 28}},
            ticks = {22, 28, 8, 2, 25, 15, 18, 27, 27, 14, 8, 19, 23, 16, 3, 26, 13, 11, 30, 21, 2, 22, 21, 15, 18, 25, 29, 27, 23, 9, 11, 12}, confidence = {30, 47, 20, 9, 38, 3, 96, 93, 98, 11, 36, 13, 14, 7, 76, 1, 94, 59, 96, 37, 70, 43, 8, 29}, route = {11, 8, 9, 10, 7, 12, 9, 6, 11, 8, 9, 10, 3, 8, 9, 6, 11, 4, 5, 6},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Crouching Air", seed = 11688,
            pitch = {switch = {-89, 0, 89, -4, -15, -25, -37, -61, 12, -18, 5, 3, -7, -88, 38, 16, -22, -20, 17, -63, 74, -26, 46, -79, -55, -82, 3, 87}, jitter = {54, 44, -39, 17, 50, -27, -79, -78, 49, -61, -14, -73, 11, 44, -50, 59, 7, -35, -74, 9, 27, -82, -46, -29, 20, -24, -9, -6}, spin = {-11, -73, 5, -78, -64, -29, 58, 21, 86, 75, 83, -33, 29, -3, -75, -77, 36, -50, 77, 81, -83, -22, -75, 84, 32, -82, 42, 17}},
            yaw = {switch = {-60, 60, 0, 31, -67, 87, -48, 84, 110, -74, 77, -73, 163, -127, -10, 130, 96, -67, 118, 31, -143, -2, -123, -118, -142, -141, -94, -82, 115, 87, 114, 57, -149, 79, 130, 175}, jitter = {-85, 82, -174, 126, 27, -91, -61, -2, 93, 56, -11, -109, 157, 53, -158, 83, 140, -132, 28, 64, 96, -41, -120, -7, -26, 117, -20, -12, -96, 107, 40, -125, 2, -93, -10, 136}, spin = {-169, -103, -51, -140, 121, 152, -14, -88, 76, -175, -39, -85, 151, -128, 115, -24, -177, 104, -2, 97, -26, -80, -117, 44, 30, -46, 54, 118, -6, 127, -34, 54, 153, 36, -90, 97}, three = {-90, 0, 90, -45, -86, -26, 33, -114, -1, -45, -127, -121, 145, 52, 27, -131, -133, -21}},
            ticks = {8, 28, 7, 4, 24, 19, 14, 8, 26, 16, 16, 26, 12, 11, 10, 12, 11, 7, 27, 20, 27, 12, 10, 20, 13, 12, 9, 2, 8, 17, 7, 27}, confidence = {31, 84, 89, 70, 91, 48, 53, 18, 35, 12, 53, 66, 35, 20, 73, 2, 47, 24, 89, 78, 19, 60, 1, 10}, route = {12, 9, 2, 3, 4, 5, 6, 3, 8, 9, 6, 7, 12, 9, 10, 11, 8, 9, 6, 3},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Fake Lag"] = {
        [1] = {
            id = 1, state = "Fake Lag", seed = 9194,
            pitch = {switch = {-89, 0, 89, 36, -81, 8, -87, -87, 1, -23, -51, 22, -58, -9, -64, -30, -29, -48, -10, 63, 76, 0, 82, 45, 20, -5, -81, 77}, jitter = {27, -73, 45, 57, -16, 6, 50, 12, 38, -3, -70, -54, -40, -56, -89, 13, 0, -63, -38, -44, 29, 60, -10, -21, -84, 53, -30, -79}, spin = {78, -74, 89, 78, 49, 4, 8, -68, 75, -46, 27, -14, -22, 76, 65, 56, 29, -78, 50, -35, -18, -59, 77, 29, -9, -5, 21, 7}},
            yaw = {switch = {-60, 60, 0, 156, 153, 12, 91, 170, 159, -1, -59, -117, 102, 68, -107, 74, 76, -157, 25, 57, 141, -105, 129, -13, 164, 6, 151, -51, 132, 126, -127, -89, -27, 147, 165, 141}, jitter = {173, -168, 153, -50, -114, -166, 138, 84, 142, 129, -147, -93, 96, -113, 166, 27, 120, 79, -5, 90, -41, -144, 132, 38, -81, -157, -136, 19, -139, -155, 160, 90, 124, -25, 85, 102}, spin = {149, 8, -85, 45, -20, 17, 125, -2, 125, -102, -175, -129, 90, 67, 78, -80, 164, -46, -35, 123, -163, 178, 135, 89, 35, 101, -122, 89, 11, -135, 86, -92, -26, 164, -55, 63}, three = {-90, 0, 90, 140, 134, -101, 172, -28, 108, 28, 98, -105, 84, -114, -70, 174, -153, -111}},
            ticks = {27, 30, 29, 17, 9, 12, 20, 15, 28, 23, 24, 30, 12, 27, 8, 15, 16, 9, 6, 22, 27, 3, 8, 8, 4, 3, 10, 22, 20, 3, 9, 2}, confidence = {89, 90, 23, 12, 53, 94, 51, 100, 21, 42, 47, 52, 77, 82, 79, 28, 41, 30, 27, 68, 69, 66, 75, 64}, route = {2, 3, 8, 9, 2, 3, 12, 9, 10, 3, 4, 9, 10, 3, 8, 1, 2, 7, 4, 1},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Fake Lag", seed = 9307,
            pitch = {switch = {-89, 0, 89, 16, -15, -88, -80, -37, 78, 1, -78, -68, 30, 83, 87, -30, -10, 44, 54, 54, 2, -45, -81, 1, 5, -40, -76, 48}, jitter = {-53, -6, -58, 37, 50, 89, 57, 62, -64, 21, 19, 35, -15, 36, 62, 76, 19, 29, 26, 63, -45, 15, 6, 51, 80, 81, -25, 71}, spin = {-2, -7, -14, 58, -64, 87, 15, 45, -27, -22, 0, 75, 3, -11, -26, -60, -68, 14, -65, -44, 87, 75, -86, -15, -87, -40, 26, -85}},
            yaw = {switch = {-60, 60, 0, -62, -58, -73, -9, -169, -75, 66, -81, -102, 148, 73, -57, -169, 50, 155, 10, 0, 137, 119, -75, 147, -18, -70, 31, -149, 11, -28, -7, 44, -175, 26, -81, -114}, jitter = {118, -144, -87, 33, 36, 110, 38, 166, -92, -165, -169, -138, 142, -108, -145, 85, 94, 30, -20, 33, 15, 80, -72, -163, 38, 128, 105, -79, 161, 52, -81, -138, -24, -146, -161, -153}, spin = {94, 92, 36, -173, 130, -68, 25, 80, -109, -35, 164, -114, 136, 72, 68, 38, 138, -95, -110, 6, -107, 41, -69, -52, 154, -35, 179, -9, -110, 72, -155, 41, 127, 43, 60, 169}, three = {-90, 0, 90, -78, -77, 175, 72, -6, -126, 95, 76, -150, 130, -109, -20, -69, -179, 141}},
            ticks = {13, 9, 28, 19, 8, 16, 16, 4, 19, 4, 3, 8, 30, 22, 23, 9, 6, 5, 3, 29, 2, 22, 26, 21, 20, 11, 19, 5, 5, 11, 13, 17}, confidence = {90, 79, 92, 21, 6, 91, 8, 25, 58, 95, 16, 5, 98, 95, 28, 81, 94, 95, 72, 9, 18, 83, 68, 45}, route = {3, 12, 1, 2, 11, 8, 9, 10, 7, 4, 1, 6, 3, 4, 9, 6, 11, 12, 5, 2},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Fake Lag", seed = 9420,
            pitch = {switch = {-89, 0, 89, -4, 51, -5, -73, 76, -24, 25, 74, 84, 55, -4, 59, 33, 9, -43, -61, -18, -72, 89, -65, 73, -73, -12, -8, -44}, jitter = {46, 61, 81, 17, -63, -7, 64, -4, 13, -18, -8, -55, 73, -51, -29, 76, 38, 5, 27, 54, -3, -30, 22, 7, 2, 46, 43, 42}, spin = {-82, 60, -54, 38, 2, -9, 22, -84, 50, 2, 89, 48, -88, 81, -54, 3, -49, -10, -1, -53, -50, 30, -70, 57, 77, -12, -85, 65}},
            yaw = {switch = {-60, 60, 0, 81, 92, -158, -109, -87, 52, 133, -103, -147, -167, 78, -7, -51, 24, 46, -5, -57, -168, -18, 82, -54, 101, 155, -29, 54, -110, 179, 173, -124, 38, -95, 94, -8}, jitter = {63, -120, 94, 176, -175, 25, -62, -173, 35, -98, 170, 178, -173, -103, -155, -158, 68, -79, -95, -84, 71, -57, 85, 57, -144, 52, 45, -177, 40, -162, 99, 55, -172, 94, -46, -47}, spin = {39, 116, -144, -90, -81, -153, -75, 102, 18, 32, 82, -159, -179, 77, 118, 96, 112, 157, -125, -51, -51, -36, 88, 108, -28, -111, 119, -107, 130, -82, 25, 174, -21, -78, -126, -86}, three = {-90, 0, 90, 65, 73, 90, -28, 76, -59, 162, 54, 166, 176, -104, 30, 49, -145, 32}},
            ticks = {28, 9, 6, 21, 7, 20, 12, 14, 18, 14, 11, 23, 19, 17, 30, 3, 25, 9, 21, 7, 27, 12, 15, 26, 15, 27, 28, 17, 19, 19, 9, 3}, confidence = {91, 68, 9, 30, 59, 36, 65, 98, 95, 96, 33, 58, 19, 8, 25, 82, 47, 8, 65, 2, 15, 100, 61, 26}, route = {4, 1, 2, 7, 8, 1, 6, 7, 4, 5, 2, 11, 12, 5, 10, 3, 8, 1, 6, 11},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Fake Lag", seed = 9533,
            pitch = {switch = {-89, 0, 89, -24, -62, 78, -66, -53, 53, 49, 47, -6, 80, 88, -32, -83, 28, -67, -60, -27, -30, 44, 67, 29, -88, -47, 60, -73}, jitter = {-34, -51, 41, -3, 3, 76, 71, 46, -89, 6, -35, 34, -81, 41, -57, -40, -59, -82, -88, 45, -77, -75, -25, 79, -13, 74, -68, -50}, spin = {17, 11, 85, 18, 68, 74, 29, 29, -52, -37, 62, -42, -63, -6, -82, 3, -30, 82, 63, -62, 55, -15, -54, -50, -1, -47, -17, 36}},
            yaw = {switch = {-60, 60, 0, -137, -119, 118, 152, -65, 179, -161, -125, 169, -61, 83, -17, 67, -2, -63, -80, -174, -112, -155, -122, 166, -81, 79, -149, -44, 130, 25, -68, 9, -170, -156, -152, 98}, jitter = {8, -96, -86, -42, -25, -60, -162, -91, 162, -31, 148, -168, -67, -98, -105, -40, 42, 173, -110, -141, 127, -134, -119, -144, -25, -84, -75, 26, -81, 45, -142, -173, 41, 33, 69, 59}, spin = {-16, 140, 37, 53, 69, 123, -175, -177, 85, 99, 60, 157, -133, 82, 108, -147, 86, 108, -140, -108, -55, -173, -116, -33, 91, 114, -1, 156, 9, 125, -156, 6, -169, -139, -11, 20}, three = {-90, 0, 90, 148, -138, 5, -128, 98, 68, -132, -28, -180, -139, -99, 20, 107, -171, -17}},
            ticks = {14, 9, 13, 23, 6, 24, 8, 3, 17, 24, 19, 30, 8, 12, 16, 26, 15, 5, 18, 6, 2, 2, 4, 2, 2, 6, 29, 21, 4, 19, 13, 18}, confidence = {92, 57, 26, 39, 12, 81, 22, 23, 32, 97, 50, 11, 40, 21, 74, 83, 100, 73, 58, 43, 12, 17, 54, 55}, route = {5, 2, 3, 12, 5, 6, 3, 8, 1, 10, 11, 8, 9, 6, 3, 8, 5, 6, 7, 8},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Fake Lag", seed = 9646,
            pitch = {switch = {-89, 0, 89, -44, 4, -18, -59, 60, -49, 73, -43, 83, -74, 1, -60, -20, 47, 25, 4, -36, 75, -1, 83, -78, 13, -19, 65, 77}, jitter = {65, 16, -62, -23, 69, -20, 78, -20, -12, 30, -62, 7, -56, -46, 31, 23, -40, 10, -24, -27, 28, 59, -9, -28, 88, 39, -63, -79}, spin = {-63, 78, -18, -2, -45, -22, 36, 79, 25, -13, 35, 47, -38, 86, 6, 66, -11, 58, -52, 45, -19, -60, 78, 85, -16, -19, -12, -56}},
            yaw = {switch = {-60, 60, 0, 6, 31, 33, 52, 17, -55, -94, 154, 124, -15, 88, 33, 125, -28, -112, -95, 130, -116, 129, -25, -35, 38, -57, 152, -142, 69, -129, 112, 142, 43, 84, -37, -97}, jitter = {-47, -12, 35, 101, 125, -145, 99, -69, -72, 36, 126, 148, -21, -93, -115, 78, 16, 124, -125, 163, 123, 90, 38, 76, 154, -160, -135, -72, 159, -109, 38, -40, -167, -88, -177, 165}, spin = {-71, 164, 158, -165, -142, 38, 86, -155, -149, 166, 38, 112, -27, 87, 158, -29, 120, -1, -155, -165, 1, 51, 41, 127, -91, 38, -61, -2, -112, -89, -36, 139, -16, 101, 104, 126}, three = {-90, 0, 90, -70, 12, -80, 133, 180, -166, -65, -50, 136, -33, -94, 70, -136, 164, -126}},
            ticks = {29, 9, 12, 25, 5, 28, 4, 13, 16, 5, 27, 8, 26, 7, 23, 12, 5, 30, 15, 13, 6, 21, 22, 15, 26, 22, 9, 4, 18, 27, 9, 12}, confidence = {93, 94, 95, 48, 65, 26, 79, 96, 69, 98, 67, 12, 61, 34, 71, 84, 53, 86, 51, 84, 61, 34, 47, 36}, route = {6, 3, 8, 5, 2, 11, 4, 5, 10, 11, 8, 5, 6, 7, 4, 1, 2, 7, 12, 5},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Fake Lag", seed = 9759,
            pitch = {switch = {-89, 0, 89, 52, 70, 65, -52, -69, 28, -82, -70, -7, -49, -86, 28, -20, 66, 1, 68, 71, 1, -46, -80, -6, -2, 9, -46, 48}, jitter = {-15, 83, 77, -43, -44, 63, 85, 30, 65, 54, -89, -83, -31, 46, 3, 86, -21, -14, 40, -36, 70, 14, 7, -72, 10, 67, 5, 71}, spin = {36, -34, -58, -22, 21, 61, 43, 13, -77, 11, 8, -43, -13, -1, -22, -50, 8, -29, -51, 36, 23, -42, -85, -22, 85, -54, 56, -85}},
            yaw = {switch = {-60, 60, 0, 149, -180, -52, -48, 39, 72, -87, 132, 139, 31, 93, 23, -118, -54, 140, -110, 73, -60, -8, 132, -176, -144, -133, 92, 61, -52, 18, -129, -86, -105, -37, 78, 9}, jitter = {-102, 12, -145, -117, -86, 131, -1, 13, -5, 103, 44, 103, 25, -88, -65, 136, -10, 15, -140, 106, 179, -47, 135, -125, -88, 65, 166, -170, 38, 98, 158, 93, 46, 152, -62, -30}, spin = {-126, -173, -22, -22, 8, -47, -14, -73, -22, -128, 16, 127, 19, 92, -153, 89, 94, -110, 131, 79, 57, -86, 138, -74, 28, -38, 180, -100, 128, 118, 144, -89, -164, -20, -142, -69}, three = {-90, 0, 90, 73, 162, -165, 33, -159, -39, 2, -72, 91, 13, -89, 60, -18, 138, -175}},
            ticks = {15, 9, 19, 19, 4, 3, 29, 2, 15, 15, 27, 15, 23, 2, 9, 6, 24, 5, 12, 20, 2, 11, 11, 20, 13, 30, 10, 16, 3, 6, 13, 27}, confidence = {94, 83, 12, 57, 18, 71, 36, 21, 6, 99, 84, 65, 30, 47, 68, 37, 6, 51, 96, 25, 58, 51, 40, 65}, route = {7, 4, 9, 10, 11, 4, 1, 6, 7, 12, 5, 2, 3, 8, 9, 6, 11, 12, 1, 6},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Fake Lag", seed = 9872,
            pitch = {switch = {-89, 0, 89, 32, -43, -31, -45, 44, -74, -58, 82, -34, 39, 69, 0, 43, -31, -86, -47, 62, 43, 88, -64, -50, -80, -26, -41, -44}, jitter = {84, 34, -26, 53, 22, -33, -87, -36, -37, 78, 0, 6, -6, -41, -25, 86, -2, 78, 41, -45, -4, -31, 23, 0, -5, 32, 10, 42}, spin = {-44, 33, 18, -42, 87, -35, 50, 63, 0, 35, -19, -70, 12, -88, 66, -50, 27, 63, 13, 27, -51, -87, -69, -66, 70, -26, 61, 65}},
            yaw = {switch = {-60, 60, 0, -69, -30, -137, -148, 121, 139, -20, 110, 94, 77, 98, 73, 0, -80, 91, -125, -44, -4, -145, -72, -16, -25, 92, -28, -37, -173, -136, 51, 47, 108, -98, -168, 115}, jitter = {-157, 36, -24, 26, 64, 46, -101, 35, 122, 110, 22, 58, 71, -83, -15, -107, -36, -34, 146, -11, -126, 177, -69, 35, 91, -11, 46, 33, -83, -116, -23, -135, -102, 91, 53, 76}, spin = {180, -149, 99, 121, 158, -132, -114, -51, 105, -61, -6, 82, 65, 97, -163, 147, 68, -159, 116, 22, 53, 138, -66, 146, -154, -174, 120, 163, 7, -36, -97, 44, 49, -141, -27, 37}, three = {-90, 0, 90, -145, -49, 111, -67, -77, 88, 69, -94, 46, 59, -84, 110, 100, 112, 77}},
            ticks = {30, 9, 18, 21, 3, 7, 25, 12, 14, 25, 6, 30, 12, 26, 24, 29, 14, 30, 9, 27, 6, 30, 21, 4, 8, 17, 19, 20, 17, 14, 9, 13}, confidence = {95, 72, 81, 18, 71, 16, 93, 94, 43, 100, 53, 18, 51, 60, 17, 38, 59, 16, 89, 18, 55, 68, 33, 46}, route = {12, 5, 2, 3, 8, 9, 10, 3, 4, 1, 2, 7, 8, 9, 10, 3, 4, 5, 2, 3},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Fake Lag", seed = 9985,
            pitch = {switch = {-89, 0, 89, 12, 23, 52, -38, -85, 3, -34, 55, 55, 64, -18, -28, -73, -12, 69, -46, 53, -31, 43, -48, 22, 84, 2, 27, -73}, jitter = {4, -78, -66, 33, 88, 50, -80, 14, 40, -77, -27, -84, 82, -65, 63, -30, 17, 54, -74, -54, -78, -13, 39, -44, -83, 60, 78, -50}, spin = {55, -79, -22, 54, -26, 48, 57, -3, 14, 59, 70, 19, -79, 4, 38, 13, 46, 39, 77, -45, 54, 47, -53, 6, -8, -61, -50, 36}},
            yaw = {switch = {-60, 60, 0, 74, 120, 139, 113, 143, -95, 47, 88, 49, 123, 103, 123, 58, -106, -18, -140, -101, -8, 79, 85, 144, 154, 16, -88, -135, 67, 71, 171, 180, -100, 142, -53, -140}, jitter = {149, 60, 157, 169, -147, -39, 100, 117, -112, 177, 0, 73, 117, -78, -25, 11, -2, -143, 131, -68, -130, 40, 88, -106, -151, -147, -14, -65, 157, 91, 97, -2, 111, -30, 168, -179}, spin = {65, -65, -81, -97, -53, 144, 147, 31, -129, 6, -88, 37, 111, 102, -113, -96, 42, 93, 101, -35, 109, 1, 91, -55, -35, 111, 60, 5, -114, 171, 83, 177, -99, 159, 88, 143}, three = {-90, 0, 90, -2, 101, 26, -167, -55, -146, 136, -116, 61, 105, -79, 160, 158, 86, -32}},
            ticks = {8, 17, 25, 23, 2, 11, 21, 30, 13, 6, 14, 8, 30, 21, 2, 15, 4, 5, 27, 26, 10, 20, 10, 9, 24, 25, 28, 3, 2, 14, 13, 28}, confidence = {96, 61, 98, 27, 24, 61, 50, 19, 80, 1, 70, 71, 72, 73, 14, 39, 12, 29, 82, 59, 4, 85, 78, 27}, route = {1, 2, 3, 12, 5, 2, 7, 4, 1, 2, 11, 4, 5, 10, 3, 8, 1, 6, 3, 12},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Fake Lag", seed = 10098,
            pitch = {switch = {-89, 0, 89, -8, 89, -44, -31, 28, 80, -10, 28, -35, 89, 74, 60, -73, 7, -18, 18, 44, 74, 61, -32, -22, 6, -33, -84, 77}, jitter = {40, -11, 10, 13, -25, -46, -73, -52, 54, -53, -54, 68, -72, 27, 35, 33, 36, -33, -10, 53, 27, -58, 55, 28, 81, 88, -33, -79}, spin = {-25, -12, 54, 34, 40, -48, 64, 47, -88, 83, 43, -71, -54, -20, -53, 76, 65, -48, -38, -54, -83, 2, -37, 78, -23, -33, 18, -56}},
            yaw = {switch = {-60, 60, 0, 157, -91, 54, 13, -136, 32, 114, 66, 64, -132, 108, 113, 176, -132, -127, 146, -158, 48, -58, -119, 3, -88, -120, 153, 128, -54, -83, -10, -48, 113, 21, 62, -34}, jitter = {94, 84, -83, -49, 3, -124, 0, 139, 15, -117, -22, 28, -138, -73, 25, 69, -28, 169, 116, -125, -74, -97, -116, 54, 28, 138, -134, -163, 36, -63, -84, 131, -97, -151, -78, -73}, spin = {10, -41, 40, 46, 97, 59, 47, 53, -2, 13, -110, -8, 157, 107, -123, 22, 16, 44, 86, -152, 165, -136, -113, 165, 84, -25, -60, -93, 126, -43, -158, -51, 54, 38, -158, -112}, three = {-90, 0, 90, 141, -110, -59, 94, 27, -19, -158, 163, 16, 151, -74, 150, -85, 60, -81}},
            ticks = {23, 17, 24, 25, 30, 15, 17, 11, 12, 16, 22, 15, 19, 16, 17, 9, 23, 30, 24, 4, 6, 10, 28, 14, 19, 12, 29, 15, 16, 22, 9, 14}, confidence = {97, 50, 67, 36, 77, 6, 7, 92, 17, 2, 87, 72, 93, 86, 63, 92, 13, 94, 75, 100, 1, 2, 71, 56}, route = {2, 3, 8, 5, 2, 7, 4, 1, 2, 3, 12, 1, 2, 11, 4, 1, 10, 11, 4, 9},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Fake Lag", seed = 10211,
            pitch = {switch = {-89, 0, 89, -28, -24, -24, -24, 78, -85, 14, -62, 54, -65, -13, 32, -10, 26, 74, 82, -28, -63, 16, -16, 50, -9, -5, -79, -15}, jitter = {-40, 56, -30, -7, 41, 37, -66, -2, -48, -29, -81, -22, -47, -60, -56, 33, 55, 59, 54, 44, 69, 76, 71, -79, 3, 53, -28, 71}, spin = {74, -61, 14, 14, -73, 35, 71, -19, -11, -72, 16, 18, -29, 72, -81, -40, 84, -72, -37, -63, 22, -43, -21, 34, 78, -68, 23, -85}},
            yaw = {switch = {-60, 60, 0, -61, 59, -31, -87, -114, 159, -180, -16, 19, -86, 173, 163, -67, -98, -176, 131, 146, 104, 166, 38, 163, 91, 165, 93, -30, -175, 64, 110, 145, -35, -100, 177, 72}, jitter = {39, 168, 98, 34, 153, 152, -100, -140, 142, -50, -44, -17, -92, -68, 15, -174, -54, 60, 101, 119, -18, 127, 41, -87, 147, 2, 167, 100, -85, 144, 36, -97, 116, 89, 37, 33}, spin = {-45, -17, -140, -172, -114, -26, -53, 135, 125, 80, -132, 7, -98, 112, -73, 80, -10, -65, 11, 152, 161, 88, 44, -36, -98, -101, -120, 170, 5, 164, 22, 82, -94, -83, -43, -6}, three = {-90, 0, 90, -77, -20, -144, -6, 49, 108, -151, 141, -29, -164, -69, -161, 33, 34, 171}},
            ticks = {9, 17, 2, 27, 29, 19, 13, 29, 11, 26, 30, 30, 8, 11, 24, 3, 13, 26, 21, 11, 10, 29, 17, 27, 6, 28, 9, 27, 30, 30, 13, 29}, confidence = {98, 39, 84, 45, 30, 51, 64, 17, 6, 3, 4, 25, 14, 99, 60, 93, 66, 7, 68, 41, 98, 19, 64, 37}, route = {3, 4, 9, 10, 11, 12, 1, 2, 11, 4, 9, 10, 11, 12, 5, 10, 7, 12, 9, 10},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Fake Lag", seed = 10324,
            pitch = {switch = {-89, 0, 89, -48, 42, 59, -17, 12, -8, 38, -89, 27, -40, 79, -59, 53, 45, 50, -33, -37, 42, -29, -63, -57, -87, -40, -11, -44}, jitter = {59, -56, -70, -27, -72, -59, -59, -68, 29, -5, 71, 67, -22, 32, -84, -83, 74, 35, 55, 35, -5, 31, 24, 56, -12, 81, 40, -21}, spin = {-6, 6, -26, -6, -7, -61, 78, 31, 66, -48, -11, -9, -4, -15, 70, -40, -76, 20, 27, -72, -52, -88, -5, -73, 63, -40, -88, 65}},
            yaw = {switch = {-60, 60, 0, 82, -152, -176, 174, -32, -75, -113, -38, -26, -40, 178, 153, 51, -124, 76, 116, 29, 160, 29, -166, -38, -151, 29, 33, -128, 65, -90, -71, -83, 178, -161, -69, 178}, jitter = {-16, -169, -82, 177, -58, 67, 161, -118, -92, 17, -126, -62, -46, -63, 65, -56, -80, -49, 86, 62, -22, -10, -163, 73, -35, -74, 107, -58, 155, -10, -145, 96, -32, 28, -149, 139}, spin = {-100, 7, 41, -89, 36, -111, -153, 157, -109, 147, -154, -38, -52, 117, -23, -163, -36, -114, -4, 95, -144, -49, -160, 124, 21, 124, -180, 72, -116, 10, 142, -146, 119, -144, 72, 100}, three = {-90, 0, 90, 66, 130, 132, -106, 131, -126, -84, 119, -74, -58, -64, -171, 91, 8, 122}},
            ticks = {24, 17, 9, 29, 28, 23, 9, 10, 10, 7, 30, 8, 5, 6, 10, 26, 11, 30, 18, 10, 14, 19, 6, 3, 30, 7, 10, 2, 15, 9, 9, 15}, confidence = {99, 76, 1, 54, 83, 96, 21, 90, 43, 4, 21, 78, 35, 12, 57, 94, 19, 72, 13, 34, 95, 84, 57, 66}, route = {4, 5, 10, 3, 8, 5, 10, 11, 8, 5, 6, 3, 8, 1, 10, 3, 4, 5, 10, 7},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Fake Lag", seed = 10437,
            pitch = {switch = {-89, 0, 89, -68, -71, -37, -10, 62, 69, 62, 63, -63, -15, -8, -87, -63, 64, -37, 31, -46, -32, -74, -47, 78, 77, -12, -6, -73}, jitter = {-21, 11, 6, -47, -6, 24, -52, -18, -73, 19, -19, -23, 3, -55, 67, -20, -86, -52, -60, 26, -79, -14, 40, -51, 89, 46, 45, -50}, spin = {-86, 73, 50, -26, 59, 22, 85, -35, -36, -24, -38, 80, 21, 77, -21, 23, 6, -67, -88, 35, -10, 46, -52, -1, -15, -12, -83, -27}},
            yaw = {switch = {-60, 60, 0, -136, -2, 100, 74, -10, 52, -46, -60, -71, 6, -178, -158, 109, -150, 27, 101, -28, 156, -108, -69, -179, 28, -47, -87, 135, -56, 117, 49, 50, -30, 79, 46, -77}, jitter = {-71, -145, 39, -41, 92, -18, 61, -36, 35, 84, -148, -47, 0, 2, 115, 62, -106, -98, 11, 5, 34, -147, -6, -128, 84, 151, -13, -156, 34, 137, 35, -132, 121, -93, -34, -116}, spin = {-155, 31, 162, 54, -175, 165, 108, -122, 18, -147, -176, -83, -6, 122, -33, -45, -62, 138, -19, 38, -88, 175, -3, -17, -161, 48, 61, -86, 124, -144, -39, 47, -29, 96, -174, -155}, three = {-90, 0, 90, 149, -81, -13, 155, 153, 1, -17, 97, -59, -12, -59, -121, -152, -18, 13}},
            ticks = {10, 17, 8, 2, 27, 27, 5, 28, 30, 9, 9, 15, 23, 30, 25, 12, 30, 26, 7, 17, 10, 9, 24, 8, 17, 23, 19, 14, 29, 9, 13, 30}, confidence = {100, 65, 70, 63, 36, 41, 78, 15, 80, 5, 90, 31, 4, 25, 6, 95, 72, 37, 6, 75, 44, 1, 50, 47}, route = {5, 6, 3, 8, 5, 10, 7, 12, 5, 6, 3, 12, 1, 2, 11, 8, 1, 6, 11, 4},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Fake Lag", seed = 10550,
            pitch = {switch = {-89, 0, 89, 28, -68, 46, -3, -4, -33, 23, 36, 26, 73, 84, 64, -63, 83, -61, 32, -55, 10, 60, -31, -29, -1, -47, 62, 77}, jitter = {78, -38, -34, -67, 60, -72, -45, -84, 4, 43, -46, -50, -88, 37, -24, 43, -67, -76, 4, -46, -37, -59, 56, 21, 74, 74, -66, -79}, spin = {13, -39, 10, -46, -54, -74, -87, 15, 41, 0, 51, -10, 46, -10, -49, 86, 25, 88, -24, 26, -84, 1, -36, -45, -30, -47, -15, -56}},
            yaw = {switch = {-60, 60, 0, 7, 148, 15, -26, 72, 179, 21, -82, -56, 52, -173, -168, -134, -176, -82, 26, -85, -149, 116, 88, -19, 147, 178, -147, -23, -177, -37, -132, -178, -178, -42, 161, 89}, jitter = {-126, -121, -141, 102, -119, -103, -39, -14, 162, 151, -170, -92, 46, 7, 105, 120, -132, 154, -4, -52, 90, 77, 91, 92, -98, 75, -73, 107, -87, -17, 155, 1, -27, 147, 81, 50}, spin = {151, 115, -18, -164, -25, 80, 8, -100, 145, -80, 103, -128, 40, -174, 17, 73, -88, 29, -34, -79, -32, 38, 154, 143, -42, -88, 1, 177, 3, 3, 81, 180, 124, -25, -59, -49}, three = {-90, 0, 90, -69, 69, -98, 55, -126, 68, 50, 75, -104, 34, -54, -131, -34, 16, -36}},
            ticks = {25, 17, 15, 25, 26, 2, 30, 9, 29, 19, 17, 22, 12, 25, 3, 6, 20, 30, 4, 24, 14, 7, 13, 21, 12, 2, 28, 26, 14, 17, 9, 24}, confidence = {1, 54, 87, 72, 89, 86, 35, 88, 17, 58, 7, 32, 25, 38, 3, 48, 25, 50, 99, 16, 41, 18, 43, 28}, route = {6, 7, 4, 1, 2, 7, 4, 9, 2, 7, 12, 9, 10, 3, 4, 1, 10, 11, 12, 5},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Fake Lag", seed = 10663,
            pitch = {switch = {-89, 0, 89, 8, -2, -50, 4, 46, 44, 47, 9, -1, -81, -3, -27, 0, -77, 31, -83, 52, -64, 15, -15, 43, -16, -19, -49, -15}, jitter = {-2, 29, 42, 29, -53, 11, -38, -34, 81, 4, -73, 39, -63, -50, -52, 43, 15, 16, 68, -55, 68, 75, 72, -23, -4, 39, 2, 71}, spin = {-67, 28, 86, -66, 12, 9, -80, -51, -61, 24, 24, 79, -45, 82, 39, -30, 44, 1, -23, 17, 21, -44, -20, 27, 71, -19, 53, -85}},
            yaw = {switch = {-60, 60, 0, 150, -63, -70, -126, 94, -55, 88, -104, -101, 158, -168, -118, -16, 159, 170, 11, -142, -93, -21, -116, -160, -35, 102, 94, -121, 63, 110, -12, -45, 35, -103, -85, -166}, jitter = {180, -97, -20, -116, 31, 173, -139, 68, -72, -143, 169, -137, 92, 12, 155, -123, -158, 105, -19, -169, 86, -60, -113, -109, 21, -61, 168, 9, 153, -171, -26, 134, -175, 86, -165, 156}, spin = {96, 139, 103, -21, 125, -5, -92, -18, -149, -13, 81, -113, 86, -169, 7, 131, -114, -20, -49, -136, -36, -99, -110, -58, 137, -164, -119, 79, -118, -151, -100, -48, -24, -146, 56, 117}, three = {-90, 0, 90, 74, -142, 178, -45, -104, -166, 117, -7, -149, 80, 11, -81, 84, -10, -145}},
            ticks = {11, 25, 14, 27, 25, 6, 26, 27, 28, 29, 25, 8, 30, 20, 18, 29, 10, 26, 30, 2, 18, 26, 2, 26, 28, 18, 29, 30, 28, 25, 13, 10}, confidence = {2, 43, 56, 33, 42, 31, 92, 13, 54, 59, 24, 85, 46, 51, 52, 49, 78, 15, 92, 9, 38, 35, 36, 57}, route = {7, 4, 9, 6, 11, 12, 1, 10, 11, 8, 1, 6, 7, 4, 5, 10, 7, 4, 5, 2},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Fake Lag", seed = 10776,
            pitch = {switch = {-89, 0, 89, -12, 64, 33, 11, -83, -58, 71, -18, 88, -56, 89, -55, 63, -58, -56, -19, 43, 41, -30, 1, -1, 85, -54, -44, -44}, jitter = {-82, -83, 2, 9, 13, -85, -31, 79, -21, 28, 79, -51, -38, 42, 36, -73, 34, -8, -47, -64, -6, 30, 88, 49, -19, 67, 7, -21}, spin = {32, -84, 46, 30, 78, -87, -73, -1, 16, -15, -3, 52, -20, -5, 11, -30, 63, -23, 41, 8, 63, -89, -4, -17, -7, -54, 58, 65}},
            yaw = {switch = {-60, 60, 0, -68, 87, -155, 135, 176, 72, 155, 175, -146, -157, -163, -68, 102, 133, 121, -4, 102, -97, -158, 41, 0, 84, 26, 34, 142, -58, -44, 168, 88, -113, 137, 30, -60}, jitter = {125, -73, 161, 27, -180, 88, 122, 90, -5, -76, 147, -122, -163, 17, 145, -5, 177, -4, -34, 135, 142, 164, 44, 51, -161, -137, 108, -149, 32, 36, 94, -94, 38, -35, -50, -99}, spin = {41, 163, -77, 122, -86, -90, 169, 4, -22, 54, 59, -158, -169, -164, 57, -112, -80, -129, -124, 168, 20, -176, 47, 162, -105, 61, -179, -19, 122, 56, 20, 85, -172, 154, 171, -138}, three = {-90, 0, 90, -144, 8, 93, -145, -22, -39, -177, -29, 167, 126, 16, -31, 142, -36, 107}},
            ticks = {26, 25, 21, 29, 24, 10, 22, 8, 27, 10, 4, 15, 19, 23, 25, 23, 29, 22, 27, 30, 14, 16, 12, 10, 23, 26, 9, 13, 21, 4, 9, 25}, confidence = {55, 32, 73, 42, 95, 76, 1, 86, 91, 60, 41, 38, 67, 64, 49, 50, 31, 28, 37, 50, 87, 52, 81, 38}, route = {8, 5, 10, 3, 8, 5, 10, 7, 8, 1, 10, 11, 4, 5, 6, 3, 4, 5, 6, 11},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Fake Lag", seed = 10889,
            pitch = {switch = {-89, 0, 89, -32, -49, -63, 18, 30, 19, -84, 71, -2, -31, 2, 33, -53, 24, -80, 45, 34, -33, -75, 17, 71, 70, -26, 24, -73}, jitter = {17, -16, 78, -11, 79, -2, -24, -50, 56, 52, 52, 38, -13, -45, 8, -10, 53, 84, -46, -73, 36, -15, -75, 5, 82, 32, 75, -50}, spin = {68, 46, -57, 10, -35, -4, -66, -67, -86, 9, -30, -38, 5, 87, -17, 33, 82, 69, -74, -64, -11, 45, 12, 55, -22, -26, -53, -27}},
            yaw = {switch = {-60, 60, 0, 15, -124, 121, 35, -163, 139, -139, 153, 170, -111, -158, -78, 160, 107, 12, -19, 45, -41, 66, -163, 160, -98, -110, -26, 44, -179, 163, -73, -140, 40, 16, 145, 46}, jitter = {10, 11, -79, 170, -30, 3, 22, 112, 122, -9, 65, -167, -117, 22, -166, 113, 151, -113, -109, 78, -163, 87, -160, -90, -42, 148, 48, 114, -89, -178, -87, 39, -170, -156, 65, 7}, spin = {-14, -174, 44, -96, 64, -175, 69, 86, 105, 121, 37, 158, -123, -159, 107, 6, -106, -178, -139, 111, 76, 48, -157, -39, 74, -15, 122, -177, 1, -98, -161, -143, 41, 33, -75, -32}, three = {-90, 0, 90, -1, 158, 8, 116, 0, 88, -110, -51, -179, -129, 21, -41, -101, -62, 58}},
            ticks = {12, 25, 20, 2, 23, 14, 18, 26, 26, 20, 4, 22, 16, 18, 11, 9, 19, 26, 24, 8, 18, 6, 30, 15, 10, 13, 10, 25, 6, 12, 13, 11}, confidence = {56, 21, 42, 51, 48, 21, 58, 11, 28, 61, 58, 39, 88, 25, 46, 51, 84, 93, 30, 91, 84, 69, 74, 19}, route = {9, 6, 3, 8, 5, 10, 7, 8, 5, 2, 7, 8, 1, 6, 11, 8, 9, 10, 7, 8},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Fake Lag", seed = 11002,
            pitch = {switch = {-89, 0, 89, -52, 17, 20, 25, 80, -83, -60, 44, 87, -6, -85, 5, -53, 43, 12, 46, 25, 9, 59, 33, 27, -8, -61, -87, 14}, jitter = {-63, 51, 38, -31, -34, 81, -17, 63, -46, 76, -38, 11, 12, 47, -20, 53, 72, -3, 18, 34, -38, -60, -59, 77, 67, 60, 80, -79}, spin = {-12, -66, 82, -10, 31, 79, -59, -17, -9, 33, -57, 51, 30, 0, 71, -83, -78, 45, -10, -73, -85, 0, 28, -52, 79, -61, -48, -56}},
            yaw = {switch = {-60, 60, 0, 158, 26, 36, -65, -81, -95, -132, 131, -176, -65, -153, -28, -83, 81, -37, -34, -12, 15, -71, -6, 19, 21, 175, -146, -114, 61, 9, 107, -7, -108, -105, -101, 152}, jitter = {-45, 35, 102, -48, 120, -82, -78, -167, -112, 58, 43, 149, -71, 27, -116, 171, 125, -162, -124, 21, -167, -50, -3, 70, 137, 12, -72, 16, 151, 29, 33, 172, 43, 84, 180, 113}, spin = {-69, -150, -136, 47, -147, 101, -31, 108, -129, -173, 15, 113, -77, -154, 97, 124, -132, 74, -154, -6, 72, -89, 0, -180, -168, -151, 2, 86, -120, 109, -41, -10, -167, -88, 40, 74}, three = {-90, 0, 90, 142, -53, -77, 16, 82, -146, -43, -73, 137, -83, 26, 9, 17, -88, -51}},
            ticks = {27, 25, 27, 4, 22, 18, 14, 7, 25, 30, 12, 29, 5, 13, 18, 3, 9, 22, 13, 15, 22, 25, 19, 20, 5, 21, 19, 8, 20, 12, 9, 26}, confidence = {57, 58, 59, 60, 1, 66, 15, 36, 65, 62, 27, 92, 57, 38, 95, 4, 37, 58, 23, 32, 81, 86, 67, 48}, route = {10, 7, 4, 1, 2, 3, 4, 5, 2, 3, 4, 5, 6, 3, 12, 1, 6, 11, 8, 9},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Fake Lag", seed = 11115,
            pitch = {switch = {-89, 0, 89, -72, 83, -76, 32, 14, -6, -36, 17, 60, 82, 7, -86, 10, 62, -12, -69, -47, -65, 14, -14, -80, -23, -33, -82, -15}, jitter = {36, -61, -2, -51, 32, -15, -10, -66, 31, -79, -65, -79, -79, -40, 68, 53, -88, -27, 82, 25, 67, 74, 73, -30, -11, 25, -31, 8}, spin = {87, 1, 42, -30, -82, -17, -52, -83, 5, 57, 32, -39, 55, -87, 43, -20, -59, -42, 54, -82, 20, -45, 44, 83, 64, -33, 20, -85}},
            yaw = {switch = {-60, 60, 0, -60, 176, -49, -165, -59, 32, -65, 109, 140, -19, -148, -38, 35, 55, -146, -109, -69, 11, -148, 151, 179, -161, 39, 155, 149, -60, -145, -74, -175, 105, -166, 74, -103}, jitter = {-100, 59, -78, 35, -91, -167, -178, -145, 15, 65, 21, 104, -25, 32, -126, -72, 159, 90, -139, -96, -111, 174, 154, -71, -105, -64, -132, -142, 30, -125, -148, -56, -105, 23, -66, -142}, spin = {-124, -126, 45, -171, 3, 16, -131, -171, -2, -106, -67, 128, -31, -149, 147, -179, -158, -35, -169, -63, 128, 135, 157, -20, 11, 134, -58, -12, 120, -105, 139, 123, 46, -149, 155, 180}, three = {-90, 0, 90, -76, 97, -162, -84, 104, -19, 24, -95, 92, -37, 31, -1, 135, -114, -100}},
            ticks = {13, 25, 5, 6, 21, 22, 10, 25, 24, 11, 20, 15, 23, 8, 4, 26, 28, 26, 10, 22, 26, 15, 8, 4, 21, 8, 28, 12, 5, 20, 13, 12}, confidence = {58, 47, 76, 69, 54, 11, 72, 9, 2, 63, 44, 45, 78, 51, 92, 5, 90, 71, 16, 25, 30, 3, 60, 29}, route = {11, 8, 5, 6, 11, 8, 1, 6, 11, 4, 1, 2, 3, 4, 5, 10, 3, 4, 1, 6},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Fake Lag", seed = 11228,
            pitch = {switch = {-89, 0, 89, 87, -30, 7, 39, 64, 71, -12, -10, -30, -72, -80, 65, 73, 81, 80, -5, -56, 40, -31, 2, -8, 78, -68, -14, -44}, jitter = {-44, 69, 74, -71, -81, 68, -3, 47, 45, -55, 87, 10, -54, 52, 40, -63, -69, 65, -33, 16, -70, 29, 89, -74, -26, 53, 37, -21}, spin = {7, 68, -61, -50, -16, 66, -45, -33, 82, 81, 5, -66, -36, 5, -48, -20, -40, 50, 55, 88, 62, -27, -3, -24, -14, -68, 88, 2}},
            yaw = {switch = {-60, 60, 0, 83, -35, -134, 36, 23, 159, 2, 87, 95, 87, -143, 12, 153, 29, 166, -124, 175, 67, 76, -53, 38, -42, -37, 35, 51, 180, 2, 46, -42, -103, 74, -172, 3}, jitter = {-155, 83, 43, 178, 59, 109, 83, -63, 142, 132, -1, 119, 21, 37, -76, 46, 133, 41, -154, -153, -55, 37, -50, 89, 74, 161, 109, 121, -91, 82, -28, 137, 108, -98, 49, -36}, spin = {-179, -42, 166, -88, 153, -69, 130, -149, 125, -39, -89, 83, 15, -144, 137, -61, 177, -84, 117, -120, -177, -2, -47, 140, 130, 58, -178, -170, -1, 102, -102, -105, -102, 91, -31, -75}, three = {-90, 0, 90, 67, -114, 114, 177, -175, 108, 91, -177, 47, 9, 36, 49, -168, -140, 152}},
            ticks = {28, 4, 4, 8, 12, 26, 6, 6, 23, 21, 28, 22, 12, 3, 19, 20, 18, 22, 7, 21, 22, 5, 26, 9, 16, 16, 29, 24, 19, 28, 9, 27}, confidence = {59, 36, 45, 78, 7, 56, 29, 34, 39, 64, 61, 98, 99, 64, 41, 6, 91, 36, 9, 66, 27, 20, 53, 58}, route = {12, 9, 10, 11, 8, 1, 10, 3, 12, 5, 2, 7, 12, 5, 6, 3, 12, 9, 2, 3},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Fake Lag", seed = 11341,
            pitch = {switch = {-89, 0, 89, 67, 36, -89, 46, -2, 85, 12, -37, 59, -47, 12, 37, 73, -79, -7, 59, -65, 82, -76, 18, -52, 63, -40, -9, -73}, jitter = {55, -43, 34, 88, -15, 88, 4, -82, -57, -31, 60, -17, -29, -35, -51, 0, -50, 41, -32, 7, 35, 47, -74, -2, 75, 18, 42, -50}, spin = {-73, -44, 78, -70, 50, -30, -38, 80, -20, -74, -22, 23, -11, -82, -76, 43, -21, 26, -60, 16, -12, -72, 13, -68, -29, -40, -86, -27}},
            yaw = {switch = {-60, 60, 0, -135, 115, 142, -64, 45, -75, 69, 5, 50, 133, -138, 62, -150, 63, 57, -139, 118, 123, -61, 44, -163, 137, -173, -25, -47, 59, -152, -135, 91, 110, -47, -57, 109}, jitter = {151, 107, -137, -40, -152, 24, -17, -41, -92, -162, -23, 74, 127, 42, -86, 164, 107, -68, -169, 151, 1, -100, 47, -112, -168, 85, 49, 23, 149, -132, 152, -91, -100, 142, 164, 70}, spin = {127, -18, -14, 55, -58, -154, 30, -67, -109, -32, -111, 38, 61, -139, -174, 57, 151, 168, 102, -177, 180, -139, 110, -1, -52, -78, 123, 93, -122, -52, 78, 88, 111, -30, 84, 31}, three = {-90, 0, 90, 150, 36, 29, 77, -153, -126, 158, 162, 62, 55, 41, 99, -50, -166, 43}},
            ticks = {14, 4, 11, 10, 11, 30, 2, 24, 22, 2, 7, 29, 30, 27, 26, 6, 8, 26, 4, 28, 26, 24, 15, 22, 3, 3, 9, 7, 4, 7, 13, 13}, confidence = {60, 25, 62, 87, 60, 1, 86, 7, 28, 65, 78, 99, 20, 77, 38, 7, 44, 49, 54, 7, 24, 37, 46, 39}, route = {1, 6, 11, 4, 5, 6, 7, 4, 9, 6, 11, 4, 9, 6, 7, 8, 9, 10, 3, 12},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Fake Lag", seed = 11454,
            pitch = {switch = {-89, 0, 89, -16, -77, -6, 53, 48, -17, 36, 52, -31, -22, -75, -54, -43, -60, -31, -56, -74, 8, -58, 34, 20, -15, -12, 59, 14}, jitter = {-25, 24, -69, 68, 51, -8, 11, 31, 20, -7, 33, 72, -4, 57, -79, 0, -31, -46, 32, -65, -39, 2, -58, 70, 60, 46, -69, -79}, spin = {26, 23, -25, 89, -63, 53, -31, -49, 57, -50, -49, -67, 14, 10, 75, -73, -2, -61, 4, 7, -86, 62, 29, 4, 72, -75, -18, -56}},
            yaw = {switch = {-60, 60, 0, 8, -96, 57, -164, 127, 52, 136, -17, 65, 179, -133, 52, -32, 37, -52, -154, 61, 119, 163, -160, -3, -105, 112, -85, 156, -62, 55, -15, -137, -38, -108, 58, -86}, jitter = {96, 131, -16, 103, -2, -121, -117, 41, 35, -95, -105, 29, 173, 47, -36, -139, 81, -117, 117, 94, -3, 124, -157, 108, 11, -51, -11, -75, 28, 75, -89, 42, 113, 81, -82, -125}, spin = {72, 6, 107, -163, 92, 122, -70, -45, 18, 35, -133, 53, 167, -134, -124, 115, 125, 119, 87, 67, -125, 85, -154, 159, 67, -154, 63, -5, 178, 155, -163, -140, -97, -151, -162, 137}, three = {-90, 0, 90, -68, -175, -56, -23, -71, 1, 165, 140, 17, 161, 46, 89, 68, 169, -6}},
            ticks = {29, 4, 10, 4, 10, 5, 27, 5, 13, 12, 7, 7, 19, 22, 12, 29, 6, 22, 22, 6, 30, 14, 4, 27, 27, 11, 10, 11, 18, 7, 9, 7}, confidence = {61, 14, 31, 96, 13, 46, 43, 32, 65, 66, 95, 52, 41, 90, 35, 60, 97, 14, 47, 48, 73, 54, 39, 20}, route = {2, 7, 4, 9, 2, 11, 4, 1, 6, 7, 8, 1, 6, 7, 12, 1, 6, 3, 4, 1},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Fake Lag", seed = 11567,
            pitch = {switch = {-89, 0, 89, -36, -11, 77, 60, -18, 60, 60, 25, -58, 3, 17, -82, 20, -41, 61, -55, 33, -66, 76, 50, -87, -30, -47, -52, -15}, jitter = {74, -88, 70, -15, 54, 75, 18, 81, -82, 17, -57, -18, 21, -30, 9, 63, -12, 46, -83, -74, 3, -43, -42, 26, -18, 11, -64, 8}, spin = {-54, -26, -65, 69, 3, -43, -24, 64, -45, -26, -76, 22, 39, -77, -16, -73, 80, -85, 68, -2, -44, 17, 45, 76, 57, -47, -13, -85}},
            yaw = {switch = {-60, 60, 0, 151, 54, -28, 97, 149, 179, -158, -39, 20, -136, -128, 102, 86, 11, -101, 132, 4, 175, 26, -3, -144, 74, -24, 156, 58, 178, -99, 165, -4, 175, 132, 173, 20}, jitter = {41, -146, 165, -115, 148, 155, 144, 63, 162, -28, -127, -16, -142, 52, -46, -21, 55, 135, 102, -23, 53, -13, 0, -93, 130, -127, -131, 128, -93, -79, 91, 175, -35, -40, 33, -19}, spin = {17, 30, -73, -20, -119, 37, -170, 37, 145, 102, -155, 8, -148, -129, -134, -128, 99, 10, 72, 10, -69, -52, 3, -42, -115, 71, -57, -103, 57, -59, 17, -7, 116, 149, -47, -58}, three = {-90, 0, 90, 75, -25, -141, -123, -49, 68, -129, 118, -28, -154, 51, 139, 126, 143, -115}},
            ticks = {15, 4, 17, 6, 9, 30, 23, 23, 12, 22, 15, 22, 16, 17, 19, 23, 25, 18, 19, 13, 26, 4, 14, 3, 14, 27, 19, 23, 3, 15, 13, 22}, confidence = {62, 51, 48, 57, 66, 91, 100, 5, 2, 67, 64, 5, 10, 3, 84, 61, 50, 27, 40, 41, 70, 71, 84, 49}, route = {7, 8, 5, 2, 11, 4, 1, 2, 3, 8, 5, 6, 3, 8, 1, 10, 3, 4, 5, 10},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Fake Lag", seed = 11680,
            pitch = {switch = {-89, 0, 89, -56, 55, -19, 67, 32, -42, 84, -2, 31, -88, -7, 6, 83, -22, 37, 9, 24, -24, 31, 66, 48, 71, -19, -47, -44}, jitter = {-6, -21, -33, -35, -59, -21, 25, 15, -5, 41, -84, 71, 46, 62, -19, -53, 7, 22, -19, -83, -71, -88, -26, -81, -33, 39, 4, -21}, spin = {45, 41, 11, -14, 69, 40, -17, -65, 32, -2, 76, -5, 64, 15, -44, -10, -80, 7, 69, -11, 61, -28, 61, 32, -21, -82, 55, 2}},
            yaw = {switch = {-60, 60, 0, -67, -157, -113, -3, -130, -55, -91, -61, -25, -90, -123, 92, 144, -15, 151, 117, -113, -130, -111, 154, 16, -168, -100, 96, -40, 57, 48, -76, 129, -33, 11, -73, 126}, jitter = {-14, -122, -75, 28, -63, 70, 44, 145, -72, 39, -149, -1, -96, 57, 4, 97, 29, 26, 87, -80, 109, -150, 157, 67, -52, 98, 170, 30, 147, 128, -150, -53, 178, -161, 148, 87}, spin = {-98, 54, 48, 123, 31, -48, 91, 59, -149, 169, 124, -37, -102, -124, -84, -10, 73, -99, 57, -47, -73, 172, 160, 178, 4, -5, -117, 100, -64, 148, 137, 126, -32, 28, 68, 48}, three = {-90, 0, 90, -143, 125, 135, 138, 33, -166, -62, 96, -73, -108, 56, 129, -117, 177, -164}},
            ticks = {22, 4, 16, 8, 8, 5, 19, 4, 11, 24, 23, 29, 5, 12, 5, 9, 15, 22, 16, 12, 30, 23, 3, 16, 9, 6, 28, 6, 17, 23, 9, 8}, confidence = {63, 40, 17, 66, 19, 36, 57, 30, 39, 68, 81, 58, 31, 16, 81, 62, 3, 92, 33, 82, 67, 88, 77, 30}, route = {8, 9, 10, 11, 8, 9, 10, 11, 12, 9, 2, 3, 8, 9, 6, 3, 12, 9, 10, 7},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Fake Lag", seed = 11793,
            pitch = {switch = {-89, 0, 89, -76, -58, 64, 74, -34, 35, 45, -29, -59, -63, 85, -22, 83, -3, -50, 73, 15, 81, -14, 82, -59, 56, -54, 21, 43}, jitter = {30, -70, -73, -55, 7, 62, 32, 65, 72, 65, 68, 44, -45, -25, -47, 10, 89, -65, 45, 87, 34, 46, -10, 54, 68, 67, 72, -50}, spin = {-35, -71, -29, -34, -44, -56, -10, 48, -70, 22, -14, 84, -27, -72, 44, 53, -61, -80, -46, -83, -13, -73, 77, -75, -36, -54, -56, -27}},
            yaw = {switch = {-60, 60, 0, 16, -7, 163, -103, -108, 72, -24, -83, -70, -44, -118, 142, -99, -41, 102, 102, -170, -134, 113, -50, 176, -49, 125, 36, 163, -64, -106, 104, -99, 180, -110, 42, -129}, jitter = {-69, -98, 106, 171, 87, -15, -56, 167, 55, 106, -171, -46, -50, 62, 54, 155, 3, -23, 72, -137, 105, 74, -47, -74, 67, 22, 50, -68, 86, -26, 30, 80, -30, 79, -98, -168}, spin = {-153, 78, -132, -95, -180, -133, -9, 141, -22, -125, 102, -82, -56, -119, -94, 108, 47, -148, -18, -104, -17, 35, -44, -23, -178, -141, 124, 2, 176, -6, -44, -102, -180, -93, -178, 154}, three = {-90, 0, 90, 0, -86, 50, 38, 55, -39, 5, 14, -58, -62, 61, 179, 1, 151, 88}},
            ticks = {8, 4, 23, 10, 7, 9, 15, 22, 10, 5, 2, 7, 23, 7, 20, 3, 5, 18, 13, 19, 5, 13, 21, 21, 25, 22, 29, 18, 2, 2, 13, 23}, confidence = {64, 29, 34, 75, 72, 81, 14, 3, 76, 21, 98, 59, 52, 29, 30, 15, 56, 57, 78, 23, 16, 53, 70, 11}, route = {9, 10, 11, 4, 5, 2, 7, 12, 9, 10, 3, 12, 5, 10, 7, 8, 9, 10, 11, 4},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Fake Lag", seed = 11906,
            pitch = {switch = {-89, 0, 89, 83, 8, -32, 81, 16, -67, 69, -56, 30, -38, -2, -50, -33, 16, -74, -42, 6, 7, -59, 35, 76, -22, -26, 26, 14}, jitter = {-50, -3, 66, -75, 73, -34, 39, -1, -30, 26, 41, -46, -20, -49, 41, 10, -71, -89, 46, 15, -40, 1, 6, -53, 53, 32, 77, 37}, spin = {64, -4, 47, -54, 22, 27, -3, -81, 7, 46, -41, -6, -2, 20, 16, -63, -42, 75, 18, 87, 29, 61, -86, -3, 65, -26, -51, -56}},
            yaw = {switch = {-60, 60, 0, 159, 143, 78, 158, -26, -162, 43, -165, -55, 62, -113, -169, 19, -67, -7, 87, 134, -78, -24, 107, 35, 130, 49, -84, 65, 176, 101, -137, 34, 32, -171, 157, -23}, jitter = {-124, -74, -134, -107, -124, -100, -156, -112, 122, 173, 168, -91, 56, 67, 44, -88, -23, -132, -3, 167, 161, -63, 110, 86, -115, -114, -10, 135, -35, 121, 150, -148, -178, 18, 17, -62}, spin = {153, 162, -11, 48, -30, 143, -109, 163, 105, -58, 80, -67, -10, -114, -44, 166, 81, 104, -33, 140, 39, -102, 113, -164, -59, 144, 64, -96, 55, -160, 76, 31, -27, -154, -63, -101}, three = {-90, 0, 90, 143, 64, -35, -62, 137, 88, 72, -8, -103, -16, 66, -132, 119, 125, -21}},
            ticks = {23, 12, 22, 12, 6, 13, 11, 3, 9, 15, 10, 14, 12, 2, 27, 26, 24, 22, 10, 26, 30, 11, 10, 26, 20, 9, 9, 22, 16, 10, 9, 9}, confidence = {65, 18, 3, 84, 25, 26, 71, 28, 13, 22, 15, 12, 73, 42, 27, 16, 9, 70, 71, 64, 13, 70, 63, 40}, route = {10, 7, 4, 9, 2, 7, 4, 9, 6, 11, 12, 9, 2, 11, 8, 5, 6, 3, 12, 5},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Fake Lag", seed = 12019,
            pitch = {switch = {-89, 0, 89, 63, 74, 51, 88, -50, 10, -86, 33, 3, -13, -89, 38, 30, -81, 18, -41, -66, 49, 75, 51, -31, -37, -61, -85, -15}, jitter = {49, 64, -37, 84, -40, 49, 46, 49, 47, 50, 14, 43, 5, 43, 13, 73, -52, 3, -69, 6, 2, -44, -41, 19, -25, 60, -34, 8}, spin = {-16, 63, 7, -74, 88, -69, 4, 32, 84, 70, -68, -33, 23, -4, -12, -63, -23, -12, 82, 78, -45, 16, 46, -47, 50, -61, 17, -85}},
            yaw = {switch = {-60, 60, 0, -59, -68, -7, 58, -4, -95, 110, 174, -100, 108, -108, -179, 137, -93, -116, 12, 77, -22, -161, -97, -166, -112, -87, -144, -33, 55, -53, 43, -134, -116, 69, -89, 83}, jitter = {-179, -50, 47, 36, 26, 176, 105, -90, -112, -121, 86, -136, 102, 72, 94, 30, -49, 180, -18, 50, -144, 161, -94, -55, 4, 171, -70, 37, -156, -33, -31, -15, 35, -103, -169, 44}, spin = {98, -175, 170, 131, 120, 58, 152, -116, -129, 9, 58, -112, 96, -109, -54, -77, 55, 55, -48, 83, 35, 122, -91, -4, 120, 8, 4, 107, -66, 47, -105, 164, -175, 86, 52, 5}, three = {-90, 0, 90, -75, -147, -120, -162, 159, -146, 139, -30, -148, 90, 71, -142, 177, 99, -70}},
            ticks = {9, 12, 29, 14, 5, 17, 28, 21, 8, 25, 10, 29, 30, 26, 13, 20, 14, 18, 28, 4, 5, 30, 28, 10, 7, 17, 10, 5, 30, 10, 13, 24}, confidence = {66, 7, 20, 93, 78, 71, 28, 1, 50, 23, 32, 65, 94, 55, 76, 17, 62, 35, 64, 57, 10, 87, 56, 21}, route = {11, 8, 5, 2, 11, 12, 1, 10, 3, 4, 9, 2, 11, 12, 1, 10, 11, 8, 1, 2},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Fake Lag", seed = 12132,
            pitch = {switch = {-89, 0, 89, 43, -39, -45, -84, 0, 87, -62, 6, -87, 12, 3, 10, -86, -62, -69, 23, -75, -25, 30, 67, 41, 64, -33, -17, -44}, jitter = {-31, -48, -77, 64, 26, -47, 53, -17, -55, 74, -76, -47, 30, -44, -78, -43, -33, -21, -5, -3, -72, -89, -25, -25, -40, 25, -29, -21}, spin = {83, 14, -33, 85, -25, 14, 11, 82, -81, 31, 84, 56, 48, 88, 76, 0, -4, -36, -33, 69, 60, -29, 62, 25, -28, -33, 22, 2}},
            yaw = {switch = {-60, 60, 0, 84, 82, -92, -42, 78, 32, 177, 152, -145, 154, -43, -129, -166, -119, -165, -3, -40, 34, 63, 0, 54, 67, -163, 97, -131, -6, 154, 163, -1, 37, -52, 26, -172}, jitter = {127, -26, -133, 179, 176, 91, 5, -8, 15, -54, 64, -121, 148, 77, 84, 148, -75, 71, -33, -7, -148, 24, 3, 105, -178, 35, 171, -61, 84, 174, 89, 178, -113, 137, -54, 150}, spin = {43, -151, -10, -87, -91, -27, 52, -94, -2, 76, 36, -157, 142, -104, -4, 41, 29, -54, -63, 26, 91, -15, 66, 156, -122, -68, -116, 9, 174, -167, 15, -4, 38, -35, 167, 111}, three = {-90, 0, 90, 8, 3, 156, 99, -120, -19, -155, -52, -133, 136, 76, -92, -66, 73, -179}},
            ticks = {24, 12, 7, 16, 4, 21, 24, 2, 7, 6, 18, 7, 27, 21, 20, 6, 4, 14, 25, 3, 9, 20, 17, 15, 23, 4, 19, 17, 15, 18, 9, 10}, confidence = {67, 96, 37, 2, 31, 16, 85, 26, 87, 24, 1, 18, 63, 68, 73, 18, 15, 48, 57, 98, 7, 4, 49, 50}, route = {12, 9, 6, 7, 8, 5, 10, 7, 12, 5, 6, 11, 8, 1, 2, 3, 8, 9, 6, 11},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Fake Lag", seed = 12245,
            pitch = {switch = {-89, 0, 89, -40, 27, 38, -77, -66, -15, -38, -21, 2, -79, -84, -81, -86, -43, 86, 87, -84, 80, -15, 83, -3, 49, -68, -12, 43}, jitter = {68, 19, -1, 44, -87, 36, 60, 33, -41, -81, 76, -74, 55, 48, 73, 20, -14, 71, 59, -12, 33, 45, -9, 47, 61, 53, 39, -50}, spin = {3, 81, 43, 65, 41, -82, 18, 16, -4, 55, 57, -34, 73, 1, 48, 63, 15, 56, -32, -3, -77, -74, 78, -19, -43, -68, -89, -27}},
            yaw = {switch = {-60, 60, 0, -134, -129, -177, -142, 100, 159, -177, 130, 171, -161, -38, -139, -48, -145, 87, -18, -97, 30, -74, 157, -147, -175, 122, 37, 72, -127, -60, -18, 132, -111, -113, 141, -66}, jitter = {72, 58, -12, -39, -35, 6, -95, 14, 142, 13, 42, -166, -167, 142, 134, -155, -41, -38, -48, -64, -92, -113, 160, -96, -59, -41, 111, -159, -37, 20, -92, -50, 40, 76, 61, -105}, spin = {-12, -127, 111, 56, 59, -112, -48, -12, 125, 143, -46, 159, -173, -99, 46, 159, 3, -103, -138, -31, 147, -92, 163, 15, 57, 157, -176, -89, 53, 40, -166, 129, -170, -96, -79, -144}, three = {-90, 0, 90, 151, 153, 71, -1, -98, 108, -88, -74, -178, -179, 81, -102, 52, 47, 133}},
            ticks = {10, 12, 6, 10, 3, 25, 20, 20, 6, 16, 26, 14, 16, 16, 6, 29, 23, 18, 22, 10, 5, 10, 6, 28, 18, 12, 28, 21, 29, 26, 13, 25}, confidence = {68, 33, 6, 11, 84, 61, 42, 99, 24, 25, 18, 19, 84, 81, 70, 71, 68, 13, 50, 39, 56, 21, 42, 31}, route = {1, 10, 11, 12, 5, 10, 7, 8, 1, 6, 3, 8, 1, 2, 7, 8, 5, 2, 7, 8},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Fake Lag", seed = 12358,
            pitch = {switch = {-89, 0, 89, -60, -86, -58, -70, -16, -1, -14, -48, -88, -54, 8, 70, -23, -24, -1, -28, 23, -57, -60, -80, 69, -29, -40, 56, 14}, jitter = {-12, 86, -41, -39, -21, -60, 67, -33, 36, -57, 49, 15, -36, -39, 45, 20, 5, -16, 60, -84, 75, 0, 7, 3, 46, 18, -72, 37}, spin = {-77, -31, 3, 45, -72, 1, -38, 66, 73, 79, -33, 55, -18, -86, -43, -53, 34, 32, 32, -12, 28, 60, -85, 53, 58, -40, -21, -56}},
            yaw = {switch = {-60, 60, 0, 9, 21, 99, 119, -179, -75, -110, 108, -175, -115, -33, -89, 70, -171, 38, -33, -154, 86, 150, -47, 13, 4, -14, -23, -26, 113, 147, 102, -96, 102, 127, -105, 100}, jitter = {17, 82, 169, 104, 115, -79, 166, 96, -92, 80, 20, 150, -121, 147, -177, -37, -67, -87, -63, -121, -36, 171, -44, 124, 120, -177, -9, 44, -158, 167, 28, 83, -108, -45, 176, 61}, spin = {-67, -103, -69, -162, -152, 164, -148, 10, -109, -151, -68, 174, -127, -34, 36, -144, -23, 149, -153, -148, 143, 132, -41, 175, 176, 81, 65, 174, -68, -114, -46, -99, 43, 144, 36, 22}, three = {-90, 0, 90, -67, -58, -14, -101, -16, -126, -21, -156, 138, -133, 86, -52, 170, 21, 24}},
            ticks = {25, 12, 13, 12, 2, 29, 16, 30, 5, 26, 5, 21, 5, 11, 21, 23, 13, 14, 19, 17, 9, 29, 16, 4, 5, 28, 29, 4, 14, 5, 9, 19}, confidence = {69, 22, 23, 72, 89, 6, 99, 24, 13, 26, 35, 72, 5, 94, 19, 72, 69, 78, 95, 80, 53, 38, 35, 12}, route = {2, 11, 12, 5, 2, 3, 4, 5, 10, 7, 4, 5, 10, 3, 8, 5, 2, 3, 8, 9},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Fake Lag", seed = 12471,
            pitch = {switch = {-89, 0, 89, -80, -20, 25, -63, -82, 76, 10, -75, 64, -29, -79, 42, 40, -5, -25, -27, 14, 48, 74, -64, 25, -44, -75, 61, -15}, jitter = {87, 37, 35, -59, 45, 23, 74, 17, -66, -33, 22, -75, -11, 53, -46, 83, 24, -40, -55, 86, 1, -45, 23, 75, -32, 46, -67, 8}, spin = {22, 36, 79, 25, -6, 21, -31, 0, -29, -76, -60, 28, 7, 6, -71, -53, 53, -55, -83, -21, -46, 15, -69, -54, 43, -75, -16, 31}},
            yaw = {switch = {-60, 60, 0, 152, 171, 14, 19, -157, 52, -43, 26, 141, -9, -28, -39, -173, -137, -71, -48, 150, 142, 73, 110, -128, 123, -90, -143, -124, -8, -7, -79, 37, -46, 6, 10, -155}, jitter = {-38, 106, -71, -114, -96, -164, 66, 118, 35, 87, -2, 105, -15, 152, 174, 81, -93, 165, -138, 123, -40, 34, 113, -77, -122, 108, -69, -54, 82, 13, -153, -145, 105, -166, -70, 167}, spin = {-122, -79, 52, -19, -2, 79, 113, 92, 18, -84, -90, 129, -81, -29, 86, -26, -49, 40, -168, 156, -162, -5, 116, 34, -6, -55, 5, 16, 172, 93, 134, 34, -105, 23, 151, 128}, three = {-90, 0, 90, 76, 92, -99, 160, 6, 1, 46, -178, 93, -87, 151, -2, -133, -5, -25}},
            ticks = {11, 12, 12, 14, 30, 4, 12, 19, 4, 7, 13, 7, 23, 6, 28, 17, 3, 18, 8, 24, 13, 19, 5, 9, 29, 7, 9, 16, 28, 5, 13, 5}, confidence = {22, 11, 92, 81, 42, 51, 56, 97, 50, 27, 52, 25, 26, 7, 16, 73, 22, 91, 88, 73, 50, 55, 80, 41}, route = {3, 12, 5, 2, 11, 8, 1, 6, 7, 8, 1, 10, 7, 4, 1, 10, 11, 8, 9, 6},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Fake Lag", seed = 12584,
            pitch = {switch = {-89, 0, 89, 79, 46, -71, -56, -32, -26, 34, 14, -26, -4, 13, -49, -76, 14, 67, 37, 5, -26, 29, -48, -82, 57, -47, -50, 72}, jitter = {7, -75, -5, -79, -68, -73, 81, -49, 11, -9, -5, 14, 14, -34, -74, -33, 43, 52, 9, 77, -73, 89, 39, -32, -47, 11, 1, -21}, spin = {58, -76, 39, -58, -3, -75, -24, 50, 48, -52, -87, -62, 32, -81, 17, 10, 72, 37, -19, 86, -4, 33, -53, 81, -35, -47, 52, 2}},
            yaw = {switch = {-60, 60, 0, -66, -40, -71, -81, -75, 179, 24, 4, 96, 37, -23, -49, -115, -163, -180, -123, 33, 138, -64, -94, 32, -59, 135, 158, 79, -129, -161, 41, 170, 107, -55, 125, -49}, jitter = {-153, 130, 110, 29, 54, 112, -34, -161, 162, 154, -24, 120, 31, 157, -137, -162, -119, 116, -153, 66, 16, -103, -91, 143, 57, 32, -129, -152, -39, -141, -33, -12, -43, 74, 45, -88}, spin = {-177, 5, -128, 124, 148, -66, 13, 114, 145, -77, -112, 84, 25, -24, 76, 92, -75, -9, 178, 99, -106, -142, -88, -167, 113, -131, -55, -82, 51, -121, -107, 167, 108, -98, -95, -127}, three = {-90, 0, 90, -142, -119, 177, 60, 88, 128, 113, 161, 108, -41, 156, -12, -15, -31, -134}},
            ticks = {26, 20, 19, 16, 29, 8, 8, 29, 24, 17, 13, 14, 12, 9, 14, 3, 30, 14, 5, 23, 9, 9, 23, 22, 16, 23, 10, 28, 13, 13, 17, 20}, confidence = {23, 100, 9, 90, 95, 96, 13, 22, 87, 28, 69, 78, 47, 20, 65, 74, 75, 56, 81, 14, 99, 72, 73, 22}, route = {4, 9, 6, 7, 8, 1, 10, 3, 4, 9, 10, 7, 4, 5, 2, 3, 8, 1, 10, 3},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Fake Lag", seed = 12697,
            pitch = {switch = {-89, 0, 89, 59, -67, 12, -49, 81, 51, 58, -13, 63, 21, -74, -77, -76, 33, -20, -78, -4, 79, -16, 84, -10, -21, -82, 18, 43}, jitter = {-73, -8, 71, 80, -2, 10, 88, 1, 88, 15, 84, -13, 39, 58, 14, 30, 62, 28, 73, 5, -31, -72, 55, -76, 54, 39, 6, -50}, spin = {-22, -9, -64, -78, 63, 8, -17, -16, -54, -28, 65, 27, 57, 11, -11, 73, -25, 13, -18, 77, -78, -12, -37, -26, -50, -82, 57, -27}},
            yaw = {switch = {-60, 60, 0, 17, 110, -156, 180, -53, -55, 91, -18, 111, 83, -18, 1, 3, 172, 132, -138, -24, -167, 160, 63, -169, 60, 59, 38, -19, 111, -14, -140, -58, -41, -176, -121, 57}, jitter = {153, 154, -130, 172, -157, 27, -134, -139, -72, -140, -106, 75, 77, 162, -147, -104, -145, 7, -168, 9, 72, 121, 66, -58, 176, -104, 112, 51, -160, 66, 147, 121, 110, 13, 160, 18}, spin = {129, 29, -7, -94, -63, -151, -87, -165, -89, -10, -134, 39, 71, -19, 126, -151, -101, -118, 163, 42, -50, 82, 69, -7, -69, 94, -175, -180, -70, 86, 73, -61, -100, -159, 20, -21}, three = {-90, 0, 90, 1, 31, 92, -40, 110, -166, 120, 139, 63, 65, 161, 38, 103, -57, 118}},
            ticks = {12, 20, 18, 18, 28, 12, 4, 18, 23, 27, 21, 21, 9, 4, 21, 26, 20, 18, 2, 30, 13, 28, 12, 27, 11, 2, 19, 3, 27, 21, 13, 6}, confidence = {24, 89, 78, 99, 48, 93, 70, 95, 24, 29, 38, 79, 68, 33, 62, 27, 28, 69, 74, 55, 96, 89, 66, 3}, route = {5, 10, 11, 12, 5, 6, 7, 4, 1, 10, 7, 4, 1, 6, 3, 8, 5, 2, 3, 12},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Manual yaw"] = {
        [1] = {
            id = 1, state = "Manual yaw", seed = 10203,
            pitch = {switch = {-89, 0, 89, -80, 46, 45, 80, -8, 40, -63, -69, 82, 33, 5, 0, 57, 26, -48, 74, 59, 81, 10, -59, -2, -62, -5, -66, 33}, jitter = {79, -9, -24, -59, -68, 43, 38, -88, 77, 73, 28, -57, 51, -42, -25, -79, 55, -63, 46, -48, 34, 70, 28, 48, -50, -63, -15, 56}, spin = {-49, 53, 20, -38, 60, 41, -4, 74, -65, 30, 9, 46, 69, -89, -50, 27, -32, -78, 18, 24, -13, -49, -64, -18, 25, -5, 36, -37}},
            yaw = {switch = {-60, 60, 0, -159, -31, 130, -42, 33, -6, 164, -154, 67, 22, 177, -96, -53, 152, 42, -171, 2, 57, 57, -46, -64, 65, -155, -78, 12, 128, 85, -20, 157, 81, -108, -26, 23}, jitter = {110, -36, -164, -64, 63, -48, 5, 7, -23, -67, 119, 91, 16, -4, 177, -160, -165, -83, 100, -25, -65, 18, -43, -13, 121, 43, -4, 82, -143, 165, -94, -25, -69, 81, -106, -16}, spin = {26, 140, -41, 31, 157, 135, 52, -79, -40, 63, 91, 55, -50, 176, 89, 94, -121, 153, 70, 8, 174, -21, -40, 98, -124, -120, 70, 152, -53, -176, -168, 154, 82, -91, 115, -55}, three = {-90, 0, 90, -175, -110, 17, 99, -165, -57, -168, 3, 79, -56, -5, -59, 47, -77, 28}},
            ticks = {23, 22, 11, 2, 13, 5, 18, 25, 25, 5, 29, 25, 30, 12, 19, 29, 25, 12, 10, 3, 13, 19, 10, 23, 2, 22, 20, 23, 10, 7, 15, 10}, confidence = {30, 43, 12, 41, 58, 39, 68, 29, 10, 59, 32, 17, 10, 95, 68, 53, 22, 27, 64, 97, 98, 95, 88, 57}, route = {11, 4, 5, 2, 3, 4, 5, 10, 3, 4, 5, 6, 7, 12, 1, 2, 11, 4, 9, 2},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Manual yaw", seed = 10316,
            pitch = {switch = {-89, 0, 89, 79, -67, -51, 87, -74, -62, -39, 83, -8, 58, -82, -28, -59, 45, -72, -41, 50, 7, -35, -43, 70, 39, 23, -61, 4}, jitter = {-64, 58, -64, -79, -2, -53, 45, 25, -25, -82, 1, -84, 76, 50, -53, -16, 74, -87, -69, -57, 76, 25, 44, -59, -65, 81, -10, 27}, spin = {50, -59, -20, -58, -53, -55, 3, -55, 12, 54, -18, -44, -85, 3, 38, 27, -13, 77, 82, 15, 29, 85, -48, 54, -53, 23, 41, 50}},
            yaw = {switch = {-60, 60, 0, -16, 119, 45, -142, 115, 121, -130, -176, 82, 68, -179, -46, 65, 126, -67, 115, -115, 113, -80, 111, 96, -177, 70, 163, -86, 7, -69, 100, -71, -67, 132, 89, 129}, jitter = {55, -12, 17, 79, -148, -133, -95, 29, 104, 0, 97, 46, 62, 1, -134, -42, 170, 169, 85, -82, -9, -119, 114, -154, -61, -33, -124, -16, 97, -49, 26, 108, 84, -40, 9, 90}, spin = {-29, 164, 140, 174, -54, 50, -48, -57, 87, 130, 9, 10, 56, -180, 79, -149, -147, 44, 55, -49, -131, -158, 117, -103, -5, 165, -50, 54, -174, 31, -48, -74, -66, 149, -131, 51}, three = {-90, 0, 90, -92, 40, -68, -1, -83, 70, -101, -19, 34, 50, 0, -9, 105, -43, -81}},
            ticks = {9, 22, 18, 4, 12, 9, 6, 6, 24, 7, 8, 3, 19, 7, 5, 23, 15, 16, 7, 2, 9, 9, 28, 28, 26, 9, 29, 6, 24, 15, 19, 25}, confidence = {31, 32, 29, 50, 11, 84, 25, 2, 47, 60, 49, 18, 31, 8, 17, 54, 75, 40, 57, 38, 95, 12, 33, 38}, route = {12, 5, 6, 7, 12, 9, 2, 7, 12, 5, 2, 3, 4, 1, 2, 7, 8, 5, 2, 11},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Manual yaw", seed = 10429,
            pitch = {switch = {-89, 0, 89, -4, -1, 32, -85, -24, 15, -78, 56, -35, 83, 10, -56, 4, 64, 20, 23, 41, 49, -80, -27, -37, 24, -12, 7, -88}, jitter = {35, 9, 12, 80, 64, 30, 52, 75, 52, -58, -26, 5, -78, -37, 35, 47, -23, 5, -5, -66, 2, -20, 60, 76, 36, -70, 58, -2}, spin = {-30, 8, 56, -78, 13, 28, 10, 58, 89, 78, 71, 45, -60, -84, 10, -89, 6, -10, 83, -57, -45, 40, -32, -53, -68, -12, -70, 21}},
            yaw = {switch = {-60, 60, 0, 127, -92, -40, 119, 137, -113, -63, 163, 37, 114, -174, 4, 123, 100, -176, 100, -172, 169, 144, -93, -45, 2, -6, 103, 117, -114, 138, -81, 62, 146, 71, -157, -66}, jitter = {0, 12, 138, -139, 2, 143, 166, 111, -130, 67, 75, 1, 108, 6, -144, 76, 144, 120, 70, -139, 47, 105, -90, 6, 58, -169, 177, -114, -24, 158, -155, -120, -64, -101, 124, -105}, spin = {-84, -113, -100, -44, 96, -35, -148, 25, -147, -164, -13, 25, 102, -175, 129, -31, -173, -5, -20, -106, -135, 126, -87, 57, 174, 29, -110, -44, 66, -123, 132, 59, 87, 28, -16, -144}, three = {-90, 0, 90, 51, -171, -153, -101, -61, -164, -34, -41, -11, 96, 5, 41, -138, -69, -130}},
            ticks = {24, 22, 17, 27, 11, 13, 2, 24, 15, 17, 16, 18, 16, 2, 12, 9, 5, 12, 4, 9, 13, 28, 17, 4, 13, 17, 9, 18, 9, 15, 15, 11}, confidence = {32, 21, 98, 59, 64, 29, 82, 27, 84, 61, 66, 71, 52, 21, 14, 55, 28, 5, 50, 79, 92, 29, 26, 67}, route = {1, 6, 11, 12, 9, 2, 11, 8, 9, 6, 3, 12, 1, 2, 3, 12, 5, 10, 3, 8},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Manual yaw", seed = 10542,
            pitch = {switch = {-89, 0, 89, -24, 65, -64, -78, 89, -87, -54, 29, 54, -8, -77, 32, 4, 83, -67, 87, 32, -25, 54, -74, -81, -54, 16, 75, 62}, jitter = {-45, 76, -28, -3, -49, -66, 59, 9, -50, 82, -53, -85, -53, 55, 7, -69, -4, -19, -4, 41, -72, -65, 76, -31, 21, 74, -53, 85}, spin = {69, 75, 16, 81, 79, -68, 17, -71, -13, -77, 44, 18, -35, 8, -18, -26, 25, -34, -32, -66, 60, -5, -16, 82, 33, 16, -2, -8}},
            yaw = {switch = {-60, 60, 0, -91, 58, -125, 19, -142, 14, 4, 81, -8, 160, -169, -6, -120, 74, 136, 85, 132, 165, 7, 64, 115, 121, -142, -17, 19, 126, -16, 39, -106, -2, -50, -42, 40}, jitter = {-55, 36, -42, 4, 152, 58, 66, 133, -3, 134, 53, 16, 154, 11, -94, 134, 118, 11, 55, 165, 43, -32, 67, 166, -124, 116, 57, 89, -145, 4, -35, 73, 149, 139, -122, 1}, spin = {-139, -89, 81, 99, -115, -120, 113, 47, -20, -97, -35, -20, 148, -170, 179, 87, -139, -114, -35, 138, -79, -11, 70, -84, -68, -47, 131, -142, -55, 24, -109, -169, -61, -33, 99, -38}, three = {-90, 0, 90, -167, -21, 123, 160, 21, -97, 33, -123, -56, 142, 10, 31, -20, -95, 122}},
            ticks = {10, 30, 24, 29, 10, 17, 27, 5, 14, 27, 24, 25, 5, 26, 27, 3, 24, 8, 30, 16, 17, 18, 6, 17, 8, 4, 10, 22, 23, 23, 19, 26}, confidence = {33, 10, 15, 20, 69, 74, 39, 100, 21, 14, 83, 24, 21, 34, 11, 8, 81, 18, 95, 20, 41, 46, 19, 48}, route = {2, 3, 12, 5, 6, 7, 8, 5, 6, 7, 12, 5, 6, 3, 8, 5, 2, 11, 4, 9},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Manual yaw", seed = 10655,
            pitch = {switch = {-89, 0, 89, -44, -48, 19, -71, -40, -10, -30, -61, -36, 17, 78, 4, 67, -14, 88, -28, -40, 80, 9, -58, -9, -69, -19, 80, 33}, jitter = {54, -36, 48, -23, 17, 17, 66, 59, 27, -73, -80, 4, 35, -32, -84, -69, 15, 73, 60, 32, 33, 69, 29, -75, -57, -77, -48, 56}, spin = {-11, -37, -87, -2, -34, 15, -39, 42, 64, -53, 17, -72, 53, -79, 70, 37, 44, 58, 32, -75, -77, -50, 0, -25, 18, -19, 3, 79}},
            yaw = {switch = {-60, 60, 0, 52, -153, 151, -81, -120, 141, 71, 59, -53, -155, -164, 44, -2, 48, 27, 70, 75, -140, -130, -140, -86, -61, 143, -77, -79, 5, 131, -142, 27, 151, -171, 73, 146}, jitter = {-110, 60, 79, 147, -59, -27, -34, -146, 124, -160, 31, -29, -161, 16, -104, -109, 92, -98, -20, 48, 99, -109, -137, 25, -5, -20, -3, -9, 95, -150, 145, -155, 1, 18, -7, 107}, spin = {167, -65, -159, -119, 35, 156, 13, 129, 47, -30, -57, -65, -167, -165, 169, 145, -165, -163, -50, 81, -23, -148, -134, 76, 111, -123, 71, 61, -176, -130, 71, 24, 152, -154, -147, 68}, three = {-90, 0, 90, -24, 129, 38, 60, 43, 30, 100, -145, -41, -173, 15, 81, 98, -121, 73}},
            ticks = {25, 30, 23, 2, 9, 21, 23, 23, 13, 8, 24, 3, 23, 21, 5, 26, 14, 12, 19, 23, 13, 8, 24, 22, 24, 12, 19, 5, 8, 2, 15, 12}, confidence = {34, 99, 84, 29, 22, 19, 96, 25, 58, 15, 100, 25, 42, 47, 60, 9, 34, 83, 88, 13, 38, 63, 12, 29}, route = {3, 4, 5, 2, 3, 12, 5, 6, 3, 12, 9, 2, 3, 4, 9, 2, 7, 4, 5, 6},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Manual yaw", seed = 10768,
            pitch = {switch = {-89, 0, 89, -64, 18, -77, -64, 10, 67, -6, -88, 53, 42, -9, -87, -49, 5, 1, -27, -49, -57, -36, -42, -53, 32, 9, -31, 4}, jitter = {-26, 31, 8, -43, 83, -79, 73, -7, -75, -49, 9, -23, 60, -56, 67, -6, 34, -14, -55, 23, 75, 24, 45, -3, -72, 67, 20, 27}, spin = {88, -86, 52, -22, -31, -81, -32, -87, -38, 87, -10, 17, 78, 13, 42, 37, 63, -29, -83, -84, 28, 84, -47, 47, -60, 9, 71, 50}},
            yaw = {switch = {-60, 60, 0, -166, -3, 66, 180, -38, -93, 138, 37, -38, -49, -159, 34, 116, 22, -22, -5, -42, -84, 154, -43, 134, 58, 7, -137, 124, -116, -23, -22, 160, 3, 129, -173, -109}, jitter = {-165, 144, -101, -71, 91, -112, -134, -124, -170, -93, -51, -74, -115, 21, -54, 9, 126, -147, -35, -9, 155, 115, 20, -176, 174, -96, -63, -107, -26, 57, -96, -22, 154, -103, 108, -148}, spin = {112, -41, 22, 24, -176, 71, -87, 151, 174, 37, -79, -110, -121, -160, -142, -98, 170, 89, -65, 24, -27, 76, 23, -65, -131, 102, 11, -37, 64, 77, -170, 157, -56, 86, -32, 174}, three = {-90, 0, 90, 119, -82, -47, -40, 125, 157, 167, -167, -86, -127, 20, 71, 156, -147, -36}},
            ticks = {11, 30, 30, 4, 8, 25, 19, 4, 12, 18, 3, 10, 12, 16, 20, 20, 4, 8, 16, 22, 17, 27, 13, 27, 19, 28, 20, 17, 22, 10, 19, 6}, confidence = {35, 88, 1, 38, 75, 64, 53, 50, 95, 16, 17, 78, 63, 60, 57, 10, 87, 48, 81, 54, 35, 80, 5, 58}, route = {4, 5, 6, 7, 12, 5, 2, 3, 12, 1, 6, 11, 12, 5, 2, 7, 4, 5, 6, 3},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Manual yaw", seed = 10881,
            pitch = {switch = {-89, 0, 89, -84, 84, 6, -57, -56, -35, 18, 64, 26, 67, 83, 64, 14, 24, -23, 37, -58, 48, -81, -26, 19, 17, 37, -26, -88}, jitter = {73, -81, 84, -63, -30, 4, 80, 43, 2, -25, -18, 66, 85, 36, 39, 57, 53, -38, 9, 14, 1, -21, 61, 69, 29, -84, 25, -2}, spin = {8, -19, -51, -42, 35, 2, -25, 26, 39, -68, -37, -73, -76, -11, -49, -79, 82, -53, -82, 23, -46, -77, -31, 3, -75, -26, 76, 21}},
            yaw = {switch = {-60, 60, 0, -83, 147, -19, 80, -16, -26, 145, 15, -83, -3, -154, 84, 174, -4, -131, -20, -99, -28, 17, 114, -67, -124, -69, 104, 26, 124, -177, 158, -68, -145, 8, -58, -3}, jitter = {141, 168, 20, 72, -120, 164, 127, -102, -43, -26, -73, -119, -9, 26, -4, 127, 100, 105, -50, -66, 151, -22, 117, 44, -68, 129, 178, 96, -147, -157, 84, 111, 6, -164, -138, -42}, spin = {57, -17, 143, 167, -26, -14, 174, -128, -60, 104, -161, -95, -15, -155, -152, 20, 144, -20, -80, -33, 29, -61, 120, 95, 48, 26, -109, -135, -57, -77, 10, -71, 157, 25, 83, -81}, three = {-90, 0, 90, -99, 68, -132, -140, 147, -77, -127, 172, -131, -81, 25, 121, -87, -173, -85}},
            ticks = {26, 30, 29, 6, 7, 29, 15, 22, 11, 28, 11, 25, 30, 11, 6, 6, 23, 12, 13, 29, 21, 17, 2, 11, 6, 7, 29, 21, 7, 10, 15, 21}, confidence = {36, 25, 70, 47, 28, 9, 10, 23, 32, 17, 86, 31, 84, 73, 6, 11, 88, 61, 74, 95, 32, 97, 98, 39}, route = {5, 6, 11, 12, 9, 10, 11, 4, 9, 2, 3, 8, 9, 6, 3, 12, 1, 10, 11, 12},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Manual yaw", seed = 10994,
            pitch = {switch = {-89, 0, 89, 75, -29, 26, -50, -6, 42, 42, 37, -64, -87, -4, 36, 14, 43, 69, -78, -67, -26, 53, -10, -88, -61, 2, 42, 62}, jitter = {-7, -14, 44, -83, 36, 87, 87, -23, 79, -1, -45, -24, -69, -51, -52, -59, 72, 54, 73, -58, -73, -3, 77, 25, 14, -56, -86, 85}, spin = {-72, 48, 88, -62, -78, 85, -18, 76, 53, -44, 52, 79, -51, 81, -77, -16, -78, 39, -18, 14, -4, 57, -15, 75, 26, 2, -35, -8}},
            yaw = {switch = {-60, 60, 0, 60, -64, -104, -20, 66, 101, -149, -7, -128, 43, -149, 134, -69, -30, 121, -35, -156, -32, -120, -90, 153, -5, 156, 44, -72, 3, 30, -83, 65, 68, -113, 117, 103}, jitter = {86, -169, -160, 155, 30, 79, 27, -20, 84, 41, -95, -104, 37, 31, -14, -176, 74, 56, -65, -123, -154, -159, -87, -157, 111, 53, 118, -2, 93, 50, -157, -117, -142, 76, -23, 64}, spin = {2, 7, -37, -51, 124, -99, 74, -106, 67, 171, 178, -140, 31, -150, -102, 138, 118, -69, -155, -150, 85, 163, -84, -106, 167, -110, -169, 128, -178, 70, 130, 62, 9, -96, -103, 25}, three = {-90, 0, 90, 44, -143, 144, 121, -132, 50, -60, 150, -176, 25, 30, 171, 31, 162, 167}},
            ticks = {12, 30, 7, 8, 6, 4, 11, 3, 10, 9, 19, 3, 27, 6, 13, 29, 13, 8, 10, 7, 17, 7, 12, 16, 30, 23, 9, 4, 29, 18, 19, 7}, confidence = {89, 14, 87, 56, 81, 54, 67, 48, 69, 18, 3, 84, 5, 86, 3, 64, 41, 26, 19, 36, 81, 14, 91, 68}, route = {6, 7, 12, 5, 6, 3, 8, 1, 6, 3, 4, 1, 6, 7, 4, 5, 10, 3, 12, 1},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Manual yaw", seed = 11107,
            pitch = {switch = {-89, 0, 89, 55, 37, -70, -43, -72, -60, 66, 10, 25, -62, 88, -55, 77, 62, -18, -14, 40, 79, 8, 6, 47, -76, 30, -69, 33}, jitter = {-87, -63, 4, 76, -77, -9, -85, 27, -23, 23, -72, -51, -44, 41, -80, -59, -88, 30, 74, -67, -31, -48, -86, -82, -64, 88, -18, 56}, spin = {-36, -64, 48, -82, -12, -11, -11, 10, -49, -20, 25, -11, -26, -6, 11, 47, -59, 15, 46, 5, -78, 12, 1, 31, 11, -33, 33, 79}},
            yaw = {switch = {-60, 60, 0, -158, 86, 112, -120, 88, -133, -82, -89, -173, 89, -84, 124, 49, 4, 72, -50, 148, 24, 104, 67, -48, 174, 80, -76, -170, -118, 177, 97, -163, -140, 127, -129, -152}, jitter = {-29, -145, 21, -63, 180, -6, -73, 2, -150, 48, -117, -149, 83, 36, 36, -58, 48, -53, -140, 121, -98, 65, 70, 3, -131, -83, -2, -100, -28, -104, 23, 16, 71, -45, 92, 170}, spin = {-53, 91, 144, 32, -87, 177, -26, -24, -167, -123, 156, 176, 77, -145, -112, -165, 92, -178, -170, 154, 141, 26, 73, 114, -15, 175, 72, -30, 62, -84, -51, -166, -139, 144, 12, 131}, three = {-90, 0, 90, -174, 7, 59, 21, -110, 177, 7, 68, -161, 71, 35, 161, 149, 136, 58}},
            ticks = {27, 9, 14, 10, 5, 8, 7, 21, 9, 19, 27, 10, 16, 30, 28, 23, 3, 4, 7, 14, 21, 26, 30, 29, 17, 10, 10, 16, 14, 26, 15, 22}, confidence = {90, 3, 4, 65, 34, 99, 24, 21, 6, 19, 20, 85, 74, 99, 52, 65, 94, 39, 12, 29, 78, 31, 36, 49}, route = {7, 8, 1, 10, 3, 8, 5, 2, 3, 4, 1, 10, 11, 8, 9, 2, 7, 4, 1, 10},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Manual yaw", seed = 11220,
            pitch = {switch = {-89, 0, 89, 35, -76, 13, -36, -22, 17, -89, -80, -65, 26, 1, -83, -39, 81, -42, -13, 31, -58, 26, 22, -60, 25, -5, -64, -59}, jitter = {12, 4, 80, 56, -11, 74, -78, -39, -9, 47, 80, 38, 44, -46, 8, 4, -69, -57, -41, -76, 74, 86, -70, 53, -79, -63, -13, 27}, spin = {63, 3, -55, 77, 54, 72, -4, 60, 28, 4, -2, 78, -1, 86, -17, 47, -40, -72, -69, -4, 27, -33, 17, -76, -67, -5, 38, 50}},
            yaw = {switch = {-60, 60, 0, -15, -125, 27, 141, 170, -6, -15, -111, -158, 135, -79, 174, 107, -22, -37, -125, 31, 80, -33, -137, 112, -68, -56, -136, 33, 122, 23, -144, -30, 73, 66, -14, -46}, jitter = {-84, -121, 142, 80, -31, -91, -173, 84, -23, 115, -139, 167, 129, 101, 26, 60, 22, -162, -155, 64, -102, -72, -134, -138, 48, -159, -62, 163, -149, 103, 143, 149, -137, -106, -154, -85}, spin = {-108, 115, -96, 175, 63, 92, -126, -2, -40, -116, 134, -170, 123, -140, -62, -47, 66, 134, 176, 97, 137, -111, -131, -87, 104, 39, 12, -128, -59, 123, 129, -33, 14, 83, 127, -124}, three = {-90, 0, 90, -91, 157, -86, -79, -28, -57, 74, 46, 155, 117, 40, -150, -154, 110, 9}},
            ticks = {13, 9, 13, 12, 4, 12, 3, 2, 8, 29, 27, 17, 5, 25, 6, 17, 30, 8, 25, 13, 25, 16, 19, 5, 12, 18, 19, 28, 28, 5, 19, 8}, confidence = {91, 92, 73, 74, 87, 44, 81, 46, 43, 20, 37, 38, 95, 12, 49, 66, 47, 4, 5, 70, 75, 48, 29, 30}, route = {8, 5, 6, 3, 12, 1, 2, 11, 4, 5, 10, 7, 8, 9, 10, 7, 4, 9, 2, 7},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Manual yaw", seed = 11333,
            pitch = {switch = {-89, 0, 89, -48, -10, -83, -29, -88, 31, -65, 72, 87, 51, -86, 5, -39, -79, 50, 51, 22, 47, -19, 38, 75, 10, 23, 4, -88}, jitter = {-68, 71, 40, 36, 55, -22, -71, 11, 68, 71, -10, -52, 69, 46, -20, 67, -50, 35, 23, -85, 0, 41, -54, -54, 22, 81, 55, -65}, spin = {-17, 70, 84, 57, -59, -24, 3, -6, -74, 28, -29, -12, 87, -1, -45, -69, 42, 83, -5, -76, 69, -78, 33, -4, -82, 23, -73, 21}},
            yaw = {switch = {-60, 60, 0, 128, 25, -58, 41, -169, 121, 52, -133, 158, -120, -74, 164, -136, -48, -86, -140, -26, 76, -170, 20, -29, 51, -132, 165, -65, 1, -131, 36, 163, -75, -55, 101, 120}, jitter = {-139, -97, -38, -138, 119, -176, 88, 106, 104, -179, 140, 122, 175, 106, 76, 118, -4, 150, -170, 7, -46, 152, 23, 22, 167, 66, -122, 5, 91, -111, -38, -79, 76, 134, -39, 81}, spin = {-163, 139, 85, -43, -148, 7, 135, 80, 87, -49, 112, 146, 169, -75, -12, 71, 40, 25, 161, 40, -168, 113, 26, 133, -78, -37, -48, 135, -180, -31, -112, 100, -134, -38, -119, 42}, three = {-90, 0, 90, 52, -54, -171, -179, -6, 70, 141, 24, 110, 163, 45, -160, -36, 84, -100}},
            ticks = {28, 9, 20, 6, 3, 16, 28, 20, 7, 10, 6, 3, 23, 20, 21, 3, 20, 4, 22, 20, 21, 6, 8, 10, 28, 5, 20, 3, 13, 13, 15, 23}, confidence = {92, 81, 90, 83, 40, 89, 38, 19, 32, 21, 54, 91, 16, 25, 46, 19, 100, 69, 98, 11, 24, 65, 22, 59}, route = {9, 6, 7, 8, 9, 10, 11, 12, 1, 6, 7, 12, 5, 10, 3, 12, 1, 10, 7, 4},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Manual yaw", seed = 11446,
            pitch = {switch = {-89, 0, 89, -68, 56, 0, -22, -38, -71, -41, 45, -3, 76, 6, -23, 24, -60, 26, -64, 13, -27, -64, -9, -32, -68, -12, 72, 62}, jitter = {31, -41, -63, -47, -58, 61, -64, -55, -34, -84, -37, 37, -85, -41, -48, 67, -31, 11, 87, 22, 42, -4, 78, 18, 7, -70, 60, 85}, spin = {82, 21, -19, 37, 7, 59, 10, 44, 3, 52, -56, -39, -67, -88, 43, -6, 61, -4, -4, -85, -5, 56, 49, -48, 19, -12, -68, -71}},
            yaw = {switch = {-60, 60, 0, -90, 175, -143, -59, -87, -113, 119, -155, 113, -74, -69, -147, -18, -74, 166, -155, -83, 132, 54, 177, 131, -131, 93, 45, -163, -120, 76, 156, -65, 138, -176, -145, -135}, jitter = {167, -13, 83, 5, -92, 100, -12, -173, -130, -112, 118, 137, -80, 111, 126, -125, -30, 41, 176, -50, 10, 15, 180, -179, -15, -10, 119, -93, -30, 96, 82, 114, -72, 13, 76, -174}, spin = {143, 163, -155, 100, 2, -78, 35, 102, -147, 18, 30, 101, -86, -70, -22, 129, 14, -84, 86, -77, -112, -24, -178, -68, 41, -173, -168, -23, 60, 176, 68, -128, 79, -159, -4, 148}, three = {-90, 0, 90, -166, 96, 105, 82, 76, -164, 148, 2, 65, -152, 110, -110, 82, 118, -149}},
            ticks = {14, 9, 19, 8, 2, 20, 24, 30, 27, 20, 14, 10, 12, 15, 7, 26, 10, 8, 19, 27, 25, 25, 26, 23, 23, 13, 29, 15, 27, 13, 19, 9}, confidence = {93, 18, 59, 44, 93, 34, 95, 44, 69, 22, 23, 44, 37, 38, 95, 20, 53, 82, 91, 52, 21, 30, 15, 40}, route = {10, 7, 12, 1, 6, 3, 8, 9, 10, 7, 4, 9, 2, 11, 4, 9, 10, 3, 8, 5},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Manual yaw", seed = 11559,
            pitch = {switch = {-89, 0, 89, -88, -57, 83, -15, 75, 6, -17, 18, 86, -78, -81, -51, 87, -41, -61, 0, -59, 15, 70, 7, 40, -83, 16, 77, 33}, jitter = {-49, 26, 76, -67, 8, -35, -57, -5, 43, -60, -64, 10, -60, 51, 40, -49, 51, -76, 88, 13, -32, -49, -85, -26, -71, 74, -51, 56}, spin = {2, 88, -59, -46, 73, -37, 17, -22, 80, 76, 33, 50, -42, 4, 15, -6, 80, 88, 60, 85, -79, 11, 2, 24, 4, 16, 0, 79}},
            yaw = {switch = {-60, 60, 0, 53, -36, 133, -159, -65, 14, -175, -177, 68, -28, -64, -97, 100, -100, 117, -170, -140, -173, -83, -87, -70, -12, 17, -15, 40, 120, -78, -25, 68, -70, 124, -30, -29}, jitter = {112, 11, -97, 148, 58, 15, -112, -151, -3, -45, 96, 92, -34, 116, 116, -7, -56, -8, 161, -167, 6, -122, -24, 41, 104, -146, 59, 170, -151, -58, -99, -114, 81, -108, -170, -68}, spin = {88, -174, 26, -118, 152, -163, -65, -177, -20, 85, 8, 56, -40, -65, 28, -114, -12, -133, 71, -134, -116, -161, -21, 92, -141, 112, 133, -121, -61, -38, -173, 65, -69, 81, 111, -107}, three = {-90, 0, 90, -23, -115, 20, -78, 98, -97, -146, -20, 80, -46, 115, -120, 140, 92, 103}},
            ticks = {29, 9, 26, 10, 30, 24, 20, 19, 26, 22, 22, 17, 9, 18, 14, 20, 29, 4, 16, 5, 29, 23, 15, 28, 10, 29, 9, 27, 12, 21, 15, 24}, confidence = {94, 7, 76, 53, 46, 79, 52, 17, 6, 23, 40, 45, 58, 51, 92, 21, 6, 47, 36, 45, 18, 47, 8, 21}, route = {11, 8, 1, 10, 7, 8, 5, 10, 7, 8, 5, 6, 11, 12, 9, 2, 7, 8, 9, 2},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Manual yaw", seed = 11672,
            pitch = {switch = {-89, 0, 89, 71, 9, -13, -8, -54, 83, -56, -9, -4, -53, 11, 37, -29, -22, 31, 1, -68, -59, 25, 23, -4, 18, -19, -34, -59}, jitter = {50, -23, -27, -87, 74, 48, -50, -71, -59, -36, 88, -80, -35, -36, 12, 14, 70, 79, -27, 4, 73, 85, -69, 46, -86, -77, 17, 27}, spin = {-78, -24, 17, -66, -40, 46, 24, 28, -22, -79, 6, -40, -17, -83, -76, 57, -80, 64, -55, 76, 26, -34, 18, -83, -74, -19, 68, 50}},
            yaw = {switch = {-60, 60, 0, 136, 114, 48, 102, 17, 141, -108, 102, 83, 18, -59, -107, 158, -126, 8, 176, 104, -177, 141, 70, 150, 167, -59, -135, -58, -1, 69, 95, -160, 143, 3, 85, 77}, jitter = {57, 35, 24, -70, -153, -70, 149, -69, 124, 22, 74, 47, 12, 121, 166, 111, -82, -117, 86, 137, 62, 102, 73, -160, -78, 139, -61, 72, 89, 149, 21, 19, -67, -169, -55, 38}, spin = {33, -150, 147, 25, -59, 113, -165, -155, 47, 152, -14, 71, 6, -60, 18, 4, 22, 119, 56, 170, -60, 63, 76, -49, -22, -24, 13, 142, -122, 169, 7, -163, 84, 20, -135, -1}, three = {-90, 0, 90, 120, 35, -65, -178, 180, 30, -79, -102, 35, 0, 120, -70, -103, 66, -6}},
            ticks = {15, 9, 25, 12, 29, 28, 16, 29, 25, 3, 30, 24, 27, 13, 29, 6, 19, 8, 5, 4, 4, 13, 4, 4, 26, 8, 10, 2, 26, 29, 19, 18}, confidence = {95, 96, 45, 62, 99, 24, 9, 42, 43, 24, 57, 98, 27, 12, 41, 22, 59, 60, 29, 86, 67, 64, 1, 50}, route = {12, 9, 6, 3, 4, 1, 2, 7, 4, 9, 2, 3, 8, 1, 10, 7, 4, 9, 10, 11},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Manual yaw", seed = 11785,
            pitch = {switch = {-89, 0, 89, 51, 75, 70, -1, 59, -19, -32, 80, -31, 35, -76, 9, -29, 60, 7, 65, -77, 46, -20, 39, 68, 3, 9, -29, -88}, jitter = {-30, 44, -67, 72, -39, -48, -43, -21, 18, -75, 61, 9, 53, 56, -79, 77, 89, -8, 37, -68, -64, 40, -53, -61, 15, 67, 22, -65}, spin = {21, 43, -23, -86, 26, -50, 31, -38, 55, -55, -21, -67, 8, 9, 75, -59, -61, -23, 9, 4, 68, -79, 34, 52, -89, 9, 73, 21}},
            yaw = {switch = {-60, 60, 0, -82, -97, -37, 2, 39, -93, -41, 80, 38, 64, -54, -57, -85, -152, -101, 101, 47, -121, 4, -134, -51, -75, 166, 166, -156, -122, -85, -86, -27, -5, -118, -161, -178}, jitter = {2, 59, -156, 13, -3, -155, 49, -47, -110, 89, 52, 2, 58, 126, 156, 169, -108, -166, 71, 80, 118, -35, -131, 60, 41, 3, -121, -86, -32, -65, -160, 152, 146, 71, 60, 144}, spin = {-22, -66, -33, 168, 91, 28, 96, -73, 174, -142, -36, 26, 52, -55, 68, 122, -4, 70, 41, 113, -4, -74, -128, 111, 157, -100, -47, 44, 118, 15, 127, -30, -64, -101, -20, 105}, three = {-90, 0, 90, -98, -176, -150, 83, -159, 157, -12, -124, -10, 46, 125, -20, 15, 40, -55}},
            ticks = {22, 17, 3, 14, 28, 3, 12, 18, 24, 13, 30, 10, 16, 8, 7, 29, 9, 4, 2, 11, 29, 3, 22, 17, 21, 24, 19, 14, 11, 8, 15, 4}, confidence = {96, 85, 62, 71, 52, 69, 66, 15, 80, 77, 74, 51, 48, 25, 38, 75, 12, 25, 22, 27, 64, 81, 94, 31}, route = {5, 6, 7, 8, 1, 6, 11, 8, 1, 10, 11, 8, 1, 2, 11, 12, 9, 2, 11, 8},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Manual yaw", seed = 11898,
            pitch = {switch = {-89, 0, 89, 31, -38, -26, 6, -70, 58, -8, 53, 58, 60, 16, -82, 34, 79, -80, -50, 30, 88, -65, 55, -39, -75, -26, 39, 62}, jitter = {69, -68, 72, 52, 27, 35, 80, -87, -84, -51, -29, -81, 78, -31, 72, 77, -71, 84, -78, -77, 41, -5, -37, 74, 0, -84, -89, 85}, spin = {-59, -69, -63, 73, -87, 33, 38, 12, -47, -31, -48, 22, -83, -78, 47, 4, -42, -47, 10, -5, -6, 55, 50, -55, 12, -26, -38, -71}},
            yaw = {switch = {-60, 60, 0, 61, -7, -122, -98, 121, 34, 26, 58, -7, 110, -49, -67, 33, -178, -150, 86, -10, -65, -133, 23, 169, 104, 90, 106, 107, 118, 122, 34, 106, -153, 122, -46, -72}, jitter = {-53, 83, 25, 156, 147, 121, -51, 35, -43, 156, -30, 17, 104, 131, -155, -74, -74, 86, 56, 23, 174, -172, 26, -141, -141, -73, 180, 177, -153, 142, 20, -76, -2, -50, -126, -111}, spin = {-137, -42, 148, -110, -120, -57, -4, -51, -60, -75, -58, -19, 98, -50, 118, 180, -30, -39, 26, -4, -8, -151, 29, -90, -85, 125, -107, -114, -3, -139, -54, 103, 149, 139, 95, -150}, three = {-90, 0, 90, 45, -26, 126, -17, -77, -77, 55, -146, 5, 92, 130, -30, 133, 14, -164}},
            ticks = {8, 17, 10, 16, 27, 7, 8, 28, 23, 23, 9, 17, 5, 3, 22, 23, 28, 29, 28, 18, 4, 22, 3, 22, 8, 3, 20, 26, 25, 8, 19, 19}, confidence = {97, 74, 79, 80, 5, 14, 23, 40, 17, 78, 91, 4, 69, 38, 35, 76, 65, 38, 15, 68, 61, 98, 39, 60}, route = {6, 7, 8, 1, 10, 11, 8, 5, 10, 3, 8, 5, 10, 11, 4, 9, 6, 3, 4, 9},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Manual yaw", seed = 12011,
            pitch = {switch = {-89, 0, 89, 11, 28, 57, 13, 43, -44, 16, 26, -32, 85, -71, 69, -82, -81, 75, 14, 21, 14, 69, 71, -83, 89, 2, -72, -30}, jitter = {-74, -1, -31, 32, -86, -61, 87, -37, -7, -27, -56, 71, -76, 61, 44, -39, -52, 60, -14, -86, -33, -50, -21, -33, -78, 60, -84, 56}, spin = {40, 61, 13, 53, -21, -63, 45, -54, 30, -70, -75, -68, -58, 14, -44, 4, -23, 45, 74, -14, -80, 10, 66, 80, -3, 2, -33, 79}},
            yaw = {switch = {-60, 60, 0, -157, 143, 154, 163, 143, 101, 93, 36, -52, -145, -44, -17, 151, 157, 102, 71, -127, -69, 91, 180, -32, -138, -46, -14, -51, -3, -32, -147, -122, 0, 61, 69, 34}, jitter = {-108, 107, 146, -62, -64, 36, -151, 57, 84, -138, -52, -28, -151, 136, -105, 44, -100, -23, 41, -94, 170, 112, -178, 19, -22, -149, 60, 79, 147, -12, 140, 57, 151, -111, -11, -5}, spin = {169, -18, -92, 33, 30, -142, -104, 31, 67, -8, -140, -64, 144, -45, 108, -63, -56, -148, -49, -61, 48, 73, -175, 130, 94, 49, 134, 149, -124, 8, 66, -125, 1, 78, -151, -44}, three = {-90, 0, 90, 128, 124, 41, -117, -55, 50, 122, -168, -40, 138, 135, 20, -170, -12, 148}},
            ticks = {23, 17, 9, 18, 26, 11, 4, 17, 22, 4, 17, 24, 23, 27, 8, 17, 18, 4, 25, 25, 8, 12, 21, 6, 3, 19, 29, 9, 10, 16, 15, 5}, confidence = {98, 63, 48, 89, 58, 59, 80, 13, 54, 79, 60, 5, 90, 51, 84, 77, 66, 3, 60, 61, 10, 15, 32, 41}, route = {7, 8, 1, 6, 7, 4, 5, 6, 7, 4, 5, 2, 7, 12, 5, 2, 3, 8, 5, 6},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Manual yaw", seed = 12124,
            pitch = {switch = {-89, 0, 89, -72, -85, -39, 20, -86, 33, 40, -1, 57, -69, 21, -22, -19, -62, -12, 78, 12, -60, 24, 87, -11, 11, -33, -67, -59}, jitter = {25, 66, -71, 12, -20, -41, -85, 76, 70, -3, -83, -19, -51, -26, -47, 24, -33, -27, -13, 84, 9, 84, -5, -77, 86, 88, -16, -36}, spin = {-40, -51, -27, 33, 45, 20, 52, -4, 44, -46, 14, 21, -33, -73, -72, 67, -4, -42, -41, -86, -38, -35, 82, -27, -81, -33, 35, 50}},
            yaw = {switch = {-60, 60, 0, -14, -68, 69, 63, -136, -133, 100, 14, -37, -99, -39, -27, -152, 131, 53, 56, 177, -13, 14, -24, 128, 41, -122, -74, -149, -124, 115, -27, 11, -148, -60, -177, -161}, jitter = {-163, -170, -34, 81, 86, -49, 110, 139, -150, -71, -74, -73, -105, 141, -115, 162, -126, -72, -34, -151, -135, -25, -21, -122, 157, 76, 0, -79, 26, -166, -41, -171, 3, 129, 104, 101}, spin = {114, 6, 89, 176, 180, 134, 157, 53, -167, 59, -162, -49, -111, -40, 158, 55, -82, 164, -64, -118, 104, -64, -18, -71, -148, -27, 74, 51, 116, -146, -115, 8, 154, -43, -36, 62}, three = {-90, 0, 90, -90, -87, -44, 144, 27, 177, -172, 171, -85, -117, 140, 10, -52, -38, 39}},
            ticks = {9, 17, 16, 12, 25, 15, 29, 27, 21, 14, 25, 2, 12, 22, 15, 3, 8, 29, 14, 24, 4, 2, 10, 11, 19, 27, 9, 13, 24, 24, 19, 20}, confidence = {99, 100, 65, 98, 11, 4, 37, 38, 91, 80, 77, 58, 11, 64, 81, 78, 19, 68, 53, 2, 7, 32, 25, 22}, route = {8, 9, 2, 11, 4, 9, 2, 3, 4, 5, 6, 11, 4, 1, 10, 7, 12, 9, 6, 3},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Manual yaw", seed = 12237,
            pitch = {switch = {-89, 0, 89, 87, -19, 44, 27, 27, -69, 64, -28, 30, -44, -66, -50, -19, -43, -36, 79, 3, -18, -21, 40, -55, -67, -5, 1, -88}, jitter = {-55, -46, 5, -8, 46, 42, -78, -53, 84, 21, 69, 70, -26, 66, -75, 87, -14, -51, 51, 12, -65, 39, -52, -5, 8, 53, 52, -65}, spin = {59, 16, 49, 13, -68, -76, 59, -70, -58, -22, -13, -6, -8, 19, 16, -49, 15, -66, 23, 84, 67, -80, -81, 45, 83, -5, -76, -42}},
            yaw = {switch = {-60, 60, 0, 129, 82, -16, -37, -114, -6, 167, -68, -82, -53, -34, 23, -34, 165, -56, -19, 120, 43, -123, 133, -13, 160, 103, -134, 114, 116, -39, 153, -157, 65, 180, -62, -55}, jitter = {143, -146, 87, -137, -125, 167, 10, 161, -23, -4, -96, -118, -59, 146, -65, -141, -152, 180, -49, 153, -79, -162, 136, 38, -85, 0, -120, -177, -95, 41, 79, -38, -145, 8, -142, -94}, spin = {59, 30, -151, -42, -31, 49, 57, 135, -40, 126, 177, -94, -65, -35, 148, 173, -108, 55, -79, 126, 100, 160, 139, 149, 31, -163, -46, -107, -5, 61, 5, 141, 6, -164, 79, -133}, three = {-90, 0, 90, 53, 63, -129, 44, 49, -57, -105, 89, -130, -71, 145, 60, 66, -64, -70}},
            ticks = {24, 17, 15, 14, 24, 19, 25, 16, 20, 24, 4, 17, 9, 17, 30, 26, 27, 4, 11, 2, 8, 21, 28, 16, 14, 14, 10, 25, 9, 3, 15, 6}, confidence = {100, 89, 34, 59, 64, 49, 94, 11, 28, 81, 94, 11, 80, 77, 30, 31, 72, 81, 46, 43, 4, 49, 18, 51}, route = {9, 10, 7, 4, 1, 2, 11, 4, 5, 6, 3, 4, 1, 2, 11, 12, 9, 2, 7, 12},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Manual yaw", seed = 12350,
            pitch = {switch = {-89, 0, 89, 67, 47, -52, 34, 77, -55, 88, 61, -60, 44, 26, -78, 44, -24, 56, -36, -69, 87, -66, 56, 17, -82, 23, 6, 62}, jitter = {44, 84, -35, 88, -67, -54, -71, 60, -18, 45, 42, -20, -1, -21, 13, 87, 5, 41, -64, 3, 40, -6, -36, 67, -7, 81, 57, 85}, spin = {-21, 83, 9, -7, -2, 7, 66, -20, 19, 2, -40, 83, 17, -68, -12, 14, 34, 26, 87, 75, -7, -62, 51, 1, 5, -40, -71, -71}},
            yaw = {switch = {-60, 60, 0, -89, -129, -101, -137, -32, 121, -127, -90, -127, -7, -29, 73, 84, 139, -165, -34, 63, 39, 101, -131, 147, -22, 27, 107, 16, 55, 168, -88, -24, -143, 119, 53, 51}, jitter = {88, -122, -93, 6, 25, 82, -90, -118, 104, 3, -118, -103, -13, 151, -75, -23, -178, 131, -64, 36, -83, 62, -68, -103, 34, -136, -180, 86, 145, -173, -102, 155, 68, -113, -27, 12}, spin = {4, 54, 30, 101, 119, -36, -43, 157, 87, -168, 155, -139, -19, -30, -163, -130, -134, 6, -94, 69, 156, 23, -65, -52, 150, 122, -106, 156, -126, -93, -176, -87, -142, 76, -167, -27}, three = {-90, 0, 90, -165, -148, 147, -56, 131, 70, -38, 67, -115, -25, 150, 110, -177, -90, -119}},
            ticks = {10, 17, 22, 16, 23, 15, 21, 26, 19, 5, 4, 24, 27, 12, 8, 20, 25, 29, 8, 9, 12, 11, 17, 29, 30, 22, 19, 8, 23, 11, 19, 21}, confidence = {1, 78, 51, 68, 17, 94, 51, 36, 17, 82, 11, 64, 1, 90, 27, 32, 25, 46, 39, 36, 53, 66, 11, 32}, route = {10, 11, 8, 1, 10, 7, 8, 1, 2, 7, 12, 1, 6, 3, 12, 9, 6, 7, 12, 1},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Manual yaw", seed = 12463,
            pitch = {switch = {-89, 0, 89, 47, -66, 31, 41, 11, 22, -67, 34, 29, 69, -61, 10, -72, -5, -31, 28, -78, 13, 68, 72, 89, 19, -12, 74, -30}, jitter = {-36, -28, 41, 68, -1, 29, -64, -69, 59, 69, 15, -47, 87, 71, -15, -29, 24, 17, 0, -6, -34, 12, -20, 23, -85, 46, -54, 56}, spin = {78, -29, 85, 89, 64, -89, 73, -86, -83, 26, -67, -7, -74, 24, -40, 14, -63, 2, 88, 66, 35, 72, 67, 73, -10, -12, -3, 79}},
            yaw = {switch = {-60, 60, 0, 54, 21, 175, 124, -10, -113, -60, -112, -112, 39, -24, 63, -159, 113, 147, -49, -54, 95, -36, 26, 6, 97, -109, 47, -142, -66, 14, 92, 109, 70, -2, 168, 157}, jitter = {33, -98, 28, 149, 175, -3, 171, -96, -130, 70, 161, -148, 33, 156, -25, 95, 157, 22, -79, -21, -27, -75, 29, 57, -148, 149, 121, -12, 24, 34, 18, -73, -140, -174, 88, 118}, spin = {-51, 138, 151, -117, -92, -121, -143, -122, -147, -161, 133, 177, 27, -25, -113, -12, -160, -103, -169, 12, -149, -114, 92, 108, -32, -14, -166, 58, 114, 114, -56, 106, 71, 15, -52, 79}, three = {-90, 0, 90, -22, 2, 62, -156, 153, -164, 29, 45, -160, 21, 155, 100, -119, -116, 133}},
            ticks = {25, 25, 21, 18, 22, 19, 17, 15, 18, 15, 12, 2, 16, 7, 23, 14, 15, 25, 5, 8, 8, 30, 6, 5, 25, 9, 20, 12, 8, 11, 15, 7}, confidence = {2, 67, 20, 77, 70, 39, 8, 9, 54, 83, 28, 65, 22, 3, 24, 33, 78, 59, 84, 77, 50, 83, 4, 61}, route = {11, 8, 1, 6, 7, 12, 5, 2, 11, 8, 9, 10, 3, 4, 5, 2, 3, 8, 1, 10},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Manual yaw", seed = 12576,
            pitch = {switch = {-89, 0, 89, 27, 0, -65, 48, 61, -80, -43, 7, -61, -85, -85, -18, -72, 14, -55, -87, -87, 55, 86, 88, 45, 4, 16, -37, -59}, jitter = {63, 39, 1, 48, 65, -67, -57, 44, -43, -86, -75, 42, -67, -16, -43, 34, 43, -70, 1, -15, 8, -33, -4, -84, 79, 74, -49, -36}, spin = {-2, 38, 45, 69, -49, -6, 80, -36, -6, 50, 85, 82, -49, -63, 48, 77, -44, -85, -27, -6, -39, 27, 83, -34, -88, -47, 2, 50}},
            yaw = {switch = {-60, 60, 0, 137, 171, 90, 24, 12, 14, 7, -134, -157, 145, -19, 113, -101, 87, 38, -64, -111, 151, -173, -178, 166, -85, 176, -73, 121, 174, -140, -89, -119, -78, -123, -78, -98}, jitter = {-22, -74, -152, -69, -36, -88, 71, -14, -3, 137, 139, 168, 139, 161, -35, -148, 131, -87, -154, -78, 29, 149, -175, -144, -29, 13, 1, -170, -97, -120, -163, 60, 73, 66, -158, -137}, spin = {-106, 162, -29, 26, 58, 155, 118, -100, -20, -94, 51, -169, 73, -20, -123, 106, 175, -152, 177, -45, -153, 110, -172, -33, 87, -90, 75, -40, -7, -100, 124, -122, -137, -106, 63, -176}, three = {-90, 0, 90, 121, 152, -23, 105, -126, -37, 96, 23, 156, 67, 160, 150, -1, -82, 84}},
            ticks = {11, 25, 28, 20, 21, 23, 13, 25, 9, 25, 20, 17, 5, 2, 30, 29, 5, 29, 2, 15, 12, 20, 24, 18, 12, 17, 29, 24, 22, 19, 19, 30}, confidence = {3, 56, 37, 86, 23, 84, 65, 34, 91, 84, 97, 18, 43, 16, 73, 34, 31, 24, 77, 18, 47, 100, 97, 42}, route = {12, 9, 2, 11, 4, 5, 2, 11, 8, 9, 6, 7, 12, 5, 6, 7, 12, 1, 2, 7},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Manual yaw", seed = 12689,
            pitch = {switch = {-89, 0, 89, 7, 66, 18, 55, -5, -3, -19, -20, -88, -60, 7, 70, -9, 33, 37, -86, 83, -19, 41, -75, -62, -74, -19, -32, -88}, jitter = {-17, -73, 77, 28, -48, 16, -50, -85, 34, -62, 77, -48, -42, -40, 45, 34, -54, 22, 65, -87, -66, -78, 12, -12, 1, -77, 19, -65}, spin = {-82, -11, -58, 49, 17, 77, 87, 77, 71, 74, -5, 55, -24, 29, 20, -39, -25, 70, 37, -15, 66, -18, -80, -78, 76, -19, 70, -42}},
            yaw = {switch = {-60, 60, 0, -81, -40, 5, -76, 94, 141, 74, -156, 159, -170, -14, 103, 17, 61, -11, -79, -168, -154, 51, -21, -35, 34, 40, -133, 23, 53, 7, 31, 14, 135, 117, 97, 8}, jitter = {-77, 10, -31, 14, 114, -173, -29, 8, 124, -157, 117, 123, -176, 166, 15, -90, 105, -136, -169, -135, 25, 12, -18, 76, 150, -63, -59, 93, 143, 87, -43, -168, -75, -55, -43, -31}, spin = {-161, -175, 92, 169, -153, 70, -42, -18, 107, -27, 29, 147, 179, -15, -73, -137, 149, 100, 162, -162, -97, -27, -15, 127, -95, 135, 15, 163, -128, 107, -117, 11, 76, 134, 178, -70}, three = {-90, 0, 90, -97, -59, -108, 5, -104, 30, 103, 1, 111, 173, 165, 140, 117, -108, -25}},
            ticks = {26, 25, 27, 22, 20, 27, 9, 6, 8, 6, 28, 24, 23, 26, 16, 23, 24, 25, 20, 22, 16, 10, 5, 23, 7, 4, 9, 7, 7, 27, 15, 16}, confidence = {56, 45, 6, 95, 76, 29, 22, 7, 28, 85, 14, 71, 64, 29, 70, 87, 84, 89, 70, 59, 44, 17, 42, 23}, route = {1, 10, 7, 4, 1, 10, 11, 12, 5, 10, 7, 12, 9, 6, 11, 12, 9, 2, 3, 8},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Manual yaw", seed = 12802,
            pitch = {switch = {-89, 0, 89, -13, -47, -78, 62, 45, 74, 5, -47, 1, -35, -80, 42, 54, 52, 13, -22, 11, 86, -4, -59, 10, -89, 9, 36, -1}, jitter = {82, -6, 37, 8, 18, -80, -43, 28, -68, -38, 50, 41, -17, 52, 17, -82, -35, -2, -50, 83, 39, 56, 28, -56, -14, 67, 87, 85}, spin = {-46, 56, 81, 29, 83, -19, -85, -52, -31, -81, -32, -35, 1, 5, -71, -39, -6, -17, -78, -24, -71, -63, -64, -6, -2, -54, -41, -71}},
            yaw = {switch = {-60, 60, 0, 62, 110, -80, -176, 116, -93, 141, 123, 114, -124, -9, 153, 135, 35, -120, -154, 136, -158, -86, 136, -176, -148, -36, 168, -135, -68, -147, -150, 147, -73, 56, -149, 114}, jitter = {169, 34, 150, 157, -97, 103, -129, 90, -110, -90, 95, 138, -130, 171, 65, 28, 79, 116, 177, 109, 81, -125, 139, -125, -92, 162, -179, -5, 22, -127, 137, -35, 138, -116, 72, 75}, spin = {145, -151, -88, -109, -3, -15, -142, 4, 174, 40, 7, 102, -136, -10, -83, -79, -178, -9, 147, 142, -41, -164, 142, -74, 24, 59, -105, 65, 112, -47, 63, 144, -72, 73, -8, 36}, three = {-90, 0, 90, 46, 91, 168, -95, -22, 157, 170, -81, 126, -142, 170, -171, 175, -134, -74}},
            ticks = {12, 25, 5, 24, 19, 2, 5, 24, 7, 8, 7, 2, 20, 21, 2, 17, 14, 29, 17, 29, 12, 29, 23, 28, 23, 20, 10, 19, 21, 6, 19, 2}, confidence = {57, 82, 23, 4, 29, 74, 79, 32, 65, 86, 31, 24, 33, 42, 19, 88, 37, 2, 63, 52, 93, 34, 35, 52}, route = {2, 11, 8, 9, 10, 3, 8, 9, 2, 11, 4, 9, 6, 7, 12, 9, 6, 7, 4, 5},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Manual yaw", seed = 12915,
            pitch = {switch = {-89, 0, 89, -33, 19, 5, 69, -21, -28, -34, 42, -89, 53, 12, 14, -62, -45, -74, 42, 2, 12, -49, -43, -34, 12, -26, 41, -30}, jitter = {2, 61, -3, -12, 84, 3, -36, 78, 9, -14, 23, 14, 8, -35, -74, -19, -16, -89, 14, 74, 81, 11, 44, 16, 87, -84, -87, 56}, spin = {53, -56, 41, 9, -30, 64, -78, 61, 46, -57, -59, 54, 26, -82, 80, 24, 13, 75, -77, -33, 34, 71, -48, -50, -17, -26, -36, 79}},
            yaw = {switch = {-60, 60, 0, -156, -101, -165, 85, -163, 34, -153, 101, 129, -78, 56, -158, -168, 9, 132, -169, 19, -102, 138, -68, -16, -29, -172, 48, 128, 172, 60, -30, -81, 140, -65, -34, -141}, jitter = {114, 58, -30, -61, -7, 18, 132, 112, -43, -23, 73, 93, -84, 176, 55, 146, 53, 67, 162, 52, 137, 99, -65, 35, 87, 86, 122, -163, -99, 80, -104, 98, -70, 124, -174, -180}, spin = {90, -127, 93, 34, 147, -100, 119, 86, -60, 107, -15, 57, -90, -5, -33, 39, 157, -58, 132, 85, 15, 60, -62, 146, -158, -77, -165, -33, -9, 160, -178, -84, 141, -48, 107, 142}, three = {-90, 0, 90, 129, -120, 83, 166, 0, -77, -124, -103, 81, -96, 175, -121, -68, -160, 178}},
            ticks = {27, 25, 12, 26, 18, 6, 30, 5, 6, 18, 7, 9, 9, 16, 9, 3, 4, 25, 14, 28, 16, 19, 12, 12, 18, 28, 19, 23, 6, 6, 15, 17}, confidence = {58, 71, 40, 13, 82, 19, 36, 5, 2, 87, 48, 25, 54, 55, 16, 89, 90, 67, 56, 93, 90, 99, 28, 33}, route = {3, 12, 9, 2, 7, 8, 5, 10, 11, 12, 1, 6, 11, 8, 1, 2, 11, 12, 9, 2},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Manual yaw", seed = 13028,
            pitch = {switch = {-89, 0, 89, 63, 85, 88, 76, 29, 49, -10, 15, 63, 78, -75, -77, -62, -26, 18, -73, -7, 54, 85, 89, 38, -3, 2, -70, -59}, jitter = {-78, 12, 73, -32, -29, 86, -29, 12, 86, 10, -4, -76, -83, 57, 77, 44, 3, 66, 15, 65, 7, -34, -3, -28, 72, 60, -19, -36}, spin = {-27, 11, -62, -11, 36, -32, -71, -68, -56, -33, -86, -36, -65, 10, 52, 87, 32, 51, -13, 74, -40, 26, -32, 22, 84, 2, 32, 50}},
            yaw = {switch = {-60, 60, 0, -13, 49, 111, -15, -141, 101, -86, 79, 84, -32, 61, -168, -50, -17, 83, 177, -38, -46, 1, 89, 144, 150, 113, -12, 30, 51, -94, 150, 52, -8, 175, 81, 25}, jitter = {59, 82, 91, 82, 143, -67, 32, -167, 84, 44, -9, 48, -38, -120, 105, -157, 87, -42, 147, -5, 133, -38, 92, -106, -155, -50, 62, 100, 141, -74, 76, -130, 143, 3, -59, -74}, spin = {35, -43, -147, 177, -64, 176, 19, 108, 67, 174, -37, 72, -44, 0, 17, 157, 131, -167, 57, 28, 11, -77, 95, -55, -39, -153, 136, 170, -130, -54, 2, 49, -67, -169, -139, -113}, three = {-90, 0, 90, -89, 30, -2, 66, 82, 50, -57, -125, 36, -50, 180, -131, 50, 175, 69}},
            ticks = {13, 25, 11, 20, 17, 10, 26, 23, 5, 28, 15, 24, 27, 11, 24, 26, 23, 29, 11, 6, 20, 17, 30, 17, 5, 15, 20, 6, 20, 14, 19, 3}, confidence = {59, 60, 9, 22, 35, 64, 93, 30, 39, 40, 65, 78, 75, 68, 65, 42, 43, 80, 1, 34, 87, 16, 21, 14}, route = {4, 1, 2, 7, 4, 1, 2, 7, 8, 1, 10, 3, 8, 9, 6, 7, 8, 1, 10, 11},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Manual yaw", seed = 13141,
            pitch = {switch = {-89, 0, 89, 43, -28, -8, 20, -37, -53, 14, -12, -27, -76, 17, 74, 1, -7, -6, -9, -16, -20, 40, -74, -6, -81, -33, -2, -88}, jitter = {21, 79, 33, 64, 37, -10, -22, 62, -16, -29, 85, 13, -58, -30, -14, 44, 22, -21, 79, -7, -67, -79, 13, 44, -6, 88, -14, -65}, spin = {72, 78, 77, -31, -77, 51, -64, 45, 21, -9, 66, -63, -40, -77, -39, -29, 51, -36, 51, 65, 2, -19, -79, -85, 69, -33, 37, -42}},
            yaw = {switch = {-60, 60, 0, 130, -162, 26, -115, -59, -133, -19, 57, 39, 74, 66, -118, 68, -43, -26, 162, -95, -50, -136, -115, 3, -92, 37, -132, -68, -70, 53, -91, -116, -156, 114, -165, 131}, jitter = {4, 106, -89, -136, -68, -152, -68, -145, -150, 111, -31, 63, 8, -115, 95, -39, 61, -151, 72, -62, -172, -175, -112, 54, 24, -126, -58, 2, 20, 133, -165, 3, -5, -58, 56, 92}, spin = {-20, -19, 34, -41, 86, 91, -81, -171, -167, -120, -119, 27, 2, 65, 7, -146, 105, 145, 42, -89, 67, 147, -109, 165, 140, 72, 16, 72, 110, 153, 122, -179, 146, 71, -24, 53}, three = {-90, 0, 90, 54, 180, -87, -34, 104, 177, 10, -147, -9, -4, -176, -81, 168, 149, 20}},
            ticks = {28, 4, 18, 22, 16, 14, 22, 4, 4, 9, 23, 2, 16, 6, 2, 20, 13, 25, 29, 13, 16, 7, 19, 22, 29, 23, 29, 18, 5, 22, 15, 18}, confidence = {60, 49, 26, 83, 88, 9, 50, 3, 76, 41, 34, 31, 96, 81, 62, 43, 44, 45, 94, 75, 36, 33, 14, 43}, route = {5, 10, 3, 12, 1, 6, 11, 8, 5, 6, 7, 8, 5, 10, 7, 4, 5, 6, 11, 12},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Manual yaw", seed = 13254,
            pitch = {switch = {-89, 0, 89, 23, 38, 75, 27, 13, 24, 38, -39, 62, -51, -70, -17, 64, 12, 86, -8, -88, 85, -5, -58, 66, 83, -5, 3, -1}, jitter = {-59, -33, -70, 44, -76, 73, -15, -4, 61, -5, 58, -77, -33, 62, -42, -72, 41, 71, -36, -16, -25, 55, 29, -63, -84, 53, 54, 85}, spin = {-8, -34, -26, 65, -11, -45, -57, -84, 35, -48, -24, 26, -15, 15, -67, -29, 70, -60, -64, 56, -72, -64, -63, 50, -9, -5, -74, -71}},
            yaw = {switch = {-60, 60, 0, -88, -12, -59, 146, -37, -6, 48, 35, -6, 120, 71, -128, -175, -9, -75, 87, -152, 6, 88, -18, 163, 87, -99, 169, 135, 170, -101, 89, 17, -3, -7, -50, -124}, jitter = {-51, 130, 32, 7, 82, 124, -168, -63, -23, 178, -53, 18, 114, -110, 145, 79, 35, 161, 57, -179, -116, 49, -15, -87, 143, 99, -118, -96, -101, -21, 15, -165, -153, -179, 171, -163}, spin = {-75, 5, 155, 102, -125, 6, 180, -149, -40, -53, -141, -18, 108, 70, 57, -28, 79, 36, 27, -146, 123, 70, 48, -36, -102, -4, -44, -26, -11, -1, -59, 14, -2, 10, 91, 159}, three = {-90, 0, 90, -164, -31, -172, -134, -175, -57, 77, -169, 6, 42, -171, -91, -135, 123, -89}},
            ticks = {14, 4, 17, 24, 15, 18, 18, 22, 3, 19, 2, 9, 5, 30, 17, 14, 3, 21, 26, 20, 20, 26, 8, 6, 16, 10, 9, 30, 19, 30, 19, 4}, confidence = {61, 38, 95, 92, 41, 54, 7, 28, 13, 42, 51, 32, 17, 94, 59, 44, 97, 10, 87, 68, 33, 50, 7, 24}, route = {6, 11, 8, 9, 10, 11, 8, 5, 2, 7, 8, 5, 2, 11, 12, 9, 2, 7, 12, 9},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Manual yaw", seed = 13367,
            pitch = {switch = {-89, 0, 89, 3, -75, -21, 34, -53, -78, 62, -66, -28, -26, 22, -45, -52, 31, 62, 56, 82, -52, -50, -42, -41, 5, -40, 71, -30}, jitter = {40, 34, 69, 24, -10, -23, -8, 46, 75, 19, 31, 75, -8, -25, -70, -9, 60, 47, 28, -25, 80, 10, 45, 72, 80, 81, -57, -7}, spin = {-88, -83, -66, 45, 55, -25, -50, 29, -67, -24, -51, -64, 10, -72, 21, 34, 89, 32, 0, 47, 33, 70, -47, -57, -24, -40, -6, 79}},
            yaw = {switch = {-60, 60, 0, -5, 138, -144, 46, 45, 121, 115, 13, 9, 166, 76, -78, -117, -35, 177, 72, 92, 62, -49, 139, 22, -155, -175, 109, 37, 49, 106, -152, 150, -151, -128, 65, -18}, jitter = {-106, -147, -148, 150, -129, 39, 93, -41, 104, -116, -75, -27, 160, -105, -166, -164, 9, 52, 42, 125, -120, -28, 142, 73, -39, 23, 123, 107, 139, 126, 135, -32, 0, 61, -75, -57}, spin = {-130, 29, -25, -116, 25, -79, 80, -67, 87, 14, -163, -63, 154, 75, 47, 90, 53, -73, 12, 158, 119, -67, 145, 124, 77, -140, -164, -124, -132, -155, 61, 147, 151, -111, -155, -96}, three = {-90, 0, 90, -21, 119, 104, 127, -153, 70, 144, 110, -39, 148, -106, -41, -17, 97, -138}},
            ticks = {29, 4, 24, 26, 14, 22, 14, 3, 2, 29, 10, 16, 2, 25, 3, 29, 22, 25, 23, 19, 24, 16, 26, 11, 11, 18, 10, 5, 4, 30, 15, 19}, confidence = {62, 27, 12, 1, 94, 99, 64, 1, 50, 43, 68, 85, 38, 7, 8, 45, 50, 23, 80, 9, 30, 67, 100, 53}, route = {7, 12, 9, 2, 7, 4, 5, 6, 3, 8, 5, 2, 11, 12, 1, 2, 11, 12, 5, 6},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Manual yaw", seed = 13480,
            pitch = {switch = {-89, 0, 89, -17, -9, 62, 41, -3, -64, 86, 23, -55, -1, -65, -73, -52, 50, -25, -59, 73, 53, 84, -26, -85, -10, -12, 76, -59}, jitter = {-40, -78, -34, 4, 56, 60, -1, -20, -27, 43, 4, -15, 17, 67, 18, 54, 79, -40, -87, -34, 6, -35, 61, -35, 2, 46, -52, -36}, spin = {11, -16, 10, 25, -58, 58, -43, 79, 10, 0, -78, 25, 35, 20, -7, -82, -71, -55, 1, -25, -41, 25, -31, 78, 77, -12, -1, -13}},
            yaw = {switch = {-60, 60, 0, 138, -73, 132, -54, 67, -113, 122, -69, -36, -149, 81, -28, 1, -61, 128, 57, 35, 58, 175, -65, -179, 24, 50, -11, -61, -72, -48, 28, -78, 62, 112, 180, 88}, jitter = {-161, -123, -27, -128, 21, -46, -7, 41, -130, -49, -97, -72, -155, -100, -176, -106, -17, 3, 27, 68, -64, -165, -62, -128, 80, -53, 63, 9, 18, -28, -46, 101, -148, -60, 40, 49}, spin = {176, 53, 96, 27, 175, 137, -20, -45, -147, 81, 176, -48, -161, 80, 97, -153, 27, -122, -63, 101, 175, 157, -59, -17, -165, 145, 137, 79, 108, -8, -120, -81, 3, 129, -40, 10}, three = {-90, 0, 90, 122, -92, 19, 27, -71, -164, -150, 88, -84, -167, -101, 9, 101, 71, 114}},
            ticks = {7, 4, 23, 28, 13, 26, 10, 21, 30, 10, 10, 2, 20, 28, 10, 23, 20, 21, 20, 26, 28, 6, 7, 24, 27, 5, 19, 17, 26, 9, 19, 13}, confidence = {63, 64, 81, 10, 47, 44, 21, 26, 39, 44, 85, 38, 7, 20, 5, 98, 3, 88, 25, 50, 79, 84, 45, 34}, route = {12, 1, 2, 7, 4, 9, 2, 3, 12, 9, 2, 11, 4, 1, 2, 7, 8, 5, 6, 3},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Manual yaw", seed = 13593,
            pitch = {switch = {-89, 0, 89, -37, 57, -34, 48, -69, 13, -69, -4, 34, 87, 27, 15, 11, 69, -49, 5, 64, -21, 39, -10, -13, -88, -47, -35, -88}, jitter = {59, -11, -74, -16, -57, -36, 6, 30, 50, 67, -23, 74, -74, -20, -10, 54, -81, -64, -86, 73, 48, -80, 77, -79, -13, 74, 16, -65}, spin = {-69, 51, -30, 5, 8, -38, -36, 13, 87, 24, 74, -2, 60, -67, 81, -19, 11, -79, 65, -34, 1, -20, -15, -29, 62, -47, 67, -42}},
            yaw = {switch = {-60, 60, 0, -80, 77, 47, -154, 149, 14, -172, -91, -81, -103, 86, -38, 119, -87, 19, 42, -22, 114, 98, 92, -19, 143, -26, -71, 142, 168, 99, 148, 55, -86, 51, -66, -167}, jitter = {145, -99, 154, 15, 171, -131, -107, 63, -3, -42, -179, -57, -109, -95, -126, 12, -43, -106, -48, 11, -8, 59, 95, 92, -102, 172, 3, -89, -103, 179, 74, -127, 65, -121, -146, 155}, spin = {61, 77, -84, 110, -36, 52, -120, 37, -20, 148, 154, -93, -115, 85, 87, -95, 1, 130, -78, -16, -130, 20, 98, 143, -46, 9, 77, -19, -13, -162, 0, 52, -145, 68, 75, 116}, three = {-90, 0, 90, -96, 58, -66, -73, -49, -37, -83, 66, -129, -121, -96, -1, -142, 45, 5}},
            ticks = {22, 4, 30, 30, 12, 30, 6, 2, 21, 20, 18, 9, 9, 23, 25, 17, 10, 25, 17, 4, 24, 25, 25, 29, 22, 13, 20, 29, 11, 17, 15, 28}, confidence = {64, 53, 98, 19, 100, 41, 78, 99, 76, 45, 2, 91, 28, 81, 54, 99, 56, 1, 18, 91, 76, 1, 38, 15}, route = {1, 2, 3, 12, 1, 2, 3, 4, 9, 10, 11, 4, 1, 2, 7, 4, 5, 6, 7, 4},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Manual yaw", seed = 13706,
            pitch = {switch = {-89, 0, 89, -57, -56, 49, 55, -19, -89, -45, -31, -56, -67, -60, -13, 74, 88, 43, 6, -8, 21, -6, 6, 59, 76, -19, 33, -1}, jitter = {-84, -60, 65, -36, 9, 47, 13, -36, -52, -88, 66, 47, -49, 72, 78, -62, -62, 28, -22, 64, -26, 54, -86, -7, 88, 39, 84, 85}, spin = {30, -61, -70, -15, 74, 45, -29, 63, -15, 48, 47, 87, -31, 25, 53, -19, 30, 13, -50, -43, -73, -2, 1, 43, -16, -19, 72, -71}},
            yaw = {switch = {-60, 60, 0, 63, -134, -38, 107, 171, 141, -105, -113, -126, 3, 91, 12, -124, -113, -90, 27, -79, 170, -39, -112, -160, -39, -162, 170, 44, 47, -55, -33, -173, 67, -70, 49, -61}, jitter = {90, -75, -26, 158, -40, 145, 154, 145, 124, 25, 160, -102, -63, -90, -136, 130, -69, -155, -63, -106, 48, -78, -109, -109, 17, 96, -117, 114, 137, 25, -107, 6, -83, 119, -31, -100}, spin = {6, 161, 97, -108, 114, -33, 141, 59, 107, 155, 72, -138, -69, 90, 137, 23, -25, 81, -93, -73, -134, -117, -106, 2, 133, -67, -43, -117, -134, 45, 180, -176, 68, -53, -171, -139}, three = {-90, 0, 90, -13, -153, -151, -173, 33, 30, -16, 44, -114, -75, -91, 49, -84, 79, -44}},
            ticks = {8, 12, 8, 3, 11, 5, 2, 20, 20, 30, 26, 16, 27, 18, 3, 11, 29, 21, 6, 11, 28, 15, 14, 5, 9, 29, 29, 4, 25, 25, 19, 14}, confidence = {65, 42, 15, 28, 53, 86, 35, 24, 13, 46, 71, 92, 49, 94, 51, 100, 9, 66, 11, 84, 73, 18, 31, 44}, route = {2, 3, 4, 5, 10, 7, 12, 1, 6, 11, 8, 1, 10, 11, 8, 9, 2, 11, 8, 1},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Safe Head"] = {
        [1] = {
            id = 1, state = "Safe Head", seed = 11212,
            pitch = {switch = {-89, 0, 89, -80, 57, 82, 68, 71, -37, 13, -87, -37, -55, 19, 64, 28, 81, 15, 42, -61, 86, 20, -21, 67, -28, 58, -51, -11}, jitter = {68, -61, 86, 4, -57, 80, -37, 54, -63, -30, 10, 3, 79, -28, 39, 71, -69, 0, 14, 11, 39, 80, 66, -62, 47, -63, 0, 12}, spin = {3, -62, -49, 25, 8, 78, -79, -26, -26, -73, -9, -73, -82, -75, 14, -65, 23, -15, -77, 20, -71, -39, -26, 51, 59, 58, 51, -81}},
            yaw = {switch = {-60, 60, 0, -113, 86, -113, -115, -44, -171, -32, 112, -110, -118, -75, -85, 121, -133, -180, -66, -113, 33, -142, 140, -115, -94, -15, 54, 75, 64, 44, 87, 42, -112, -2, 144, -35}, jitter = {-13, 36, -120, -18, 180, 70, -68, -130, 173, 98, 24, -86, -124, 105, -173, 74, -89, 56, -96, -80, -89, 180, 143, -4, 22, -118, 128, 145, 154, 124, 13, -140, 39, -174, 4, -74}, spin = {-37, -89, 3, 77, -27, -108, -81, 145, 156, -133, -4, -122, -130, -76, 100, -33, -45, -69, 175, -47, 150, 141, 146, 47, 78, 80, -159, -146, -117, 144, -61, 39, -171, 15, -76, -113}, three = {-90, 0, 90, 172, 67, 135, -34, 119, 139, 57, -92, -158, -136, 104, -48, -140, 59, -134}},
            ticks = {27, 14, 22, 8, 25, 27, 8, 27, 22, 8, 5, 20, 27, 26, 30, 6, 5, 23, 22, 5, 20, 27, 20, 30, 29, 20, 30, 24, 8, 11, 21, 18}, confidence = {23, 48, 1, 70, 15, 32, 33, 58, 47, 76, 65, 30, 91, 8, 57, 26, 3, 72, 1, 74, 75, 24, 53, 50}, route = {4, 5, 2, 7, 8, 5, 6, 7, 8, 5, 6, 3, 4, 9, 6, 11, 8, 9, 6, 11},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Safe Head", seed = 11325,
            pitch = {switch = {-89, 0, 89, 79, -56, -14, 75, 5, -23, 37, 65, 52, -30, -68, 36, 28, -79, -72, -73, -70, -51, -25, -5, -40, -43, 23, 17, -40}, jitter = {-12, 6, 46, -79, 9, -16, -30, -75, 14, -6, -17, -24, -12, 64, 11, -45, 13, -87, 15, -61, 81, 35, 82, 73, -31, -35, 5, -17}, spin = {39, 68, -89, 5, 74, -18, -72, 87, 51, -49, 80, 16, -57, 17, -77, -2, 42, 77, -13, 11, 34, -84, -10, -56, 44, 23, 56, 6}},
            yaw = {switch = {-60, 60, 0, 30, -125, 163, 146, -22, -44, 35, 90, -155, -72, -70, -35, -122, -159, 72, -81, -170, 89, 82, -64, 45, 25, -91, -66, -23, -57, -110, -154, 175, 41, -63, -102, 71}, jitter = {-68, 120, 61, 125, -31, -15, -168, -108, -61, 165, 2, -131, -78, 110, -123, 132, -115, 7, -171, -137, -33, 43, -61, 156, 141, 107, 8, 47, 33, -90, 133, -7, -109, 66, 119, 32}, spin = {-92, -65, -177, -141, 123, 168, 180, -134, -78, -66, -86, -167, -84, -71, 90, 85, -71, -118, 160, -164, 146, 4, -58, -154, -104, -56, 82, 117, 123, -10, 59, 172, 42, -106, 39, -7}, three = {-90, 0, 90, -46, -144, 50, -134, 141, -95, 64, -114, -143, -90, 109, 2, -22, 33, 118}},
            ticks = {13, 14, 29, 10, 24, 2, 4, 16, 21, 18, 13, 27, 16, 21, 16, 29, 24, 19, 11, 12, 24, 25, 30, 6, 24, 28, 10, 7, 22, 11, 25, 4}, confidence = {24, 85, 18, 31, 68, 77, 90, 31, 36, 77, 82, 31, 12, 21, 6, 79, 56, 37, 94, 15, 72, 41, 46, 79}, route = {5, 6, 3, 12, 5, 10, 3, 8, 5, 6, 7, 12, 1, 10, 7, 4, 5, 2, 7, 8},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Safe Head", seed = 11438,
            pitch = {switch = {-89, 0, 89, 59, 10, 69, 19, 55, 54, 61, 38, -38, -5, 87, 8, -88, -60, 20, -72, 37, 54, -70, 11, -84, 58, 51, 22, 47}, jitter = {87, 73, -57, 80, 75, 67, -23, 38, -88, 18, -44, 65, 13, -23, -80, -45, 32, 68, 79, -70, 7, -10, -81, -34, -46, -70, 73, -46}, spin = {-41, -44, -13, -78, -39, 65, -65, -42, -51, -25, 53, -74, 31, -70, 74, 61, 61, 53, 51, 2, -40, 50, 6, 16, -34, 51, -55, -23}},
            yaw = {switch = {-60, 60, 0, 173, 25, 78, 46, 60, 83, 102, 68, -140, 34, -65, 15, -4, 176, 23, -156, 134, 145, -55, 93, -96, -157, 134, -126, 180, -178, 97, 26, -53, -107, 177, 13, 177}, jitter = {-123, 144, -179, -93, 119, -100, 93, -26, 66, -129, -20, -176, -32, 115, -133, -111, -141, -102, 175, 107, -37, -94, 96, -45, -41, 31, -52, -51, -88, 117, -48, 126, 44, 5, -127, 138}, spin = {-147, -41, -56, 2, -88, 83, 80, -112, 49, 1, -108, -152, -38, -66, 140, 143, -37, 134, 145, 140, -159, -133, 99, 66, 15, -132, 22, 19, 2, 137, -122, -56, -106, -167, 154, 99}, three = {-90, 0, 90, 97, 6, -35, 127, -138, 32, 131, 165, 173, -44, 114, 52, 96, 7, 9}},
            ticks = {28, 14, 28, 12, 23, 6, 29, 26, 12, 28, 21, 5, 5, 16, 23, 23, 14, 23, 8, 19, 28, 15, 19, 11, 11, 15, 19, 19, 7, 19, 21, 19}, confidence = {25, 74, 87, 40, 21, 22, 47, 56, 73, 78, 99, 84, 33, 34, 3, 80, 9, 50, 87, 56, 69, 58, 91, 60}, route = {6, 7, 8, 9, 2, 3, 12, 5, 2, 7, 4, 9, 10, 11, 8, 1, 2, 3, 8, 9},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Safe Head", seed = 11551,
            pitch = {switch = {-89, 0, 89, 39, 76, -27, 26, -11, -48, 22, -52, -65, 20, 0, -83, -25, 22, -4, -8, 28, -20, 64, 27, -12, 43, 16, -89, 18}, jitter = {7, 24, 82, 60, -38, -29, -16, 88, -11, 42, -71, -25, 38, -47, 71, 18, 51, -19, -36, -79, -67, -55, -65, 38, 55, -42, -38, 41}, spin = {58, 23, -53, 81, 27, -31, -58, 71, 26, -1, 26, 78, 56, 22, 46, 61, 80, -34, -64, -7, 2, 5, 22, -28, -49, 16, 13, -52}},
            yaw = {switch = {-60, 60, 0, -105, 175, -7, -54, 82, -151, 169, -14, 176, 80, -60, 5, 114, 150, -86, -171, 17, 141, 169, -111, 64, -38, 58, 115, 82, 62, -117, 146, 80, 106, 56, 128, -78}, jitter = {-178, 168, 2, 50, -92, 176, -7, -4, -168, -62, -42, 140, 74, 120, -83, 7, -167, 150, 160, 50, 19, 130, -108, 175, 78, -105, -172, 152, 152, -37, 72, -102, -104, -116, -12, -117}, spin = {159, -17, 125, 145, 62, -2, -20, -30, 176, 68, -130, 164, 68, -61, -171, -100, -63, 85, 130, 83, -103, 151, -105, -135, -167, 153, -98, -79, -119, -17, -2, 77, 47, 73, -92, -156}, three = {-90, 0, 90, -121, 156, -120, 27, -116, 99, -163, 143, 128, 2, 119, 42, 154, -19, -40}},
            ticks = {14, 14, 6, 14, 22, 10, 25, 15, 11, 30, 29, 20, 23, 11, 9, 17, 4, 19, 5, 18, 24, 5, 8, 24, 6, 23, 20, 23, 21, 27, 25, 5}, confidence = {26, 63, 4, 49, 74, 67, 4, 29, 10, 79, 16, 37, 54, 47, 100, 81, 62, 15, 80, 49, 18, 75, 84, 41}, route = {7, 8, 9, 2, 11, 8, 9, 6, 11, 8, 1, 2, 7, 12, 1, 6, 7, 8, 1, 6},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Safe Head", seed = 11664,
            pitch = {switch = {-89, 0, 89, 19, -37, 56, 33, 39, 29, 46, -79, 24, 45, -87, 68, 38, 41, 88, 56, 19, 85, 19, -20, 60, -35, 44, -84, -11}, jitter = {-73, -88, -21, 40, 28, 54, -9, 22, 66, 66, 81, 64, 63, 45, 43, 81, 70, 73, 28, -88, -25, 79, -49, -6, 40, -77, -33, 12}, spin = {-22, -89, 23, 61, -86, 52, -51, -58, -76, 23, -1, -12, 81, -65, -45, -55, -80, -58, -63, -79, -72, -40, 38, 44, 52, 44, 18, 35}},
            yaw = {switch = {-60, 60, 0, 38, -36, -92, -154, 164, -24, -125, -36, 131, 126, -55, 55, 172, 124, -135, 175, -40, -164, 32, 46, -77, 141, -78, 55, -16, -59, 90, -35, -88, -42, -65, -118, 28}, jitter = {128, -169, 123, 133, 58, 91, -107, 78, -41, 5, -124, 155, 120, 125, -93, 125, -133, 101, 145, -7, 75, 53, 49, -26, -104, 180, 129, 54, 31, 170, -109, 91, 109, 124, 163, -11}, spin = {104, 67, -115, -73, -149, -87, -120, -8, -118, 135, -152, 119, 114, -56, 180, 18, -89, -24, 55, 26, -47, 14, 52, 25, -48, 17, -158, 124, 121, -171, 178, -151, -101, -48, 23, -50}, three = {-90, 0, 90, 22, -55, 156, -73, -34, -135, -96, 121, 143, 108, 124, 92, -89, -45, -149}},
            ticks = {29, 22, 5, 16, 21, 14, 21, 25, 10, 11, 29, 27, 20, 6, 16, 3, 23, 15, 2, 25, 28, 24, 26, 29, 22, 10, 29, 6, 6, 6, 21, 20}, confidence = {27, 52, 73, 58, 27, 12, 61, 54, 47, 32, 33, 90, 75, 60, 49, 82, 15, 80, 25, 90, 15, 92, 77, 70}, route = {8, 5, 2, 7, 8, 1, 6, 3, 8, 9, 10, 11, 4, 1, 2, 11, 4, 9, 2, 3},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Safe Head", seed = 11777,
            pitch = {switch = {-89, 0, 89, -1, 29, 76, 40, -27, -73, 70, 73, -66, 70, 5, -23, 38, 60, 64, -59, 10, -52, -26, -4, 16, 66, 72, -16, -40}, jitter = {26, -21, -61, 20, -85, -42, -2, 72, -36, 27, -9, 37, 88, -42, -48, -35, 89, 49, 29, 19, 80, 34, 83, 66, -38, -49, 35, -17}, spin = {77, -22, -17, 41, -20, -44, -44, 55, 1, 47, -28, 77, -73, -89, -73, 8, -61, 34, 1, -88, 33, -85, -9, 0, 37, 9, 86, 6}},
            yaw = {switch = {-60, 60, 0, -180, 114, -177, 107, -175, 103, -58, -58, 86, 172, -50, 45, -71, 98, 117, 160, -97, -108, -105, -158, 83, -101, -154, -5, -174, -180, -64, 85, 45, 111, -126, -3, 134}, jitter = {73, -145, -57, -85, -153, 6, 154, 100, 86, 72, -146, 110, 166, 130, -43, -178, -159, -8, 70, -64, 71, -84, -155, 134, 15, 44, 69, -44, -90, -44, 11, -137, -39, 63, -83, 95}, spin = {49, 91, 66, 10, 1, -172, 141, 74, 9, -159, -174, 74, 160, -51, -131, 136, -115, -133, 40, -91, -51, -123, -152, -116, 131, -59, 143, 26, 60, 36, -63, 42, 112, -109, 138, 56}, three = {-90, 0, 90, 165, 95, 71, -173, -12, -8, -29, 99, 98, 154, 129, 82, 29, -71, 163}},
            ticks = {15, 22, 12, 18, 20, 18, 17, 14, 9, 21, 8, 5, 9, 30, 2, 26, 13, 19, 28, 3, 3, 14, 15, 13, 17, 18, 30, 18, 20, 14, 25, 6}, confidence = {28, 41, 90, 67, 80, 57, 18, 27, 84, 33, 2, 91, 44, 73, 46, 35, 16, 93, 18, 31, 12, 9, 70, 51}, route = {9, 6, 3, 12, 5, 6, 3, 4, 5, 2, 7, 8, 9, 2, 7, 4, 1, 2, 3, 4},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Safe Head", seed = 11890,
            pitch = {switch = {-89, 0, 89, -21, -84, -20, 47, 23, 4, -85, 46, 23, -21, -82, -51, -78, 79, -23, -58, -62, 53, -71, 12, 88, 51, 37, 52, 47}, jitter = {-54, 46, 78, 0, -19, 41, 5, 6, 41, 51, -36, -53, -3, 50, -76, -35, -71, -38, -86, 10, 6, -11, -80, 22, -53, -21, 40, -46}, spin = {-3, -71, -57, 21, 46, 39, -37, -74, 78, 8, 61, -13, -48, 3, 15, 71, -42, -53, 65, 82, -41, 49, 7, 72, -41, 37, -88, -23}},
            yaw = {switch = {-60, 60, 0, -37, -97, 39, 7, -93, -131, 9, -80, 101, -143, 15, 95, 47, 132, 68, 145, -154, -112, 179, -61, -118, 78, 71, -125, 89, 60, 143, -96, 178, -37, 114, 112, -121}, jitter = {18, -121, 124, 58, -3, -79, 54, -179, 153, 139, -168, 65, -149, 135, 7, -60, 176, -57, 55, 180, 127, 140, -58, -7, 134, -32, -51, 159, 150, 163, -170, -4, 114, -58, 32, -160}, spin = {-6, 115, -114, 153, 151, 104, 41, 96, 136, -92, 105, 89, -155, -46, -141, -167, -141, 179, 25, -148, 5, 101, 5, 44, -111, 166, 23, -72, -61, -118, 117, 175, -96, 131, -108, 162}, three = {-90, 0, 90, -113, -116, -14, 88, 70, 119, 38, 77, 53, -161, 134, 132, 147, -97, 54}},
            ticks = {30, 22, 19, 20, 19, 22, 13, 24, 8, 2, 16, 12, 27, 25, 17, 20, 3, 15, 17, 10, 7, 4, 4, 18, 4, 5, 10, 22, 5, 14, 21, 29}, confidence = {29, 30, 7, 76, 33, 2, 75, 52, 21, 34, 19, 44, 65, 86, 95, 36, 69, 58, 11, 24, 61, 26, 63, 32}, route = {10, 7, 4, 5, 2, 11, 4, 1, 2, 3, 8, 5, 6, 3, 8, 1, 10, 7, 4, 1},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Safe Head", seed = 12003,
            pitch = {switch = {-89, 0, 89, -41, -18, 63, 54, -43, 81, -61, 19, -4, 4, 10, -79, -15, -81, 69, 6, -71, -21, 63, 28, 44, -27, 65, 57, 18}, jitter = {45, -66, -25, -20, 47, -55, 12, 56, -61, 75, -63, 36, 22, -37, 12, 28, -52, -62, -22, 1, 48, -56, -64, -85, 48, -56, -71, 41}, spin = {-83, -4, 19, 1, -67, -57, -30, 39, -24, 32, 34, -40, 40, -84, -13, 71, -23, -77, -50, 73, 1, 67, 23, -35, -56, 2, -20, -52}},
            yaw = {switch = {-60, 60, 0, 106, 53, -46, -93, -71, -64, 76, -102, 56, -37, 20, 145, 165, 106, -41, 70, 90, -56, 42, 96, 102, -164, -5, 176, -9, -61, -11, 24, -50, 176, -7, -134, 45}, jitter = {-37, -37, -116, -160, 147, -164, -46, -157, -81, -155, 171, 20, -103, -161, -3, 58, 150, -166, 40, 123, -178, 3, 99, 153, -48, -168, -111, 61, 29, 9, -50, 129, -34, -179, 147, 6}, spin = {-61, 139, 7, -65, -60, 19, -59, 178, -98, -25, 83, 44, -109, -41, -91, -49, -167, 70, 10, 156, 61, -36, 102, -97, 68, 90, -37, -170, 179, 29, -124, -53, 117, 10, 7, -33}, three = {-90, 0, 90, 30, 34, -159, -12, 92, -115, 105, -5, 8, -115, 139, -179, -156, -123, -55}},
            ticks = {8, 22, 18, 14, 18, 26, 9, 13, 7, 12, 24, 27, 16, 20, 24, 14, 30, 19, 14, 9, 3, 23, 22, 23, 28, 21, 19, 5, 19, 22, 25, 15}, confidence = {30, 67, 76, 85, 86, 47, 32, 25, 58, 35, 36, 97, 86, 99, 92, 37, 22, 71, 4, 65, 58, 43, 56, 61}, route = {3, 8, 9, 10, 11, 4, 1, 2, 11, 4, 5, 10, 3, 4, 9, 6, 7, 8, 5, 10},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Safe Head", seed = 12116,
            pitch = {switch = {-89, 0, 89, 55, 48, -33, 61, 7, -21, -37, -71, 85, 29, -77, 9, 48, -62, 45, 70, -80, 21, 18, 44, -63, -42, 30, -54, -11}, jitter = {81, 1, -65, -40, -66, 28, 19, -10, 16, -80, 89, -54, 47, 55, -16, -88, -33, 30, 42, -8, -26, -38, -48, -13, 33, -28, -3, 12}, spin = {16, 63, -21, -19, -1, 26, -23, 89, -10, 56, 7, 49, 65, 8, -41, -45, -4, 15, -49, 1, -73, 22, 39, -79, 45, 30, 48, 35}},
            yaw = {switch = {-60, 60, 0, -112, -158, -131, 168, 11, 63, 83, 177, 11, 9, 25, 135, -138, 80, -150, 55, 33, 0, -95, -108, -99, 15, -141, 116, -107, 179, 136, -157, 83, 28, -68, -19, 151}, jitter = {-92, -13, 65, -17, -64, 112, -146, -75, 46, -88, 149, 35, 3, -156, 47, 176, 124, 146, 25, 66, 179, -134, -105, 12, 71, 117, 130, -37, -32, -145, 130, -99, 179, 121, -99, 112}, spin = {-176, 163, -173, 78, 30, -66, -159, -161, 29, 42, 61, -1, -3, 24, -41, 69, 168, 21, -5, 99, 57, -173, -102, 63, -174, -46, -157, 33, 58, -125, 56, 80, -31, -111, 122, 73}, three = {-90, 0, 90, 173, -177, 117, -112, 174, 12, 172, -27, 23, -69, 144, 172, -38, -149, -104}},
            ticks = {23, 22, 25, 16, 17, 30, 5, 23, 6, 22, 3, 5, 5, 15, 10, 29, 20, 15, 11, 16, 7, 13, 3, 7, 15, 29, 20, 17, 4, 30, 21, 30}, confidence = {31, 56, 93, 46, 39, 92, 89, 50, 95, 36, 53, 50, 7, 12, 41, 38, 75, 36, 97, 6, 55, 60, 49, 42}, route = {4, 9, 10, 3, 8, 1, 10, 11, 8, 5, 2, 7, 12, 5, 2, 11, 4, 1, 10, 7},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Safe Head", seed = 12229,
            pitch = {switch = {-89, 0, 89, 35, -65, 50, 68, -59, 56, -13, 81, -5, 54, 15, -19, 48, -43, -42, -45, -89, -53, 36, 60, 9, 59, 58, -49, 76}, jitter = {1, -48, 11, 56, 0, -68, 26, 40, 30, -56, 62, -81, 72, -32, 72, -25, -14, -57, 43, -80, 79, -83, -32, -57, -45, -63, 2, -17}, spin = {-64, -49, 55, -39, 65, -70, -16, 23, 67, 80, -20, -41, -89, -79, 47, 18, 78, -9, 15, -8, 32, -23, 55, -7, 30, 58, 53, 6}},
            yaw = {switch = {-60, 60, 0, 31, -8, 145, 68, 33, -171, 150, 155, 26, 55, 30, -176, -20, 54, 162, 40, -24, -4, 129, 49, 121, 134, 144, -4, 96, 58, -18, -37, -145, -180, 172, 96, -104}, jitter = {-147, 11, -175, 126, 86, 27, 55, -53, 173, -81, 67, -10, 49, -151, 37, -127, 98, 37, 10, 9, -126, 90, 52, 172, -111, -19, 70, -135, -153, 2, -111, 34, 31, 0, 16, -143}, spin = {130, -174, -52, -140, 180, -151, 102, -79, 156, 109, 39, -46, 43, 29, -51, -174, 142, -88, -80, -18, 113, 51, 55, -138, 5, -122, 144, -65, -63, 82, 176, -148, -179, -172, -124, 179}, three = {-90, 0, 90, -45, -27, 32, 149, -165, 139, -122, -49, -22, 37, -152, -139, 80, -175, 148}},
            ticks = {9, 22, 24, 18, 16, 5, 30, 12, 5, 3, 3, 12, 23, 10, 17, 23, 10, 11, 8, 23, 11, 3, 21, 12, 10, 16, 29, 29, 18, 9, 25, 16}, confidence = {32, 45, 62, 55, 92, 37, 46, 23, 32, 37, 70, 51, 28, 25, 38, 91, 28, 49, 42, 47, 4, 77, 94, 71}, route = {5, 10, 3, 8, 5, 6, 7, 12, 9, 6, 11, 4, 9, 6, 3, 4, 1, 2, 11, 8},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Safe Head", seed = 12342,
            pitch = {switch = {-89, 0, 89, 15, 1, -46, 75, -9, 70, 11, 54, 84, 79, -72, 69, -68, -24, -66, 19, 18, 52, -9, 76, -35, 44, 23, 19, 47}, jitter = {-79, 19, -29, 36, 66, 15, 33, -26, -72, -32, -28, 8, -82, 60, 44, -25, 5, -81, -72, -89, -58, 51, -16, 15, -60, -35, 70, 70}, spin = {35, 18, 15, 57, -48, 13, -9, 73, -35, -75, -47, 48, -64, 13, 19, 81, -82, 83, 79, -17, 74, -68, 71, -51, -48, 23, -58, -23}},
            yaw = {switch = {-60, 60, 0, 174, 142, 60, -32, 115, -44, -144, 133, -19, 101, 35, 175, 98, 28, 53, 25, -81, 52, -8, -155, -80, -48, 8, -64, -2, -63, -172, 143, -12, 33, 51, -150, 2}, jitter = {159, 35, 6, -92, -125, -58, -45, 29, -61, -14, 45, -55, 95, -146, 87, -9, 72, -72, -65, -108, -70, -47, -152, -29, 8, -95, 10, 68, 87, -152, 69, 167, -177, -121, 131, -37}, spin = {75, -90, 129, 3, -31, 125, 2, -57, -78, 176, 17, -31, 89, 34, -1, -116, 116, 164, -95, -75, 169, -86, -149, 82, 124, 103, 84, -163, 177, -72, -5, -15, -26, 68, -9, -76}, three = {-90, 0, 90, 98, 123, -53, 49, -83, -95, -55, -71, -67, 83, -147, -149, -163, -141, 99}},
            ticks = {24, 30, 2, 20, 15, 9, 26, 22, 4, 13, 11, 27, 20, 13, 3, 17, 29, 15, 26, 30, 7, 22, 10, 25, 26, 24, 30, 4, 3, 9, 21, 2}, confidence = {33, 34, 79, 64, 45, 82, 3, 48, 21, 38, 39, 4, 97, 38, 35, 92, 81, 14, 35, 40, 1, 94, 87, 52}, route = {6, 7, 4, 5, 2, 11, 4, 9, 6, 7, 8, 1, 6, 7, 8, 1, 10, 7, 12, 5},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Safe Head", seed = 12455,
            pitch = {switch = {-89, 0, 89, -5, 67, 37, 82, -75, -32, 35, 27, 57, -12, 20, 41, -5, -5, 26, 20, 9, -85, -54, 29, 37, -34, 51, 87, 18}, jitter = {20, 86, 47, 16, -47, -81, 40, 24, 5, -8, -55, -82, -57, -27, 16, 38, 87, 11, -8, 81, 47, 6, 0, 87, 41, -70, 75, 41}, spin = {-45, 85, -88, 37, 18, -83, -2, 7, 42, -51, 42, 21, -39, -74, -72, 81, -63, -4, -36, -26, 0, 66, 87, 21, -63, 51, -53, 64}},
            yaw = {switch = {-60, 60, 0, -104, -69, -25, -132, 137, 83, -77, 111, -64, 147, 40, -136, 156, 2, 4, -50, 163, 108, -145, 2, 80, 71, -68, 177, -100, -124, 35, -98, -180, -115, -70, -35, 108}, jitter = {104, 59, 127, 51, 25, -143, -145, 51, 66, 53, 23, -100, 141, -141, 137, 109, 46, -121, -80, -165, -14, 177, 5, -170, -174, 130, -110, -30, -34, 55, -172, -61, 36, 119, -115, 69}, spin = {20, -66, -111, 146, 119, 40, -98, 25, 49, -178, -65, -76, 135, 39, -11, 2, 90, 115, -110, -132, 165, 138, 8, -119, -58, 27, -36, 40, 56, 75, 115, 118, -174, -53, 106, 30}, three = {-90, 0, 90, -120, -88, -138, -51, -61, 32, 12, -93, -112, 129, -142, -99, -105, -167, -10}},
            ticks = {10, 30, 30, 22, 14, 13, 22, 11, 3, 23, 19, 5, 9, 8, 18, 11, 19, 11, 23, 29, 11, 12, 28, 30, 21, 11, 10, 16, 17, 17, 25, 17}, confidence = {34, 23, 48, 73, 98, 27, 60, 21, 58, 39, 56, 57, 18, 51, 84, 93, 34, 79, 28, 81, 98, 11, 80, 33}, route = {7, 8, 9, 10, 11, 4, 1, 10, 3, 8, 5, 6, 11, 8, 9, 6, 7, 8, 1, 2},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Safe Head", seed = 12568,
            pitch = {switch = {-89, 0, 89, -25, -46, -59, 89, -25, 45, 59, 0, -33, 13, -67, 13, -5, 14, 2, 84, 0, 20, 80, 45, -70, -49, 16, -87, -11}, jitter = {-60, -26, 7, -4, 19, 2, 47, -42, 82, 16, -82, 7, 31, 65, -75, -78, -73, -13, 56, 72, -27, -39, -47, 43, 26, -42, -36, 12}, spin = {54, 36, 51, 17, 84, 0, 5, 57, -60, -27, 15, -69, 49, 18, 79, -35, -44, -28, 28, 81, -74, 21, -76, -86, 38, 16, 15, 35}},
            yaw = {switch = {-60, 60, 0, 39, 81, -110, 129, 159, -151, -10, 89, -109, -168, 45, -86, -87, -24, -105, -65, 106, 104, 79, 159, -61, -111, -144, 117, 163, 116, -179, 82, -47, 98, -131, 140, -147}, jitter = {49, 143, -53, 134, 175, 133, 116, 133, -168, 120, 1, -85, -174, -136, 127, 167, 20, 131, -95, 139, -18, 40, 162, -10, -55, 54, -170, -128, -155, -99, 8, 132, -112, 58, 0, 175}, spin = {-35, -42, 70, -72, -92, -45, 163, 47, 176, -111, -87, -121, -180, 44, 39, 120, 124, 6, -125, 172, -140, 1, 165, 41, 61, -109, -96, -58, -65, -79, -66, -110, 39, -114, -80, 136}, three = {-90, 0, 90, 23, 62, 138, -151, 21, 159, 19, -175, -97, 175, -137, -49, 13, 168, -119}},
            ticks = {25, 30, 8, 24, 13, 17, 18, 21, 23, 4, 27, 12, 27, 3, 25, 26, 9, 15, 20, 7, 15, 2, 17, 6, 8, 19, 19, 28, 2, 25, 21, 3}, confidence = {35, 12, 65, 82, 51, 72, 17, 46, 95, 40, 73, 10, 39, 12, 81, 46, 87, 92, 21, 22, 47, 76, 73, 62}, route = {8, 9, 10, 3, 8, 9, 10, 7, 12, 9, 6, 3, 8, 9, 10, 11, 4, 1, 6, 11},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Safe Head", seed = 12681,
            pitch = {switch = {-89, 0, 89, -45, 20, 24, -83, 88, -57, 83, 89, 56, 38, 25, -78, 58, -83, -85, -31, -9, -54, 35, 61, 65, 52, 44, -19, 76}, jitter = {39, 41, -33, -24, 85, 85, 54, 8, -20, 40, 70, -20, 56, -22, 76, -78, -54, 79, -59, 0, 78, -84, -31, -64, -52, -77, 32, -17}, spin = {-26, -76, 11, -3, -29, 83, 12, -9, 17, -3, -12, 20, 74, -69, -12, 28, -25, 64, 29, 72, -32, -24, 56, 49, 23, 44, 83, 6}},
            yaw = {switch = {-60, 60, 0, -179, -130, 166, 29, -120, -24, 57, 7, -94, -62, 50, -96, 31, -50, 147, -80, 49, 160, -58, -105, 99, 8, 81, 57, 5, -5, 28, -159, 86, -110, 109, -106, -41}, jitter = {-6, 167, 128, -84, -36, 48, 16, 155, -41, -174, -21, -130, -68, -131, 177, -76, -6, 82, -110, 82, 38, -97, -42, 150, 124, -82, 71, 135, 85, 108, 128, -96, 41, -63, 115, -80}, spin = {-90, -18, -110, 11, 58, -130, 63, 129, -58, -44, -109, -166, -134, 49, 29, 178, 98, -43, 161, 55, -84, -136, -39, -100, -121, 176, 145, -156, 175, 128, 114, 83, -109, 126, 35, -119}, three = {-90, 0, 90, 166, -149, 53, 110, 43, -135, 86, 164, -142, -140, -132, -59, 131, 142, -168}},
            ticks = {11, 30, 15, 26, 12, 21, 14, 2, 22, 14, 6, 19, 16, 27, 11, 20, 28, 11, 17, 14, 11, 29, 6, 19, 3, 6, 20, 3, 16, 4, 25, 18}, confidence = {36, 49, 82, 91, 4, 17, 74, 19, 32, 41, 90, 11, 60, 25, 30, 47, 40, 57, 66, 63, 44, 93, 66, 43}, route = {9, 10, 3, 8, 5, 2, 7, 8, 9, 10, 3, 12, 5, 6, 3, 8, 9, 6, 7, 12},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Safe Head", seed = 12794,
            pitch = {switch = {-89, 0, 89, -65, 86, -72, -76, -41, 20, -72, 62, -34, 63, -62, 73, -58, -64, 7, 33, -81, -12, -10, 77, -42, 37, 9, -14, 47}, jitter = {-41, -71, 43, -44, -28, -11, 61, -58, 57, 64, 43, 69, 81, 70, -15, -15, -35, 55, -58, -9, -59, 50, -15, 71, 49, -49, 37, 70}, spin = {73, -9, 87, -23, 37, -13, 19, 41, -85, 21, -39, -70, -80, 23, -40, 28, -6, 40, -86, 63, 73, -69, 72, -58, -55, 9, 88, -23}},
            yaw = {switch = {-60, 60, 0, -36, 20, 81, -71, -98, 103, 124, -15, -139, -16, 55, -46, 149, -76, 98, -95, -8, -145, 166, 52, -102, -174, 5, -63, -93, -126, -126, 21, -142, 103, -12, 9, 65}, jitter = {-61, -170, -112, 59, 114, -37, -84, -124, 86, -107, -103, -175, -22, -126, 167, 42, 28, -27, 176, -35, 94, 127, 55, 9, -118, -158, 11, -23, -36, -106, -53, 37, -107, 177, -131, 26}, spin = {-145, 6, 11, 154, -153, 146, -37, 151, 9, 23, -131, -151, -28, 54, 79, -65, 72, -152, 146, -2, -88, 88, 58, 60, -2, 40, 85, 107, 54, -26, -127, -145, 44, 5, 150, -13}, three = {-90, 0, 90, -112, 1, -32, 10, 125, -8, 153, 142, 174, -34, -127, -9, -172, 116, 84}},
            ticks = {26, 30, 14, 28, 11, 25, 10, 20, 21, 16, 6, 5, 5, 22, 18, 14, 18, 7, 14, 21, 15, 19, 24, 24, 19, 14, 29, 15, 30, 12, 21, 12}, confidence = {89, 38, 51, 100, 57, 62, 31, 44, 69, 42, 7, 64, 81, 38, 27, 48, 93, 70, 59, 56, 41, 10, 59, 24}, route = {10, 11, 4, 1, 2, 7, 4, 5, 6, 11, 12, 9, 2, 7, 4, 1, 6, 7, 8, 9},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Safe Head", seed = 12907,
            pitch = {switch = {-89, 0, 89, 31, -27, 11, -69, 72, -82, 68, 35, -61, 88, 30, -18, 5, -45, -17, 34, 89, -86, -55, -86, -86, -41, 37, 54, 18}, jitter = {58, 59, 3, -64, 38, 9, 68, -8, -45, 88, -47, -21, -73, -17, -43, 48, -16, -32, 6, -18, 46, 5, 1, -36, 34, -84, -74, 41}, spin = {-7, 58, 47, -43, -76, 70, 26, -25, -8, 45, -66, 82, -55, -64, -68, -88, 13, -47, -22, 54, -1, 65, 88, 14, -70, 37, -23, 64}},
            yaw = {switch = {-60, 60, 0, 107, 170, -4, -171, -16, -131, -170, -37, 177, 30, 60, -56, -154, -102, -11, -110, -125, -149, 29, -152, 118, -55, -131, -123, 170, 114, 81, 141, -9, -45, -73, 124, -130}, jitter = {-176, -146, 69, -159, -97, -122, 177, -102, 153, -40, -125, -160, 24, -121, -144, 160, 2, -136, 161, -92, 90, -10, -149, 169, 61, 127, -49, -121, -157, 101, 67, 170, 106, 116, -16, -169}, spin = {161, 90, -169, -64, -3, 61, -137, -128, 136, 90, -153, 165, 18, 59, 129, 53, 46, 160, 131, -59, -32, -49, -146, -81, 117, -36, 25, -51, -67, -180, 53, -12, -104, -116, -96, 153}, three = {-90, 0, 90, 31, 151, -117, -90, 147, 119, -141, 120, 129, 12, -122, -19, -54, 90, 35}},
            ticks = {12, 30, 21, 22, 10, 29, 6, 30, 20, 26, 14, 12, 2, 17, 4, 29, 8, 11, 3, 20, 19, 9, 5, 29, 14, 30, 30, 27, 15, 12, 25, 27}, confidence = {90, 27, 68, 9, 10, 7, 88, 17, 6, 95, 76, 17, 50, 51, 24, 49, 94, 35, 52, 97, 38, 27, 52, 53}, route = {11, 12, 5, 6, 11, 12, 1, 6, 3, 12, 9, 2, 11, 8, 9, 6, 3, 12, 9, 6},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Safe Head", seed = 13020,
            pitch = {switch = {-89, 0, 89, 11, 39, -85, -62, -57, -5, -87, 8, 28, -3, -57, -46, 5, -26, 75, -81, 80, 19, 79, -70, -14, -56, 2, -57, -74}, jitter = {-22, -53, 79, 32, -75, -87, 75, -74, 32, 49, -74, 68, -48, 75, -71, -68, 3, 60, 70, -27, -28, -40, 17, 36, -44, -56, -69, 12}, spin = {29, -54, -56, -63, -10, -26, 33, 25, 69, 69, 23, -8, -30, 28, 20, -25, 32, -71, 42, -18, 41, 20, -75, -30, 31, 2, -18, 35}},
            yaw = {switch = {-60, 60, 0, -111, -41, -89, 90, 6, -64, -103, -59, 132, 76, 65, -6, -36, -68, -60, 176, 179, -93, -108, 5, -83, 124, 154, 118, 12, -7, -73, -40, 124, 168, 167, -122, -24}, jitter = {130, -122, -171, -16, 53, 154, 77, -20, -81, 27, -147, 156, 70, -116, -94, -143, -24, 176, 146, -149, 146, -147, 8, 28, 180, -9, -169, 142, 83, -53, -114, -58, -42, -5, 99, -63}, spin = {106, 114, -48, 79, 147, -24, 124, -106, -98, 157, 126, 120, 64, 64, 119, 171, 20, 51, 116, -116, 24, -126, 11, 79, -65, -112, -95, -149, 173, -33, 173, 121, 109, -177, 19, -102}, three = {-90, 0, 90, 174, -60, 159, 171, -132, -115, -74, 98, 144, 58, -117, 31, 64, 64, -74}},
            ticks = {27, 9, 20, 24, 9, 4, 2, 19, 19, 7, 22, 19, 20, 12, 19, 23, 27, 7, 29, 27, 15, 28, 23, 13, 30, 9, 10, 10, 29, 20, 21, 13}, confidence = {91, 16, 37, 70, 63, 52, 45, 42, 43, 96, 93, 18, 71, 64, 73, 2, 47, 100, 45, 38, 87, 44, 97, 34}, route = {12, 9, 10, 11, 8, 5, 10, 3, 12, 1, 6, 11, 4, 9, 10, 11, 12, 1, 2, 3},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Safe Head", seed = 13133,
            pitch = {switch = {-89, 0, 89, -9, -74, -2, -55, 56, 72, -63, -19, -62, 22, 35, -74, 68, -7, 51, -17, 71, 61, 34, -54, 58, 45, 30, -52, 76}, jitter = {77, 14, 39, 12, -9, -4, 82, -24, -70, 73, 78, 41, 40, -12, 17, -68, 22, 36, -45, 80, 14, -85, 33, -8, -59, 88, -1, -80}, spin = {-51, 13, 83, 33, 56, 57, 40, -41, -33, 30, -4, 81, 58, -59, -8, 38, 51, 21, 43, -27, -33, -25, -59, 42, 16, 30, 50, 6}},
            yaw = {switch = {-60, 60, 0, 32, 109, -174, -10, 88, 63, -36, -81, 147, 122, 70, 44, 82, -94, -169, 161, 122, -37, 116, 162, 137, -118, 18, 58, -86, -128, 74, 80, -104, -40, 46, -7, 82}, jitter = {75, -98, 10, 127, -158, 9, -23, 2, 46, 94, -169, 111, 116, -111, -104, -25, -50, 67, 131, 155, -159, 137, 165, -173, -2, -85, 132, -16, -38, 154, 6, 75, 111, -126, -147, 43}, spin = {51, 138, 133, -139, -64, -109, 24, -24, 29, -137, 104, 75, 110, 69, 169, -132, -6, -58, 41, 128, 20, 98, 168, -122, 54, 113, -155, 114, 52, 174, -8, -107, -39, 63, 134, 4}, three = {-90, 0, 90, -44, 90, 74, 71, -110, 12, -7, 16, 99, 104, -112, 21, -179, 38, -123}},
            ticks = {13, 9, 27, 26, 8, 8, 27, 29, 18, 17, 30, 26, 9, 7, 26, 17, 25, 11, 26, 5, 19, 18, 12, 18, 25, 25, 19, 14, 14, 28, 25, 28}, confidence = {92, 5, 54, 79, 16, 97, 54, 15, 80, 97, 10, 71, 92, 77, 70, 3, 100, 13, 38, 79, 84, 61, 90, 63}, route = {1, 10, 11, 8, 5, 10, 7, 4, 9, 6, 7, 8, 1, 10, 3, 8, 9, 6, 3, 4},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Safe Head", seed = 13246,
            pitch = {switch = {-89, 0, 89, -29, -8, 81, -48, -73, -30, -39, -46, -89, 47, -52, 14, -48, 12, -36, 47, -1, -13, -11, -38, 14, 30, 58, 16, 47}, jitter = {-3, 81, -64, -8, 57, 79, 89, 89, 7, -82, 51, -49, 65, 80, -11, -5, 41, -51, -44, 71, -60, 49, 49, 64, 42, -63, 67, 70}, spin = {48, -36, -20, 13, -57, -39, 47, 9, -19, 54, -31, -9, 83, 33, 80, 38, -46, -66, -72, -36, 72, -70, -43, -2, -62, -5, -61, -23}},
            yaw = {switch = {-60, 60, 0, 115, -102, 102, -110, 110, -171, 31, -163, 102, -133, 75, 34, -161, -120, 83, 146, 65, 19, 39, -42, -64, 61, -58, -2, 177, 112, -80, -101, 29, 173, -75, 108, -173}, jitter = {20, -14, 131, -91, -8, -76, -123, 84, 173, 161, 170, 66, -139, -106, -54, 93, -76, 18, 116, 38, -163, 0, -39, -13, 117, 140, 12, -114, -159, -60, -175, -153, -37, 114, -32, 149}, spin = {-4, 162, -107, 4, 86, 167, -76, -2, 156, -70, 82, 90, 156, 74, 159, -14, -32, -107, 26, 71, 76, -39, -36, 98, -128, 37, 86, -44, -69, 20, 112, 26, 114, -58, -112, 110}, three = {-90, 0, 90, 99, 180, -11, -29, -28, 139, 60, -6, 54, 150, -107, 71, -121, 12, 129}},
            ticks = {28, 9, 26, 28, 7, 4, 23, 18, 17, 27, 9, 12, 27, 2, 12, 11, 15, 7, 23, 12, 23, 8, 30, 2, 12, 4, 20, 26, 28, 7, 21, 14}, confidence = {93, 94, 23, 88, 69, 42, 11, 40, 17, 98, 27, 24, 13, 90, 19, 4, 53, 78, 83, 72, 81, 78, 83, 44}, route = {2, 11, 4, 1, 2, 3, 4, 1, 6, 7, 4, 5, 10, 11, 4, 1, 6, 11, 4, 1},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Safe Head", seed = 13359,
            pitch = {switch = {-89, 0, 89, -49, 58, -15, -41, 40, 47, -15, 43, 0, 72, -76, -14, 15, 31, 56, -68, -10, -87, -56, -85, 86, -48, 23, 21, 18}, jitter = {-83, -31, 75, -28, -56, -17, -83, -40, 21, -58, 24, 40, -89, -7, 77, 58, 60, -75, 20, 62, 45, 4, 2, 20, 27, 81, 72, 41}, spin = {-32, 31, -60, -7, 9, 44, 54, -57, 58, 78, -58, -36, -71, -54, 52, -78, -27, 89, -8, -45, -65, -52, -27, 70, -77, 23, -56, 64}},
            yaw = {switch = {-60, 60, 0, -103, 48, 17, 151, -169, -44, 38, 176, 57, -87, 80, 84, -103, -146, 34, 131, -52, 15, -98, 115, 96, 180, 167, -122, 79, -9, 127, 19, -139, 25, -136, -138, -67}, jitter = {-35, 10, -49, -8, 142, -161, 138, 106, -61, -133, 88, 81, -93, -101, -64, -150, -102, -91, 41, -19, -107, -137, 118, -154, -65, 64, -48, 149, 81, 147, -55, -20, 176, 53, 83, -106}, spin = {-59, -175, 74, 147, -125, 82, -176, 80, -78, -3, 60, 45, -99, 79, -152, 104, -58, 145, 11, 14, 132, -176, 121, -103, -9, -99, 26, -142, 171, -134, -69, 159, -34, -119, 3, -145}, three = {-90, 0, 90, -119, -31, -96, -129, -6, -95, 127, -28, 9, -105, -102, 121, -3, -14, 20}},
            ticks = {14, 9, 4, 30, 6, 8, 19, 28, 16, 8, 9, 19, 16, 26, 19, 26, 5, 11, 12, 11, 19, 27, 19, 7, 7, 20, 29, 9, 13, 7, 25, 29}, confidence = {94, 31, 40, 97, 22, 87, 68, 13, 54, 99, 44, 77, 34, 3, 16, 5, 6, 91, 76, 13, 30, 95, 76, 25}, route = {3, 12, 5, 6, 11, 8, 1, 2, 7, 8, 1, 10, 7, 12, 5, 6, 3, 12, 5, 10},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Safe Head", seed = 13472,
            pitch = {switch = {-89, 0, 89, -69, 61, 68, -34, -89, 61, 9, 16, 89, -82, 16, 74, 15, 50, 32, -67, -19, 18, 78, -69, 42, -63, 51, 89, -74}, jitter = {16, 36, -28, -48, 10, 66, -76, 73, -81, -34, -66, 13, -64, -31, 49, -58, 79, 17, 84, 53, 87, 22, 18, -87, -51, -70, -39, 12}, spin = {67, -81, 16, -27, 75, -52, 61, -7, -44, -77, -85, 53, -46, 38, 24, -15, -8, 2, 56, 62, 40, 82, -74, -37, 24, -12, 12, 35}},
            yaw = {switch = {-60, 60, 0, 40, -163, -68, -9, -147, 83, 105, 154, 12, -41, 85, 74, 15, -172, -75, 56, -109, 71, 126, -149, -45, -2, 91, 179, -79, -130, -27, -162, -6, 178, 104, -23, 39}, jitter = {-90, 34, 72, 135, -69, 115, 38, -173, 66, -126, 66, 36, -47, -96, -14, -92, -128, 161, 26, -76, -51, 87, -86, 6, 54, -72, -108, 51, -40, -7, 125, 173, 28, -68, -103, 0}, spin = {-114, -151, -166, -131, 25, -3, 85, 102, 49, 64, 38, 0, -53, 84, -102, -139, -84, 96, -4, -43, -173, 48, -83, 117, 170, -175, -34, 121, 50, 13, 51, -69, 179, 121, 118, -39}, three = {-90, 0, 90, 24, 119, 180, 132, 76, 32, -167, -50, 24, -59, -97, 111, 115, 20, -29}},
            ticks = {29, 9, 3, 3, 5, 12, 15, 17, 15, 18, 17, 26, 13, 21, 5, 20, 24, 7, 9, 18, 23, 17, 8, 12, 23, 28, 30, 13, 27, 15, 21, 15}, confidence = {95, 20, 9, 6, 75, 32, 25, 38, 43, 100, 13, 78, 55, 16, 13, 58, 59, 56, 69, 54, 27, 12, 69, 54}, route = {4, 1, 10, 11, 8, 1, 10, 11, 4, 9, 10, 7, 4, 1, 10, 11, 12, 5, 6, 7},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Safe Head", seed = 13585,
            pitch = {switch = {-89, 0, 89, -89, -52, -28, -27, 24, -41, 33, -11, -1, 6, -71, 46, 78, 69, -55, -3, 88, 60, 33, -53, -65, 38, 16, -22, 76}, jitter = {-64, -13, -68, -68, 76, -30, -69, -56, -4, -10, 86, -77, -39, 61, 21, -58, -18, -70, -31, -19, 13, -23, 34, -15, -66, -42, 29, -80}, spin = {-13, -14, -24, -47, -38, 31, 68, -73, 33, -53, 4, -37, -21, 14, -67, 48, 11, -22, 57, 53, -34, 37, -58, -81, 9, 16, 17, 6}},
            yaw = {switch = {-60, 60, 0, -178, -13, -153, -109, -65, -151, 172, 132, 27, 5, 90, 124, 133, 163, -124, 41, -166, 127, -11, 8, 115, 117, -45, 59, -177, 110, 120, -42, 127, 30, -17, 92, 145}, jitter = {-145, 58, -108, -83, 81, 30, -62, -151, -168, -59, 44, -9, -1, -91, 36, 26, -154, 112, 11, -133, -55, -50, 11, -135, -128, -148, 133, -107, -161, -161, -56, -55, -180, 172, 12, 106}, spin = {-169, -67, 15, 12, 175, -88, -15, -177, 176, 131, -44, 15, -7, 89, -112, -81, -110, -13, -19, -160, -177, -89, 14, -84, -72, 50, -154, 23, -71, -141, -130, 124, 31, 0, -128, 67}, three = {-90, 0, 90, 167, -92, 95, 32, 98, 159, -100, -72, -21, -13, -92, 161, -128, -6, -138}},
            ticks = {15, 17, 10, 5, 4, 16, 11, 27, 6, 28, 25, 4, 2, 16, 20, 14, 14, 3, 6, 25, 27, 7, 26, 25, 18, 15, 10, 25, 12, 23, 25, 30}, confidence = {96, 9, 26, 15, 28, 77, 82, 11, 80, 1, 30, 31, 24, 29, 62, 59, 12, 69, 62, 95, 24, 29, 62, 35}, route = {5, 2, 11, 4, 5, 6, 7, 12, 1, 10, 7, 4, 9, 2, 11, 8, 9, 6, 11, 8},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Safe Head", seed = 13698,
            pitch = {switch = {-89, 0, 89, 70, 14, 55, -20, 74, 36, 57, -38, -28, 31, 21, -45, -38, 88, -79, 61, 79, -14, 51, -37, 7, 23, 44, -17, 47}, jitter = {35, 54, 71, -88, -37, 53, -62, 57, 73, 14, 59, 12, 49, -26, -70, 5, 1, 85, 33, -28, -61, -68, 50, -59, 35, -77, 34, 70}, spin = {86, 53, -64, -67, 28, -65, 75, -23, -69, -29, -23, 52, 4, -73, 84, 48, 30, 70, -58, 44, 8, -8, -42, -9, -69, -19, 85, -86}},
            yaw = {switch = {-60, 60, 0, -35, 137, 123, 152, -43, -24, -122, 110, -18, 51, 155, 114, -110, 137, 128, 26, 138, 123, -148, 165, -86, -65, -121, -1, 86, -11, -34, 138, -101, -118, -78, -154, -110}, jitter = {161, 82, 73, 60, -130, -55, -162, -69, -41, 8, 22, -54, 45, -86, 26, 144, -180, 3, -4, 111, 1, 174, 168, 25, -9, 77, 73, 156, 79, 46, 64, 78, 33, 111, 127, -149}, spin = {137, -43, -165, 155, -36, -173, -115, -155, -58, 138, -66, -30, 39, 94, -62, 37, -76, -122, -94, 144, -121, 135, 171, 76, 107, -26, 147, -135, 169, 66, -10, -104, -177, -121, -13, 173}, three = {-90, 0, 90, -111, 58, 10, -68, 180, -135, -33, -154, -66, 33, -87, 151, -70, -32, 174}},
            ticks = {22, 17, 17, 7, 3, 20, 7, 16, 5, 9, 4, 19, 20, 11, 27, 8, 4, 7, 3, 3, 2, 26, 15, 30, 5, 2, 19, 8, 5, 2, 21, 24}, confidence = {97, 98, 43, 24, 81, 22, 39, 36, 17, 2, 47, 84, 45, 42, 59, 60, 65, 34, 7, 88, 73, 46, 55, 16}, route = {10, 11, 12, 9, 2, 11, 4, 9, 10, 11, 8, 9, 6, 3, 4, 1, 6, 11, 12, 5},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Safe Head", seed = 13811,
            pitch = {switch = {-89, 0, 89, -13, 80, -41, -13, 8, -66, 81, -65, 61, 56, -66, -73, 25, -9, 13, -54, 70, -88, 6, -21, -37, -55, 9, 51, -45}, jitter = {71, -58, -32, 71, 29, -43, -55, -72, -29, 38, 32, -78, 74, 66, 81, 68, 20, -2, 34, -37, -19, 66, 66, 13, 20, -49, -77, 41}, spin = {6, -59, 12, -87, -85, 18, 82, -89, 8, -5, -50, 25, -87, 19, -7, -68, 49, -17, 6, -28, -66, -53, -26, 63, 32, 9, -26, 64}},
            yaw = {switch = {-60, 60, 0, 108, -74, 38, 52, 39, 103, -55, 28, -63, 157, 160, 164, -52, 111, 79, 11, 21, 179, 76, -39, 134, 54, 104, -61, -72, -132, 173, -103, 32, 95, 162, -39, 56}, jitter = {106, 106, -167, -158, 20, -140, 99, -47, 86, 75, 0, -39, 91, -21, 76, -99, 155, -46, -79, 54, 57, 37, -36, -176, 170, 1, -47, 58, -42, -168, -117, -150, -115, -10, -119, 17}, spin = {22, -19, -44, -63, 114, 103, 146, -73, 69, -156, -88, -75, 85, 99, -72, 155, -102, -171, -109, 87, -65, -2, -33, -65, -135, -162, 27, 128, 48, -88, 170, 29, 36, 179, 102, -22}, three = {-90, 0, 90, 32, -153, -75, -168, -159, -8, -26, -176, -111, 79, -82, -160, 48, -58, 65}},
            ticks = {8, 17, 16, 30, 2, 24, 3, 26, 4, 19, 12, 26, 9, 6, 13, 23, 23, 3, 29, 2, 27, 16, 25, 6, 29, 10, 20, 20, 19, 2, 25, 10}, confidence = {98, 87, 12, 33, 34, 67, 96, 9, 54, 3, 64, 37, 66, 55, 8, 61, 18, 99, 100, 29, 70, 63, 100, 45}, route = {11, 12, 5, 2, 11, 4, 1, 10, 7, 12, 5, 6, 3, 4, 5, 6, 11, 4, 1, 2},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Safe Head", seed = 13924,
            pitch = {switch = {-89, 0, 89, -33, -33, 42, -6, 58, 11, -74, 24, -29, 81, 26, 78, 25, 10, -11, -53, 61, -46, -39, -5, 35, -70, 37, 56, -74}, jitter = {-9, 9, -72, -12, -84, 40, -48, 41, 48, 62, 5, 74, -80, -21, -10, 68, 39, -26, -81, 70, 86, 21, 82, 85, -58, -84, -72, 12}, spin = {-74, 71, -28, 72, -19, -78, 89, -39, 85, 19, -77, -65, -62, -68, -35, -5, 68, -41, 70, -37, 39, 81, -10, 19, 17, 37, -21, 35}},
            yaw = {switch = {-60, 60, 0, -110, 76, -47, -48, 61, -131, 12, 6, -108, -158, 165, -147, 66, 85, -30, -64, -36, -126, -61, 118, -67, -128, 28, 180, -170, 108, 19, 77, 165, -113, 41, 76, 162}, jitter = {51, -171, 14, -15, 170, 136, -1, 35, -148, 142, -82, -84, -164, -16, 66, -41, -172, -155, -94, -3, 53, -100, 121, 44, -72, -135, -107, -100, -163, 39, 3, -17, 98, -131, -4, 123}, spin = {-33, 5, 137, 80, -97, 18, 46, -51, 136, -89, -110, -120, -170, 104, -22, -88, -128, 81, -124, 30, -69, -139, 124, 95, 44, 123, -33, 30, -73, 59, -71, 162, -112, 58, -144, 84}, three = {-90, 0, 90, 175, -3, -160, 93, -77, 119, 41, 163, -96, 125, -77, -110, 166, -84, -44}},
            ticks = {23, 17, 23, 3, 30, 28, 28, 15, 3, 29, 12, 4, 27, 30, 20, 17, 13, 7, 18, 9, 2, 6, 14, 19, 16, 26, 29, 24, 4, 10, 21, 25}, confidence = {99, 24, 29, 94, 87, 12, 53, 34, 91, 4, 81, 38, 87, 68, 5, 14, 71, 12, 93, 70, 67, 28, 93, 26}, route = {12, 1, 6, 7, 8, 9, 10, 7, 4, 1, 2, 3, 12, 5, 6, 11, 8, 5, 2, 11},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Safe Head", seed = 14037,
            pitch = {switch = {-89, 0, 89, -53, 33, -54, 1, -8, 88, -50, -3, 60, -73, -61, -13, 88, 29, 81, 11, -11, 59, -84, 11, -72, 31, 2, -55, 76}, jitter = {-89, 76, 4, -32, -18, -56, -41, -88, -54, 86, -85, -16, -55, 71, -38, -48, 58, 66, -17, 61, 12, -24, -81, 41, -73, -56, -4, -80}, spin = {25, -41, 48, -11, 47, 5, -83, 74, -17, 43, 75, 24, -37, 24, -63, -5, 87, 51, -45, -46, -35, 36, 6, -88, -61, 2, 47, 6}},
            yaw = {switch = {-60, 60, 0, 33, -135, -132, -148, 143, -4, 79, -16, -93, -112, 170, -157, -177, 59, -139, -79, -93, -130, 163, -86, 153, -9, -108, 120, 93, -13, 166, -164, -63, 100, -20, -170, -93}, jitter = {-4, -147, 135, 128, -41, 51, -101, 57, -81, -152, -104, -129, -118, -11, 116, 77, 163, 157, -109, -120, 109, 124, -83, -157, 107, 150, -167, 163, 77, -115, -178, 116, -110, 109, 111, -132}, spin = {-88, 29, -103, -138, 53, -67, -54, 31, -98, -22, -132, -105, -124, 169, 28, -30, -154, 32, -139, -87, -13, 85, -80, -106, 163, -13, -93, -128, 167, -95, 109, -66, 101, -63, -29, -171}, three = {-90, 0, 90, -43, 147, 116, -7, -55, -115, 108, 141, -141, -130, -72, -120, -137, -110, -93}},
            ticks = {9, 17, 22, 5, 29, 3, 24, 25, 2, 2, 20, 11, 24, 25, 6, 11, 3, 3, 15, 16, 6, 25, 3, 24, 11, 5, 30, 7, 18, 18, 25, 11}, confidence = {100, 13, 98, 3, 40, 57, 10, 7, 28, 5, 50, 91, 8, 81, 2, 15, 72, 77, 86, 11, 16, 45, 86, 55}, route = {1, 2, 11, 4, 5, 2, 7, 8, 1, 2, 11, 12, 9, 6, 11, 8, 5, 10, 7, 12},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Safe Head", seed = 14150,
            pitch = {switch = {-89, 0, 89, -73, -80, 29, 8, 42, -14, -89, -30, 33, -48, 31, -41, -28, 48, -6, 75, -20, -15, 50, -36, 63, 16, 30, 13, 47}, jitter = {10, -36, -36, -52, 48, 27, -34, 25, 23, -69, 67, 73, -30, -16, 50, 15, 77, -21, 47, 52, 54, -69, 51, -66, 28, 88, 64, 70}, spin = {-55, 26, 8, -31, -66, 25, -76, -55, 60, 67, 48, -3, -12, -63, 25, 58, -73, 27, -44, -55, 7, -9, 22, 47, -76, 30, 52, -86}},
            yaw = {switch = {-60, 60, 0, 116, 15, 144, 113, 165, 63, 146, -38, -138, -66, 175, -107, -119, 93, 173, -94, 151, -74, 26, 71, -48, 170, 177, 0, -5, -134, 12, 16, 70, -48, -141, -55, 13}, jitter = {-59, -123, -45, -90, 109, -34, 160, 139, 46, -85, -126, -174, -72, -6, 106, -166, 137, 48, -124, -177, 165, -13, 74, 3, -135, 14, 74, 65, -44, 92, -58, -112, 103, 48, -135, -26}, spin = {-143, 53, 78, 5, -158, -152, -154, 53, 29, 45, 147, -150, -78, 174, 18, 88, -180, -77, 147, -144, 43, -52, 77, 114, -19, -89, 148, 135, 46, 112, -132, 67, -107, -124, 86, -65}, three = {-90, 0, 90, 100, -64, 31, -107, 27, 12, 175, 119, 175, -84, -7, -70, -19, -136, 159}},
            ticks = {24, 17, 29, 7, 28, 7, 20, 14, 30, 12, 28, 26, 13, 20, 13, 26, 22, 28, 12, 23, 2, 23, 21, 8, 27, 21, 10, 19, 3, 26, 21, 26}, confidence = {1, 2, 15, 12, 93, 2, 67, 32, 65, 58, 67, 44, 77, 94, 51, 16, 25, 90, 79, 4, 13, 62, 79, 36}, route = {2, 3, 12, 9, 2, 7, 4, 5, 10, 3, 8, 5, 2, 7, 12, 1, 2, 11, 8, 9},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Safe Head", seed = 14263,
            pitch = {switch = {-89, 0, 89, 86, -14, -67, 15, -24, 63, -65, -57, -57, 40, -56, 47, -28, 67, -30, -40, -29, 27, 5, -20, -44, -62, -5, 18, -45}, jitter = {-70, -85, 40, -72, -65, -69, -27, 75, -79, 71, 40, -17, 58, 76, 22, 78, -83, -45, 48, 43, -20, 65, 67, 69, 13, -63, 69, 41}, spin = {44, -86, 84, -51, 0, -71, -69, 58, 74, -88, -42, 86, 13, 29, -3, -58, -54, -60, 20, 52, -67, -54, -25, -60, 25, -5, -59, 64}},
            yaw = {switch = {-60, 60, 0, -102, 165, 59, 13, -114, -171, -148, -60, 178, -20, 180, -117, -1, 67, 64, -109, 94, -18, -111, 168, 112, -72, 101, -60, -163, 106, -142, -165, -98, 165, 99, 120, 119}, jitter = {-114, -99, 76, -7, -102, -119, 60, 161, 173, -18, -148, -159, -26, -1, 156, -108, 111, -61, -139, 127, -140, -150, -130, -138, 44, -62, 14, -33, -165, -122, 122, 21, -45, -73, -20, 80}, spin = {163, 137, -162, 148, -8, 64, 107, 135, 156, 112, 125, 166, -32, 179, 68, -155, 155, -126, 132, 160, 39, 172, -127, -87, 100, 136, 88, 37, -75, -42, 48, -161, 106, 116, -100, 41}, three = {-90, 0, 90, -118, 86, -54, 154, 49, 139, -119, 37, -171, -38, -2, -80, 99, -162, 110}},
            ticks = {10, 25, 28, 9, 19, 11, 8, 24, 29, 22, 7, 4, 2, 23, 28, 20, 20, 3, 9, 22, 6, 13, 10, 13, 22, 29, 19, 2, 17, 5, 25, 12}, confidence = {2, 91, 84, 21, 46, 47, 24, 5, 2, 59, 84, 97, 98, 7, 48, 69, 78, 55, 24, 45, 10, 79, 72, 17}, route = {3, 12, 5, 2, 11, 12, 1, 6, 7, 4, 9, 2, 11, 8, 5, 6, 11, 4, 9, 6},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Safe Head", seed = 14376,
            pitch = {switch = {-89, 0, 89, 66, 52, 16, 22, 26, -39, -41, -84, 32, 65, 36, 19, 35, 86, 62, 24, -38, -47, -40, -4, -88, -77, 23, 86, -74}, jitter = {29, -18, 0, 87, 1, 14, -20, 9, -65, -84, 13, -44, 83, -11, -6, 78, -64, 47, -67, -29, 85, 20, 83, -38, -65, 81, -42, -51}, spin = {-36, -19, 44, -71, 66, 12, -62, -71, -28, -64, -69, -4, -78, -58, 85, 5, 28, 32, 84, 43, 38, 80, -9, 12, 10, 23, 9, 35}},
            yaw = {switch = {-60, 60, 0, 41, -46, -26, -87, -92, -44, -81, -142, 133, 86, -176, -67, 117, 41, 15, -124, 37, -22, 113, -36, -29, 107, -35, -120, 100, -15, 65, -45, 35, -43, -22, -126, -136}, jitter = {-169, -75, -104, 136, 48, 157, -40, -118, -61, 49, -170, 157, 20, 4, -155, 10, 85, -110, 147, 70, -144, 74, -33, 22, 163, -138, -46, 170, 75, 85, -119, -147, 168, 167, 95, -175}, spin = {108, 161, 19, -130, 142, -21, 7, 157, -78, 179, 103, 121, 14, -177, 58, -97, 129, 126, 117, 43, 95, 95, 30, 133, -82, 60, -32, -61, -136, 165, 168, 32, -42, -5, 15, 147}, three = {-90, 0, 90, 25, -125, -139, 54, 131, -95, -52, 15, 145, 8, 3, -30, -144, 173, 1}},
            ticks = {25, 25, 6, 11, 18, 15, 4, 13, 28, 3, 15, 11, 20, 18, 14, 14, 10, 28, 27, 29, 10, 3, 28, 18, 9, 16, 20, 6, 2, 5, 21, 27}, confidence = {3, 80, 1, 30, 99, 44, 81, 30, 39, 60, 1, 98, 19, 68, 97, 70, 31, 20, 17, 86, 59, 96, 65, 46}, route = {4, 1, 6, 7, 8, 5, 10, 3, 8, 9, 6, 11, 8, 9, 6, 3, 8, 5, 10, 3},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Safe Head", seed = 14489,
            pitch = {switch = {-89, 0, 89, 46, -61, -80, 29, -40, 38, -17, 5, -58, -89, -51, -9, -81, -74, 38, 25, 69, 58, -85, 12, -16, 24, -12, -88, 76}, jitter = {-51, 49, -40, 67, 4, -82, -13, 59, 12, -60, -14, 45, -71, 81, 82, -38, -45, 23, -3, -38, 11, -25, -80, 34, -80, -70, -37, -80}, spin = {63, 48, 4, 88, -47, -84, -55, -21, 49, 76, 83, 85, -53, 34, 57, 5, 47, 8, -31, 34, 80, 35, 7, -32, -68, -12, 14, -57}},
            yaw = {switch = {-60, 60, 0, -177, 104, -111, 174, -10, 83, -14, -164, 148, 132, -171, -17, -126, 15, -94, 162, -20, 34, -24, 121, 131, -135, -111, 121, 2, -136, -89, 135, 168, 170, -83, -11, -30}, jitter = {137, -51, 77, -82, -163, 72, -140, -96, 66, 116, 109, 112, 126, 9, -165, 128, 59, 142, 132, -47, -88, -3, 124, -119, -19, 87, -166, 72, -46, -69, 61, -14, -40, 106, -151, -69}, spin = {53, -176, -161, 13, -69, -106, -93, -122, 49, -115, 81, 136, 120, -172, 108, 21, 103, 17, 102, -14, 151, -42, 127, -68, 37, -76, -92, 142, 104, -49, -13, 165, 111, -66, 130, -108}, three = {-90, 0, 90, 108, 25, 137, -46, 153, 32, 15, -7, 100, 54, 8, 20, -86, 147, -108}},
            ticks = {11, 25, 13, 13, 17, 19, 29, 23, 27, 13, 15, 18, 9, 13, 21, 8, 29, 3, 24, 7, 6, 22, 17, 2, 4, 24, 29, 18, 16, 13, 25, 13}, confidence = {56, 69, 18, 39, 52, 89, 38, 3, 76, 61, 18, 51, 40, 81, 94, 71, 84, 33, 10, 79, 56, 13, 58, 27}, route = {5, 2, 7, 12, 5, 10, 7, 4, 5, 10, 3, 8, 5, 6, 7, 8, 5, 10, 11, 4},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Safe Head", seed = 14602,
            pitch = {switch = {-89, 0, 89, -37, 5, 3, 36, 10, 52, 7, -22, -85, -64, 41, 79, -18, -55, -49, 89, 60, -79, 49, 28, 56, 9, 16, -20, 47}, jitter = {48, -63, 36, 47, 70, 1, -6, -7, 89, -36, 75, -45, -46, -6, 54, 25, -26, -64, 61, -47, 53, -70, -64, -10, 21, 74, 31, 70}, spin = {-17, -1, 80, 68, 19, -1, -48, -87, -53, -79, 56, 58, -28, -53, 29, 68, 66, -79, -30, 25, 6, -10, 23, 40, -83, 16, 82, -86}},
            yaw = {switch = {-60, 60, 0, -34, -107, 165, 74, 12, -151, -7, 175, 103, 178, -166, -27, -68, -11, 158, 147, -137, 90, -101, -83, -10, 44, 114, 61, -156, 104, 58, -106, -60, 22, 157, 104, 76}, jitter = {22, 33, -163, 61, -13, -13, 121, -14, -168, -178, 87, 67, 172, 14, -115, -115, 33, 93, 117, -104, -32, -140, -80, 41, 100, 11, 135, -26, -167, 138, -180, 119, 173, -15, -36, 37}, spin = {-2, -152, -40, 156, 81, 170, 168, -100, 176, -48, 59, 91, 166, -167, 158, 139, 77, -32, 87, -71, 147, -179, -77, 92, -145, -152, -152, 44, -17, 158, 107, -63, -37, 174, -116, -2}, three = {-90, 0, 90, -110, 175, 52, -146, 175, 159, 82, -29, 55, 160, 13, 10, 32, -180, -157}},
            ticks = {26, 25, 12, 7, 16, 23, 25, 12, 26, 23, 23, 4, 27, 8, 7, 23, 19, 28, 21, 6, 10, 12, 27, 7, 20, 11, 30, 30, 30, 21, 21, 7}, confidence = {57, 6, 87, 48, 5, 34, 95, 28, 65, 62, 87, 4, 61, 94, 43, 72, 37, 98, 3, 20, 53, 30, 3, 56}, route = {6, 3, 12, 5, 2, 3, 4, 1, 2, 11, 12, 1, 2, 7, 12, 1, 2, 3, 4, 1},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Safe Head", seed = 14715,
            pitch = {switch = {-89, 0, 89, -57, 71, 86, 43, -56, -50, 31, -49, 4, -39, -46, 51, -18, -36, 43, -26, 51, 26, 4, 44, 12, -69, -19, 48, -45}, jitter = {-32, 4, -4, -36, -43, 84, 1, 43, -13, -12, 48, 44, -21, 86, -37, 88, 56, -88, -54, -56, -21, 64, -48, 62, 6, -77, -80, 41}, spin = {19, 66, 40, 48, 85, 82, 75, -37, 24, -55, 29, -32, -3, 39, -62, -48, 85, 76, 34, -47, -68, -55, 39, -4, 18, -19, 87, 64}},
            yaw = {switch = {-60, 60, 0, 109, 43, 80, -26, 94, -24, 60, 153, 58, -137, -161, 23, 50, -37, 109, 132, 167, 86, 123, 74, 150, 163, 38, -59, 107, -17, -96, 74, 73, -126, 36, -142, -119}, jitter = {-33, 57, 18, -157, 137, -98, 21, 8, -41, -171, 65, 82, -143, 19, -125, -57, 7, -16, 102, -161, -36, 84, 77, -160, -82, -125, 15, 177, 133, -16, 0, -109, 25, -136, 79, -158}, spin = {-57, -128, 141, -62, -130, 85, 68, -18, -58, 19, -23, 46, -149, -162, 148, -104, 51, -141, 12, -128, -158, 45, 80, -49, -26, 133, 89, -54, -138, 4, -74, 70, 176, 53, -1, 164}, three = {-90, 0, 90, 33, -36, -33, 115, -104, -75, 149, -51, 70, -155, 18, 60, 150, 155, 95}},
            ticks = {12, 25, 19, 9, 15, 27, 21, 22, 17, 4, 2, 11, 24, 3, 14, 17, 9, 24, 18, 13, 14, 2, 16, 20, 15, 19, 10, 5, 15, 29, 25, 22}, confidence = {58, 95, 4, 9, 58, 79, 52, 1, 2, 63, 4, 57, 30, 7, 40, 25, 90, 11, 48, 61, 2, 47, 96, 37}, route = {7, 4, 1, 10, 11, 8, 1, 2, 11, 12, 9, 10, 11, 8, 1, 6, 11, 4, 5, 10},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    },
    ["Dormant"] = {
        [1] = {
            id = 1, state = "Dormant", seed = 12221,
            pitch = {switch = {-89, 0, 89, -17, 5, -60, -7, 34, 2, 89, 74, 23, -27, 33, 12, -64, -43, 15, -53, -2, -88, 30, 17, -43, 6, 58, -36, -55}, jitter = {-59, 66, 17, 4, -46, -62, -49, -46, -24, 46, -8, 63, -9, -14, -76, -21, 49, 0, -81, 7, -19, -89, -75, 70, 81, 0, 15, -32}, spin = {-8, 65, 61, 25, 19, -64, 88, -63, 13, 3, -27, -13, 9, -61, 78, 85, 78, -15, 70, 79, -66, -29, 12, -59, -23, 58, 66, 54}},
            yaw = {switch = {-60, 60, 0, -67, -98, 5, 113, 180, 25, 133, 17, 74, 163, 34, -74, -6, -57, 19, 39, -168, 9, 20, -35, -166, 108, -176, -175, 138, 0, 3, -167, -73, -4, 164, -107, -153}, jitter = {-76, 168, -76, 28, -4, -173, 160, 94, 8, -98, -71, 38, 157, -147, -162, -113, -13, -106, 9, -135, -113, -19, -32, -55, -137, 22, -101, -153, 90, 23, 120, 106, 147, -68, 174, 169}, spin = {-160, 43, 47, 123, 90, 10, -154, 68, -9, 92, -159, 62, 151, 33, 111, -160, 31, 130, -21, -162, 126, -58, 31, -4, -21, -141, -27, -23, -121, 103, 46, -76, -63, 121, 34, 130}, three = {-90, 0, 90, -143, -177, -108, -107, -18, -26, -139, 174, 26, 85, -148, -37, 94, 135, 5}},
            ticks = {23, 6, 4, 22, 8, 20, 6, 8, 19, 11, 10, 15, 16, 11, 12, 20, 14, 26, 26, 15, 6, 14, 22, 8, 6, 10, 11, 25, 27, 15, 27, 26}, confidence = {64, 1, 90, 51, 20, 25, 50, 35, 36, 93, 98, 43, 24, 21, 46, 51, 84, 69, 86, 51, 52, 53, 18, 43}, route = {1, 6, 11, 4, 9, 6, 11, 8, 1, 6, 7, 12, 5, 6, 11, 8, 5, 6, 3, 12},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 6, jitter = 8, spin = 12, reset = 14}
        },
        [2] = {
            id = 2, state = "Dormant", seed = 12334,
            pitch = {switch = {-89, 0, 89, -37, 71, 23, 0, 84, 16, -66, 47, -67, -2, 9, -79, -1, -24, -72, 11, -74, -46, -15, 33, -87, -9, 86, 32, -84}, jitter = {-23, -46, -23, -16, 20, 21, -42, 67, 53, 70, -35, -27, 16, 78, 75, 42, 68, -24, -17, -2, 86, 45, -59, -37, 3, -35, 20, -61}, spin = {-88, -47, 21, 5, 85, 19, -84, -13, -89, 27, 62, 76, 34, 31, -13, 85, -82, -39, 71, 70, 39, -74, 28, 13, 78, 86, 71, -38}},
            yaw = {switch = {-60, 60, 0, 16, 52, -80, 13, -159, 152, -161, -5, 29, -152, 39, -24, 112, -83, -90, 24, 136, 65, -117, 122, 54, -74, 49, 66, 40, -121, -151, -47, 60, -152, 43, 68, -47}, jitter = {-131, -169, 105, 171, 146, 103, 60, 176, 135, -31, -93, 53, -158, -142, -112, 5, -39, 146, -6, 109, -117, -156, 125, 105, -18, -54, 140, 110, 29, -131, -121, -122, -1, -129, -72, -86}, spin = {146, 67, -133, -95, -121, -75, 107, 90, 118, 99, 180, 17, -164, 38, 101, -102, 65, 21, -96, 142, 122, 166, 128, -145, 98, 144, -147, 180, 119, -51, 166, 57, 150, 60, -152, -125}, three = {-90, 0, 90, 0, -27, 168, 154, 64, 101, -72, 152, 41, -170, -143, 13, 152, 109, -104}},
            ticks = {9, 6, 11, 24, 7, 24, 2, 18, 18, 21, 18, 22, 13, 6, 27, 14, 4, 30, 23, 22, 10, 12, 11, 13, 22, 26, 20, 8, 12, 15, 23, 12}, confidence = {65, 90, 7, 60, 73, 70, 7, 60, 25, 94, 15, 96, 45, 34, 95, 52, 37, 82, 79, 44, 49, 70, 11, 72}, route = {2, 7, 12, 9, 6, 11, 8, 5, 10, 7, 8, 9, 2, 7, 12, 5, 2, 7, 4, 9},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 11, jitter = 15, spin = 4, reset = 4}
        },
        [3] = {
            id = 3, state = "Dormant", seed = 12447,
            pitch = {switch = {-89, 0, 89, -57, -42, -73, 7, 18, -86, -42, 20, 22, 23, -78, 72, 62, 58, 83, 75, -83, 59, -60, 49, -15, -87, 51, 37, 3}, jitter = {76, 21, 53, -36, 86, -75, -35, -62, -49, -85, -62, -54, 41, 54, -16, -74, 87, 68, -16, -11, 12, 0, -43, 35, -12, -7, 88, 89}, spin = {11, 83, -82, -15, -28, -77, -77, -79, -12, 51, 35, -14, 59, -56, -41, -31, -63, 53, -44, 61, -35, 60, 44, -31, 63, 51, -40, -67}},
            yaw = {switch = {-60, 60, 0, 159, -159, -165, -87, -77, -82, -94, -87, 44, -106, 44, 26, 170, -109, 162, 9, 19, 61, 107, -82, -147, 45, -27, 6, -118, 119, 56, 133, -168, 1, -78, -178, 59}, jitter = {175, -145, -135, -107, -65, 18, -40, -163, -99, 36, -115, 8, -112, -137, -122, 123, -65, 97, -21, 52, -61, 68, -79, -96, 161, 171, 80, 12, -92, 76, 59, 11, -149, 111, 43, 20}, spin = {91, 91, -12, 48, 29, -160, 7, 172, -116, 166, 158, -28, -118, 43, 151, 16, 39, -28, -111, 85, 178, 29, -76, 15, -144, 68, 154, 82, -2, 96, -15, -171, 2, -61, -37, -19}, three = {-90, 0, 90, 143, 123, 83, 54, 86, -133, -5, 70, -4, -124, -138, 63, -91, 83, -153}},
            ticks = {24, 6, 10, 26, 27, 28, 27, 28, 17, 2, 26, 29, 2, 30, 5, 29, 23, 26, 20, 21, 14, 2, 21, 26, 17, 5, 29, 20, 26, 23, 27, 27}, confidence = {66, 79, 76, 69, 26, 15, 64, 33, 62, 95, 32, 97, 14, 47, 92, 53, 90, 47, 24, 85, 98, 87, 56, 53}, route = {3, 8, 5, 2, 3, 4, 5, 6, 7, 8, 5, 6, 11, 8, 1, 10, 7, 12, 5, 6},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 3, jitter = 5, spin = 15, reset = 17}
        },
        [4] = {
            id = 4, state = "Dormant", seed = 12560,
            pitch = {switch = {-89, 0, 89, -77, 24, -53, 14, 68, -9, -18, -70, -68, -68, 14, -19, 62, 77, -4, -40, 87, -15, 74, 65, 57, 77, 79, -74, -26}, jitter = {-4, 88, 13, -56, -27, 8, -28, 51, 28, -61, -89, 35, -50, -33, -44, -11, -73, -19, 48, -20, 54, -45, -27, -9, 89, -42, -23, -3}, spin = {-69, -29, 57, -35, 38, 6, -70, -29, 65, 75, 8, 75, 84, -80, -69, 32, -44, 29, 20, -11, 7, 15, 60, 41, -15, 79, 28, 83}},
            yaw = {switch = {-60, 60, 0, -59, -9, 111, 174, -55, 45, -27, -109, -1, -60, 49, 16, -73, -135, 113, -6, -38, 117, -30, 75, 13, -137, -163, -54, 145, -2, -158, -108, -35, -147, 162, -63, 165}, jitter = {120, -61, 46, 36, 85, -67, -140, -81, 28, 103, -137, -37, -66, -132, -72, -180, -31, -12, -96, -5, -5, -69, 78, 124, -81, 95, -40, -146, 148, -78, 179, 144, 4, -10, 158, 126}, spin = {36, 115, 169, 131, 179, 116, -93, -167, 11, -128, 136, -13, -72, 48, -160, 134, 13, -137, -126, 28, -127, -108, 81, 175, 35, -68, 34, -16, -123, -58, 105, -38, -146, 179, 78, 87}, three = {-90, 0, 90, -75, -88, -2, -46, 168, -6, 2, 48, -49, -78, -133, 53, 27, 57, 99}},
            ticks = {10, 6, 17, 28, 26, 3, 15, 17, 8, 12, 26, 15, 20, 25, 20, 23, 13, 22, 9, 28, 10, 21, 10, 2, 4, 21, 30, 24, 11, 2, 23, 13}, confidence = {67, 16, 93, 78, 79, 60, 21, 58, 99, 96, 49, 50, 35, 60, 89, 6, 43, 60, 17, 26, 95, 4, 49, 34}, route = {4, 9, 6, 7, 12, 9, 2, 3, 4, 9, 2, 3, 4, 9, 6, 3, 4, 1, 6, 3},
            limits = {min = 2, max = 30, soft = 14, hard = 30},
            feedback = {switch = 8, jitter = 12, spin = 7, reset = 7}
        },
        [5] = {
            id = 5, state = "Dormant", seed = 12673,
            pitch = {switch = {-89, 0, 89, 82, -89, 30, 21, 2, 68, 6, 82, 84, -43, -73, -47, -54, -83, -28, -39, 78, 27, 29, 81, 13, -1, -72, -69, -55}, jitter = {-84, -24, -27, -76, -24, -88, -21, -78, -74, -37, 0, -55, -25, 59, -72, -11, -54, -43, -67, 87, -20, 89, -11, 63, 74, -14, -18, -32}, spin = {30, 38, 17, -55, -75, 89, -63, 84, -37, -80, -19, 48, -7, 12, 19, -84, -25, -58, 84, -20, -67, -30, 76, -66, -30, 44, 33, -9}},
            yaw = {switch = {-60, 60, 0, 84, 141, -34, 74, 27, 172, 40, -131, -46, 46, 114, 66, 45, -161, 4, -81, -95, 173, -167, -129, -128, -18, 122, -174, 47, -63, 49, 72, 98, 66, 101, 52, -30}, jitter = {65, -37, -134, 179, -126, -152, 121, -59, 155, 170, 142, -82, -20, -127, -22, -62, -57, -121, -111, -62, -9, 155, -126, -77, 98, -41, -100, 117, 27, 69, -2, -84, -144, -71, -88, -69}, spin = {-19, 139, -11, -87, -32, 31, 168, -85, 138, -61, 114, -58, -26, 53, -170, -169, -13, 175, -141, -89, -131, 176, -123, 34, 154, -144, -26, -174, 117, 149, -76, 95, 7, 118, -168, -168}, three = {-90, 0, 90, 8, 62, -87, -146, -171, 61, 69, 26, -94, -32, -128, 103, 145, 31, 50}},
            ticks = {25, 6, 24, 30, 25, 7, 11, 27, 7, 14, 5, 22, 9, 20, 6, 17, 3, 26, 6, 6, 14, 11, 28, 7, 28, 29, 10, 7, 25, 10, 27, 28}, confidence = {68, 5, 10, 87, 32, 5, 78, 31, 36, 97, 18, 3, 56, 73, 38, 7, 44, 25, 10, 67, 92, 21, 42, 63}, route = {5, 10, 7, 12, 9, 2, 11, 4, 1, 10, 11, 8, 1, 10, 7, 12, 1, 6, 7, 4},
            limits = {min = 2, max = 30, soft = 17, hard = 8},
            feedback = {switch = 13, jitter = 2, spin = 18, reset = 20}
        },
        [6] = {
            id = 6, state = "Dormant", seed = 12786,
            pitch = {switch = {-89, 0, 89, -1, -23, -66, 28, 52, -34, -33, 55, -6, -18, 19, 41, 9, -64, 64, 25, 6, -47, -16, 34, 85, -16, 72, -1, -84}, jitter = {15, -73, 49, 83, 42, -5, -14, 35, 3, -13, -27, 34, 0, -28, 16, 52, -35, 49, -3, 78, 85, 44, 5, -44, -4, -49, 50, -61}, spin = {-50, -74, -86, -75, -9, -7, -56, -45, 40, -56, -46, -42, 18, -75, -9, -84, -6, 34, 85, -29, 38, -75, -87, 69, 71, 72, -78, -38}},
            yaw = {switch = {-60, 60, 0, -134, -70, -119, -26, 49, -62, 107, -153, -91, 92, 119, 56, 163, -127, -45, -96, -152, 169, 57, 28, 32, 161, -14, 127, -111, 177, -105, -169, -70, -82, -20, 167, 76}, jitter = {10, -13, -13, -39, 24, 124, 21, 23, -79, -124, 120, -67, 86, -62, -32, 56, -83, -170, -126, -179, 47, 78, 31, 143, -144, -117, -160, 19, -94, -85, 118, 109, 69, 169, 27, 37}, spin = {-74, 163, 110, 56, 118, -54, 68, -63, -156, 6, 32, -103, 20, 58, -120, -51, -39, 66, -156, -146, -75, 39, 34, -167, -28, 81, -86, 89, -4, -5, 44, -133, -141, -3, -53, -2}, three = {-90, 0, 90, 151, -149, 129, 115, -89, -173, 136, 4, -79, 14, -123, 93, -158, 5, -59}},
            ticks = {11, 6, 23, 24, 24, 11, 7, 16, 6, 24, 13, 29, 27, 15, 13, 11, 22, 22, 3, 13, 18, 30, 17, 20, 15, 16, 11, 19, 10, 10, 2, 14}, confidence = {69, 94, 79, 96, 85, 50, 35, 56, 73, 98, 35, 56, 77, 86, 35, 8, 97, 90, 3, 60, 41, 38, 35, 44}, route = {6, 11, 12, 5, 6, 7, 8, 1, 10, 11, 8, 5, 10, 11, 12, 5, 10, 7, 12, 1},
            limits = {min = 2, max = 30, soft = 20, hard = 15},
            feedback = {switch = 5, jitter = 9, spin = 10, reset = 10}
        },
        [7] = {
            id = 7, state = "Dormant", seed = 12899,
            pitch = {switch = {-89, 0, 89, -21, 43, 17, 35, -14, 43, -9, 28, 83, 7, -68, 13, 72, -45, 40, 89, -3, 58, -61, 50, -22, 85, -79, 67, 3}, jitter = {-65, -6, 9, 0, -71, 78, -7, 85, 80, -52, -54, 7, 25, 64, -12, -64, -16, 25, 61, 69, -52, -1, -42, -88, -19, -21, 55, 89}, spin = {49, -7, 53, 84, 57, 76, 67, 68, -62, -32, 43, 47, 43, 17, 79, -21, 13, 10, -30, -38, 80, 59, 45, -38, 56, 37, -73, -67}},
            yaw = {switch = {-60, 60, 0, 9, 80, 157, -126, 131, 65, 174, -175, -76, 138, 124, 106, -140, -153, -154, -111, 92, -136, -20, -176, -109, -81, -90, 7, 152, 56, 102, 11, 63, 71, -141, -79, -179}, jitter = {-45, 11, 168, 104, 174, 39, -79, 45, -12, -57, 98, -112, 132, -57, 18, 174, -109, 82, -141, 125, 103, -59, -173, -58, 35, 108, 81, -79, 146, 122, -63, -119, -79, 48, 142, 143}, spin = {-129, -114, -70, -162, -93, -139, -32, 19, -29, 73, 10, -148, 126, 123, -130, 67, -65, -43, 130, 158, -19, -98, -170, -7, 91, 5, 155, -9, -125, 142, -137, 60, 72, -124, 62, 104}, three = {-90, 0, 90, -67, 1, 44, 15, -67, -46, -158, -18, -124, 120, -118, 143, -40, -21, -168}},
            ticks = {26, 14, 30, 26, 23, 15, 3, 26, 5, 5, 21, 7, 16, 10, 28, 26, 20, 26, 29, 12, 14, 20, 6, 25, 10, 24, 20, 23, 24, 18, 27, 29}, confidence = {70, 83, 96, 57, 38, 95, 92, 29, 10, 51, 52, 57, 98, 99, 84, 9, 50, 3, 48, 1, 38, 55, 28, 73}, route = {7, 8, 1, 10, 3, 4, 5, 2, 7, 12, 9, 2, 7, 12, 1, 10, 7, 12, 1, 10},
            limits = {min = 2, max = 30, soft = 23, hard = 22},
            feedback = {switch = 10, jitter = 16, spin = 2, reset = 23}
        },
        [8] = {
            id = 8, state = "Dormant", seed = 13012,
            pitch = {switch = {-89, 0, 89, -41, -70, -79, 42, 36, -59, 15, 1, 56, 32, 24, -15, 72, -26, -47, -26, -12, -79, 73, 66, -66, 70, 65, 72, -26}, jitter = {34, 61, 85, -20, -5, -18, 0, 19, -22, -28, -81, -83, 50, -23, 76, -1, 3, -62, 62, -3, 53, -46, -26, -16, 82, 7, -56, -3}, spin = {-31, 60, -50, 1, -56, -20, 74, -61, 15, -8, 16, -43, 68, -70, 51, 42, -84, -77, 34, 69, 6, 14, 61, -82, -22, 65, -5, 83}},
            yaw = {switch = {-60, 60, 0, 152, -131, 72, 135, 153, 132, -120, 104, -121, -177, 129, 156, -22, -179, 98, -126, 35, -80, -157, -79, 51, 98, 135, -53, 54, -65, -112, 131, -165, -77, 159, 36, -73}, jitter = {-100, 35, -72, -114, -37, -46, -179, 127, 115, 10, 76, -157, 178, -52, 8, -129, -135, 33, 145, 68, 159, 165, -76, 102, 154, 32, 21, 124, 25, -32, 57, 14, 74, -73, -104, -112}, spin = {177, -90, 51, -19, 57, 137, -132, 41, 98, 140, -12, -133, 172, 128, -80, -176, -91, -92, 115, 101, -23, 126, -13, -148, -91, -131, 95, -107, 115, -12, -17, -168, -136, 116, 177, -151}, three = {-90, 0, 90, 76, 151, -41, -85, 15, 81, -91, -100, -169, 166, -53, -168, 78, -47, 144}},
            ticks = {12, 14, 29, 28, 22, 19, 28, 15, 4, 15, 29, 22, 13, 5, 6, 20, 10, 22, 26, 19, 18, 10, 24, 9, 26, 11, 29, 6, 9, 26, 2, 23}, confidence = {23, 72, 65, 66, 91, 40, 49, 54, 47, 52, 69, 10, 67, 12, 81, 62, 3, 68, 41, 42, 35, 72, 21, 54}, route = {8, 9, 6, 7, 12, 9, 2, 11, 4, 5, 6, 11, 4, 1, 2, 3, 4, 5, 2, 7},
            limits = {min = 2, max = 30, soft = 26, hard = 29},
            feedback = {switch = 2, jitter = 6, spin = 13, reset = 13}
        },
        [9] = {
            id = 9, state = "Dormant", seed = 13125,
            pitch = {switch = {-89, 0, 89, -61, -4, 4, 49, -30, 18, 39, -89, -34, -59, -63, 73, -44, -7, 45, -25, -84, 26, 28, 82, 6, -8, -86, -39, -55}, jitter = {-46, -51, 45, -40, 61, 65, 7, 69, 55, -4, 71, 6, 75, 69, 48, -1, 22, -86, -53, -12, -21, 88, -10, -60, 67, -28, 12, -32}, spin = {5, 11, 89, -19, 10, 63, 81, 52, -87, -47, -11, -70, -86, 22, 23, -74, -65, 78, -81, 60, -68, 32, 77, -10, -37, -86, 63, -9}},
            yaw = {switch = {-60, 60, 0, -126, 19, -13, 35, -126, -102, -53, 82, -166, -131, 134, 146, 96, 156, 49, -141, -22, -84, 67, 78, -150, -144, 59, -113, -44, 175, 95, -50, -32, 136, 38, 151, 33}, jitter = {146, 119, 109, 29, 113, -131, 82, 149, -119, 77, 54, -142, -137, -47, 58, -11, -161, -76, 130, 11, 155, 28, 81, -39, -28, -104, -99, 26, -96, 175, -124, 147, -74, -134, 11, -6}, spin = {122, -66, -129, 124, -154, 52, 129, 123, -136, -154, -34, -178, -143, 133, -30, -118, -117, 160, 100, -16, 33, -11, 84, 12, 28, 154, -25, 96, -6, -166, 163, -35, 77, 55, -69, -45}, three = {-90, 0, 90, -142, -60, -126, 176, 37, -153, -24, -122, 147, -149, -48, -178, -165, -13, 35}},
            ticks = {27, 14, 7, 30, 21, 23, 24, 25, 3, 25, 29, 29, 2, 29, 21, 14, 29, 18, 15, 26, 22, 29, 13, 14, 21, 27, 30, 18, 23, 5, 27, 9}, confidence = {24, 61, 82, 75, 44, 85, 6, 27, 84, 53, 86, 63, 88, 25, 78, 63, 56, 81, 34, 83, 84, 89, 14, 35}, route = {9, 10, 7, 12, 9, 2, 11, 12, 1, 6, 3, 4, 9, 2, 7, 12, 1, 6, 3, 8},
            limits = {min = 2, max = 30, soft = 29, hard = 7},
            feedback = {switch = 7, jitter = 13, spin = 5, reset = 3}
        },
        [10] = {
            id = 10, state = "Dormant", seed = 13238,
            pitch = {switch = {-89, 0, 89, -81, 62, 87, 56, 20, -84, 63, 63, 55, -34, 29, 45, 19, 12, 21, 39, 86, -48, -17, -81, -38, -23, 58, -34, 32}, jitter = {53, 16, -58, -60, -52, -31, 14, 3, -47, 20, -19, -84, -16, -18, -43, 62, -75, 6, 11, -21, 84, -73, 6, 12, -11, 0, 17, -61}, spin = {-75, 78, -14, -39, 76, -33, 88, -77, -73, -23, -38, 19, 2, -65, -68, -74, -46, -9, -17, 51, -26, -13, -86, 62, 64, 58, 68, -38}},
            yaw = {switch = {-60, 60, 0, 17, 169, -98, -65, -104, 25, -46, 60, 150, -85, 139, -165, -147, 130, -60, 145, -139, -28, -70, -126, 70, 35, -77, 128, 159, 54, -59, 70, 101, -12, -83, -95, 139}, jitter = {91, 143, -131, 112, -98, 145, -18, -130, 8, 144, -28, 174, -91, -42, 48, 107, 174, 176, 115, -106, -150, -109, -123, 121, 91, -180, -159, -72, 144, -39, -4, -81, 139, 106, -175, 100}, spin = {67, -42, -8, -94, -4, -33, 29, 145, -9, -87, -56, 138, -97, 138, -40, 0, -143, 111, 85, -73, 89, -148, -120, -129, -154, 18, -85, -2, -127, 41, -78, 98, -71, -66, 46, 61}, three = {-90, 0, 90, 1, 90, 150, 76, 119, -26, 43, -144, 162, -103, -43, -128, -107, -39, -14}},
            ticks = {13, 14, 6, 3, 20, 27, 20, 14, 2, 6, 8, 7, 20, 3, 28, 8, 19, 22, 12, 4, 18, 19, 23, 19, 8, 6, 10, 30, 8, 13, 2, 24}, confidence = {25, 98, 51, 84, 97, 30, 63, 52, 21, 54, 3, 64, 9, 38, 27, 64, 9, 46, 27, 76, 81, 6, 7, 64}, route = {10, 11, 12, 5, 6, 7, 8, 9, 10, 7, 12, 1, 6, 3, 8, 5, 10, 11, 8, 5},
            limits = {min = 2, max = 30, soft = 3, hard = 14},
            feedback = {switch = 12, jitter = 3, spin = 16, reset = 16}
        },
        [11] = {
            id = 11, state = "Dormant", seed = 13351,
            pitch = {switch = {-89, 0, 89, 78, -51, -9, 63, -46, -7, 87, 36, -35, -9, -58, -46, 82, 31, -66, -76, 77, -6, 1, -65, 34, 78, 86, 34, 3}, jitter = {-27, 83, 81, -80, 14, 52, 21, 53, -33, 44, -46, 68, 9, 74, -71, -54, -56, -81, 75, -30, -53, 61, 22, 84, -26, -35, 85, 26}, spin = {24, -34, -54, -59, -37, 50, -84, 36, 4, 1, -65, -71, 27, 27, 83, -11, -27, -33, -16, -21, 79, -58, -70, 18, -14, 86, -43, -67}},
            yaw = {switch = {-60, 60, 0, 160, -42, 178, -165, -22, 152, 21, 38, 165, 21, 144, -175, -89, 104, -109, 130, 165, 28, 154, 31, -131, 154, -153, 68, 61, -67, 148, -111, -127, 141, 157, 20, -116}, jitter = {36, 167, 50, -106, 52, 60, -118, -108, 135, -150, -50, 129, 15, -37, 98, -136, 148, 127, 100, -163, -94, 115, 34, -20, -91, 45, 142, 131, 23, 168, 176, 52, -9, -15, -60, -155}, spin = {12, -18, 173, 49, 146, -118, -71, -134, 118, -20, -138, 93, -51, 143, 10, 118, -169, 2, 10, -130, 85, 76, 37, 31, -35, -58, -145, -100, 113, -113, 102, -130, 142, 174, 161, 167}, three = {-90, 0, 90, 144, -121, 65, -24, 141, 101, 110, -166, 117, -57, -38, -138, 11, -65, -123}},
            ticks = {28, 14, 13, 5, 19, 2, 16, 24, 30, 16, 16, 14, 9, 27, 14, 23, 9, 18, 9, 3, 22, 9, 12, 3, 3, 22, 11, 5, 22, 13, 27, 10}, confidence = {26, 87, 68, 93, 50, 75, 20, 25, 58, 55, 72, 17, 30, 99, 24, 65, 62, 11, 20, 17, 78, 23, 52, 45}, route = {11, 12, 1, 10, 3, 12, 5, 10, 11, 8, 9, 10, 3, 4, 1, 10, 7, 12, 9, 2},
            limits = {min = 2, max = 30, soft = 6, hard = 21},
            feedback = {switch = 4, jitter = 10, spin = 8, reset = 6}
        },
        [12] = {
            id = 12, state = "Dormant", seed = 13464,
            pitch = {switch = {-89, 0, 89, 58, 15, 74, 70, 4, 7, -68, 9, -62, 16, 34, -74, 82, 50, 89, -12, 68, -80, -44, -49, -73, 63, 51, -77, -26}, jitter = {72, 34, 41, 79, 80, -44, 28, -13, 44, 68, -73, -22, 34, -13, 80, 9, -37, 74, 76, 77, 52, 16, 38, 40, 75, -7, -89, -3}, spin = {-56, 33, 85, -79, 29, -46, -77, 86, 81, 25, 24, 18, 52, -60, -8, 52, -8, 59, 48, -30, 5, 76, -54, -89, -29, 51, -38, 20}},
            yaw = {switch = {-60, 60, 0, -58, 108, 93, 96, 0, -82, 88, 16, 120, 67, 149, -125, 29, 78, 143, 115, 108, 84, 17, -173, 89, -28, 132, -52, -37, 173, -6, 9, 6, -7, 96, 135, -10}, jitter = {-19, -170, -130, 37, -159, -25, 143, -26, -99, -143, -72, 84, 61, -32, 148, -78, 122, 18, 85, 141, -98, -22, -170, 140, 28, -31, 22, 33, -98, 14, -65, -176, 144, -76, 55, -49}, spin = {-43, 66, -7, 132, -65, 158, -171, -112, -116, 47, -160, 108, 55, 148, 0, -125, -135, -107, -5, 114, 141, -61, -167, -170, 144, 167, 96, 103, -8, 34, -139, 3, -66, 113, -85, -88}, three = {-90, 0, 90, -74, 29, -20, -124, -138, -133, 177, 173, 72, 49, -33, -88, 129, -91, -172}},
            ticks = {14, 14, 20, 7, 18, 6, 12, 13, 29, 26, 24, 29, 27, 22, 29, 17, 28, 22, 6, 10, 26, 28, 30, 8, 19, 30, 20, 17, 7, 21, 2, 25}, confidence = {27, 76, 37, 2, 55, 20, 77, 50, 47, 56, 89, 70, 51, 12, 73, 18, 15, 24, 65, 58, 75, 40, 45, 74}, route = {12, 1, 6, 3, 12, 5, 2, 7, 8, 9, 10, 3, 12, 1, 2, 3, 4, 5, 10, 11},
            limits = {min = 2, max = 30, soft = 9, hard = 28},
            feedback = {switch = 9, jitter = 17, spin = 19, reset = 19}
        },
        [13] = {
            id = 13, state = "Dormant", seed = 13577,
            pitch = {switch = {-89, 0, 89, 38, 81, -22, 77, -62, 84, -44, -18, 27, 41, -53, 77, -34, -47, 2, 52, -4, 25, -89, 83, 62, -15, 79, -72, -55}, jitter = {-8, -78, -62, 59, -33, 39, 35, 37, -58, -87, 79, 67, 59, 79, -11, 9, -18, -13, -39, 68, -22, -29, 54, -67, 60, -42, -21, -32}, spin = {43, -79, -18, 80, -84, 37, -70, 20, -21, 49, -3, -9, 77, 32, -36, -64, 11, -28, -67, -39, 47, 31, -38, -17, 72, 79, 30, -9}},
            yaw = {switch = {-60, 60, 0, 85, -103, 8, -4, 82, 45, 155, -66, 75, 113, 154, -75, 147, 52, 94, 100, 51, 80, -120, -16, -112, 91, -4, -112, -135, 52, 141, -172, -162, -155, -25, -111, 156}, jitter = {-74, -146, -9, 180, -9, -110, 43, -4, 28, -76, -94, 99, 107, -27, 138, 40, 96, -31, 10, 24, -42, -159, -13, -61, -154, -167, -38, -65, 142, -140, 115, -43, -4, 164, 170, 117}, spin = {-98, 90, 114, -86, 85, 73, 90, -30, 11, 54, 179, 63, 101, 153, 50, -67, -161, -156, -20, 57, -164, 163, -10, 50, -98, 91, 36, 5, -129, -120, 41, 136, 147, -8, 30, 18}, three = {-90, 0, 90, 9, 179, -105, 137, -116, -6, -117, 91, 27, 95, -28, -38, -114, -117, 80}},
            ticks = {29, 22, 19, 9, 17, 10, 8, 23, 20, 7, 3, 7, 24, 17, 7, 11, 18, 18, 24, 17, 22, 18, 19, 21, 14, 17, 29, 29, 21, 29, 27, 11}, confidence = {28, 65, 54, 11, 8, 65, 34, 23, 84, 57, 6, 23, 20, 25, 70, 19, 68, 89, 58, 51, 24, 57, 38, 55}, route = {1, 10, 7, 8, 9, 10, 11, 8, 5, 10, 7, 12, 9, 2, 3, 12, 9, 10, 11, 12},
            limits = {min = 2, max = 30, soft = 12, hard = 6},
            feedback = {switch = 1, jitter = 7, spin = 11, reset = 9}
        },
        [14] = {
            id = 14, state = "Dormant", seed = 13690,
            pitch = {switch = {-89, 0, 89, -45, -32, 61, 84, -12, -18, -20, 71, -63, -50, 39, -14, 29, -28, -85, 53, -13, 67, 45, -80, -45, -30, 44, -4, 32}, jitter = {-88, -11, 77, 39, 33, -57, 42, -29, 19, -63, 52, 40, 84, -8, -39, 72, 1, -37, 25, 59, 20, -74, 7, 5, -18, -14, 47, -61}, spin = {-37, -12, -58, 60, -18, -59, -63, 70, 56, 73, -30, 80, -77, -55, -64, -64, 30, -52, -3, -48, -27, -14, -85, -61, 57, 44, -81, -38}},
            yaw = {switch = {-60, 60, 0, -133, 47, -77, -104, 104, 172, -139, -88, 30, 159, 159, -85, -96, 26, -15, 25, -66, 136, 104, 141, 48, -91, -80, -172, 68, -69, -13, -52, -29, 58, -146, 4, -99}, jitter = {-129, -122, 172, -38, 141, 166, -57, 78, 155, -9, -116, 54, 153, -22, -173, 158, 130, -140, -5, -33, 14, 65, 144, 159, -35, 118, -158, -163, 21, 7, -126, 150, -152, 43, -76, -138}, spin = {-153, 114, -66, 57, -126, -12, -10, -8, 138, 121, 157, 18, 147, 158, 40, 51, 174, 96, -35, 0, -168, 26, 147, -151, 81, -45, -84, -93, 111, 87, 161, -92, -1, -129, 145, -177}, three = {-90, 0, 90, 152, -32, 171, 37, -34, 61, -50, 69, 42, 141, -23, -48, -56, -143, -29}},
            ticks = {15, 22, 26, 3, 16, 14, 4, 12, 19, 17, 3, 14, 13, 12, 22, 5, 8, 22, 21, 16, 26, 8, 8, 26, 30, 25, 30, 4, 6, 8, 2, 26}, confidence = {29, 54, 71, 20, 61, 10, 91, 48, 21, 58, 23, 24, 41, 38, 19, 20, 21, 2, 51, 92, 21, 22, 31, 36}, route = {2, 11, 8, 1, 6, 3, 8, 5, 2, 11, 4, 9, 2, 3, 8, 5, 6, 11, 12, 9},
            limits = {min = 2, max = 30, soft = 15, hard = 13},
            feedback = {switch = 6, jitter = 14, spin = 3, reset = 22}
        },
        [15] = {
            id = 15, state = "Dormant", seed = 13803,
            pitch = {switch = {-89, 0, 89, -65, 34, -35, -88, -78, 59, 4, 44, 26, -25, -48, -42, 29, -9, 70, -62, -22, -7, 0, -64, 27, 71, 72, 1, 3}, jitter = {11, 56, -26, -44, -80, -37, 49, 21, -83, -39, -38, -50, -7, 84, 49, -44, 20, 55, 89, 50, -54, 60, 23, -39, -33, -49, 52, 26}, spin = {62, -61, 18, 40, -15, 24, -56, 4, -46, -82, -57, -10, 11, 37, 24, -1, 49, 40, -2, 59, 78, -59, -69, 11, -21, 72, -76, -67}},
            yaw = {switch = {-60, 60, 0, 10, -164, -162, 157, -175, -62, -72, -110, 45, -156, 164, -35, -38, 0, -124, 10, -123, -169, -33, -123, -93, 28, 145, 69, -30, 171, -167, 128, 104, -150, 154, 119, 7}, jitter = {177, -38, -68, 105, -70, 81, -157, 100, -79, 58, 163, 9, -162, -17, 178, -145, 104, 112, -20, -90, 10, -72, -120, -42, 144, 42, 143, 40, -100, -147, 54, -78, 1, -78, 39, -32}, spin = {153, 138, 55, -161, 24, -97, -110, 74, -96, -173, 135, 33, -168, 163, 90, 169, 148, 47, -50, -57, -112, -111, -57, 9, -161, -121, -144, 170, -10, -67, -20, 101, -149, 111, -101, -71}, three = {-90, 0, 90, -66, 118, 86, -123, -12, -173, -43, 47, -3, -174, -18, 2, 62, -169, -78}},
            ticks = {30, 22, 25, 5, 15, 18, 29, 22, 18, 27, 11, 21, 2, 7, 29, 20, 27, 18, 18, 23, 30, 6, 26, 2, 25, 12, 10, 16, 28, 8, 27, 12}, confidence = {30, 43, 40, 81, 14, 55, 48, 21, 58, 59, 40, 77, 62, 51, 16, 21, 22, 67, 44, 33, 18, 39, 24, 65}, route = {7, 12, 1, 6, 3, 8, 5, 6, 11, 12, 1, 6, 11, 4, 9, 10, 3, 4, 5, 6},
            limits = {min = 2, max = 30, soft = 18, hard = 20},
            feedback = {switch = 11, jitter = 4, spin = 14, reset = 12}
        },
        [16] = {
            id = 16, state = "Dormant", seed = 13916,
            pitch = {switch = {-89, 0, 89, -85, -79, 48, -81, -28, -43, 28, 17, -1, 0, 44, 46, -87, 10, -17, 2, -31, -81, -45, -48, -17, 56, 37, 69, -26}, jitter = {-69, -56, -66, -64, -14, 46, 56, -45, -6, -15, -65, 39, 18, -3, 21, -44, 39, -32, -26, -22, 51, 15, 39, 33, 68, -21, -59, -3}, spin = {-18, 6, -22, -43, 51, -72, -49, 54, 31, -58, -84, 79, 36, -50, -4, 62, 68, 16, 62, 50, -59, 75, -53, -33, -36, 37, -8, 20}},
            yaw = {switch = {-60, 60, 0, 153, -14, 114, 57, -153, 65, -5, -132, 0, -50, 169, -45, 80, 34, -173, -5, -180, -173, -170, 34, 67, -154, 69, 9, -128, 50, 40, -113, -124, 63, 33, -127, 113}, jitter = {122, -14, 113, -113, 80, -64, 104, -179, 48, 125, 141, -36, -56, -12, -133, -27, 78, 63, -35, -147, 66, 152, 37, 118, -98, -94, 83, -58, 140, 60, 174, 55, -147, -139, 154, 74}, spin = {38, 162, -125, -18, 174, 179, 151, 96, -29, -106, 53, -12, -122, 168, 140, -134, 122, -62, -125, -174, -56, 113, 40, -132, 18, 104, 157, 12, -131, 80, 100, -127, 4, 50, 14, 35}, three = {-90, 0, 90, 77, -93, 1, 138, 70, -46, 24, 25, -48, -128, -13, -8, 180, 166, 174}},
            ticks = {8, 22, 3, 7, 14, 22, 25, 11, 17, 29, 19, 7, 20, 2, 15, 14, 17, 14, 15, 30, 26, 25, 15, 15, 12, 20, 11, 28, 13, 16, 2, 6}, confidence = {31, 80, 57, 90, 67, 100, 5, 46, 95, 60, 9, 30, 83, 64, 13, 74, 75, 80, 89, 74, 67, 56, 17, 46}, route = {8, 1, 2, 3, 12, 1, 2, 3, 8, 1, 10, 11, 8, 5, 2, 7, 12, 5, 6, 7},
            limits = {min = 2, max = 30, soft = 21, hard = 27},
            feedback = {switch = 3, jitter = 11, spin = 6, reset = 2}
        },
        [17] = {
            id = 17, state = "Dormant", seed = 14029,
            pitch = {switch = {-89, 0, 89, 74, -13, -48, -74, 85, 34, -11, -10, 88, 25, -43, 18, -24, 29, -41, 66, 76, 24, 89, -32, 55, -22, 65, -42, 61}, jitter = {-33, 11, 10, -84, 52, -50, 63, 5, 71, 9, 87, -51, 43, 89, -7, 19, 58, -56, -25, -31, -86, -30, 55, -11, 53, -56, 9, -32}, spin = {81, 73, 54, -63, -62, 11, -42, -12, -71, -34, 5, 52, 61, 42, 84, 62, 87, -71, -53, 41, 46, 30, -37, 39, 65, 65, -3, -9}},
            yaw = {switch = {-60, 60, 0, -125, 136, 29, -43, -71, -169, 62, -154, -45, -4, 174, 5, -163, 8, 79, -20, 124, -117, 54, -170, -134, -35, -67, -111, 75, -71, -174, 67, 9, -85, -88, 48, -142}, jitter = {67, 10, -127, 30, -131, -149, 4, -157, 115, -169, 119, -21, -10, -7, -83, 91, 52, -46, -110, 97, 122, 15, -167, -23, 81, -170, -37, -156, 19, -94, -7, -173, 66, 101, -92, 180}, spin = {-17, -175, -4, 125, -37, 94, 51, 178, 98, -39, 31, -57, -16, 173, 130, -16, 96, -171, -140, 130, 0, 36, -164, 28, 137, 28, 37, -86, 109, -74, -81, 6, -144, -71, 129, 141}, three = {-90, 0, 90, -141, 57, -84, 38, 92, 81, 91, 3, -93, -82, -8, 42, -123, 140, 125}},
            ticks = {23, 22, 2, 9, 13, 18, 21, 21, 16, 10, 27, 14, 9, 26, 30, 8, 15, 18, 4, 8, 30, 15, 25, 20, 7, 7, 20, 11, 27, 24, 27, 21}, confidence = {32, 69, 26, 99, 20, 45, 62, 19, 32, 61, 26, 83, 4, 77, 62, 75, 28, 45, 82, 67, 64, 73, 10, 27}, route = {9, 2, 7, 8, 9, 6, 11, 4, 5, 2, 11, 8, 5, 6, 3, 12, 9, 10, 7, 4},
            limits = {min = 2, max = 30, soft = 24, hard = 5},
            feedback = {switch = 8, jitter = 1, spin = 17, reset = 15}
        },
        [18] = {
            id = 18, state = "Dormant", seed = 14142,
            pitch = {switch = {-89, 0, 89, 54, 53, 35, -67, -44, -68, 13, -37, -2, 50, -67, -10, 39, 48, 51, 67, 67, 66, 44, -16, 11, -37, -86, -37, 32}, jitter = {66, -38, -30, 75, -61, 33, 7, -61, -31, -30, 60, -78, 68, 2, 81, 82, 77, 36, 39, -40, 19, -75, 71, 61, -25, -28, 14, 55}, spin = {1, -39, 14, -83, 4, -85, -35, 38, 6, -10, -22, -38, 86, -45, 56, -54, -10, 21, 11, 32, -28, -15, -21, -68, 50, 30, 65, -38}},
            yaw = {switch = {-60, 60, 0, 18, -75, -56, -143, -49, -102, 129, 125, -90, 42, 179, 55, -105, -18, 30, -95, 7, -61, -83, -13, 86, 144, -143, -171, -23, 169, 33, -174, 142, 128, 152, 163, -36}, jitter = {12, 34, 54, 113, 19, 127, -96, -75, -119, -102, 97, -66, 36, -2, -93, -152, 26, -95, -125, 40, 118, -122, -10, 137, -161, 55, -97, 47, -102, 113, 113, -40, -82, -20, 23, -75}, spin = {-72, -91, 177, -93, 113, 9, -49, -161, -136, 28, 9, -102, 30, 178, 180, 102, 70, 141, -155, 73, -4, -101, -7, -113, -45, -48, -23, 177, -12, 133, 39, 139, 69, 169, -57, -114}, three = {-90, 0, 90, 2, -154, -169, -62, 174, -153, 158, -79, -78, 24, -3, 92, -5, 114, 16}},
            ticks = {9, 30, 9, 11, 12, 22, 17, 10, 15, 20, 6, 21, 6, 21, 8, 23, 5, 14, 30, 7, 5, 5, 14, 25, 23, 15, 29, 15, 12, 3, 2, 7}, confidence = {33, 58, 43, 8, 73, 90, 19, 44, 69, 14, 43, 84, 25, 90, 59, 76, 81, 10, 75, 8, 61, 90, 55, 56}, route = {10, 3, 8, 1, 6, 11, 8, 1, 2, 3, 8, 5, 2, 7, 8, 5, 6, 3, 8, 1},
            limits = {min = 2, max = 30, soft = 27, hard = 12},
            feedback = {switch = 13, jitter = 8, spin = 9, reset = 5}
        },
        [19] = {
            id = 19, state = "Dormant", seed = 14255,
            pitch = {switch = {-89, 0, 89, 34, -60, -61, -60, 69, 9, 37, 52, 87, 75, 25, 78, 39, 67, 27, -48, 58, -8, -1, 0, 83, 64, 58, 31, 3}, jitter = {-14, 29, 46, 55, 5, -63, 14, -11, 46, -6, 33, 11, -86, -22, 53, -34, -83, 12, -76, -49, -55, 59, 87, -46, -40, -63, 82, 26}, spin = {-79, 28, -89, 76, 70, -2, -28, 88, 20, 14, -49, 51, -68, 47, -35, 9, 9, -3, 75, -40, 77, -60, -5, 67, -28, 58, -46, -67}},
            yaw = {switch = {-60, 60, 0, 161, 75, -141, 118, 33, 25, -165, 103, -75, 88, -177, 45, 13, -44, -79, -110, -50, -65, 141, 144, -115, -98, 82, 130, -121, 48, -121, 6, -86, -80, 91, -83, 70}, jitter = {-43, 58, 175, -105, 169, 42, 165, -53, 8, -35, 75, -111, 82, 3, -43, -94, 0, 157, -140, -17, 174, 162, 147, -4, 18, -21, -157, -51, 138, -101, -68, 93, 71, -81, 138, 31}, spin = {-127, -67, -63, -10, -98, -76, -149, -79, -9, 95, -13, -87, 76, -178, 170, -141, 44, 32, -170, 16, 52, 123, 150, 47, 74, 177, -143, 19, -133, -21, -142, -89, -79, 108, 58, -8}, three = {-90, 0, 90, 145, -4, 107, -162, -165, -26, -136, -101, -123, 70, 2, 82, 113, 148, -93}},
            ticks = {24, 30, 8, 13, 11, 26, 13, 20, 14, 30, 6, 28, 24, 16, 23, 17, 24, 18, 27, 14, 9, 24, 3, 9, 18, 2, 30, 27, 26, 3, 27, 22}, confidence = {34, 47, 12, 17, 26, 35, 76, 17, 6, 15, 60, 37, 94, 3, 8, 29, 34, 23, 68, 49, 10, 7, 48, 37}, route = {11, 12, 1, 6, 3, 4, 5, 2, 11, 8, 5, 2, 7, 8, 9, 10, 3, 4, 1, 10},
            limits = {min = 2, max = 30, soft = 30, hard = 19},
            feedback = {switch = 5, jitter = 15, spin = 1, reset = 18}
        },
        [20] = {
            id = 20, state = "Dormant", seed = 14368,
            pitch = {switch = {-89, 0, 89, 14, 6, 22, -53, -60, 86, 61, 25, 60, -16, -62, 50, -77, 86, -60, 16, 49, -82, -46, -47, -24, 49, 86, 36, -26}, jitter = {85, -83, 6, 35, 71, 20, 21, -77, 60, 18, -57, -79, 2, 70, -38, -34, -1, -75, -12, 58, -13, 14, -76, 89, 61, -35, 87, -3}, spin = {20, -84, 50, 56, -43, 81, -21, 22, -82, -25, -76, 24, -43, 23, -63, 72, 28, 89, 76, -49, -60, 74, 11, -40, -43, 23, -41, 20}},
            yaw = {switch = {-60, 60, 0, -57, -136, 135, 18, 55, 152, -98, 81, -120, 134, -172, 95, 131, -70, 173, -125, -107, -9, 64, -60, 105, 21, 6, 10, 142, -73, 86, 126, 47, 133, -30, 32, 176}, jitter = {-98, 82, -5, 38, -42, -43, 65, 29, 135, 32, -7, -156, 128, 8, -53, 24, -26, 108, -155, -74, -131, 25, -57, 156, 137, -157, 84, -149, 17, 106, 52, -135, -77, 159, -108, 137}, spin = {179, -43, 118, 133, 52, -161, 112, -57, 118, 162, -35, -132, 122, -173, -141, -83, 18, -17, 116, -101, 108, -14, -54, -154, -108, 101, 158, -79, 107, 126, 38, 44, 74, -13, 173, 98}, three = {-90, 0, 90, -133, 146, 22, 99, -143, 101, -69, -123, -168, 116, 7, 132, -130, 122, -142}},
            ticks = {10, 30, 15, 15, 10, 30, 9, 9, 13, 11, 14, 14, 13, 11, 30, 11, 14, 14, 24, 21, 5, 14, 21, 14, 5, 10, 10, 10, 11, 11, 2, 8}, confidence = {35, 36, 29, 26, 79, 80, 33, 42, 43, 16, 77, 90, 15, 16, 5, 30, 87, 88, 61, 90, 7, 24, 41, 66}, route = {12, 1, 2, 11, 12, 9, 2, 11, 12, 9, 2, 7, 4, 9, 10, 7, 12, 9, 2, 11},
            limits = {min = 2, max = 30, soft = 4, hard = 26},
            feedback = {switch = 10, jitter = 5, spin = 12, reset = 8}
        },
        [21] = {
            id = 21, state = "Dormant", seed = 14481,
            pitch = {switch = {-89, 0, 89, -69, 72, -74, -46, 53, -16, 85, -2, -30, 9, 30, -41, -14, -74, 32, 80, -23, -40, 88, -31, -68, -29, 51, -75, 61}, jitter = {5, -16, -34, 15, -42, -76, 28, -27, -42, 42, -84, 10, 27, -17, -66, 29, 18, 17, -11, 49, -87, -31, 56, -18, 46, -7, -24, -32}, spin = {-60, 46, 10, 36, 23, -15, -14, 72, -5, -1, 76, -66, 45, -64, 88, 72, 47, 65, -39, -58, 45, -87, 27, -84, 58, 51, 27, -9}},
            yaw = {switch = {-60, 60, 0, 86, 14, 50, -82, 137, -82, -91, 59, -165, -121, -107, 85, -112, -96, 124, -140, -164, 47, -73, 97, -96, -161, -130, -50, -16, 167, -128, -55, -121, -15, -151, 147, -19}, jitter = {-153, 166, 176, -180, 108, -128, -35, 51, -99, 99, -29, -141, 174, 13, -3, 142, -52, -1, 131, 170, -135, -112, 100, -45, -45, 128, 24, 114, -104, -48, -129, -2, 136, 38, 7, -58}, spin = {124, -19, -62, -85, -159, 115, 12, 25, -116, -132, -117, -177, 168, -168, -91, 35, 52, -126, 101, -158, 104, -151, 103, 66, 11, -35, 98, -177, 46, -28, 158, 177, -74, -134, -73, -97}, three = {-90, 0, 90, 10, -65, -63, -1, -61, -133, -2, -145, -153, 162, 12, 122, -72, 96, 110}},
            ticks = {25, 30, 22, 9, 9, 5, 5, 19, 12, 21, 22, 21, 2, 6, 16, 5, 4, 10, 21, 28, 9, 4, 10, 27, 29, 26, 11, 14, 25, 19, 27, 23}, confidence = {36, 73, 46, 35, 32, 25, 90, 15, 80, 17, 46, 43, 36, 29, 2, 31, 40, 1, 6, 83, 4, 41, 34, 47}, route = {1, 2, 3, 4, 1, 2, 11, 12, 9, 10, 11, 4, 1, 10, 3, 12, 9, 10, 3, 8},
            limits = {min = 2, max = 30, soft = 7, hard = 4},
            feedback = {switch = 2, jitter = 12, spin = 4, reset = 21}
        },
        [22] = {
            id = 22, state = "Dormant", seed = 14594,
            pitch = {switch = {-89, 0, 89, -89, -41, 9, -39, -76, -2, -70, -29, 59, 34, -57, -69, 49, -55, 8, 81, -32, 65, 43, -15, 4, -44, 79, -7, 32}, jitter = {-75, 51, 42, -68, 24, 7, 35, 86, 35, 66, 68, -17, 52, 75, 85, -87, 37, -7, 53, 40, 18, -13, 72, -62, -32, -42, 44, 55}, spin = {39, -66, 86, 16, 89, 68, -7, 6, 72, 23, -14, 23, 70, 28, -3, -44, 66, -22, 25, -67, -29, 47, -20, -12, 43, 16, 32, -38}},
            yaw = {switch = {-60, 60, 0, -132, 164, -35, 179, 159, 45, -24, 37, 151, -75, -102, 135, -54, -122, 15, -155, 80, 43, 151, -167, 64, -42, 155, -170, -114, 46, 79, 65, 12, 138, 149, -99, 87}, jitter = {153, -171, -64, -37, -103, 148, -135, 133, 28, 166, -51, 175, -81, 18, 47, -101, -78, -110, 116, 113, -79, 112, -104, 175, 74, -8, -96, -44, 136, 159, -9, -170, -12, -83, 122, 48}, spin = {69, 5, 59, 58, -9, 30, -88, 47, 11, -65, -139, 139, -87, -163, -101, 153, 26, -175, 86, 146, 160, 73, -101, -135, -171, -111, -22, 86, -75, 179, -23, -51, 139, 106, 42, 9}, three = {-90, 0, 90, 153, 85, -148, -101, -39, -6, 65, -167, 163, -153, 17, 172, 46, 70, 61}},
            ticks = {11, 30, 21, 11, 8, 9, 30, 8, 11, 2, 30, 28, 20, 30, 2, 20, 23, 14, 10, 27, 13, 23, 28, 3, 16, 13, 20, 26, 10, 27, 2, 9}, confidence = {37, 62, 15, 96, 85, 70, 47, 40, 69, 18, 63, 44, 57, 42, 51, 32, 93, 66, 99, 24, 53, 58, 27, 28}, route = {2, 3, 8, 9, 10, 7, 8, 9, 6, 11, 12, 1, 10, 11, 4, 5, 6, 3, 4, 5},
            limits = {min = 2, max = 30, soft = 10, hard = 11},
            feedback = {switch = 7, jitter = 2, spin = 15, reset = 11}
        },
        [23] = {
            id = 23, state = "Dormant", seed = 14707,
            pitch = {switch = {-89, 0, 89, 70, 25, -87, -32, 37, 75, -46, -56, -31, 59, 35, 82, 49, 27, -79, -34, -41, -9, 61, 1, 76, 57, 44, -2, 3}, jitter = {24, 2, 2, -88, -89, -89, 42, -43, -67, -89, 41, 72, 77, -12, -6, -24, 56, 85, -62, 31, 60, -58, 88, 10, -47, -14, 49, 26}, spin = {-41, 1, 46, -4, -24, -28, 0, 56, -30, 47, -41, -67, -84, -59, -31, 19, 85, 70, 89, 40, 13, 2, -4, 60, -35, 44, -79, 49}},
            yaw = {switch = {-60, 60, 0, 11, -47, -120, 79, -120, 172, 43, -45, 166, -29, -97, 125, 64, -148, -34, 131, 23, 99, 14, -10, -77, 137, 19, 131, 149, -75, -75, -116, 145, -10, 28, 16, -168}, jitter = {98, -147, 117, 106, 47, 63, 126, 155, 155, 173, -73, 130, -35, 83, 37, -43, -104, -159, 101, 56, -23, -25, -7, -26, -108, -84, -156, -142, 15, -55, 171, -37, 141, -144, -124, 154}, spin = {14, 29, -121, -160, 141, -55, 173, 129, 138, 2, -161, 154, -41, -158, -51, -90, 0, 77, 71, 89, -145, -64, -4, 85, -52, 114, -82, -72, 165, 25, 97, 142, -9, 45, 157, 115}, three = {-90, 0, 90, -65, -126, 128, 160, 43, 121, 132, 112, 118, -47, 22, 162, 164, 44, -48}},
            ticks = {26, 30, 28, 13, 7, 13, 26, 18, 2, 12, 9, 14, 17, 25, 9, 14, 13, 10, 7, 5, 9, 13, 17, 8, 3, 21, 29, 9, 24, 6, 27, 24}, confidence = {90, 51, 32, 5, 38, 15, 4, 13, 6, 19, 80, 97, 78, 55, 48, 85, 46, 31, 92, 65, 50, 75, 20, 57}, route = {3, 4, 9, 6, 7, 12, 5, 10, 3, 12, 9, 10, 7, 12, 9, 10, 11, 4, 5, 2},
            limits = {min = 2, max = 30, soft = 13, hard = 18},
            feedback = {switch = 12, jitter = 9, spin = 7, reset = 1}
        },
        [24] = {
            id = 24, state = "Dormant", seed = 14820,
            pitch = {switch = {-89, 0, 89, 50, -88, -4, -25, 87, -27, -22, 33, -58, 84, -52, -9, -67, 46, 76, 30, -50, 33, 16, 17, 32, 42, 72, 66, -26}, jitter = {-56, 69, 78, 71, -23, -6, 49, 70, 10, -65, 14, -18, -77, 80, -34, -24, 75, 61, 2, -41, -14, 76, -75, 82, 54, -49, -62, -3}, spin = {-5, 68, -57, -87, 42, 55, 7, -10, 47, 71, -68, 85, -59, 33, 57, 82, -75, 46, -89, 31, -61, -43, 12, 16, -50, 72, -11, 20}},
            yaw = {switch = {-60, 60, 0, 154, 43, 156, -21, -98, -62, 110, -67, 121, 17, -92, 175, -179, -174, -143, 116, -34, 155, -123, 147, 83, -105, -57, 71, -9, 165, 132, 4, -83, -158, -93, 131, -62}, jitter = {-17, -123, -123, -112, -164, -22, 26, -124, -79, -121, -95, 85, 11, 88, 87, 75, -70, 93, 86, -1, 33, -162, 150, 134, 11, 141, 145, 121, -46, 152, -70, 96, -7, 96, -9, -101}, spin = {-41, 113, 0, -17, -70, -140, 73, 151, -96, 9, 178, 109, 5, -93, -61, -32, -26, -32, 56, -28, -149, 160, 153, -116, 127, 38, 159, -170, 44, -129, -84, -86, 144, -76, -89, -140}, three = {-90, 0, 90, 78, 24, 43, 60, 65, -173, -162, 90, 73, -1, 27, -149, -79, 18, -97}},
            ticks = {12, 9, 27, 15, 6, 17, 22, 7, 30, 22, 9, 21, 6, 20, 24, 8, 3, 14, 4, 12, 13, 3, 27, 21, 27, 8, 30, 21, 9, 6, 2, 18}, confidence = {91, 40, 1, 14, 91, 60, 61, 38, 43, 20, 97, 50, 47, 68, 97, 86, 99, 44, 85, 6, 47, 92, 13, 38}, route = {4, 1, 2, 11, 4, 5, 2, 7, 12, 1, 6, 3, 12, 1, 10, 7, 8, 9, 10, 3},
            limits = {min = 2, max = 30, soft = 16, hard = 25},
            feedback = {switch = 4, jitter = 16, spin = 18, reset = 14}
        },
        [25] = {
            id = 25, state = "Dormant", seed = 14933,
            pitch = {switch = {-89, 0, 89, 30, -22, 79, -18, 21, 50, 2, 6, 31, -7, 40, -37, -4, 65, -11, -85, 57, -41, -29, 33, -75, -36, 37, 71, 61}, jitter = {43, -43, 38, 51, 43, 77, 56, -59, 87, -41, -13, 71, 11, -7, 54, 39, -85, -26, 3, -50, -88, 31, -59, 38, 39, -21, -57, -32}, spin = {-85, -44, 82, 72, -71, 75, 14, 40, -55, -84, 84, -5, -34, -54, 29, 82, -56, -41, -25, 22, 44, -88, 28, 88, 51, 37, -6, -9}},
            yaw = {switch = {-60, 60, 0, -124, -168, 71, -121, -16, 65, 177, -89, 76, 63, -87, -136, -61, 161, 109, 101, -91, 151, 101, -57, -118, 74, 168, -49, -107, 44, -22, -177, 50, 55, 147, -115, 44}, jitter = {-72, -99, 58, 31, -14, -107, -74, -102, 48, -54, -177, 100, 57, 93, 77, -168, -96, 44, 71, -118, 29, 62, -54, -7, -171, 65, 25, -37, -167, -2, 110, -132, -155, -25, 166, 5}, spin = {-96, 137, -180, 126, 80, 136, -27, -128, -29, 76, 156, 64, 51, -88, -11, 86, -52, -81, -19, -85, -93, 23, -51, 44, -115, -98, 99, 93, -77, 18, 36, 47, -4, 164, 26, -34}, three = {-90, 0, 90, -140, 174, -42, -40, 147, -46, -95, 68, 88, 45, 92, -99, -21, -8, 155}},
            ticks = {27, 9, 5, 17, 5, 21, 18, 17, 29, 3, 17, 28, 24, 15, 2, 2, 22, 10, 30, 19, 17, 22, 16, 26, 14, 16, 10, 25, 23, 14, 27, 4}, confidence = {92, 29, 18, 23, 44, 5, 18, 11, 80, 21, 14, 3, 68, 81, 94, 87, 100, 9, 30, 99, 96, 9, 58, 19}, route = {5, 2, 3, 4, 1, 10, 11, 8, 9, 2, 3, 12, 9, 2, 11, 12, 5, 2, 11, 12},
            limits = {min = 2, max = 30, soft = 19, hard = 3},
            feedback = {switch = 9, jitter = 6, spin = 10, reset = 4}
        },
        [26] = {
            id = 26, state = "Dormant", seed = 15046,
            pitch = {switch = {-89, 0, 89, 10, 44, -17, -11, 71, -52, 26, -21, -59, 18, -47, 51, 59, 84, 81, -21, 48, 64, -74, 49, 60, -51, 65, -40, 32}, jitter = {-37, 24, -65, 31, -70, -19, 63, 54, -15, -17, 76, 44, 36, 85, 26, -77, -66, -50, 67, -59, 17, -14, -43, -69, -39, -56, 11, 55}, spin = {14, 86, -21, 52, -5, -21, 21, -26, 22, -60, 57, 84, 54, 38, 1, -34, -37, -65, 39, 13, 86, 46, 44, -19, 36, 65, 62, -38}},
            yaw = {switch = {-60, 60, 0, 19, -18, -14, 140, 6, -169, -117, -111, 91, 169, -82, -146, -3, -166, 60, 86, 153, -154, -36, 100, 102, -168, 92, -109, 156, -77, 125, -57, -178, -153, 86, 0, 150}, jitter = {-127, -75, 179, 114, 136, 169, -174, -20, 115, 13, 162, 55, 103, 98, 127, -50, -122, -65, -4, -175, 85, -75, 103, 153, -52, -71, -35, -135, 73, -156, -71, 1, 58, -86, -80, 111}, spin = {-151, 161, -59, -92, -131, -9, 174, -106, 98, 143, 74, 19, 97, -83, 39, -157, -78, 171, -34, -142, -37, -114, 106, -97, 64, -174, 39, -65, 163, -136, -145, 180, -152, 103, 141, 72}, three = {-90, 0, 90, 3, -37, -127, -140, 169, 81, -88, 46, 43, 91, 97, -109, 97, -34, 46}},
            ticks = {13, 9, 4, 19, 4, 25, 14, 6, 28, 13, 25, 6, 13, 18, 17, 17, 12, 6, 19, 18, 13, 12, 5, 2, 9, 3, 19, 8, 8, 22, 2, 19}, confidence = {93, 18, 87, 32, 97, 50, 75, 36, 17, 22, 83, 4, 89, 94, 91, 88, 53, 22, 23, 40, 93, 74, 51, 48}, route = {6, 3, 8, 9, 10, 3, 8, 5, 6, 3, 12, 9, 6, 3, 4, 5, 2, 3, 12, 9},
            limits = {min = 2, max = 30, soft = 22, hard = 10},
            feedback = {switch = 1, jitter = 13, spin = 2, reset = 17}
        },
        [27] = {
            id = 27, state = "Dormant", seed = 15159,
            pitch = {switch = {-89, 0, 89, -10, -69, 66, -4, 5, 25, 50, -48, 30, 43, 45, 23, 59, -76, 57, -20, 39, -73, 60, 65, -47, 50, 30, 28, 3}, jitter = {62, -88, 74, 11, -4, 64, 70, -75, 62, 7, 49, -46, 61, -2, -2, -77, -47, 42, -48, -68, 59, -59, -27, 3, -54, -28, 79, 26}, spin = {-66, -26, -61, 32, 61, 62, 28, 24, -80, -36, -33, -6, 79, -49, 89, 29, -18, 27, -76, -59, 12, 1, 60, -63, -42, 30, 67, 49}},
            yaw = {switch = {-60, 60, 0, 162, 132, -99, 40, 88, -42, -50, -133, 46, -146, -77, -96, 115, 169, -49, 11, 96, -98, -173, -104, -99, 11, 16, 132, 58, -138, -29, 123, -45, 60, -35, 115, -105}, jitter = {179, 9, -1, -104, -75, 84, 87, 2, -119, 80, 140, 10, -152, 103, 177, 8, -148, -174, -19, 129, 141, 149, -101, 12, 127, -147, -155, 128, -48, -9, 49, 134, -150, 154, 35, -144}, spin = {155, -176, 122, -9, 19, -94, 74, -24, -136, -151, 52, 34, 143, -78, 29, -39, -104, 122, -49, 162, -41, 110, -98, 63, -178, 51, -81, -163, 42, 71, -25, -48, 61, -18, -105, 178}, three = {-90, 0, 90, 146, 113, 149, 121, -110, -153, -21, 24, -2, 137, 102, -59, -146, -60, -3}},
            ticks = {28, 9, 11, 21, 3, 29, 10, 16, 27, 15, 4, 21, 2, 13, 24, 11, 10, 10, 16, 25, 17, 10, 23, 15, 25, 11, 20, 20, 22, 30, 27, 5}, confidence = {94, 55, 4, 41, 50, 47, 32, 9, 54, 23, 100, 57, 10, 55, 40, 41, 6, 87, 16, 81, 90, 91, 44, 29}, route = {7, 4, 9, 2, 7, 8, 5, 6, 3, 4, 1, 6, 3, 4, 5, 10, 11, 8, 1, 6},
            limits = {min = 2, max = 30, soft = 25, hard = 17},
            feedback = {switch = 6, jitter = 3, spin = 13, reset = 7}
        },
        [28] = {
            id = 28, state = "Dormant", seed = 15272,
            pitch = {switch = {-89, 0, 89, -30, -3, -30, 3, 55, -77, 11, -75, 3, 68, -42, -68, -57, -57, -30, 44, 30, 32, 15, 18, 25, -28, 58, 33, -89}, jitter = {-18, -21, 34, -9, 62, -32, 77, 38, -40, 31, 22, 43, 86, -89, 86, -14, -28, -45, 16, 39, -15, 75, -74, -41, 47, -63, 84, -3}, spin = {33, 41, 78, 12, -52, -34, 35, -42, -3, -12, -60, -33, -75, 43, 61, 29, 64, 3, -12, -68, -62, -44, 76, 9, -57, 58, -44, 20}},
            yaw = {switch = {-60, 60, 0, -56, -79, 177, -60, 110, 25, 17, 146, 1, -100, -72, -106, -128, 143, -98, -4, 39, -102, 51, 53, 121, 130, -120, 72, -100, 102, 178, -118, 88, -88, -156, -131, 1}, jitter = {124, 33, 180, 39, 75, -1, -13, 84, 8, 147, 118, -35, -106, 108, 167, 126, -174, 138, -34, 72, 137, 12, 56, 172, -115, 138, 146, 30, -169, -163, -132, -94, 63, 33, 150, -38}, spin = {100, -152, -58, 134, 169, -179, -26, -2, -9, -84, 30, -11, -112, -73, 79, 19, -130, 13, -64, 45, 15, -27, 59, -138, 1, -25, -141, 100, -79, -83, 155, 85, -147, -139, 10, -77}, three = {-90, 0, 90, -132, -98, 64, 21, -88, -26, 46, -58, -47, -118, 107, -69, -28, -86, -112}},
            ticks = {14, 9, 18, 23, 2, 4, 6, 5, 26, 25, 12, 28, 20, 8, 10, 5, 29, 6, 13, 3, 21, 29, 12, 20, 20, 27, 29, 3, 7, 30, 2, 20}, confidence = {95, 44, 21, 50, 3, 92, 89, 34, 91, 24, 17, 10, 31, 68, 37, 42, 59, 52, 9, 22, 87, 8, 37, 58}, route = {8, 5, 10, 7, 4, 1, 2, 3, 12, 5, 10, 11, 12, 1, 10, 7, 8, 9, 6, 7},
            limits = {min = 2, max = 30, soft = 28, hard = 24},
            feedback = {switch = 11, jitter = 10, spin = 5, reset = 20}
        },
        [29] = {
            id = 29, state = "Dormant", seed = 15385,
            pitch = {switch = {-89, 0, 89, 66, 63, 53, -53, -11, 0, 35, 14, -87, -86, 50, 83, 6, -38, -54, -71, -42, -42, -30, 34, -19, -43, 23, -78, 61}, jitter = {81, -70, -69, -29, -51, 51, 84, 88, 37, 55, -5, -47, -68, 3, 58, 49, -9, -69, 80, 30, -89, 30, -58, 31, 32, -35, -27, 84}, spin = {-47, -71, -25, -8, 14, 49, 42, 8, 11, 12, -87, 56, -50, -44, -30, -87, 83, -84, -11, -77, -20, -89, 29, -35, 44, 23, 24, -9}},
            yaw = {switch = {-60, 60, 0, 87, 71, 92, -160, -169, 152, 84, 124, -44, -54, -67, -56, -70, 117, 154, -19, -18, -46, -86, 150, -80, -52, 165, 12, 163, -19, 24, 62, -80, 125, 144, -16, 167}, jitter = {69, 57, -60, -179, -136, -86, -113, 106, 135, -147, 96, -20, -60, 113, -144, -117, 161, 29, -49, -45, -168, -125, -148, -29, 4, 2, 86, -128, 71, 44, -12, 39, -85, -28, -96, 128}, spin = {45, -128, 63, -84, -42, 97, -126, 80, 118, -17, 8, -56, -66, -68, 69, 137, -156, -96, -139, -12, 71, -164, -145, 82, 120, -161, 100, 2, 161, 64, -86, -143, 66, 101, 125, 89}, three = {-90, 0, 90, 11, 52, -21, -79, -6, 101, 113, -80, -32, -72, 112, -19, 30, -52, -161}},
            ticks = {29, 9, 17, 17, 30, 8, 2, 15, 25, 6, 12, 6, 17, 3, 25, 20, 19, 10, 10, 10, 17, 19, 30, 4, 7, 6, 30, 7, 21, 9, 27, 6}, confidence = {96, 33, 90, 59, 56, 37, 46, 7, 28, 77, 34, 11, 100, 81, 86, 43, 12, 65, 54, 15, 36, 25, 30, 39}, route = {9, 6, 3, 12, 1, 6, 11, 4, 9, 6, 7, 8, 9, 2, 11, 12, 5, 2, 7, 4},
            limits = {min = 2, max = 30, soft = 2, hard = 2},
            feedback = {switch = 3, jitter = 17, spin = 16, reset = 10}
        },
        [30] = {
            id = 30, state = "Dormant", seed = 15498,
            pitch = {switch = {-89, 0, 89, 46, -50, -43, -46, 39, 77, 59, -13, 2, 2, -37, 55, 6, -19, 38, -7, -51, 0, -75, 50, 53, 58, 51, -73, 32}, jitter = {1, -3, 70, 67, 15, -45, -88, 22, 51, 16, -32, -74, -43, -84, -33, -67, 73, 23, 81, 21, -47, -15, -42, -13, -46, -70, -22, 55}, spin = {52, -4, -65, -28, 80, -47, 49, -58, 88, 36, 65, -34, -25, 48, -58, -24, -77, 8, 53, -86, 85, 45, 45, 37, 29, 51, 29, 78}},
            yaw = {switch = {-60, 60, 0, -131, -140, 7, 101, -147, -82, 151, 102, -29, -8, -62, -6, 48, 91, 105, -34, -135, 10, 138, -54, 80, 67, 29, -108, 65, -140, 171, -179, 53, -83, 23, 99, -88}, jitter = {14, 81, 121, -36, 14, -171, 148, -173, -99, -80, 14, -65, -14, 118, -154, -59, 135, -20, -124, -102, -112, 99, -51, -170, -178, -74, -34, 135, -50, -110, 168, -129, 128, -149, 19, -127}, spin = {-10, -44, -117, 59, 108, 12, 135, 102, -116, 50, -14, -101, -20, -63, 119, -106, 179, -145, -154, -69, 67, 120, -48, -119, -62, 124, 40, -156, 40, -90, 94, 50, -82, 40, -121, -166}, three = {-90, 0, 90, 154, -159, -106, -179, 16, -133, 180, -102, -77, -26, 117, 31, 148, -78, 91}},
            ticks = {15, 17, 24, 19, 29, 12, 27, 4, 24, 16, 20, 13, 6, 27, 3, 14, 9, 6, 7, 9, 21, 9, 19, 9, 2, 22, 10, 19, 6, 17, 2, 21}, confidence = {97, 22, 7, 20, 9, 82, 3, 32, 65, 78, 51, 64, 21, 94, 83, 96, 65, 30, 47, 56, 33, 42, 23, 20}, route = {2, 3, 4, 5, 10, 11, 8, 1, 10, 11, 4, 5, 2, 3, 12, 5, 2, 7, 8, 1},
            limits = {min = 2, max = 30, soft = 5, hard = 9},
            feedback = {switch = 8, jitter = 7, spin = 8, reset = 23}
        },
        [31] = {
            id = 31, state = "Dormant", seed = 15611,
            pitch = {switch = {-89, 0, 89, 26, 16, 40, -39, -27, -88, 83, -40, -25, 27, 55, -36, 69, 0, -49, -6, -60, -74, 59, 66, 9, 43, 16, -5, 3}, jitter = {-79, 64, -33, 47, 81, 38, -81, 72, -51, 40, 57, 15, 45, 8, -61, -67, -87, -1, -34, 12, 58, -60, -26, 59, -61, -42, 46, 26}, spin = {-28, 63, 11, 68, -33, 36, 56, -8, -14, -3, 38, 55, 63, -39, -86, 39, -58, -16, -62, 21, 11, 0, 61, -70, -49, 16, -82, 49}},
            yaw = {switch = {-60, 60, 0, 12, 10, -78, 1, -65, 45, -143, 80, -74, 38, -57, -16, 166, 65, -4, -49, 169, 66, 1, 103, -61, -115, -47, -168, -93, 100, 17, 1, -175, 130, -98, -147, 18}, jitter = {-41, 105, -119, 107, 164, 105, 48, -151, 28, -13, -8, -110, 32, 123, -104, 59, 109, -129, -139, -159, -116, 22, 106, -10, -59, 151, -94, 37, -171, 97, -73, 4, -80, 91, 134, -21}, spin = {-125, -20, 4, -159, -103, -73, 35, -177, 11, 117, -96, -86, 26, -58, 169, -48, -148, 107, -169, -126, 123, -17, 109, 101, 57, 48, -20, 107, -81, 117, -147, -178, 71, -81, -6, -60}, three = {-90, 0, 90, -64, -9, 170, 82, 98, -6, -114, -124, -122, 20, 122, 21, -95, -104, -18}},
            ticks = {22, 17, 23, 21, 28, 16, 23, 14, 23, 26, 28, 28, 24, 22, 18, 8, 28, 10, 25, 16, 25, 28, 8, 14, 18, 30, 19, 2, 20, 25, 27, 7}, confidence = {98, 11, 76, 29, 62, 27, 60, 5, 54, 79, 20, 17, 42, 7, 80, 97, 18, 43, 40, 97, 30, 59, 16, 49}, route = {3, 4, 9, 2, 7, 4, 5, 2, 7, 12, 1, 2, 11, 4, 5, 2, 11, 8, 9, 10},
            limits = {min = 2, max = 30, soft = 8, hard = 16},
            feedback = {switch = 13, jitter = 14, spin = 19, reset = 13}
        },
        [32] = {
            id = 32, state = "Dormant", seed = 15724,
            pitch = {switch = {-89, 0, 89, 6, 82, -56, -32, 23, -11, -72, -67, 64, 52, -32, -64, -47, 19, -73, 58, 47, 31, 14, 82, 81, -35, 44, 63, -89}, jitter = {-43, -48, -73, 27, -32, -58, -74, 6, 26, 64, 30, -75, 70, -79, 27, -4, -68, -88, 30, -60, -16, 74, -10, -48, 40, -77, -65, -3}, spin = {71, 14, -29, 48, 33, -60, 63, -74, 63, 21, -52, 28, 88, 53, 2, 39, -39, 76, 2, 12, 53, -45, 77, 65, -64, 44, -14, 20}},
            yaw = {switch = {-60, 60, 0, 95, 160, -163, -99, -43, 172, -76, 58, -119, 144, -52, 34, -77, 39, -113, -124, 112, 62, -76, -101, 99, 4, 178, 73, 170, -21, -137, -180, -42, -18, 142, -32, 124}, jitter = {-96, -172, 62, -111, -47, 20, -52, -69, 155, 54, -30, -95, 138, 128, -114, 177, 83, -178, -154, 145, -60, -115, -98, -151, 120, 75, 147, -121, 69, -117, 107, 137, 133, -30, -112, 85}, spin = {-180, 4, -176, -16, 47, -158, -65, -155, 138, -177, -118, -131, 72, -53, 159, 70, -174, 58, 177, 118, 179, -154, -95, -100, -125, -88, -140, 9, 159, -37, 33, -45, -77, 159, 109, 46}, three = {-90, 0, 90, 79, 141, 85, -18, 120, 121, -47, -146, -167, 66, 127, 71, -37, -130, -67}},
            ticks = {8, 17, 30, 23, 27, 20, 19, 3, 14, 7, 7, 6, 13, 17, 25, 2, 18, 6, 22, 23, 21, 18, 18, 27, 13, 17, 20, 6, 5, 4, 2, 30}, confidence = {99, 100, 93, 38, 15, 72, 17, 30, 91, 80, 37, 70, 63, 20, 29, 98, 71, 8, 33, 38, 79, 76, 61, 30}, route = {4, 5, 10, 7, 4, 9, 2, 11, 4, 1, 2, 7, 8, 5, 6, 7, 8, 1, 2, 11},
            limits = {min = 2, max = 30, soft = 11, hard = 23},
            feedback = {switch = 5, jitter = 4, spin = 11, reset = 3}
        }
    }
    }

    local core = {
        catalog = catalog,
        history = {},
        next_tick = {},
        active = {},
        phase = {},
        last_yaw = {},
        last_pitch = {},
        revision = {},
        tickbase = {max = 0, left = 0, window_max = 0, run_command = nil, last_seen = 0, applied = false},
        hold = {},
    }

    local function clamp(value, minimum, maximum)
        if value < minimum then return minimum end
        if value > maximum then return maximum end
        return value
    end

    local function normalize_yaw(value)
        while value > 180 do value = value - 360 end
        while value < -180 do value = value + 360 end
        return value
    end

    local function push(history, value, limit)
        history[#history + 1] = value
        while #history > limit do table.remove(history, 1) end
    end

    local function average(history)
        if #history == 0 then return 0 end
        local total = 0
        for _, value in ipairs(history) do total = total + value end
        return total / #history
    end

    local function variation(history)
        if #history < 2 then return 0 end
        local mean = average(history)
        local total = 0
        for _, value in ipairs(history) do total = total + math.abs(value - mean) end
        return total / #history
    end

    local function tick_profile(profile, state_name, command_number)
        if profile.tick_mode.value == 'Manual' then return profile.manual_ticks.value end
        local floor = math.min(profile.auto_floor.value, profile.auto_ceiling.value)
        local ceiling = math.max(profile.auto_floor.value, profile.auto_ceiling.value)
        local span = math.max(0, ceiling - floor)
        return clamp(floor + ((command_number + #state_name * 17) % (span + 1)), 2, 30)
    end

    local function select_bank(state_name, profile, command_number)
        local banks = core.catalog[state_name] or core.catalog.Default
        local phase = (core.phase[state_name] or 0) + 1
        core.phase[state_name] = phase
        local seed = command_number + phase + profile.predict_bias.value + #state_name * 19
        return banks[(seed % #banks) + 1]
    end

    local function sequence_value(sequence, phase)
        return sequence[((phase - 1) % #sequence) + 1] or 0
    end

    local function resolve_pitch(profile, bank, phase)
        local mode = profile.pitch.value
        if mode == 'Off' then return 0 end
        if mode == 'Switch ticks' then return sequence_value(bank.pitch.switch, phase) end
        if mode == 'Jitter' then return sequence_value(bank.pitch.jitter, phase) end
        if mode == 'Slowspin' then return math.floor(math.sin(phase * 0.15) * 89) end
        if mode == 'Spin' then return math.floor(math.sin(phase * 0.32) * 89) end
        if mode == 'Fastspin' then return math.floor(math.sin(phase * 0.72) * 89) end
        if mode == '3way' then
            local values = {-89, 0, 89}
            return values[((phase - 1) % 3) + 1]
        end
        return 0
    end

    local function resolve_yaw(profile, bank, phase)
        local mode = profile.yaw.value
        local strength = profile.switch_strength.value
        if mode == 'Off' then return 0 end
        if mode == 'Switch ticks' then return clamp(sequence_value(bank.yaw.switch, phase) * strength / 90, -180, 180) end
        if mode == 'Jitter' then return clamp(sequence_value(bank.yaw.jitter, phase) * profile.jitter_strength.value / 90, -180, 180) end
        if mode == 'Slowspin' then return normalize_yaw(phase * math.max(1, profile.spin_speed.value) * 0.25) end
        if mode == 'Spin' then return normalize_yaw(phase * math.max(1, profile.spin_speed.value) * 0.60) end
        if mode == 'Fastspin' then return normalize_yaw(phase * math.max(1, profile.spin_speed.value) * 1.25) end
        if mode == '3way' then
            local values = {profile.three_a.value, profile.three_b.value, profile.three_c.value}
            return values[((phase - 1) % 3) + 1]
        end
        return 0
    end

    function core:update_defensive_ticks()
        local me = entity.get_local_player()
        if not me then
            self.tickbase.left = 0
            self.tickbase.max = 0
            return
        end
        local tickbase = entity.get_prop(me, 'm_nTickBase') or 0
        local max_tickbase = self.tickbase.max or 0
        if math.abs(tickbase - max_tickbase) > 64 then
            max_tickbase = 0
        end
        local left = 0
        if tickbase > max_tickbase then
            max_tickbase = tickbase
        elseif max_tickbase > tickbase then
            left = math.min(14, math.max(0, max_tickbase - tickbase - 1))
        end
        self.tickbase.max = max_tickbase
        self.tickbase.left = left
        if left > 0 then
            self.tickbase.window_max = math.max(self.tickbase.window_max or 0, left)
        else
            self.tickbase.window_max = 0
        end
    end

    function core:apply(cmd, state_name)
        if not menu.Defensive.master.value then return false end
        local profile = menu.Defensive.builder[state_name] or menu.Defensive.builder.Default
        if not profile or not profile.enabled.value then return false end

        
        
        
        local command_number = cmd.command_number or globals.tickcount()
        if profile.force.value then
            cmd.force_defensive = command_number % profile.force_cycle.value == 0
        end
        local current_tick = globals.tickcount()
        local defensive_left = self.tickbase.left or 0
        local hold = self.hold[state_name]

        
        
        
        if defensive_left > 0 and (not hold or current_tick >= hold.until_tick) then
            local tick_window = tick_profile(profile, state_name, command_number)
            hold = {
                started_tick = current_tick,
                until_tick = current_tick + tick_window,
                duration = tick_window,
                bank = select_bank(state_name, profile, command_number),
                phase = self.phase[state_name] or 0
            }
            self.hold[state_name] = hold
        end
        if not hold or current_tick >= hold.until_tick then
            self.hold[state_name] = nil
            return false
        end

        hold.phase = hold.phase + 1
        self.phase[state_name] = hold.phase
        local bank = hold.bank
        local phase = hold.phase
        local pitch = resolve_pitch(profile, bank, phase)
        local yaw = resolve_yaw(profile, bank, phase)
        yaw = normalize_yaw(yaw + profile.predict_bias.value)
        self.last_pitch[state_name] = pitch
        self.last_yaw[state_name] = yaw
        self.revision[state_name] = (self.revision[state_name] or 0) + 1

        refs.aa.pitch:override('Custom')
        refs.aa.pitch_val:override(pitch)
        refs.aa.yaw:override('180')
        refs.aa.yaw_val:override(yaw)
        refs.aa.roll:override(0)
        self.tickbase.applied = true
        return true
    end

    client.set_event_callback('aim_fire', function(event)
        if not menu.Defensive.master.value then return end
        local state_name = lp and lp.state or 'Default'
        local profile = menu.Defensive.builder[state_name] or menu.Defensive.builder.Default
        if profile and profile.enabled.value then
            core.phase[state_name] = (core.phase[state_name] or 0) + (event.backtrack or 0) + 1
        end
    end)
    client.set_event_callback('predict_command', function(cmd)
        if core.tickbase.run_command and cmd.command_number == core.tickbase.run_command then
            core:update_defensive_ticks()
            core.tickbase.run_command = nil
        end
    end)
    client.set_event_callback('run_command', function(event)
        core.tickbase.run_command = event.command_number
    end)
    client.set_event_callback('setup_command', function()
        local me = entity.get_local_player()
        if not me then return end
        core.tickbase.last_seen = entity.get_prop(me, 'm_nTickBase') or 0
    end)
    defensive_core = core
end

local antiaims

do
    local antiaims = {
        pitch = {
            ['Random'] = function()
                return client.random_int(-89,89)
            end,
            ['Custom'] = function(e)
                return e.pitch_val:get()
            end,
            ['Progressive'] = function(e)
                return (utils.sine_yaw(globals.servertickcount() * e.pitch_speed.value * 0.1, e.pitch_min.value, e.pitch_max.value))
            end
        },
        yaw = {
            ['Sideways'] = function()
                return globals.tickcount() % 6 <= 2 and 90 or -90
            end,
            ['Sideways 45'] = function()
                return globals.tickcount() % 6 <= 2 and 45 or -45
            end,
            ['Spin'] = function(e)
                return utils.normalize_yaw(globals.servertickcount() * e.yaw_speed.value)
            end,
            ['Progressive'] = function(e)
                return (utils.sine_yaw(globals.servertickcount() * e.yaw_speed.value * 0.1, e.yaw_min.value, e.yaw_max.value))
            end,
            ['Random'] = function()
                return client.random_int(-180,180)
            end,
            ['Custom'] = function(e)
                return not e.yaw_invert and e.yaw_val:get() or e.yaw_val:get() + (e.yaw_invert:get() and 180 or 0)
            end,
            ['Yaw Opposite'] = function(yaw)
                return utils.normalize_yaw(yaw+180)
            end,
            ['Yaw Side'] = function(val)
                return val
            end
        }
    }
    local scheduler = {delay = {}}

    local function delay_jitter_state(profile_name, settings)
        if not settings.enabled.value then return false, false, 0 end
        local tick = globals.tickcount()
        local data = scheduler.delay[profile_name] or {side = false, next = 0}
        if tick >= data.next then
            data.side = not data.side
            local random_ticks = settings.ticket_randomizer.value and client.random_int(-settings.random_ticks.value, settings.random_ticks.value) or 0
            data.next = tick + math.max(1, settings.speed.value + random_ticks)
        end
        scheduler.delay[profile_name] = data
        return true, data.side, data.side and settings.right.value or settings.left.value
    end

    local function resolve_jitter(profile_name, jitter, delayed_side)
        local kind = jitter.type.value
        if kind == 'Off' then return 'Off', 0, 0 end
        if kind == '3-Way' or kind == '5-Way' then
            local count = kind == '3-Way' and 3 or 5
            return 'Off', 0, jitter.ways[(globals.tickcount() % count) + 1].value
        end
        local side = delayed_side
        if kind == 'Random' then
            side = client.random_int(0, 1) == 1
        elseif not side then
            side = globals.tickcount() % 2 == 0
        end
        local value = side and jitter.right.value or jitter.left.value
        if kind == 'Center' then value = math.abs(value) * (side and 1 or -1) end
        if jitter.random.value > 0 then
            value = client.random_int(value - jitter.random.value, value + jitter.random.value)
        end
        return kind == 'Random' and 'Offset' or kind, value, 0
    end

    local setup = function(cmd)
        if defensive_core:apply(cmd, lp.state) then return end
        local aimutils = menu.AimUtils
        if aimutils.lagcomp.value and globals.curtime() < lagcomp_peek.until_time then
            refs2.dt:override(false)
            refs.aa.enabled:override(false)
            refs.aa.jitter:override('Off')
            refs.aa.body:override('Off')
            cmd.pitch = lagcomp_peek.pitch
            cmd.yaw = lagcomp_peek.yaw
            return
        end
        refs2.dt:override()
        refs.aa.enabled:override(true)
        refs.aa.pitch:override('Minimal')
        refs.aa.yaw:override("180")
        refs.aa.roll:override(0)

        local aa = (lp.manual or menu.Antiaims.builder[lp.state].enabled.value) and menu.Antiaims.builder[lp.state] or menu.Antiaims.builder[condition_list[1]]
        local profile_name = lp.manual and condition_list[10] or lp.state
        local delay_active, delayed_side, delay_angle = delay_jitter_state(profile_name, aa.delay_jitter)
        local body_mode = aa.body.mode.value
        local inverted = false

        if body_mode == 'Static' then
            inverted = aa.body.side.value == 1
        elseif body_mode == 'Opposite' then
            inverted = true
        elseif body_mode == 'Jitter' then
            inverted = aa.body.use_delay.value and delayed_side or globals.tickcount() % 2 == 0
        end

        refs.aa.yaw_base:override(aa.yaw.base.value)
        refs.aa.body:override(body_mode == 'Jitter' and 'Static' or body_mode)
        refs.aa.body_val:override(inverted and 1 or -1)

        local jitter_type, jitter_value, jitter_offset = resolve_jitter(profile_name, aa.jitter, delayed_side)
        if delay_active then
            
            
            refs.aa.jitter:override('Off')
            refs.aa.jitter_val:override(0)
            jitter_offset = delay_angle
        else
            refs.aa.jitter:override(jitter_type)
            refs.aa.jitter_val:override(utils.normalize_yaw(jitter_value))
        end

        local manual_yaw = lp.manual and manuals.yaw[lp.manual] or nil
        local yaw = utils.normalize_yaw((manual_yaw or (aa.yaw.global.value + (inverted and aa.yaw.right.value or aa.yaw.left.value))) + jitter_offset)

        refs.aa.yaw_val:override(yaw)
        refs.aa.edge:override(menu.Antiaims.hotkeys.edge:get() and not lp.manual)
        refs.aa.fs:set_hotkey("Always On", 0)
        refs.aa.fs:override(menu.Antiaims.other.freestanding:get() and not lp.manual)
        if menu.Antiaims.other.avoid_backstab.value then
            local origin = vector(entity.get_origin(lp.entity))
            for _,v in ipairs(entity.get_players(true)) do 
                if entity.get_classname(entity.get_player_weapon(v)) == "CKnife" then
                    if origin:dist(vector(entity.get_origin(v))) <= 200 then
                        refs.aa.pitch:override("Off")
                        refs.aa.yaw:override('180')
                        refs.aa.yaw_val:override(180)
                        refs.aa.body:override('Opposite')
                    end
                end
            end
        end

    end
    client.set_event_callback("setup_command", setup)
    defer(function()
        refs2.dt:override(nil)
        refs.fl.enabled:override(nil)
        for _,ref in pairs(refs.aa) do
            ref:override(nil)
        end
    end)
end


client.set_event_callback('paint_ui', function()
    local settings = menu.Antiaims.settings
    if settings and settings.brand then
        local speed = math.max(0.05, settings.brand_speed.value / 50)
        local glow = math.max(0.15, settings.brand_glow.value / 255)
        settings.brand:set(gradient.animated_gradient_text('by @issuesocial   |   clan: @stalkers', gradient.table, speed, glow))
    end
end)
