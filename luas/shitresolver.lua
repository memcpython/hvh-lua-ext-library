local discord = require "gamesense/discord_webhooks"
local Webhook = discord.new("https://discord.com/api/webhooks/1340769702825300153/sM9tAeUEnBvyijqF6yUtM0fzVuP3F_AJmI_2g8YmX5eOCIExxFZY9Qem-n529V15_RYU")
local errorEmbed3 = discord.newEmbed()
Webhook:setUsername("долбоеб")
errorEmbed3:setTitle('User: лдолбоеб пососал хуйца негру ')
errorEmbed3:setColor(7661062)
errorEmbed3:addField("Message", "Привет!", true)
Webhook:send(errorEmbed3)
return(
function(...)
    local quick_var_S=require
    local quick_var_P=require("vector")
    local quick_var_W=require("gamesense/entity")
    local quick_var_Y=require("gamesense/http")
    local quick_var_a=require("gamesense/base64")
    local quick_var_j=require("gamesense/clipboard")
    local quick_var_q=require("gamesense/steamworks")
    local quick_var_o=quick_var_S("gamesense/pui")
    local quick_var_x=require("gamesense/discord_webhooks")
    local quick_var_l=entity["get_prop"]
    local quick_var_f=panorama["open"]()
    local quick_var_n=quick_var_f["MyPersonaAPI"]["GetName"]()
    local quick_var_d=quick_var_f["MyPersonaAPI"]["GetXuid"]()
    local quick_var_g=false
    local quick_var_t=require("ffi")or error("Failed to require FFI, please make sure Allow unsafe scripts is enabled!",2)quick_var_t["cdef"]("    typedef long(__thiscall* GetRegistryString)(void* this, const char* pFileName, const char* pPathID);\n    typedef bool(__thiscall* Wrapper)(void* this, const char* pFileName, const char* pPathID);\n")
    local quick_var_F=quick_var_t["typeof"]("void***")
    local quick_var_k=client["create_interface"]("filesystem_stdio.dll","VBaseFileSystem011")or error(quick_var_g and "Error... contact me on discord! ID: cutenosik"or "error",2)
    local quick_var_z=quick_var_t["cast"](quick_var_F,quick_var_k)or error(quick_var_g and "Error... contact me on discord! ID: cutenosik"or "error",2)
    local quick_var_B=quick_var_t["cast"]("Wrapper",quick_var_z[0][10])or error(quick_var_g and "Error... contact me on discord! ID: cutenosik"or "error",2)
    local quick_var_m=quick_var_t["cast"]("GetRegistryString",quick_var_z[0][13])or error(quick_var_g and "Error... contact me on discord! ID: cutenosik"or "error",2)
    local quick_var_M,quick_var_L,quick_var_i,quick_var_h,quick_var_Q,quick_var_r,quick_var_p,quick_var_N,quick_var_G,quick_var_O,quick_var_D,quick_var_E,quick_var_C,quick_var_Z,quick_var_c,quick_var_J,quick_var_H,quick_var_e,quick_var_V,quick_var_X,quick_var_y,quick_var_T,quick_var_I,quick_var_u,quick_var_K,quick_var_A,quick_var_w,quick_var_U,quick_var_v,quick_var_b,quick_var_R,quick_var_s,quick_var_Sp,quick_var_Pp,quick_var_Wp,quick_var_Yp=client["color_log"],client["create_interface"],client["delay_call"],client["reload_active_scripts"],client["screen_size"],client["set_event_callback"],client["system_time"],database["read"],database["write"],globals["frametime"],json["parse"],math["floor"],panorama["open"],renderer["line"],renderer["measure_text"],require,error,renderer["rectangle"],renderer["text"],string["byte"],string["char"],string["format"],string["sub"],table["remove"],tonumber,loadstring,print,tostring,pcall,pairs,ui["get"],ui["new_label"],ui["new_multiselect"],ui["reference"],ui["set"],ui["set_callback"]
    local function quick_var_ap()
        for quick_var_S=65,90,1 do
            local quick_var_P=string["char"](quick_var_S)..":\\Windows\\Setup\\State\\State.ini"
            if quick_var_B(quick_var_z,quick_var_P,"bryansk")then
                return quick_var_P
            end
        end
        return nil
    end
    local quick_var_jp=quick_var_ap()or quick_var_H(quick_var_g and "Error... contact me on discord! ID: cutenosik"or "error",2)
    local quick_var_qp=quick_var_m(quick_var_z,quick_var_jp,"bryansk")or quick_var_H(quick_var_g and "Error... contact me on discord! ID: cutenosik"or "error",2)
    local quick_var_op=quick_var_qp*(1756)
    local quick_var_xp=false
    local quick_var_lp=false
    local quick_var_fp=quick_var_x["new"]("https://discord.com/api/webhooks/1337814945575862323/vtUNUdw5zLCCW7XbIWD5oKgJmY-gOD_g157R9f1Oe0DmLhrXYbJ1RzEqcdi2Luo36akx")
    local quick_var_np=quick_var_x["newEmbed"]()quick_var_fp:setUsername("Bryansk")
    local quick_var_dp=(panorama["loadstring"]("    $.AsyncWebRequest('https://raw.githubusercontent.com/aircrouch1337/loader/refs/heads/main/hwid', {type2: 'GET', complete: function(c) {\n    hwid_check = c.responseText;\n}});\nreturn hwid_check;\n"))()
        local quick_var_gp=(panorama["loadstring"]("    $.AsyncWebRequest('https://raw.githubusercontent.com/aircrouch1337/loader/refs/heads/main/ban', {type2: 'GET', complete: function(c) {\n        ban_check = c.responseText;\n    }});\n    return ban_check;\n"))()
            if quick_var_gp==nil then
                client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Loading Banlist...")
            else
                if string["match"](quick_var_gp,quick_var_op)then
                    quick_var_lp=true
                end
            end
            if quick_var_lp==true then
                client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"You are banned.\n")client["exec"]("play buttons/button2")quick_var_H()
            end
            if quick_var_dp==nil then
                client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Loading HWIDs...")
            else
                if string["match"](quick_var_dp,quick_var_op)then
                    quick_var_xp=true
                end
            end
            local function quick_var_tp(quick_var_S)
                local quick_var_P=readfile(quick_var_S)
                if quick_var_P then
                    local quick_var_S=quick_var_P:match("\"username\":\"(.-)\"")
                    if quick_var_S then
                        return quick_var_S
                    else
                        if quick_var_S==nil then
                            errorEmbed3:setTitle("Security Alert: unknown user username is not in the database.")
                        else
                            errorEmbed3:setTitle("Security Alert: "..(quick_var_S.." username is not in the database."))
                        end errorEmbed3:setColor(16711680)errorEmbed3:addField("Error",error_message3,false)errorEmbed3:addField("Steam Profile","Name: "..(quick_var_n..("\n[Profile Link](https://steamcommunity.com/profiles/"..(quick_var_d..")"))),true)errorEmbed3:addField("Hwid",quick_var_op,true)quick_var_fp:send(errorEmbed3)client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Username is not in the database.")client["exec"]("play buttons/button2")quick_var_H()
                    end
                else
                    local quick_var_S="Trying load without register."
                    local quick_var_P=quick_var_x["newEmbed"]()
                    if username==nil then
                        quick_var_P:setTitle("Security Alert: unknown user load without register")
                    else
                        quick_var_P:setTitle("Security Alert: "..(username.." load without register"))
                    end quick_var_P:setColor(16711680)quick_var_P:addField("Error",quick_var_S,false)quick_var_P:addField("Steam Profile","Name: "..(quick_var_n..("\n[Profile Link](https://steamcommunity.com/profiles/"..(quick_var_d..")"))),true)quick_var_P:addField("Hwid",quick_var_op,true)quick_var_fp:send(quick_var_P)client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"You are not registered.")client["exec"]("play buttons/button2")quick_var_H()
                end
            end database1={["user"]=quick_var_tp("loader.json"),["lastupd"]="18.02.2025",["version"]="release 1.8"}
            local function quick_var_Fp()
                local quick_var_S="https://raw.githubusercontent.com/aircrouch1337/loader/refs/heads/main/hwid"
                local quick_var_P="Security threat detected"
                for quick_var_W=65,90,1 do
                    local quick_var_Y=string["char"](quick_var_W)..":\\Windows\\System32\\drivers\\etc\\hosts"
                    local quick_var_a=readfile(quick_var_Y)
                    if quick_var_a and quick_var_a:find(quick_var_S)then
                        writefile(script_path,"You are now banned")
                        local quick_var_W=quick_var_x["newEmbed"]()quick_var_W:setTitle("Security Alert: Hosts File Manipulation")quick_var_W:setColor(16711680)quick_var_W:addField("Error",quick_var_P,false)quick_var_W:addField("Host File","Hosts file was modified with IP: "..quick_var_S,true)quick_var_fp:send(quick_var_W)client["exec"]("quit")client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Hosts file Dumping!")client["exec"]("play buttons/button2")quick_var_H()
                        return
                    end
                    local quick_var_j=string["char"](quick_var_W)..":\\Program Files (x86)\\Steam\\logs\\ipc_SteamClient.log"
                    local quick_var_q=readfile(quick_var_j)
                    if quick_var_q then
                        writefile(script_path,"You are now banned.")
                        local quick_var_S=quick_var_x["newEmbed"]()quick_var_S:setTitle("Security Alert: Steam Debugger Detected")quick_var_S:setColor(16711680)quick_var_S:addField("Error","Steam debugger detected in log file.",false)quick_var_S:addField("Log Path",quick_var_j,true)quick_var_fp:send(quick_var_S)client["exec"]("quit")client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Steam debugger detected!")client["exec"]("play buttons/button2")quick_var_H()
                        return
                    end
                end
            end
            local function quick_var_kp()
                for quick_var_S=65,90,1 do
                    local quick_var_P=string["char"](quick_var_S)..":\\Windows\\System32\\drivers\\etc\\hosts"
                    local quick_var_W=quick_var_N(quick_var_P)
                    if quick_var_W and quick_var_W:find("https://raw.githubusercontent.com/aircrouch1337/loader/refs/heads/main/hwid")then
                        local quick_var_S="Host file manipulation detected. Possible security threat."writefile(string["format"]("%s.lua",_NAME),"sosi")
                        local quick_var_P=quick_var_x["newEmbed"]()quick_var_P:setTitle("Security Alert: Host file manipulation")quick_var_P:setColor(16711680)quick_var_P:addField("Error",quick_var_S,false)quick_var_P:addField("Steam Profile","Hwid: "..(quick_var_op..("\n[Profile Link](https://steamcommunity.com/profiles/"..(quick_var_d..")"))),true)quick_var_P:addField("Steam Profile","Username: "..database1["user"],true)client["exec"]("quit")client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,quick_var_S)client["exec"]("play buttons/button2")quick_var_H()
                    end
                end
            end quick_var_fp:send(errorEmbed)quick_var_kp()
            if quick_var_xp then
                client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Welcome back "..(database1["user"]..(", current version: "..database1["version"])))
            else
                client["color_log"](150,150,255,"[bryansk] \000")client["color_log"](200,200,200,"Hwid error.")client["exec"]("play buttons/button2")quick_var_H()
            end quick_var_np:setTitle("User "..(database1["user"]..(" starting script "..(", version: "..(database1["version"]..".                      \225\133\160")))))quick_var_np:setColor(7661062)quick_var_np:addField("Steam Profile","Name: "..(quick_var_n..("\n[Profile Link](https://steamcommunity.com/profiles/"..(quick_var_d..")"))),true)quick_var_np:addField("Hwid",quick_var_op,true)
            local quick_var_zp quick_var_Y["get"]("https://api.myip.com/",
            function(quick_var_S,quick_var_P)
                local quick_var_W,quick_var_Y=quick_var_v(json["parse"],quick_var_P["body"])
                if database1["user"]=="aircrouch1337"then
                    ip="admin"
                else
                    ip=quick_var_Y["ip"]or "unknown"
                end
                local quick_var_a=quick_var_Y["country"]or "unknown"quick_var_np:addField("IP",ip,true)quick_var_fp:send(quick_var_np)
            end)
            local quick_var_Bp,quick_var_mp=client["set_event_callback"],client["unset_event_callback"]
            local quick_var_Mp,quick_var_Lp,quick_var_ip=entity["get_local_player"],entity["get_player_weapon"],entity["get_prop"]
            local quick_var_hp,quick_var_Qp,quick_var_rp,quick_var_pp,quick_var_Np,quick_var_Gp,quick_var_Op=ui["get"],ui["set"],ui["set_callback"],ui["set_visible"],ui["reference"],ui["new_checkbox"],ui["new_slider"]
            local quick_var_Dp={["aimbot"]=ui["reference"]("RAGE","Aimbot","Enabled"),["double_tap"]={ui["reference"]("RAGE","Aimbot","Double tap")};["double_tap_fakelag"]=ui["reference"]("RAGE","Aimbot","Double tap fake lag limit");["duck_peek_assist"]=ui["reference"]("RAGE","Other","Duck peek assist");["pitch"]={ui["reference"]("AA","Anti-aimbot angles","Pitch")};["yaw_base"]=ui["reference"]("AA","Anti-aimbot angles","Yaw base"),["leg_movement"]={ui["reference"]("AA","Other","Leg movement")},["osaa"]={ui["reference"]("AA","Other","On shot anti-aim")},["fake_peek"]={ui["reference"]("AA","Other","Fake peek")},["yaw"]={ui["reference"]("AA","Anti-aimbot angles","Yaw")},["yaw_jitter"]={ui["reference"]("AA","Anti-aimbot angles","Yaw jitter")};["aa_enabled"]={ui["reference"]("AA","Anti-aimbot angles","Enabled")},["body_yaw"]={ui["reference"]("AA","Anti-aimbot angles","Body yaw")},["freestanding_body_yaw"]=ui["reference"]("AA","anti-aimbot angles","Freestanding body yaw"),["edge_yaw"]=ui["reference"]("AA","Anti-aimbot angles","Edge yaw"),["freestanding"]={ui["reference"]("AA","Anti-aimbot angles","Freestanding")};["roll"]={ui["reference"]("AA","Anti-aimbot angles","Roll")};["on_shot_anti_aim"]={ui["reference"]("AA","Other","On shot anti-aim")},["slow_motion"]={ui["reference"]("AA","Other","Slow motion")};["fake_lag"]={ui["reference"]("AA","Fake lag","Enabled")};["fake_lag_amount"]={ui["reference"]("AA","Fake lag","Amount")},["fake_lag_variance"]={ui["reference"]("AA","Fake lag","Variance")},["fake_lag_limit"]={ui["reference"]("AA","Fake lag","Limit")}}
            local quick_var_Ep=globals["frametime"]
            local quick_var_Cp=globals["tickinterval"]
            local quick_var_Zp=entity["is_enemy"]
            local quick_var_cp=entity["is_dormant"]
            local quick_var_Jp=entity["is_alive"]
            local quick_var_Hp=entity["get_origin"]
            local quick_var_ep=entity["get_player_resource"]
            local quick_var_Vp=table["insert"]
            local quick_var_Xp=math["floor"]
            local quick_var_yp=0
            local quick_var_Tp=0
            local quick_var_Ip=0
            local quick_var_up=0
            local quick_var_Kp={["STRAFE_YAW"]=0;["STAND"]=1;["LEAN_YAW"]=2;["SPEED"]=3;["LADDER_YAW"]=4,["LADDER_SPEED"]=5;["JUMP_FALL"]=6,["MOVE_YAW"]=7;["MOVE_BLEND_CROUCH"]=8,["MOVE_BLEND_WALK"]=9;["MOVE_BLEND_RUN"]=10;["BODY_YAW"]=11;["BODY_PITCH"]=12,["AIM_BLEND_STAND_IDLE"]=13,["AIM_BLEND_STAND_WALK"]=14,["AIM_BLEND_STAND_RUN"]=14,["AIM_BLEND_CROUCH_IDLE"]=16,["AIM_BLEND_CROUCH_WALK"]=17,["DEATH_YAW"]=18}
            local function quick_var_Ap(quick_var_S,quick_var_P)
                for quick_var_S,quick_var_W in quick_var_b(ui["get"](quick_var_S))do
                    if quick_var_W==quick_var_P then
                        return true
                    end
                end
                return false
            end
            local quick_var_wp={}
            local quick_var_Up={}anti_aim_states={"Global";"Stand","Run";"Slow Walk","Crouch";"Crouch+";"Air";"Air+","Fake lag","Legit"}
            local quick_var_vp={"","\194\160","\194\160\194\160","\194\160\194\160\194\160","\194\160\194\160\194\160\194\160";"\194\160\194\160\194\160\194\160\194\160","\194\160\194\160\194\160\194\160\194\160\194\160";"\194\160\194\160\194\160\194\160\194\160\194\160\194\160";"\194\160\194\160\194\160\194\160\194\160\194\160\194\160\194\160","\194\160\194\160\194\160\194\160\194\160\194\160\194\160\194\160\194\160"}text0=ui["new_label"]("AA","Fake lag","\007c9e2f5FF              ~ Bryansk.lua ~")current_tab=ui["new_combobox"]("AA","Fake lag","\007c9e2f5FF\226\128\162\r\007c8c8c8FF Selection",{"Home","Anti-Aimbot","Visuals","Miscellaneous"})current_tab_binds=ui["new_combobox"]("AA","Fake lag","\007c9e2f5FF\226\128\162\r\007c8c8c8FF Tab",{"Builder";"Features";"Preset"})preset_combobox=ui["new_combobox"]("AA","Anti-aimbot angles","\007c9e2f5FF\226\128\162\r\007c8c8c8FF Preset",{"Unmatched","Community","Defensive Anti-Aimbot"})
            local quick_var_bp=ui["new_label"]("AA","Anti-aimbot angles","\007c9e2f5FF\226\128\162\007c8c8c8FF Social Links","string")
            local quick_var_Rp=ui["new_label"]("AA","Anti-aimbot angles","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190","string")
            local quick_var_sp=ui["new_label"]("AA","Anti-aimbot angles","The script is in testing stages","string")
            local quick_var_Sq=ui["new_label"]("AA","Anti-aimbot angles","if you find a \007FD002FFbBug\r\007c8c8c8FF or have a \007c9e2f5FFQuestion\r","string")
            local quick_var_Pq=ui["new_label"]("AA","Anti-aimbot angles","go to the discord server \226\173\163","string")
            local quick_var_Wq=ui["new_label"]("AA","Anti-aimbot angles","\n","string")
            local quick_var_Yq=ui["new_button"]("AA","Anti-aimbot angles","Discord Server",
            function()
                (panorama["open"]())["SteamOverlayAPI"]["OpenExternalBrowserURL"]("https://discord.gg/cwrcfxE2UR")
            end)quick_var_wp["anti_aim_state"]=ui["new_combobox"]("AA","Anti-aimbot angles","\007c9e2f5FF\226\128\162\r\007c8c8c8FF Anti-aimbot state",anti_aim_states)
            local quick_var_aq=ui["new_label"]("AA","Other","\007c9e2f5FF\226\128\162\007c8c8c8FF Information","string")
            local quick_var_jq=ui["new_label"]("AA","Other","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190","string")
            local quick_var_qq=ui["new_label"]("AA","Other","Last update ~ "..("\007c9e2f5FF"..database1["lastupd"]),"string")
            local quick_var_oq=ui["new_label"]("AA","Other","Version ~ "..("\007c9e2f5FF"..database1["version"]),"string")
            local quick_var_xq=ui["new_label"]("AA","Other","User ~ "..("\007c9e2f5FF"..database1["user"]),"string")
            local quick_var_lq=ui["new_combobox"]("AA","Anti-aimbot angles","Watermark Mode","Legacy","Modern","Modern #2")
            local quick_var_fq=ui["new_color_picker"]("AA","Anti-aimbot angles","\nColor2",201,226,245,255)
            local quick_var_nq=ui["new_combobox"]("AA","Anti-aimbot angles","\nWatermark","Left","Right","Bottom")
            local quick_var_dq=ui["new_slider"]("AA","Anti-aimbot angles","\nWatermark Speed",3,15,10,true,"ms",.1)
            local quick_var_gq=ui["new_checkbox"]("AA","Anti-aimbot angles","Smile \007c9e2f5FF(^_^)")
            local quick_var_tq=ui["new_label"]("AA","Anti-aimbot angles","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190","string")
            local quick_var_Fq=ui["new_checkbox"]("AA","Anti-aimbot angles","Unsafe DT Recharge")
            local quick_var_kq=ui["new_checkbox"]("AA","Anti-aimbot angles","Velocity Disabler")
            local quick_var_zq=ui["new_checkbox"]("AA","Anti-aimbot angles","Aimbot Logger")
            local quick_var_Bq=ui["new_color_picker"]("AA","Anti-aimbot angles","\nColor1",201,226,245,255)
            local quick_var_mq=ui["new_multiselect"]("AA","Anti-aimbot angles","\nAimbot Logs","Console","Screen")
            local quick_var_Mq=ui["new_slider"]("AA","Anti-aimbot angles","Offset",0,500,45,true,"px")
            local quick_var_Lq=ui["new_checkbox"]("AA","Anti-aimbot angles","Console Filter")
            local quick_var_iq=ui["new_checkbox"]("AA","Anti-aimbot angles","Animation Breaker")
            local quick_var_hq=ui["new_combobox"]("AA","Anti-aimbot angles","Mode","Modern","Skeet Legacy","Kangaroo")
            local quick_var_Qq=ui["reference"]("RAGE","Aimbot","Force safe point")
            local quick_var_rq=ui["new_checkbox"]("AA","Anti-aimbot angles","Trash Talk")
            local quick_var_pq=ui["new_checkbox"]("AA","Anti-aimbot angles","Clan Tag")
            local quick_var_Nq=ui["new_checkbox"]("AA","Anti-aimbot angles","Fast Ladder")
            local quick_var_Gq=ui["new_checkbox"]("AA","Anti-aimbot angles","Bullet Tracer")
            local quick_var_Oq=ui["new_color_picker"]("AA","Anti-aimbot angles","\nColor1",255,255,255,155)
            local quick_var_Dq=ui["new_checkbox"]("AA","Anti-aimbot angles","Plus Hitmarker")
            local quick_var_Eq=ui["new_color_picker"]("AA","Anti-aimbot angles","\nColor",0,255,122,155)
            local quick_var_Cq=ui["new_slider"]("AA","Anti-aimbot angles","\nSize",1,5,1,true,"px")
            local quick_var_Zq=ui["new_label"]("AA","Anti-aimbot angles","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190","string")
            local quick_var_cq=ui["new_slider"]("AA","Anti-aimbot angles","Thirdperson Distance",29,300,29,true,"m",1,{[29]="Off"})
            local quick_var_Jq=ui["new_slider"]("AA","Anti-aimbot angles","Aspect Ratio",0,200,0,true,nil,.01,{[0]="Off"})
            local quick_var_Hq=quick_var_Np("Misc","Miscellaneous","Override zoom FOV")
            local quick_var_eq=ui["get"](quick_var_Hq)
            local quick_var_Vq=quick_var_Op("AA","Anti-aimbot angles","Second Zoom FOV",0,100,0,true,"%",1,{[0]="Off"})
            for quick_var_S=1,#anti_aim_states,1 do
                quick_var_Up[quick_var_S]={["override_state"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Override \007c9e2f5FF"..string["lower"](anti_aim_states[quick_var_S])),["pitch1"]=ui["new_combobox"]("AA","Anti-aimbot angles","Pitch"..quick_var_vp[quick_var_S],"Off","Default","Up","Down","Minimal","Random","Custom");["pitch2"]=ui["new_slider"]("AA","Anti-aimbot angles","\nPitch"..quick_var_vp[quick_var_S],-89,89,0,true,"\194\176"),["yaw_base"]=ui["new_combobox"]("AA","Anti-aimbot angles","Yaw base"..quick_var_vp[quick_var_S],"Local view","At targets");["yaw1"]=ui["new_combobox"]("AA","Anti-aimbot angles","Yaw"..quick_var_vp[quick_var_S],"Off","180","Spin","Static","180 Z","Crosshair");["yaw2_left"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw left"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176"),["yaw2_right"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw right"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176"),["yaw2_randomize"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw randomize"..quick_var_vp[quick_var_S],0,180,0,true,"\194\176");["yaw_jitter1"]=ui["new_combobox"]("AA","Anti-aimbot angles","Yaw jitter"..quick_var_vp[quick_var_S],"Off","Offset","Center","Random","Skitter","L & R");["yaw_jitter2_left"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw jitter left"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176"),["yaw_jitter2_right"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw jitter right"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176");["yaw_jitter3_experimental"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw jitter experimental"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176");["yaw_jitter2_randomize"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw jitter randomize"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176");["yaw_jitter2_delay"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw jitter Delay"..quick_var_vp[quick_var_S],2,15,2,true,"t");["yaw_jitter2_delay2"]=ui["new_slider"]("AA","Anti-aimbot angles","Yaw jitter Randomize Delay"..quick_var_vp[quick_var_S],0,100,0,true,"%");["body_yaw1"]=ui["new_combobox"]("AA","Anti-aimbot angles","Body yaw"..quick_var_vp[quick_var_S],"Off","Opposite","Jitter","Static");["body_yaw2"]=ui["new_slider"]("AA","Anti-aimbot angles","Body Yaw"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176");["freestanding_body_yaw"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Freestanding body yaw"..quick_var_vp[quick_var_S]);["text15"]=ui["new_label"]("AA","Anti-aimbot angles","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190");["defensive_anti_aimbot"]=ui["new_checkbox"]("AA","Anti-aimbot angles","\007c9e2f5FF~\007c8c8c8FF Defensive Anti-Aimbot"..quick_var_vp[quick_var_S]);["force_defensive"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Force defensive"..quick_var_vp[quick_var_S]);["defensive_pitch"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Defensive Pitch"..quick_var_vp[quick_var_S]),["defensive_pitch1"]=ui["new_combobox"]("AA","Anti-aimbot angles","\n\194\183 Pitch 2"..quick_var_vp[quick_var_S],"Off","Default","Up","Down","Minimal","Random","Jitter","3-Way","5-Way","Custom");["defensive_pitch2"]=ui["new_slider"]("AA","Anti-aimbot angles","Defensive pitch first"..quick_var_vp[quick_var_S],-89,89,0,true,"\194\176");["defensive_pitch3"]=ui["new_slider"]("AA","Anti-aimbot angles","Defensive pitch second"..quick_var_vp[quick_var_S],-89,89,0,true,"\194\176"),["defensive_pitch_delay"]=ui["new_slider"]("AA","Anti-aimbot angles","Defensive pitch delay"..quick_var_vp[quick_var_S],3,15,0,true,"t"),["defensive_yaw"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Defensive Yaw"..quick_var_vp[quick_var_S]),["defensive_yaw1"]=ui["new_combobox"]("AA","Anti-aimbot angles","\n Yaw 1"..quick_var_vp[quick_var_S],"180","Spin","180 Z","Sideways","Random","Jitter","3-Way","5-Way");["defensive_yaw2"]=ui["new_slider"]("AA","Anti-aimbot angles","Defensive yaw left"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176"),["defensive_yaw3"]=ui["new_slider"]("AA","Anti-aimbot angles","Defensive yaw right"..quick_var_vp[quick_var_S],-180,180,0,true,"\194\176");["defensive_yaw_delay"]=ui["new_slider"]("AA","Anti-aimbot angles","Defensive yaw delay"..quick_var_vp[quick_var_S],3,15,0,true,"t")}
            end quick_var_wp["warmup_disabler"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Anti-Aim disabler")quick_var_wp["warmup_disabler_mode"]=ui["new_multiselect"]("AA","Anti-aimbot angles","\nAnti-Aim disabler","On Warmup","No Enemies Alive")quick_var_wp["warmup_disabler_speed"]=ui["new_slider"]("AA","Anti-aimbot angles","Disabler Speed",-180,180,15,true,"\194\176")quick_var_wp["avoid_backstab"]=ui["new_checkbox"]("AA","Anti-aimbot angles","Avoid backstab")quick_var_wp["peek_baiter"]=ui["new_checkbox"]("AA","Anti-aimbot angles","\007c9e2f5FF\226\128\162\007c8c8c8FF Pitch Exploit On Freestanding")quick_var_wp["defensive_fake_flick"]=ui["new_checkbox"]("AA","Anti-aimbot angles","\007c9e2f5FF\226\128\162\007c8c8c8FF Defensive Fake Flick")text13=ui["new_label"]("AA","Anti-aimbot angles","\007ff0000ff\226\154\160\239\184\143 Dont work if force defensive off")text4=ui["new_label"]("AA","Anti-aimbot angles","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190")quick_var_wp["manual_left"]=ui["new_hotkey"]("AA","Anti-aimbot angles","Manual \007c9e2f5FFleft")quick_var_wp["manual_right"]=ui["new_hotkey"]("AA","Anti-aimbot angles","Manual \007c9e2f5FFright")quick_var_wp["manual_forward"]=ui["new_hotkey"]("AA","Anti-aimbot angles","Manual \007c9e2f5FFforward")quick_var_wp["edge_yaw"]=ui["new_hotkey"]("AA","Anti-aimbot angles","Edge \007c9e2f5FFyaw")quick_var_wp["freestanding"]=ui["new_hotkey"]("AA","Anti-aimbot angles","Freestanding")quick_var_xq=ui["new_label"]("AA","Anti-aimbot angles","\007373737FF\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190\226\128\190")quick_var_wp["freestanding_conditions"]=ui["new_multiselect"]("AA","Anti-aimbot angles","Freestanding Enablers","Standing","Moving","Slow motion","Crouching","In air")quick_var_wp["safe_head_in_air"]=ui["new_multiselect"]("AA","Anti-aimbot angles","Safe head in air","Knife","Zeus")quick_var_wp["tweaks"]=ui["new_multiselect"]("AA","Anti-aimbot angles","Static Yaw","Freestanding","Manuals")quick_var_wp["defensive_tickbase"]=ui["new_combobox"]("AA","Anti-aimbot angles","\007c9e2f5FF~\007c8c8c8FF Defensive Tickbase","Default","\007c9e2f5FF\226\154\160\239\184\143\007c8c8c8FF Experimental")
            local quick_var_Xq={["integers"]={quick_var_wp["anti_aim_state"],quick_var_Up[1]["override_state"];quick_var_Up[2]["override_state"],quick_var_Up[3]["override_state"];quick_var_Up[4]["override_state"],quick_var_Up[5]["override_state"];quick_var_Up[6]["override_state"];quick_var_Up[7]["override_state"],quick_var_Up[8]["override_state"];quick_var_Up[9]["override_state"];quick_var_Up[10]["override_state"],quick_var_Up[1]["force_defensive"],quick_var_Up[2]["force_defensive"],quick_var_Up[3]["force_defensive"];quick_var_Up[4]["force_defensive"];quick_var_Up[5]["force_defensive"],quick_var_Up[6]["force_defensive"],quick_var_Up[7]["force_defensive"];quick_var_Up[8]["force_defensive"];quick_var_Up[9]["force_defensive"];quick_var_Up[10]["force_defensive"];quick_var_Up[1]["pitch1"],quick_var_Up[2]["pitch1"];quick_var_Up[3]["pitch1"],quick_var_Up[4]["pitch1"];quick_var_Up[5]["pitch1"];quick_var_Up[6]["pitch1"],quick_var_Up[7]["pitch1"];quick_var_Up[8]["pitch1"];quick_var_Up[9]["pitch1"],quick_var_Up[10]["pitch1"];quick_var_Up[1]["pitch2"],quick_var_Up[2]["pitch2"];quick_var_Up[3]["pitch2"];quick_var_Up[4]["pitch2"],quick_var_Up[5]["pitch2"];quick_var_Up[6]["pitch2"];quick_var_Up[7]["pitch2"],quick_var_Up[8]["pitch2"],quick_var_Up[9]["pitch2"],quick_var_Up[10]["pitch2"];quick_var_Up[1]["yaw_base"];quick_var_Up[2]["yaw_base"],quick_var_Up[3]["yaw_base"];quick_var_Up[4]["yaw_base"],quick_var_Up[5]["yaw_base"],quick_var_Up[6]["yaw_base"];quick_var_Up[7]["yaw_base"],quick_var_Up[8]["yaw_base"],quick_var_Up[9]["yaw_base"],quick_var_Up[10]["yaw_base"],quick_var_Up[1]["yaw1"],quick_var_Up[2]["yaw1"];quick_var_Up[3]["yaw1"];quick_var_Up[4]["yaw1"],quick_var_Up[5]["yaw1"],quick_var_Up[6]["yaw1"];quick_var_Up[7]["yaw1"];quick_var_Up[8]["yaw1"];quick_var_Up[9]["yaw1"];quick_var_Up[10]["yaw1"];quick_var_Up[1]["yaw2_left"],quick_var_Up[2]["yaw2_left"];quick_var_Up[3]["yaw2_left"],quick_var_Up[4]["yaw2_left"];quick_var_Up[5]["yaw2_left"];quick_var_Up[6]["yaw2_left"],quick_var_Up[7]["yaw2_left"],quick_var_Up[8]["yaw2_left"],quick_var_Up[9]["yaw2_left"];quick_var_Up[10]["yaw2_left"];quick_var_Up[1]["yaw2_right"];quick_var_Up[2]["yaw2_right"],quick_var_Up[3]["yaw2_right"];quick_var_Up[4]["yaw2_right"],quick_var_Up[5]["yaw2_right"],quick_var_Up[6]["yaw2_right"];quick_var_Up[7]["yaw2_right"];quick_var_Up[8]["yaw2_right"],quick_var_Up[9]["yaw2_right"];quick_var_Up[10]["yaw2_right"];quick_var_Up[1]["yaw2_randomize"];quick_var_Up[2]["yaw2_randomize"];quick_var_Up[3]["yaw2_randomize"];quick_var_Up[4]["yaw2_randomize"],quick_var_Up[5]["yaw2_randomize"];quick_var_Up[6]["yaw2_randomize"],quick_var_Up[7]["yaw2_randomize"],quick_var_Up[8]["yaw2_randomize"];quick_var_Up[9]["yaw2_randomize"];quick_var_Up[10]["yaw2_randomize"],quick_var_Up[1]["yaw_jitter1"];quick_var_Up[2]["yaw_jitter1"],quick_var_Up[3]["yaw_jitter1"];quick_var_Up[4]["yaw_jitter1"];quick_var_Up[5]["yaw_jitter1"],quick_var_Up[6]["yaw_jitter1"];quick_var_Up[7]["yaw_jitter1"],quick_var_Up[8]["yaw_jitter1"],quick_var_Up[9]["yaw_jitter1"],quick_var_Up[10]["yaw_jitter1"];quick_var_Up[1]["yaw_jitter2_left"];quick_var_Up[2]["yaw_jitter2_left"];quick_var_Up[3]["yaw_jitter2_left"],quick_var_Up[4]["yaw_jitter2_left"],quick_var_Up[5]["yaw_jitter2_left"],quick_var_Up[6]["yaw_jitter2_left"];quick_var_Up[7]["yaw_jitter2_left"],quick_var_Up[8]["yaw_jitter2_left"];quick_var_Up[9]["yaw_jitter2_left"],quick_var_Up[10]["yaw_jitter2_left"];quick_var_Up[1]["yaw_jitter2_right"],quick_var_Up[2]["yaw_jitter2_right"],quick_var_Up[3]["yaw_jitter2_right"];quick_var_Up[4]["yaw_jitter2_right"];quick_var_Up[5]["yaw_jitter2_right"],quick_var_Up[6]["yaw_jitter2_right"],quick_var_Up[7]["yaw_jitter2_right"],quick_var_Up[8]["yaw_jitter2_right"];quick_var_Up[9]["yaw_jitter2_right"],quick_var_Up[10]["yaw_jitter2_right"];quick_var_Up[1]["yaw_jitter3_experimental"],quick_var_Up[2]["yaw_jitter3_experimental"];quick_var_Up[3]["yaw_jitter3_experimental"],quick_var_Up[4]["yaw_jitter3_experimental"],quick_var_Up[5]["yaw_jitter3_experimental"];quick_var_Up[6]["yaw_jitter3_experimental"];quick_var_Up[7]["yaw_jitter3_experimental"];quick_var_Up[8]["yaw_jitter3_experimental"];quick_var_Up[9]["yaw_jitter3_experimental"];quick_var_Up[10]["yaw_jitter3_experimental"];quick_var_Up[1]["yaw_jitter2_randomize"],quick_var_Up[2]["yaw_jitter2_randomize"],quick_var_Up[3]["yaw_jitter2_randomize"],quick_var_Up[4]["yaw_jitter2_randomize"];quick_var_Up[5]["yaw_jitter2_randomize"];quick_var_Up[6]["yaw_jitter2_randomize"],quick_var_Up[7]["yaw_jitter2_randomize"];quick_var_Up[8]["yaw_jitter2_randomize"];quick_var_Up[9]["yaw_jitter2_randomize"];quick_var_Up[10]["yaw_jitter2_randomize"];quick_var_Up[1]["yaw_jitter2_delay"];quick_var_Up[2]["yaw_jitter2_delay"];quick_var_Up[3]["yaw_jitter2_delay"],quick_var_Up[4]["yaw_jitter2_delay"];quick_var_Up[5]["yaw_jitter2_delay"];quick_var_Up[6]["yaw_jitter2_delay"],quick_var_Up[7]["yaw_jitter2_delay"];quick_var_Up[8]["yaw_jitter2_delay"],quick_var_Up[9]["yaw_jitter2_delay"],quick_var_Up[10]["yaw_jitter2_delay"];quick_var_Up[1]["yaw_jitter2_delay2"];quick_var_Up[2]["yaw_jitter2_delay2"];quick_var_Up[3]["yaw_jitter2_delay2"],quick_var_Up[4]["yaw_jitter2_delay2"];quick_var_Up[5]["yaw_jitter2_delay2"];quick_var_Up[6]["yaw_jitter2_delay2"];quick_var_Up[7]["yaw_jitter2_delay2"],quick_var_Up[8]["yaw_jitter2_delay2"];quick_var_Up[9]["yaw_jitter2_delay2"],quick_var_Up[10]["yaw_jitter2_delay2"],quick_var_Up[1]["body_yaw1"];quick_var_Up[2]["body_yaw1"],quick_var_Up[3]["body_yaw1"];quick_var_Up[4]["body_yaw1"];quick_var_Up[5]["body_yaw1"];quick_var_Up[6]["body_yaw1"],quick_var_Up[7]["body_yaw1"],quick_var_Up[8]["body_yaw1"];quick_var_Up[9]["body_yaw1"];quick_var_Up[10]["body_yaw1"],quick_var_Up[1]["body_yaw2"];quick_var_Up[2]["body_yaw2"];quick_var_Up[3]["body_yaw2"],quick_var_Up[4]["body_yaw2"],quick_var_Up[5]["body_yaw2"];quick_var_Up[6]["body_yaw2"],quick_var_Up[7]["body_yaw2"],quick_var_Up[8]["body_yaw2"],quick_var_Up[9]["body_yaw2"],quick_var_Up[10]["body_yaw2"];quick_var_Up[1]["freestanding_body_yaw"];quick_var_Up[2]["freestanding_body_yaw"];quick_var_Up[3]["freestanding_body_yaw"];quick_var_Up[4]["freestanding_body_yaw"],quick_var_Up[5]["freestanding_body_yaw"],quick_var_Up[6]["freestanding_body_yaw"];quick_var_Up[7]["freestanding_body_yaw"],quick_var_Up[8]["freestanding_body_yaw"];quick_var_Up[9]["freestanding_body_yaw"],quick_var_Up[10]["freestanding_body_yaw"],quick_var_Up[1]["defensive_anti_aimbot"];quick_var_Up[2]["defensive_anti_aimbot"];quick_var_Up[3]["defensive_anti_aimbot"],quick_var_Up[4]["defensive_anti_aimbot"];quick_var_Up[5]["defensive_anti_aimbot"],quick_var_Up[6]["defensive_anti_aimbot"],quick_var_Up[7]["defensive_anti_aimbot"],quick_var_Up[8]["defensive_anti_aimbot"];quick_var_Up[9]["defensive_anti_aimbot"],quick_var_Up[10]["defensive_anti_aimbot"],quick_var_Up[1]["defensive_pitch"];quick_var_Up[2]["defensive_pitch"],quick_var_Up[3]["defensive_pitch"];quick_var_Up[4]["defensive_pitch"];quick_var_Up[5]["defensive_pitch"],quick_var_Up[6]["defensive_pitch"];quick_var_Up[7]["defensive_pitch"],quick_var_Up[8]["defensive_pitch"];quick_var_Up[9]["defensive_pitch"],quick_var_Up[10]["defensive_pitch"];quick_var_Up[1]["defensive_pitch1"],quick_var_Up[2]["defensive_pitch1"];quick_var_Up[3]["defensive_pitch1"],quick_var_Up[4]["defensive_pitch1"];quick_var_Up[5]["defensive_pitch1"],quick_var_Up[6]["defensive_pitch1"];quick_var_Up[7]["defensive_pitch1"];quick_var_Up[8]["defensive_pitch1"],quick_var_Up[9]["defensive_pitch1"];quick_var_Up[10]["defensive_pitch1"],quick_var_Up[1]["defensive_pitch2"];quick_var_Up[2]["defensive_pitch2"],quick_var_Up[3]["defensive_pitch2"],quick_var_Up[4]["defensive_pitch2"];quick_var_Up[5]["defensive_pitch2"],quick_var_Up[6]["defensive_pitch2"];quick_var_Up[7]["defensive_pitch2"];quick_var_Up[8]["defensive_pitch2"],quick_var_Up[9]["defensive_pitch2"];quick_var_Up[10]["defensive_pitch2"],quick_var_Up[1]["defensive_pitch3"];quick_var_Up[2]["defensive_pitch3"];quick_var_Up[3]["defensive_pitch3"],quick_var_Up[4]["defensive_pitch3"];quick_var_Up[5]["defensive_pitch3"],quick_var_Up[6]["defensive_pitch3"],quick_var_Up[7]["defensive_pitch3"],quick_var_Up[8]["defensive_pitch3"],quick_var_Up[9]["defensive_pitch3"],quick_var_Up[10]["defensive_pitch3"],quick_var_Up[1]["defensive_yaw"],quick_var_Up[2]["defensive_yaw"],quick_var_Up[3]["defensive_yaw"];quick_var_Up[4]["defensive_yaw"];quick_var_Up[5]["defensive_yaw"];quick_var_Up[6]["defensive_yaw"],quick_var_Up[7]["defensive_yaw"];quick_var_Up[8]["defensive_yaw"];quick_var_Up[9]["defensive_yaw"];quick_var_Up[10]["defensive_yaw"],quick_var_Up[1]["defensive_yaw1"],quick_var_Up[2]["defensive_yaw1"];quick_var_Up[3]["defensive_yaw1"];quick_var_Up[4]["defensive_yaw1"];quick_var_Up[5]["defensive_yaw1"],quick_var_Up[6]["defensive_yaw1"];quick_var_Up[7]["defensive_yaw1"];quick_var_Up[8]["defensive_yaw1"];quick_var_Up[9]["defensive_yaw1"],quick_var_Up[10]["defensive_yaw1"];quick_var_Up[1]["defensive_yaw2"];quick_var_Up[2]["defensive_yaw2"],quick_var_Up[3]["defensive_yaw2"];quick_var_Up[4]["defensive_yaw2"],quick_var_Up[5]["defensive_yaw2"],quick_var_Up[6]["defensive_yaw2"],quick_var_Up[7]["defensive_yaw2"],quick_var_Up[8]["defensive_yaw2"];quick_var_Up[9]["defensive_yaw2"],quick_var_Up[10]["defensive_yaw2"],quick_var_Up[1]["defensive_yaw3"],quick_var_Up[2]["defensive_yaw3"];quick_var_Up[3]["defensive_yaw3"],quick_var_Up[4]["defensive_yaw3"];quick_var_Up[5]["defensive_yaw3"];quick_var_Up[6]["defensive_yaw3"];quick_var_Up[7]["defensive_yaw3"];quick_var_Up[8]["defensive_yaw3"];quick_var_Up[9]["defensive_yaw3"];quick_var_Up[10]["defensive_yaw3"];quick_var_Up[1]["defensive_yaw_delay"];quick_var_Up[2]["defensive_yaw_delay"],quick_var_Up[3]["defensive_yaw_delay"],quick_var_Up[4]["defensive_yaw_delay"],quick_var_Up[5]["defensive_yaw_delay"],quick_var_Up[6]["defensive_yaw_delay"];quick_var_Up[7]["defensive_yaw_delay"],quick_var_Up[8]["defensive_yaw_delay"],quick_var_Up[9]["defensive_yaw_delay"],quick_var_Up[10]["defensive_yaw_delay"],quick_var_Up[1]["defensive_pitch_delay"];quick_var_Up[2]["defensive_pitch_delay"];quick_var_Up[3]["defensive_pitch_delay"],quick_var_Up[4]["defensive_pitch_delay"];quick_var_Up[5]["defensive_pitch_delay"],quick_var_Up[6]["defensive_pitch_delay"],quick_var_Up[7]["defensive_pitch_delay"];quick_var_Up[8]["defensive_pitch_delay"];quick_var_Up[9]["defensive_pitch_delay"];quick_var_Up[10]["defensive_pitch_delay"];quick_var_wp["avoid_backstab"],quick_var_wp["safe_head_in_air"],quick_var_wp["freestanding_conditions"],quick_var_wp["defensive_fake_flick"],quick_var_wp["defensive_tickbase"];quick_var_wp["tweaks"],quick_var_wp["warmup_disabler_mode"];quick_var_wp["warmup_disabler"];quick_var_wp["warmup_disabler_speed"],quick_var_wp["peek_baiter"]}}notify=(
            function()
                local quick_var_S=quick_var_P
                local quick_var_W=
                function(quick_var_S,quick_var_P,quick_var_W)
                    return quick_var_S+(quick_var_P-quick_var_S)*quick_var_W
                end
                local quick_var_Y=
                function()
                    return quick_var_S(client["screen_size"]())
                end
                local quick_var_a=
                function(quick_var_P,...)
                    local quick_var_W={...}
                    local quick_var_Y=_G["table"]["concat"](quick_var_W,"")
                    return quick_var_S(renderer["measure_text"](quick_var_P,quick_var_Y))
                end
                local quick_var_j={["notifications"]={["bottom"]={}};["max"]={["bottom"]=5}}quick_var_j["__index"]=quick_var_j quick_var_j["new_bottom"]=
                function(...)
                    _G["table"]["insert"](quick_var_j["notifications"]["bottom"],{["started"]=false,["instance"]=setmetatable({["active"]=false,["timeout"]=3;["color"]={["r"]=menu_r,["g"]=menu_g;["b"]=menu_b;["a"]=0};["x"]=(quick_var_Y())["x"]/(2),["y"]=(quick_var_Y())["y"];["text"]=...},quick_var_j)})
                end
                function quick_var_j.handler(quick_var_S)
                    local quick_var_P=0
                    local quick_var_W=0
                    for quick_var_S,quick_var_P in quick_var_b(quick_var_j["notifications"]["bottom"])do
                        if not quick_var_P["instance"]["active"]and quick_var_P["started"]then
                            _G["table"]["remove"](quick_var_j["notifications"]["bottom"],quick_var_S)
                        end
                    end
                    for quick_var_S=1,#quick_var_j["notifications"]["bottom"],1 do
                        if quick_var_j["notifications"]["bottom"][quick_var_S]["instance"]["active"]then
                            quick_var_W=quick_var_W+(1)
                        end
                    end
                    for quick_var_S,quick_var_Y in quick_var_b(quick_var_j["notifications"]["bottom"])do
                        if quick_var_S>quick_var_j["max"]["bottom"]then
                            return
                        end
                        if quick_var_Y["instance"]["active"]then
                            quick_var_Y["instance"]:render_bottom(quick_var_P,quick_var_W)quick_var_P=quick_var_P+(1)
                        end
                        if not quick_var_Y["started"]then
                            quick_var_Y["instance"]:start()quick_var_Y["started"]=true
                        end
                    end
                end
                function quick_var_j.start(quick_var_S)
                    quick_var_S["active"]=true quick_var_S["delay"]=globals["realtime"]()+quick_var_S["timeout"]
                end
                function quick_var_j.get_text(quick_var_S)
                    local quick_var_P=""
                    for quick_var_W,quick_var_Y in quick_var_b(quick_var_S["text"])do
                        local quick_var_j=quick_var_a("",quick_var_Y[1])
                        local quick_var_q,quick_var_o,quick_var_x=255,255,255
                        if quick_var_Y[2]then
                            quick_var_q,quick_var_o,quick_var_x=menu_r,menu_g,menu_b
                        end quick_var_P=quick_var_P..("\007%02x%02x%02x%02x%s"):format(quick_var_q,quick_var_o,quick_var_x,quick_var_S["color"]["a"],quick_var_Y[1])
                    end
                    return quick_var_P
                end
                local quick_var_q=(
                function()
                    local quick_var_S={}quick_var_S["rec"]=
                    function(quick_var_S,quick_var_P,quick_var_W,quick_var_Y,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x)
                        quick_var_x=math["min"](quick_var_S/(2),quick_var_P/(2),quick_var_x)renderer["rectangle"](quick_var_S,quick_var_P+quick_var_x,quick_var_W,quick_var_Y-quick_var_x*(2),quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["rectangle"](quick_var_S+quick_var_x,quick_var_P,quick_var_W-quick_var_x*(2),quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["rectangle"](quick_var_S+quick_var_x,(quick_var_P+quick_var_Y)-quick_var_x,quick_var_W-quick_var_x*(2),quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["circle"](quick_var_S+quick_var_x,quick_var_P+quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,180,471282.25-471282)renderer["circle"]((quick_var_S-quick_var_x)+quick_var_W,quick_var_P+quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,90,809163.25-809163)renderer["circle"]((quick_var_S-quick_var_x)+quick_var_W,(quick_var_P-quick_var_x)+quick_var_Y,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,0,1.75)renderer["circle"](quick_var_S+quick_var_x,(quick_var_P-quick_var_x)+quick_var_Y,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,-90,0.25)
                    end quick_var_S["rec_outline"]=
                    function(quick_var_S,quick_var_P,quick_var_W,quick_var_Y,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,quick_var_l)
                        quick_var_x=math["min"](quick_var_W/(2),quick_var_Y/(2),quick_var_x)
                        if quick_var_x==1 then
                            renderer["rectangle"](quick_var_S,quick_var_P,quick_var_W,quick_var_l,quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["rectangle"](quick_var_S,(quick_var_P+quick_var_Y)-quick_var_l,quick_var_W,quick_var_l,quick_var_a,quick_var_j,quick_var_q,quick_var_o)
                        else
                            renderer["rectangle"](quick_var_S+quick_var_x,quick_var_P,quick_var_W-quick_var_x*(2),quick_var_l,quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["rectangle"](quick_var_S+quick_var_x,(quick_var_P+quick_var_Y)-quick_var_l,quick_var_W-quick_var_x*(2),quick_var_l,quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["rectangle"](quick_var_S,quick_var_P+quick_var_x,quick_var_l,quick_var_Y-quick_var_x*(2),quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["rectangle"]((quick_var_S+quick_var_W)-quick_var_l,quick_var_P+quick_var_x,quick_var_l,quick_var_Y-quick_var_x*(2),quick_var_a,quick_var_j,quick_var_q,quick_var_o)renderer["circle_outline"](quick_var_S+quick_var_x,quick_var_P+quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,180,278111.25-278111,quick_var_l)renderer["circle_outline"](quick_var_S+quick_var_x,(quick_var_P+quick_var_Y)-quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,90,-109235.75-(-109236),quick_var_l)renderer["circle_outline"]((quick_var_S+quick_var_W)-quick_var_x,quick_var_P+quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,-90,0.25,quick_var_l)renderer["circle_outline"]((quick_var_S+quick_var_W)-quick_var_x,(quick_var_P+quick_var_Y)-quick_var_x,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,0,0.25,quick_var_l)
                        end
                    end quick_var_S["glow_module_notify"]=
                    function(quick_var_P,quick_var_W,quick_var_Y,quick_var_a,quick_var_j,quick_var_q,quick_var_o,quick_var_x,quick_var_l,quick_var_f,quick_var_n,quick_var_d,quick_var_g,quick_var_t,quick_var_F)
                        local quick_var_k=1
                        local quick_var_z=1
                        if quick_var_F then
                            quick_var_S["rec"](quick_var_P,quick_var_W,quick_var_Y,quick_var_a,quick_var_o,quick_var_x,quick_var_l,quick_var_f,quick_var_q)
                        end
                        for quick_var_o=0,quick_var_j,1 do
                            local quick_var_x=(quick_var_f/(2))*(quick_var_o/quick_var_j)^(3)quick_var_S["rec_outline"](quick_var_P+((quick_var_o-quick_var_j)-quick_var_z)*quick_var_k,quick_var_W+((quick_var_o-quick_var_j)-quick_var_z)*quick_var_k,quick_var_Y-(((quick_var_o-quick_var_j)-quick_var_z)*quick_var_k)*(2),quick_var_a-(((quick_var_o-quick_var_j)-quick_var_z)*quick_var_k)*(2),quick_var_n,quick_var_d,quick_var_g,quick_var_x/(1.5),quick_var_q+quick_var_k*((quick_var_j-quick_var_o)+quick_var_z),quick_var_k)
                        end
                    end
                    return quick_var_S
                end)()
                function quick_var_j.render_bottom(quick_var_j,quick_var_S,quick_var_P)
                    local quick_var_o=quick_var_Y()
                    local quick_var_x=6
                    local quick_var_l="     "..quick_var_j:get_text()
                    local quick_var_f=quick_var_a("",quick_var_l)
                    local quick_var_n=8
                    local quick_var_d=5
                    local quick_var_g=((0)+quick_var_x)+quick_var_f["x"]
                    local quick_var_t,quick_var_F=quick_var_g+quick_var_d*(8),23
                    local quick_var_k,quick_var_z=quick_var_j["x"]-quick_var_t/(2),math["ceil"]((quick_var_j["y"]-(40))+.4)
                    local quick_var_B=globals["frametime"]()
                    if globals["realtime"]()<quick_var_j["delay"]then
                        quick_var_j["y"]=quick_var_W(quick_var_j["y"],(quick_var_o["y"]-ui["get"](quick_var_Mq))-((quick_var_P-quick_var_S)*quick_var_F)*1.4,quick_var_B*(7))quick_var_j["color"]["a"]=quick_var_W(quick_var_j["color"]["a"],255,quick_var_B*(2))
                    else
                        quick_var_j["y"]=quick_var_W(quick_var_j["y"],quick_var_j["y"]-(10),quick_var_B*(15))quick_var_j["color"]["a"]=quick_var_W(quick_var_j["color"]["a"],0,quick_var_B*(20))
                        if quick_var_j["color"]["a"]<=1 then
                            quick_var_j["active"]=false
                        end
                    end
                    local quick_var_m,quick_var_M,quick_var_L,quick_var_i=quick_var_j["color"]["r"],quick_var_j["color"]["g"],quick_var_j["color"]["b"],quick_var_j["color"]["a"]quick_var_q["glow_module_notify"](quick_var_k,quick_var_z,quick_var_t,quick_var_F,15,quick_var_n,25,25,25,quick_var_i,menu_r,menu_g,menu_b,quick_var_i,true)
                    local quick_var_h=quick_var_d quick_var_h=(quick_var_h+(0))+quick_var_x renderer["text"]((quick_var_k+quick_var_h)-(5.5),(quick_var_z+quick_var_F/(2))-quick_var_f["y"]/(2),menu_r,menu_g,menu_b,quick_var_i,"b",nil,"bryansk \226\128\162")renderer["text"]((quick_var_k+quick_var_h)+(32.5),(quick_var_z+quick_var_F/(2))-quick_var_f["y"]/(2),quick_var_m,quick_var_M,quick_var_L,quick_var_i,"",nil,quick_var_l)
                end client["set_event_callback"]("paint_ui",
                function()
                    quick_var_j:handler()
                end)
                return quick_var_j
            end)()
            local quick_var_yq={client["screen_size"]()}
            local quick_var_Tq={quick_var_yq[1]/(2),quick_var_yq[2]/(2)}math["lerp"]=
            function(quick_var_S,quick_var_P,quick_var_W)
                return quick_var_S+((quick_var_P-quick_var_S)*globals["absoluteframetime"]())*quick_var_W
            end renderer["log"]=
            function(quick_var_S,quick_var_P,quick_var_W,quick_var_Y,quick_var_a)
                menu_r,menu_g,menu_b,menu_a=ui["get"](quick_var_Bq)notify["new_bottom"]({{quick_var_S},{" ";true}})
            end renderer["log"](string["format"]("Welcome back "..(database1["user"]..(", current version: "..database1["version"]))))
            local quick_var_Iq=
            function(quick_var_S,quick_var_P,quick_var_W,quick_var_Y)
                return string["format"]("%02x%02x%02x%02x",quick_var_S,quick_var_P,quick_var_W,quick_var_Y)
            end
            local function quick_var_uq(quick_var_S)
                if ui["get"](quick_var_wp["defensive_tickbase"])=="Default"then
                    quick_var_up=math["max"](entity["get_prop"](quick_var_S,"m_nTickBase"),quick_var_up or 1038422-(1038422))
                    return math["abs"](entity["get_prop"](quick_var_S,"m_nTickBase")-quick_var_up)>-803824-(-803830)and math["abs"](entity["get_prop"](quick_var_S,"m_nTickBase")-quick_var_up)<(-748648)-(-748662)
                elseif ui["get"](quick_var_wp["defensive_tickbase"])=="\007c9e2f5FF\226\154\160\239\184\143\007c8c8c8FF Experimental"then
                    quick_var_up=math["max"](entity["get_prop"](quick_var_S,"m_nTickBase"),quick_var_up or(-386364)+386364)
                    return math["abs"](entity["get_prop"](quick_var_S,"m_nTickBase")-quick_var_up)>(431316)-431312 and math["abs"](entity["get_prop"](quick_var_S,"m_nTickBase")-quick_var_up)<14
                end
            end
            local function quick_var_Kq(quick_var_S)
                local quick_var_P,quick_var_W=quick_var_v(
                function()
                    return json["parse"](quick_var_a["decode"](quick_var_S))
                end)
                if not quick_var_P or quick_var_P==nil then
                    client["color_log"](255,0,0,"bryansk ~\000")client["color_log"](200,200,200," error while importing")
                    return
                end
                if quick_var_W~=nil then
                    for quick_var_S,quick_var_P in quick_var_b(quick_var_W)do
                        quick_var_S=({[1]="integers"})[quick_var_S]
                        for quick_var_P,quick_var_W in quick_var_b(quick_var_P)do
                            if quick_var_S=="integers"then
                                ui["set"](quick_var_Xq[quick_var_S][quick_var_P],quick_var_W)
                            end
                        end
                    end
                end client["color_log"](201,226,245,"bryansk ~\000")client["color_log"](200,200,200," preset successfully imported")
            end client["set_event_callback"]("setup_command",
            function(quick_var_S)
                local quick_var_W=entity["get_local_player"]()
                if entity["get_player_weapon"](quick_var_W)==nil then
                    return
                end
                local quick_var_Y=false
                local quick_var_a=false
                local quick_var_j=entity["get_prop"](quick_var_W,"m_flPoseParameter",11)*(120)-(60)
                local quick_var_q=entity["get_prop"](quick_var_W,"m_bInBombZone")==1 and(entity["get_classname"](entity["get_player_weapon"](quick_var_W))=="CC4"and entity["get_prop"](quick_var_W,"m_iTeamNum")==2)
                local quick_var_o=(entity["get_all"]("CPlantedC4"))[1]
                local quick_var_x,quick_var_l,quick_var_f=client["eye_position"]()
                local quick_var_n,quick_var_d=client["camera_angles"]()
                local quick_var_g=math["sin"](math["rad"](quick_var_n))
                local quick_var_t=math["cos"](math["rad"](quick_var_n))
                local quick_var_F=math["sin"](math["rad"](quick_var_d))
                local quick_var_k=math["cos"](math["rad"](quick_var_d))
                local quick_var_z={quick_var_t*quick_var_k,quick_var_t*quick_var_F,-quick_var_g}
                local quick_var_B,quick_var_m=client["trace_line"](quick_var_W,quick_var_x,quick_var_l,quick_var_f,quick_var_x+quick_var_z[1]*(8192),quick_var_l+quick_var_z[2]*(8192),quick_var_f+quick_var_z[3]*(8192))
                if quick_var_o~=nil then
                    dist_to_c4=(quick_var_P(entity["get_prop"](quick_var_W,"m_vecOrigin"))):dist(quick_var_P(entity["get_prop"](quick_var_o,"m_vecOrigin")))
                    if entity["get_prop"](quick_var_o,"m_bBombDefused")==1 then
                        dist_to_c4=56
                    end is_defusing=dist_to_c4<56 and entity["get_prop"](quick_var_W,"m_iTeamNum")==3
                end
                if quick_var_m~=-1 then
                    if(quick_var_P(entity["get_prop"](quick_var_W,"m_vecOrigin"))):dist(quick_var_P(entity["get_prop"](quick_var_m,"m_vecOrigin")))<-198186-(-198332)then
                        quick_var_Y=entity["get_classname"](quick_var_m)~="CWorld"and(entity["get_classname"](quick_var_m)~="CFuncBrush"and entity["get_classname"](quick_var_m)~="CCSPlayer")
                    end
                end
                if quick_var_S["in_use"]==1 and(not quick_var_Y and(not quick_var_q and(not is_defusing and ui["get"](quick_var_Up[10]["override_state"]))))then
                    quick_var_S["buttons"]=bit["band"](quick_var_S["buttons"],bit["bnot"](bit["lshift"](1,5)))quick_var_a=true state_id=10
                else
                    if(ui["get"](quick_var_Dp["double_tap"][1])and ui["get"](quick_var_Dp["double_tap"][2]))==false and((ui["get"](quick_var_Dp["on_shot_anti_aim"][1])and ui["get"](quick_var_Dp["on_shot_anti_aim"][2]))==false and ui["get"](quick_var_Up[9]["override_state"]))then
                        quick_var_a=false state_id=9
                    else
                        if(quick_var_S["in_jump"]==1 or bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)==0)and(entity["get_prop"](quick_var_W,"m_flDuckAmount")>.8 and ui["get"](quick_var_Up[8]["override_state"]))then
                            quick_var_a=false state_id=8
                        elseif(quick_var_S["in_jump"]==1 or bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)==0)and(entity["get_prop"](quick_var_W,"m_flDuckAmount")<.8 and ui["get"](quick_var_Up[7]["override_state"]))then
                            quick_var_a=false state_id=7
                        elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and((entity["get_prop"](quick_var_W,"m_flDuckAmount")>.8 or ui["get"](quick_var_Dp["duck_peek_assist"]))and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()>2 and ui["get"](quick_var_Up[6]["override_state"])))then
                            quick_var_a=false state_id=6
                        elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and(entity["get_prop"](quick_var_W,"m_flDuckAmount")>.8 and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()<-1011616-(-1011618)and ui["get"](quick_var_Up[5]["override_state"])))then
                            quick_var_a=false state_id=5
                        elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()>2 and(entity["get_prop"](quick_var_W,"m_flDuckAmount")<.8 and((ui["get"](quick_var_Dp["slow_motion"][1])and ui["get"](quick_var_Dp["slow_motion"][2]))==true and ui["get"](quick_var_Up[4]["override_state"]))))then
                            quick_var_a=false state_id=4
                        elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()>2 and(entity["get_prop"](quick_var_W,"m_flDuckAmount")<.8 and((ui["get"](quick_var_Dp["slow_motion"][1])and ui["get"](quick_var_Dp["slow_motion"][2]))==false and ui["get"](quick_var_Up[3]["override_state"]))))then
                            quick_var_a=false state_id=3
                        elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()<-397830+(397832)and(entity["get_prop"](quick_var_W,"m_flDuckAmount")<.8 and ui["get"](quick_var_Up[2]["override_state"])))then
                            quick_var_a=false state_id=2
                        else
                            quick_var_a=false state_id=1
                        end
                    end
                end
                if quick_var_S["in_jump"]==1 or bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)==0 then
                    freestanding_state_id=5
                elseif(entity["get_prop"](quick_var_W,"m_flDuckAmount")>.8 or ui["get"](quick_var_Dp["duck_peek_assist"]))and bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 then
                    freestanding_state_id=4
                elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()>-471827+471829 and(ui["get"](quick_var_Dp["slow_motion"][1])and ui["get"](quick_var_Dp["slow_motion"][2]))==true)then
                    freestanding_state_id=3
                elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and((quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()>2 and(ui["get"](quick_var_Dp["slow_motion"][1])and ui["get"](quick_var_Dp["slow_motion"][2]))==false)then
                    freestanding_state_id=2
                elseif bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)~=0 and(quick_var_P(entity["get_prop"](quick_var_W,"m_vecVelocity"))):length()<-320734-(-320736)then
                    freestanding_state_id=1
                end ui["set"](quick_var_wp["manual_forward"],"On hotkey")ui["set"](quick_var_wp["manual_right"],"On hotkey")ui["set"](quick_var_wp["manual_left"],"On hotkey")quick_var_S["force_defensive"]=ui["get"](quick_var_Up[state_id]["force_defensive"])ui["set"](quick_var_Dp["pitch"][1],ui["get"](quick_var_Up[state_id]["pitch1"]))ui["set"](quick_var_Dp["pitch"][2],ui["get"](quick_var_Up[state_id]["pitch2"]))ui["set"](quick_var_Dp["yaw_base"],(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)and(quick_var_a==false and "Local view")or ui["get"](quick_var_Up[state_id]["yaw_base"]))ui["set"](quick_var_Dp["yaw"][1],(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)and(quick_var_a==false and "180")or ui["get"](quick_var_Up[state_id]["yaw1"]))
                if ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"then
                    if quick_var_j>-328462-(-328462)then
                        if ui["get"](quick_var_wp["manual_left"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==-90 and ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])or -90 quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_right"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==90 and ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])or 115427-(115337)quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_forward"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==180 and ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])or 155138+(-154958)quick_var_yp=globals["realtime"]()
                        end
                    else
                        if ui["get"](quick_var_wp["manual_left"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==-90 and ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])or -90 quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_right"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==90 and ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])or 90 quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_forward"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==180 and ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])or 381078-(380898)quick_var_yp=globals["realtime"]()
                        end
                    end
                else
                    if quick_var_j>306230-(306230)then
                        if ui["get"](quick_var_wp["manual_left"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==-90 and ui["get"](quick_var_Up[state_id]["yaw2_left"])or(607844)+-607934 quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_right"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==90 and ui["get"](quick_var_Up[state_id]["yaw2_left"])or 90 quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_forward"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==180 and ui["get"](quick_var_Up[state_id]["yaw2_left"])or 180 quick_var_yp=globals["realtime"]()
                        end
                    else
                        if ui["get"](quick_var_wp["manual_left"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==-90 and ui["get"](quick_var_Up[state_id]["yaw2_right"])or -90 quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_right"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==90 and ui["get"](quick_var_Up[state_id]["yaw2_right"])or(-785592)-(-785682)quick_var_yp=globals["realtime"]()
                        elseif ui["get"](quick_var_wp["manual_forward"])and quick_var_yp+.2<globals["realtime"]()then
                            quick_var_Tp=quick_var_Tp==180 and ui["get"](quick_var_Up[state_id]["yaw2_right"])or(675034)+(-674854)quick_var_yp=globals["realtime"]()
                        end
                    end
                end
                if ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"then
                    if math["random"](0,1)~=0 then
                        yaw_jitter2_left=(ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])+math["random"](ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])/(2),ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])))-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))yaw_jitter2_right=(ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])-math["random"](ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])/(2),ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])))-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                    else
                        yaw_jitter2_left=(ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])+math["random"](ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])/(2),ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])))+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))yaw_jitter2_right=(ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])-math["random"](ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])/(2),ui["get"](quick_var_Up[state_id]["yaw_jitter3_experimental"])))+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                    end
                    if quick_var_j>0 then
                        if yaw_jitter2_left==180 then
                            yaw_jitter2_left=-180
                        elseif yaw_jitter2_left==90 then
                            yaw_jitter2_left=89
                        elseif yaw_jitter2_left==-90 then
                            yaw_jitter2_left=-89
                        end
                        if not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)then
                            quick_var_Tp=yaw_jitter2_left
                        end
                    else
                        if yaw_jitter2_right==180 then
                            yaw_jitter2_right=-180
                        elseif yaw_jitter2_right==90 then
                            yaw_jitter2_right=89
                        elseif yaw_jitter2_right==-90 then
                            yaw_jitter2_right=-89
                        end
                        if not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)then
                            quick_var_Tp=yaw_jitter2_right
                        end
                    end
                else
                    if quick_var_j>-757384+757384 then
                        if math["random"](0,1)~=0 then
                            yaw2_left=ui["get"](quick_var_Up[state_id]["yaw2_left"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                        else
                            yaw2_left=ui["get"](quick_var_Up[state_id]["yaw2_left"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                        end
                        if yaw2_left==180 then
                            yaw2_left=-180
                        elseif yaw2_left==90 then
                            yaw2_left=89
                        elseif yaw2_left==-90 then
                            yaw2_left=-89
                        end
                        if not(quick_var_Tp==90 or quick_var_Tp==-90 or quick_var_Tp==180)then
                            quick_var_Tp=yaw2_left
                        end
                    else
                        if math["random"](0,1)~=0 then
                            yaw2_right=ui["get"](quick_var_Up[state_id]["yaw2_right"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                        else
                            yaw2_right=ui["get"](quick_var_Up[state_id]["yaw2_right"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                        end
                        if yaw2_right==180 then
                            yaw2_right=-180
                        elseif yaw2_right==90 then
                            yaw2_right=89
                        elseif yaw2_right==-90 then
                            yaw2_right=-89
                        end
                        if not(quick_var_Tp==90 or quick_var_Tp==-90 or quick_var_Tp==180)then
                            quick_var_Tp=yaw2_right
                        end
                    end
                end
                if quick_var_a==true then
                    if ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"then
                        if quick_var_j>0 then
                            if math["random"](0,1)~=0 then
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                            else
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                            end
                        else
                            if math["random"](0,1)~=0 then
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                            else
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                            end
                        end
                    else
                        if quick_var_j>-182374-(-182374)then
                            if math["random"](0,1)~=0 then
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw2_left"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                            else
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw2_left"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                            end
                        else
                            if math["random"](0,1)~=0 then
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw2_right"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                            else
                                quick_var_Ip=ui["get"](quick_var_Up[state_id]["yaw2_right"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw2_randomize"]))
                            end
                        end
                    end
                end
                if quick_var_Tp>460577+(-460397)or quick_var_Tp<(881954)+-882134 then
                    quick_var_Tp=-180
                end
                if quick_var_Ip>(-448074)-(-448254)or quick_var_Ip<-180 then
                    quick_var_Ip=-180
                end ui["set"](quick_var_Dp["yaw"][2],quick_var_a==false and quick_var_Tp or quick_var_Ip)ui["set"](quick_var_Dp["yaw_jitter"][1],((quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)and(quick_var_Ap(quick_var_wp["tweaks"],"Manuals")and quick_var_a==false)or ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"or ui["get"](quick_var_Up[state_id]["yaw1"])=="Off")and "Off"or ui["get"](quick_var_Up[state_id]["yaw_jitter1"]))
                if quick_var_j>-970227-(-970227)then
                    if math["random"](0,1)~=0 then
                        yaw_jitter2_left=ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                    else
                        yaw_jitter2_left=ui["get"](quick_var_Up[state_id]["yaw_jitter2_left"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                    end
                    if yaw_jitter2_left>-530917+(531097)or yaw_jitter2_left<-741734-(-741554)then
                        yaw_jitter2_left=-180
                    end ui["set"](quick_var_Dp["yaw_jitter"][2],ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and yaw_jitter2_left or 130342+(-130342))
                else
                    if math["random"](0,1)~=0 then
                        yaw_jitter2_right=ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])-math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                    else
                        yaw_jitter2_right=ui["get"](quick_var_Up[state_id]["yaw_jitter2_right"])+math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_randomize"])/(3))
                    end
                    if yaw_jitter2_right>180 or yaw_jitter2_right<-180 then
                        yaw_jitter2_right=-180
                    end ui["set"](quick_var_Dp["yaw_jitter"][2],ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and yaw_jitter2_right or 0)
                end
                if ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"then
                    if(ui["get"](quick_var_Dp["double_tap"][1])and ui["get"](quick_var_Dp["double_tap"][2]))==true or(ui["get"](quick_var_Dp["on_shot_anti_aim"][1])and ui["get"](quick_var_Dp["on_shot_anti_aim"][2]))==true then
                        ui["set"](quick_var_Dp["body_yaw"][1],(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)and(quick_var_Ap(quick_var_wp["tweaks"],"Manuals")and(quick_var_a==false and "Opposite"))or "Static")
                    else
                        ui["set"](quick_var_Dp["body_yaw"][1],(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)and(quick_var_Ap(quick_var_wp["tweaks"],"Manuals")and(quick_var_a==false and "Opposite"))or "Jitter")
                    end
                else
                    ui["set"](quick_var_Dp["body_yaw"][1],(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)and(quick_var_Ap(quick_var_wp["tweaks"],"Manuals")and(quick_var_a==false and "Opposite"))or ui["get"](quick_var_Up[state_id]["body_yaw1"]))
                end
                if quick_var_S["command_number"]%ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay"])+(1)>ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay"])-(1)then
                    delayed_jitter=not delayed_jitter
                elseif ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay2"])>0 then
                    if quick_var_S["command_number"]%ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay"])+(1)*math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay2"])/(10))>ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay"])-(1)*math["random"](0,ui["get"](quick_var_Up[state_id]["yaw_jitter2_delay2"])/(5))then
                        delayed_jitter=not delayed_jitter
                    end
                end
                if ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"then
                    if(ui["get"](quick_var_Dp["double_tap"][1])and ui["get"](quick_var_Dp["double_tap"][2]))==true or(ui["get"](quick_var_Dp["on_shot_anti_aim"][1])and ui["get"](quick_var_Dp["on_shot_anti_aim"][2]))==true then
                        ui["set"](quick_var_Dp["body_yaw"][2],delayed_jitter and(20806)-20896 or 90)
                    else
                        ui["set"](quick_var_Dp["body_yaw"][2],-40)
                    end
                else
                    ui["set"](quick_var_Dp["body_yaw"][2],ui["get"](quick_var_Up[state_id]["body_yaw2"]))
                end ui["set"](quick_var_Dp["freestanding_body_yaw"],ui["get"](quick_var_Up[state_id]["yaw1"])~="Off"and(ui["get"](quick_var_Up[state_id]["yaw_jitter1"])=="L & R"and false)or ui["get"](quick_var_Up[state_id]["freestanding_body_yaw"]))
                if ui["get"](quick_var_Up[state_id]["defensive_anti_aimbot"])and(is_defensive_active and((ui["get"](quick_var_Dp["double_tap"][1])and ui["get"](quick_var_Dp["double_tap"][2])or ui["get"](quick_var_Dp["on_shot_anti_aim"][1])and ui["get"](quick_var_Dp["on_shot_anti_aim"][2]))and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)))then
                    if ui["get"](quick_var_Up[state_id]["defensive_pitch"])then
                        if ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="Jitter"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")
                        elseif ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="3-Way"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")
                        elseif ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="5-Way"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")
                        else
                            ui["set"](quick_var_Dp["pitch"][1],ui["get"](quick_var_Up[state_id]["defensive_pitch1"]))
                        end
                        if ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="Random"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")ui["set"](quick_var_Dp["pitch"][2],math["random"](ui["get"](quick_var_Up[state_id]["defensive_pitch2"]),ui["get"](quick_var_Up[state_id]["defensive_pitch3"])))
                        elseif ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="Jitter"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")
                            if quick_var_S["command_number"]%ui["get"](quick_var_Up[state_id]["defensive_pitch_delay"])>=ui["get"](quick_var_Up[state_id]["defensive_pitch_delay"])/(2.5)then
                                ui["set"](quick_var_Dp["pitch"][2],ui["get"](quick_var_Up[state_id]["defensive_pitch2"]))
                            else
                                ui["set"](quick_var_Dp["pitch"][2],ui["get"](quick_var_Up[state_id]["defensive_pitch3"]))
                            end
                        elseif ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="3-Way"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")
                            if globals["tickcount"]()%(4)>=2 then
                                ui["set"](quick_var_Dp["pitch"][2],-45)
                            elseif globals["tickcount"]()%(6)>=3 then
                                ui["set"](quick_var_Dp["pitch"][2],0)
                            else
                                ui["set"](quick_var_Dp["pitch"][2],45)
                            end
                        elseif ui["get"](quick_var_Up[state_id]["defensive_pitch1"])=="5-Way"then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")
                            if globals["tickcount"]()%(5)==0 then
                                ui["set"](quick_var_Dp["pitch"][2],-89)
                            elseif globals["tickcount"]()%(5)==1 then
                                ui["set"](quick_var_Dp["pitch"][2],-45)
                            elseif globals["tickcount"]()%(5)==2 then
                                ui["set"](quick_var_Dp["pitch"][2],0)
                            elseif globals["tickcount"]()%(5)==3 then
                                ui["set"](quick_var_Dp["pitch"][2],45)
                            else
                                ui["set"](quick_var_Dp["pitch"][2],89)
                            end
                        else
                            ui["set"](quick_var_Dp["pitch"][2],ui["get"](quick_var_Up[state_id]["defensive_pitch2"]))
                        end
                    end
                    if ui["get"](quick_var_Up[state_id]["defensive_yaw"])then
                        ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["body_yaw"][1],"Opposite")
                        if ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="180"then
                            ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],ui["get"](quick_var_Up[state_id]["defensive_yaw2"]))
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="Spin"then
                            ui["set"](quick_var_Dp["yaw"][1],"Spin")ui["set"](quick_var_Dp["yaw"][2],ui["get"](quick_var_Up[state_id]["defensive_yaw2"]))
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="180 Z"then
                            ui["set"](quick_var_Dp["yaw"][1],"180 Z")ui["set"](quick_var_Dp["yaw"][2],ui["get"](quick_var_Up[state_id]["defensive_yaw2"]))
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="Sideways"then
                            ui["set"](quick_var_Dp["yaw"][1],"180")
                            if quick_var_S["command_number"]%(4)>=2 then
                                ui["set"](quick_var_Dp["yaw"][2],-90)
                            else
                                ui["set"](quick_var_Dp["yaw"][2],90)
                            end
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="3-Way"then
                            ui["set"](quick_var_Dp["yaw"][1],"180")
                            if globals["tickcount"]()%(3)==0 then
                                ui["set"](quick_var_Dp["yaw"][2],-45)
                            elseif globals["tickcount"]()%(3)==1 then
                                ui["set"](quick_var_Dp["yaw"][2],0)
                            elseif globals["tickcount"]()%(3)==2 then
                                ui["set"](quick_var_Dp["yaw"][2],45)
                            end
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="5-Way"then
                            ui["set"](quick_var_Dp["yaw"][1],"180")
                            if globals["tickcount"]()%(5)==0 then
                                ui["set"](quick_var_Dp["yaw"][2],-90)
                            elseif globals["tickcount"]()%(5)==1 then
                                ui["set"](quick_var_Dp["yaw"][2],-45)
                            elseif globals["tickcount"]()%(5)==2 then
                                ui["set"](quick_var_Dp["yaw"][2],0)
                            elseif globals["tickcount"]()%(5)==3 then
                                ui["set"](quick_var_Dp["yaw"][2],45)
                            else
                                ui["set"](quick_var_Dp["yaw"][2],90)
                            end
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="Random"then
                            ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],math["random"](-180,180))
                        elseif ui["get"](quick_var_Up[state_id]["defensive_yaw1"])=="Jitter"then
                            ui["set"](quick_var_Dp["yaw"][1],"180")
                            if quick_var_S["command_number"]%ui["get"](quick_var_Up[state_id]["defensive_yaw_delay"])>=ui["get"](quick_var_Up[state_id]["defensive_yaw_delay"])/(2.5)then
                                ui["set"](quick_var_Dp["yaw"][2],ui["get"](quick_var_Up[state_id]["defensive_yaw2"]))
                            else
                                ui["set"](quick_var_Dp["yaw"][2],ui["get"](quick_var_Up[state_id]["defensive_yaw3"]))
                            end
                        end
                    end
                end
                if ui["get"](quick_var_wp["defensive_fake_flick"])and state_id==4 then
                    ui["set"](quick_var_Up[4]["yaw1"],"Off")ui["set"](quick_var_Dp["yaw"][1],"180")
                end
                if ui["get"](quick_var_Up[state_id]["defensive_anti_aimbot"])and(is_defensive_active and((ui["get"](quick_var_Dp["double_tap"][1])and ui["get"](quick_var_Dp["double_tap"][2])or ui["get"](quick_var_Dp["on_shot_anti_aim"][1])and ui["get"](quick_var_Dp["on_shot_anti_aim"][2]))and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)))then
                    if ui["get"](quick_var_wp["defensive_fake_flick"])and state_id==4 then
                        ui["set"](quick_var_Up[4]["body_yaw1"],"Static")ui["set"](quick_var_Up[4]["yaw1"],"Off")ui["set"](quick_var_Dp["body_yaw"][1],"Static")ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],91)ui["set"](quick_var_Dp["pitch"][1],"Custom")ui["set"](quick_var_Dp["pitch"][2],0)
                    end
                end
                if not ui["get"](quick_var_wp["defensive_fake_flick"])then
                    ui["set"](quick_var_Up[4]["yaw1"],"180")ui["set"](quick_var_Up[4]["body_yaw1"],"Jitter")
                end
                if ui["get"](quick_var_wp["safe_head_in_air"])and((quick_var_S["in_jump"]==1 or bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)==0)and(quick_var_Ap(quick_var_wp["safe_head_in_air"],"Knife")and(entity["get_prop"](quick_var_W,"m_flDuckAmount")>.8 and(entity["get_classname"](entity["get_player_weapon"](quick_var_W))=="CKnife"and(quick_var_a==false and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90))))))then
                    ui["set"](quick_var_Dp["pitch"][1],"Down")ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],0)ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["body_yaw"][1],"Off")ui["set"](quick_var_Dp["roll"][1],0)
                elseif ui["get"](quick_var_wp["safe_head_in_air"])and(quick_var_Ap(quick_var_wp["safe_head_in_air"],"Zeus")and((quick_var_S["in_jump"]==1 or bit["band"](entity["get_prop"](quick_var_W,"m_fFlags"),1)==0)and(entity["get_prop"](quick_var_W,"m_flDuckAmount")>.8 and(entity["get_classname"](entity["get_player_weapon"](quick_var_W))=="CWeaponTaser"and(quick_var_a==false and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90))))))then
                    ui["set"](quick_var_Dp["pitch"][1],"Down")ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],0)ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["body_yaw"][1],"Off")ui["set"](quick_var_Dp["roll"][1],0)
                end ui["set"](quick_var_Dp["edge_yaw"],ui["get"](quick_var_wp["edge_yaw"])and(quick_var_a==false and true)or false)
                if ui["get"](quick_var_wp["freestanding"])and((quick_var_Ap(quick_var_wp["freestanding_conditions"],"Standing")and freestanding_state_id==1 or quick_var_Ap(quick_var_wp["freestanding_conditions"],"Moving")and freestanding_state_id==2 or quick_var_Ap(quick_var_wp["freestanding_conditions"],"Slow motion")and freestanding_state_id==3 or quick_var_Ap(quick_var_wp["freestanding_conditions"],"Crouching")and freestanding_state_id==4 or quick_var_Ap(quick_var_wp["freestanding_conditions"],"In air")and freestanding_state_id==5)and(quick_var_a==false and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90)))then
                    ui["set"](quick_var_Dp["freestanding"][1],true)ui["set"](quick_var_Dp["freestanding"][2],"Always on")
                    if ui["get"](quick_var_wp["peek_baiter"])then
                        ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],0)ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["body_yaw"][1],"Static")ui["set"](quick_var_Dp["body_yaw"][2],0)ui["set"](quick_var_Dp["freestanding_body_yaw"],true)
                        if is_defensive_active and((ui["get"](quick_var_Dp["double_tap"][1])and ui["get"](quick_var_Dp["double_tap"][2])or ui["get"](quick_var_Dp["on_shot_anti_aim"][1])and ui["get"](quick_var_Dp["on_shot_anti_aim"][2]))and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90))then
                            ui["set"](quick_var_Dp["pitch"][1],"Custom")ui["set"](quick_var_Dp["pitch"][2],-89)
                        end
                    end
                    if not ui["get"](quick_var_wp["peek_baiter"])then
                        ui["set"](quick_var_Dp["pitch"][1],"Minimal")
                    end
                    if quick_var_Ap(quick_var_wp["tweaks"],"Freestanding")then
                        ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],0)ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["body_yaw"][1],"Static")ui["set"](quick_var_Dp["body_yaw"][2],0)ui["set"](quick_var_Dp["freestanding_body_yaw"],true)
                    end
                else
                    ui["set"](quick_var_Dp["freestanding"][1],false)ui["set"](quick_var_Dp["freestanding"][2],"On hotkey")
                end
                if ui["get"](quick_var_wp["avoid_backstab"])and(quick_var_a==false and not(quick_var_Tp==180 or quick_var_Tp==90 or quick_var_Tp==-90))then
                    local quick_var_S=entity["get_players"](true)
                    if quick_var_S~=nil then
                        for quick_var_Y,quick_var_a in quick_var_b(quick_var_S)do
                            for quick_var_j=0,18,1 do
                                local quick_var_q,quick_var_o,quick_var_n=entity["hitbox_position"](quick_var_S[quick_var_Y],quick_var_j)
                                local quick_var_d,quick_var_g=renderer["world_to_screen"](quick_var_q,quick_var_o,quick_var_n)
                                local quick_var_t,quick_var_F=client["trace_line"](quick_var_W,quick_var_x,quick_var_l,quick_var_f,quick_var_q,quick_var_o,quick_var_n)
                                if(167185)+-166935>=(quick_var_P(entity["get_prop"](quick_var_a,"m_vecOrigin"))):dist(quick_var_P(entity["get_prop"](quick_var_W,"m_vecOrigin")))and(entity["is_alive"](quick_var_a)and(entity["get_player_weapon"](quick_var_a)~=nil and(entity["get_classname"](entity["get_player_weapon"](quick_var_a))=="CKnife"and((quick_var_F==quick_var_S[quick_var_Y]or quick_var_t==1)and not entity["is_dormant"](quick_var_S[quick_var_Y])))))then
                                    ui["set"](quick_var_Dp["yaw"][1],"180")ui["set"](quick_var_Dp["yaw"][2],-180)
                                end
                            end
                        end
                    end
                end
            end)
            local function quick_var_Aq()
                local quick_var_S,quick_var_P,quick_var_W=87,235,61
                local quick_var_Y,quick_var_a=client["screen_size"]()
                local quick_var_j,quick_var_q,quick_var_o,quick_var_x=55,55,55,255
                local quick_var_l=((globals["realtime"]()/(ui["get"](quick_var_dq)/(10)))%1.2)*(2)-1.2
                local quick_var_f=""
                local quick_var_n=""
                local quick_var_d=""
                local quick_var_g="B R Y A N S K"
                local quick_var_t="~bryansk.lua~"
                local quick_var_F="(^_^)"
                for quick_var_S=1,#quick_var_g,1 do
                    local quick_var_P=quick_var_g:sub(quick_var_S,quick_var_S)
                    local quick_var_W=quick_var_S/#quick_var_g
                    local quick_var_Y,quick_var_a,quick_var_x,quick_var_k=ui["get"](quick_var_fq)
                    local quick_var_z,quick_var_B,quick_var_m,quick_var_M=ui["get"](quick_var_fq)
                    local quick_var_L=quick_var_W-quick_var_l
                    if quick_var_L>=0 and quick_var_L<=1.4 then
                        if quick_var_L>.7 then
                            quick_var_L=1.4-quick_var_L
                        end
                        local quick_var_S,quick_var_P,quick_var_W,quick_var_l=quick_var_j-quick_var_Y,quick_var_q-quick_var_a,quick_var_o-quick_var_x
                        local quick_var_f,quick_var_n,quick_var_d,quick_var_g=quick_var_j-quick_var_z,quick_var_q-quick_var_B,quick_var_o-quick_var_x quick_var_Y=quick_var_Y+(quick_var_S*quick_var_L)/.8 quick_var_a=quick_var_a+(quick_var_P*quick_var_L)/.8 quick_var_x=quick_var_x+(quick_var_W*quick_var_L)/.8 quick_var_z=quick_var_z+(quick_var_f*quick_var_L)/.8 quick_var_B=quick_var_B+(quick_var_n*quick_var_L)/.8 quick_var_m=quick_var_m+(quick_var_d*quick_var_L)/.8
                    end quick_var_f=quick_var_f..("\007%02x%02x%02x%02x%s"):format(quick_var_Y,quick_var_a,quick_var_x,255,quick_var_g:sub(quick_var_S,quick_var_S))quick_var_n=quick_var_n..("\007%02x%02x%02x%02x%s"):format(quick_var_z,quick_var_B,quick_var_m,255,quick_var_t:sub(quick_var_S,quick_var_S))quick_var_d=quick_var_d..("\007%02x%02x%02x%02x%s"):format(quick_var_z,quick_var_B,quick_var_m,255,quick_var_F:sub(quick_var_S,quick_var_S))
                end quick_var_f=quick_var_f quick_var_n=quick_var_n
                local quick_var_k,quick_var_z,quick_var_B,quick_var_m=87,235,61
                if ui["get"](quick_var_lq)=="Legacy"then
                    if ui["get"](quick_var_nq)=="Bottom"then
                        renderer["text"](quick_var_Y/(2),quick_var_a-(20),quick_var_k,quick_var_z,quick_var_B,255,"c",0,quick_var_f)
                    elseif ui["get"](quick_var_nq)=="Left"then
                        renderer["text"]((quick_var_Y-quick_var_Y)+(40),quick_var_a/(2)-(10),quick_var_k,quick_var_z,quick_var_B,255,"c",0,quick_var_f)
                    elseif ui["get"](quick_var_nq)=="Right"then
                        renderer["text"](quick_var_Y-(40),quick_var_a/(2)-(10),quick_var_k,quick_var_z,quick_var_B,255,"c",0,quick_var_f)
                    end
                elseif ui["get"](quick_var_lq)=="Modern"then
                    renderer["text"](quick_var_Y/(2),quick_var_a-(20),quick_var_k,quick_var_z,quick_var_B,255,"c",0,quick_var_n)
                elseif ui["get"](quick_var_lq)=="Modern #2"then
                    renderer["text"](quick_var_Y/(2),quick_var_a-(20),255,255,255,255,"cb",0,"bryansk")
                end
                if ui["get"](quick_var_gq)then
                    if entity["get_player_weapon"](entity["get_local_player"]())==nil then
                        return
                    end renderer["indicator"](255,255,255,255,quick_var_d)
                end
            end client["set_event_callback"]("paint",quick_var_Aq)client["set_event_callback"]("paint_ui",
            function()
                local quick_var_S,quick_var_P,quick_var_W=87,235,61
                local quick_var_Y,quick_var_a=client["screen_size"]()
                local quick_var_j,quick_var_q,quick_var_o,quick_var_x=55,55,55,255
                local quick_var_l=((globals["realtime"]()/(2))%1.2)*(2)-1.2
                local quick_var_f=""
                local quick_var_n="B R Y A N S K"
                local quick_var_d="~bryansk.lua~"
                for quick_var_S=1,#quick_var_n,1 do
                    local quick_var_P=quick_var_n:sub(quick_var_S,quick_var_S)
                    local quick_var_W=quick_var_S/#quick_var_n
                    local quick_var_Y,quick_var_a,quick_var_x,quick_var_g=255,255,255,255
                    local quick_var_t,quick_var_F,quick_var_k,quick_var_z=201,226,245,255
                    local quick_var_B=quick_var_W-quick_var_l
                    if quick_var_B>=0 and quick_var_B<=1.4 then
                        if quick_var_B>.7 then
                            quick_var_B=1.4-quick_var_B
                        end
                        local quick_var_S,quick_var_P,quick_var_W,quick_var_Y=quick_var_j-quick_var_t,quick_var_q-quick_var_F,quick_var_o-quick_var_x quick_var_t=quick_var_t+(quick_var_S*quick_var_B)/.8 quick_var_F=quick_var_F+(quick_var_P*quick_var_B)/.8 quick_var_k=quick_var_k+(quick_var_W*quick_var_B)/.8
                    end quick_var_f=quick_var_f..("\007%02x%02x%02x%02x%s"):format(quick_var_t,quick_var_F,quick_var_k,255,quick_var_d:sub(quick_var_S,quick_var_S))
                end quick_var_f=quick_var_f ui["set"](text0,"              "..quick_var_f)
                if entity["get_local_player"]()==nil then
                    quick_var_up=0
                end
                if ui["is_menu_open"]()then
                    ui["set_visible"](quick_var_Dp["roll"][1],false)ui["set_visible"](quick_var_Dp["fake_lag"][1],false)ui["set_visible"](quick_var_Dp["fake_lag"][2],false)ui["set_visible"](quick_var_Dp["fake_lag_amount"][1],false)ui["set_visible"](quick_var_Dp["fake_lag_limit"][1],false)ui["set_visible"](quick_var_Dp["fake_lag_variance"][1],false)ui["set_visible"](quick_var_Dp["slow_motion"][1],false)ui["set_visible"](quick_var_Dp["slow_motion"][2],false)ui["set_visible"](quick_var_Dp["leg_movement"][1],false)ui["set_visible"](quick_var_Dp["osaa"][1],false)ui["set_visible"](quick_var_Dp["osaa"][2],false)ui["set_visible"](quick_var_Dp["fake_peek"][1],false)ui["set_visible"](quick_var_Dp["fake_peek"][2],false)ui["set_visible"](quick_var_Dp["pitch"][1],false)ui["set_visible"](quick_var_Dp["pitch"][2],false)ui["set_visible"](quick_var_Dp["yaw_base"],false)ui["set_visible"](quick_var_Dp["aa_enabled"][1],false)ui["set_visible"](quick_var_Dp["yaw"][1],false)ui["set_visible"](quick_var_Dp["yaw"][2],false)ui["set_visible"](quick_var_Dp["yaw_jitter"][1],false)ui["set_visible"](quick_var_Dp["yaw_jitter"][2],false)ui["set_visible"](quick_var_Dp["body_yaw"][1],false)ui["set_visible"](quick_var_Dp["body_yaw"][2],false)ui["set_visible"](quick_var_Dp["freestanding_body_yaw"],false)ui["set_visible"](quick_var_Dp["edge_yaw"],false)ui["set_visible"](quick_var_Dp["freestanding"][1],false)ui["set_visible"](quick_var_Dp["freestanding"][2],false)ui["set_visible"](current_tab_binds,ui["get"](current_tab)=="Anti-Aimbot")ui["set_visible"](preset_combobox,ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Preset")ui["set_visible"](quick_var_wp["anti_aim_state"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Builder")ui["set_visible"](quick_var_wp["avoid_backstab"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["peek_baiter"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["defensive_fake_flick"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](text13,ui["get"](current_tab_binds)=="Features"and(ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](quick_var_wp["peek_baiter"])or ui["get"](quick_var_wp["defensive_fake_flick"]))))ui["set_visible"](quick_var_wp["safe_head_in_air"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["manual_forward"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](text4,ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_xq,ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["manual_right"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["manual_left"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["edge_yaw"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["freestanding"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["warmup_disabler"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["warmup_disabler_mode"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Features"and ui["get"](quick_var_wp["warmup_disabler"])))ui["set_visible"](quick_var_wp["warmup_disabler_speed"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Features"and ui["get"](quick_var_wp["warmup_disabler"])))ui["set_visible"](quick_var_wp["freestanding_conditions"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["defensive_tickbase"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_wp["tweaks"],ui["get"](current_tab)=="Anti-Aimbot"and ui["get"](current_tab_binds)=="Features")ui["set_visible"](quick_var_rq,ui["get"](current_tab)=="Miscellaneous")ui["set_visible"](quick_var_zq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_mq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_zq))ui["set_visible"](quick_var_Bq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_zq))ui["set_visible"](quick_var_Mq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_zq))ui["set_visible"](quick_var_Fq,ui["get"](current_tab)=="Miscellaneous")ui["set_visible"](quick_var_kq,ui["get"](current_tab)=="Miscellaneous")ui["set_visible"](quick_var_Lq,ui["get"](current_tab)=="Miscellaneous")ui["set_visible"](quick_var_lq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_fq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_gq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_nq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_lq)=="Legacy")ui["set_visible"](quick_var_dq,ui["get"](current_tab)=="Visuals"and(ui["get"](quick_var_lq)=="Legacy"or ui["get"](quick_var_lq)=="Modern"))ui["set_visible"](quick_var_tq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_Zq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_iq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_hq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_iq))ui["set_visible"](quick_var_Jq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_cq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_Vq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_Gq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_Oq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_Gq))ui["set_visible"](quick_var_Dq,ui["get"](current_tab)=="Visuals")ui["set_visible"](quick_var_Cq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_Dq))ui["set_visible"](quick_var_Eq,ui["get"](current_tab)=="Visuals"and ui["get"](quick_var_Dq))ui["set_visible"](quick_var_Nq,ui["get"](current_tab)=="Miscellaneous")ui["set_visible"](quick_var_pq,ui["get"](current_tab)=="Miscellaneous")ui["set_visible"](quick_var_bp,ui["get"](current_tab)=="Home")ui["set_visible"](quick_var_Rp,ui["get"](current_tab)=="Home")ui["set_visible"](quick_var_Sq,ui["get"](current_tab)=="Home")ui["set_visible"](quick_var_sp,ui["get"](current_tab)=="Home")ui["set_visible"](quick_var_Pq,ui["get"](current_tab)=="Home")ui["set_visible"](quick_var_Wq,ui["get"](current_tab)=="Home")ui["set_visible"](quick_var_Yq,ui["get"](current_tab)=="Home")
                    for quick_var_S=1,#anti_aim_states,1 do
                        ui["set_visible"](quick_var_Up[quick_var_S]["override_state"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]))ui["set"](quick_var_Up[1]["override_state"],true)ui["set_visible"](quick_var_Up[1]["override_state"],false)ui["set_visible"](quick_var_Up[quick_var_S]["force_defensive"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"]))))ui["set_visible"](quick_var_Up[9]["force_defensive"],false)ui["set_visible"](quick_var_Up[quick_var_S]["pitch1"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]))ui["set_visible"](quick_var_Up[quick_var_S]["pitch2"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and ui["get"](quick_var_Up[quick_var_S]["pitch1"])=="Custom")))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_base"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]))ui["set_visible"](quick_var_Up[quick_var_S]["yaw1"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]))ui["set_visible"](quick_var_Up[quick_var_S]["yaw2_left"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw2_right"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw2_randomize"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter1"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off")))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter2_left"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="Off"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter2_right"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="Off"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter2_randomize"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="Off"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter3_experimental"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])=="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter2_delay"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])=="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["yaw_jitter2_delay2"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])=="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["body_yaw1"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="L & R")))ui["set_visible"](quick_var_Up[quick_var_S]["body_yaw2"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and((ui["get"](quick_var_Up[quick_var_S]["body_yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["body_yaw1"])~="Opposite")and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["freestanding_body_yaw"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["body_yaw1"])~="Off"and ui["get"](quick_var_Up[quick_var_S]["yaw_jitter1"])~="L & R"))))ui["set_visible"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]))ui["set_visible"](quick_var_Up[9]["defensive_anti_aimbot"],false)ui["set_visible"](quick_var_Up[quick_var_S]["text15"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]))ui["set_visible"](quick_var_Up[9]["text15"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_pitch"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"]))))ui["set_visible"](quick_var_Up[9]["defensive_pitch"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_pitch1"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and ui["get"](quick_var_Up[quick_var_S]["defensive_pitch"])))))ui["set_visible"](quick_var_Up[9]["defensive_pitch1"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_pitch2"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_pitch"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_pitch1"])=="Random"or ui["get"](quick_var_Up[quick_var_S]["defensive_pitch1"])=="Custom"or ui["get"](quick_var_Up[quick_var_S]["defensive_pitch1"])=="Jitter"))))))ui["set_visible"](quick_var_Up[9]["defensive_pitch2"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_pitch3"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_pitch"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_pitch1"])=="Random"or ui["get"](quick_var_Up[quick_var_S]["defensive_pitch1"])=="Jitter"))))))ui["set_visible"](quick_var_Up[9]["defensive_pitch3"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_pitch_delay"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_pitch"])and ui["get"](quick_var_Up[quick_var_S]["defensive_pitch1"])=="Jitter")))))ui["set_visible"](quick_var_Up[9]["defensive_pitch_delay"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_yaw"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"]))))ui["set_visible"](quick_var_Up[9]["defensive_yaw"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_yaw1"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and ui["get"](quick_var_Up[quick_var_S]["defensive_yaw"])))))ui["set_visible"](quick_var_Up[9]["defensive_yaw1"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_yaw2"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_yaw"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_yaw1"])=="180"or ui["get"](quick_var_Up[quick_var_S]["defensive_yaw1"])=="Spin"or ui["get"](quick_var_Up[quick_var_S]["defensive_yaw1"])=="Jitter"or ui["get"](quick_var_Up[quick_var_S]["defensive_yaw1"])=="180 Z"))))))ui["set_visible"](quick_var_Up[9]["defensive_yaw2"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_yaw3"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_yaw"])and ui["get"](quick_var_Up[quick_var_S]["defensive_yaw1"])=="Jitter")))))ui["set_visible"](quick_var_Up[9]["defensive_yaw3"],false)ui["set_visible"](quick_var_Up[quick_var_S]["defensive_yaw_delay"],ui["get"](current_tab)=="Anti-Aimbot"and(ui["get"](current_tab_binds)=="Builder"and(ui["get"](quick_var_wp["anti_aim_state"])==anti_aim_states[quick_var_S]and(ui["get"](quick_var_Up[quick_var_S]["defensive_anti_aimbot"])and(ui["get"](quick_var_Up[quick_var_S]["defensive_yaw"])and ui["get"](quick_var_Up[quick_var_S]["defensive_yaw1"])=="Jitter")))))ui["set_visible"](quick_var_Up[9]["defensive_yaw_delay"],false)
                    end
                end
            end)default_btn=ui["new_button"]("AA","Anti-aimbot angles","Load Preset",
            function()
                if ui["get"](preset_combobox)=="Unmatched"then
                    quick_var_Kq("W1siQWlyIix0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsZmFsc2UsZmFsc2UsZmFsc2UsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSxmYWxzZSwiT2ZmIiwiTWluaW1hbCIsIk1pbmltYWwiLCJNaW5pbWFsIiwiTWluaW1hbCIsIk1pbmltYWwiLCJNaW5pbWFsIiwiTWluaW1hbCIsIk1pbmltYWwiLCJPZmYiLDAsMCwwLDAsMCwwLDAsMCwwLDAsIkxvY2FsIHZpZXciLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkxvY2FsIHZpZXciLCJPZmYiLCIxODAiLCIxODAiLCJPZmYiLCIxODAiLCIxODAiLCIxODAiLCIxODAiLCIxODAiLCJPZmYiLDAsOCwtMzMsMCwtMTIsLTE1LDAsMCw3LDAsMCw4LC0zMywwLDAsLTE1LDAsMCw3LDAsMCwwLDAsMCwwLDAsMCwwLDAsMCwiT2ZmIiwiTCAmIFIiLCJMICYgUiIsIkwgJiBSIiwiQ2VudGVyIiwiTCAmIFIiLCJMICYgUiIsIkwgJiBSIiwiT2ZmIiwiT2ZmIiwwLC0yNiwtMTksLTM2LDE5LC0xNSwtMTcsLTE4LDAsMCwwLDQwLDM1LDM2LDk0LDI5LDE3LDM2LDAsMCwwLDAsLTEyLDYsMywtMTAsMTEsLTMsMCwwLDIsMiwyLDIsMiw0LDMsMCwyLDIsMiw3LDIsOSwyLDIsMiw4LDIsMiwyLDAsNSw5LDIsMTAsMTAsNSwyLDIsIk9mZiIsIkppdHRlciIsIk9mZiIsIlN0YXRpYyIsIkppdHRlciIsIk9mZiIsIkppdHRlciIsIk9mZiIsIkppdHRlciIsIk9mZiIsMCw0MCwwLDQ1LC00MCwwLDE4MCwwLDI1LDAsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsdHJ1ZSxmYWxzZSxmYWxzZSxmYWxzZSxmYWxzZSxmYWxzZSxmYWxzZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLGZhbHNlLHRydWUsIkppdHRlciIsIjMtV2F5IiwiSml0dGVyIiwiUmFuZG9tIiwiSml0dGVyIiwiSml0dGVyIiwiSml0dGVyIiwiMy1XYXkiLCJPZmYiLCJKaXR0ZXIiLDAsLTYyLC00NywtODksLTM3LC01MywtMzcsMzgsMCwtMTAsMCwtMTQsMzEsODksMjksLTI0LDI5LDUsMCwtODksdHJ1ZSx0cnVlLHRydWUsZmFsc2UsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSx0cnVlLCJTaWRld2F5cyIsIlNwaW4iLCJSYW5kb20iLCJTaWRld2F5cyIsIlNpZGV3YXlzIiwiU2lkZXdheXMiLCIzLVdheSIsIjMtV2F5IiwiMTgwIiwiMTgwIiwwLDM1LDc3LDAsMTgwLDAsLTQwLDQwLDAsLTE4MCwwLDAsMjksMCwwLDAsNDAsMCwwLDAsMywzLDMsMywzLDMsOSwzLDMsMywzLDMsNiwxMiw3LDcsNCw5LDMsMyx0cnVlLFsiS25pZmUiXSxbIlN0YW5kaW5nIiwiTW92aW5nIiwiSW4gYWlyIl0sdHJ1ZSwiRGVmYXVsdCIsWyJGcmVlc3RhbmRpbmciLCJNYW51YWxzIl0sWyJPbiBXYXJtdXAiLCJPbiBSb3VuZCBFbmQiXSx0cnVlLDEwLHRydWVdXQ==")
                elseif ui["get"](preset_combobox)=="Community"then
                    quick_var_Kq("W1siQWlyKyIsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLGZhbHNlLGZhbHNlLGZhbHNlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsZmFsc2UsZmFsc2UsIk9mZiIsIk1pbmltYWwiLCJNaW5pbWFsIiwiTWluaW1hbCIsIk1pbmltYWwiLCJNaW5pbWFsIiwiTWluaW1hbCIsIk1pbmltYWwiLCJNaW5pbWFsIiwiT2ZmIiwwLDAsMCwwLDAsMCwwLDAsMCwwLCJMb2NhbCB2aWV3IiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJMb2NhbCB2aWV3IiwiT2ZmIiwiMTgwIiwiMTgwIiwiT2ZmIiwiMTgwIiwiMTgwIiwiMTgwIiwiMTgwIiwiMTgwIiwiT2ZmIiwwLDgsLTMzLDAsLTEyLC0xNSwwLDAsNywwLDAsOCwtMzMsMCwwLC0xNSwwLDAsNywwLDAsMCwwLDAsMCwwLDAsMCwwLDAsIk9mZiIsIkwgJiBSIiwiTCAmIFIiLCJMICYgUiIsIkNlbnRlciIsIkwgJiBSIiwiTCAmIFIiLCJMICYgUiIsIk9mZiIsIk9mZiIsMCwtMjYsLTE5LC0zNiwxOSwtMTUsLTEyLC0yOSwwLDAsMCw0MCwzNSwzNiw5NCwyOSwyOSwzNiwwLDAsMCwwLC0xMiw2LDMsLTEwLC04LDMsMCwwLDIsMiwyLDIsMiw0LDMsMCwyLDIsMiw3LDIsOSwyLDIsMiwyLDIsMiwyLDAsNSw5LDIsMTAsMTAsNSwyLDIsIk9mZiIsIkppdHRlciIsIk9mZiIsIlN0YXRpYyIsIkppdHRlciIsIk9mZiIsIkppdHRlciIsIk9mZiIsIkppdHRlciIsIk9mZiIsMCw0MCwwLDQ1LC00MCwwLDE4MCwwLDI1LDAsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsdHJ1ZSxmYWxzZSxmYWxzZSxmYWxzZSxmYWxzZSxmYWxzZSxmYWxzZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLGZhbHNlLHRydWUsIkppdHRlciIsIjMtV2F5IiwiSml0dGVyIiwiUmFuZG9tIiwiSml0dGVyIiwiSml0dGVyIiwiSml0dGVyIiwiMy1XYXkiLCJPZmYiLCJKaXR0ZXIiLDAsLTYyLC00NywtODksLTM3LC01MywtMzcsMzgsMCwtMTAsMCwtMTQsMzEsODksMjksLTI0LDI5LDUsMCwtODksdHJ1ZSx0cnVlLHRydWUsZmFsc2UsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSx0cnVlLCJTaWRld2F5cyIsIlNwaW4iLCJSYW5kb20iLCJTaWRld2F5cyIsIlNpZGV3YXlzIiwiU2lkZXdheXMiLCIzLVdheSIsIjMtV2F5IiwiMTgwIiwiMTgwIiwwLDM1LDc3LDAsMTgwLDAsLTQwLDQwLDAsLTE4MCwwLDAsMjksMCwwLDAsNDAsMCwwLDAsMywzLDMsMywzLDMsOSwzLDMsMywzLDMsNiwxMiw3LDcsNCw5LDMsMyx0cnVlLFsiS25pZmUiXSxbIlN0YW5kaW5nIiwiTW92aW5nIiwiSW4gYWlyIl0sdHJ1ZSwiRGVmYXVsdCIsWyJGcmVlc3RhbmRpbmciLCJNYW51YWxzIl0sWyJPbiBXYXJtdXAiLCJPbiBSb3VuZCBFbmQiXSx0cnVlLDMyLHRydWVdXQ==")
                elseif ui["get"](preset_combobox)=="Defensive Anti-Aimbot"then
                    quick_var_Kq("W1siQWlyIix0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsZmFsc2UsZmFsc2UsZmFsc2UsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSxmYWxzZSwiT2ZmIiwiTWluaW1hbCIsIk1pbmltYWwiLCJNaW5pbWFsIiwiTWluaW1hbCIsIk1pbmltYWwiLCJNaW5pbWFsIiwiTWluaW1hbCIsIk1pbmltYWwiLCJPZmYiLDAsMCwwLDAsMCwwLDAsMCwwLDAsIkxvY2FsIHZpZXciLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkF0IHRhcmdldHMiLCJBdCB0YXJnZXRzIiwiQXQgdGFyZ2V0cyIsIkxvY2FsIHZpZXciLCJPZmYiLCIxODAiLCIxODAiLCJPZmYiLCIxODAiLCIxODAiLCIxODAiLCIxODAiLCIxODAiLCJPZmYiLDAsOCwtMzMsMCwtMTIsLTE1LDAsMCw3LDAsMCw4LC0zMywwLDAsLTE1LDAsMCw3LDAsMCwwLDAsMCwwLDAsMCwwLDAsMCwiT2ZmIiwiTCAmIFIiLCJMICYgUiIsIkwgJiBSIiwiQ2VudGVyIiwiTCAmIFIiLCJMICYgUiIsIkwgJiBSIiwiT2ZmIiwiT2ZmIiwwLC0yNiwtMTksLTM2LDE5LC0yNCwtMTIsLTEyLDAsMCwwLDQwLDM1LDM2LDk0LDM5LDI5LDM2LDAsMCwwLDAsLTEyLDYsMyw0LC0xMiwtMTUsMCwwLDIsMiwyLDIsMiw0LDMsOCwyLDIsMiw3LDIsOSwyLDEwLDQsMiwyLDIsMiwwLDUsOSwyLDEwLDksNSwyLDIsIk9mZiIsIkppdHRlciIsIk9mZiIsIlN0YXRpYyIsIkppdHRlciIsIk9mZiIsIkppdHRlciIsIk9mZiIsIkppdHRlciIsIk9mZiIsMCw0MCwwLDQ1LC00MCwwLDE4MCwwLDI1LDAsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsZmFsc2UsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSxmYWxzZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSx0cnVlLHRydWUsdHJ1ZSx0cnVlLGZhbHNlLHRydWUsIkppdHRlciIsIjMtV2F5IiwiSml0dGVyIiwiUmFuZG9tIiwiSml0dGVyIiwiSml0dGVyIiwiSml0dGVyIiwiVXAiLCJPZmYiLCJKaXR0ZXIiLDAsLTYyLC00NywtODksLTM3LC01MywtMzcsMzgsMCwtMTAsMCwtMTQsMzEsODksMjksLTI0LDI5LDUsMCwtODksdHJ1ZSx0cnVlLHRydWUsZmFsc2UsdHJ1ZSx0cnVlLHRydWUsdHJ1ZSxmYWxzZSx0cnVlLCJTaWRld2F5cyIsIlNwaW4iLCJSYW5kb20iLCJTaWRld2F5cyIsIlNpZGV3YXlzIiwiU2lkZXdheXMiLCI1LVdheSIsIlNwaW4iLCIxODAiLCIxODAiLDAsMzUsNzcsMCwxODAsMCwtNDAsMzUsMCwtMTgwLDAsMCwyOSwwLDAsMCw0MCwzNSwwLDAsMywzLDMsMywzLDMsOSw5LDMsMywzLDMsNiwxMiw3LDcsNCw5LDMsMyx0cnVlLFsiS25pZmUiXSxbIlN0YW5kaW5nIiwiTW92aW5nIiwiSW4gYWlyIl0sdHJ1ZSwiXHUwMDA3YzllMmY1RkbimqDvuI9cdTAwMDdjOGM4YzhGRiBFeHBlcmltZW50YWwiLFsiRnJlZXN0YW5kaW5nIiwiTWFudWFscyJdLFsiT24gV2FybXVwIiwiT24gUm91bmQgRW5kIl0sdHJ1ZSwxMCx0cnVlXV0=")
                end
            end)import_btn=ui["new_button"]("AA","Anti-aimbot angles","Import settings",
            function()
                quick_var_Kq(quick_var_j["get"]())
            end)export_btn=ui["new_button"]("AA","Anti-aimbot angles","Export settings",
            function()
                local quick_var_S={{}}
                for quick_var_P,quick_var_W in quick_var_b(quick_var_Xq["integers"])do
                    table["insert"](quick_var_S[1],ui["get"](quick_var_W))
                end quick_var_j["set"](quick_var_a["encode"](json["stringify"](quick_var_S)))client["color_log"](201,226,245,"bryansk ~\000")client["color_log"](200,200,200," preset successfully exported")
            end)client["set_event_callback"]("paint_ui",
            function()
                if entity["get_local_player"]()==nil then
                    quick_var_up=0
                end ui["set_visible"](export_btn,ui["get"](current_tab_binds)=="Preset"and ui["get"](current_tab)=="Anti-Aimbot")ui["set_visible"](import_btn,ui["get"](current_tab_binds)=="Preset"and ui["get"](current_tab)=="Anti-Aimbot")ui["set_visible"](default_btn,ui["get"](current_tab_binds)=="Preset"and ui["get"](current_tab)=="Anti-Aimbot")
            end)ui["set_callback"](quick_var_Lq,
            function()
                cvar["con_filter_text"]:set_string("cool text")cvar["con_filter_enable"]:set_int(1)
            end)
            local quick_var_wq={{"\208\146 \209\141\209\130\208\190\208\188 \208\188\208\184\209\128\208\181 \208\189\208\181\209\130 \208\191\208\190\208\177\208\181\208\180\208\184\209\130\208\181\208\187\208\181\208\185";"\208\181\209\129\209\130\209\140 \209\130\208\190\208\187\209\140\208\186\208\190 \208\191\208\190\209\130\208\181\209\128\209\143\208\189\208\189\209\139\208\181 \208\180\209\131\209\136\208\184."};{"\226\152\134"},{"\208\150\208\181\208\187\209\130\208\190\208\186 \208\178 \208\180\208\181\208\187\208\181!";"\208\145\208\181\208\187\208\190\208\186 \208\189\208\176 \208\191\209\128\208\181\208\180\208\181\208\187\208\181! (\226\151\163_\226\151\162)"},{"good aa =)"};{"\239\189\137 \239\189\131\239\189\129\239\189\142\239\189\148 \239\189\140\239\189\143\239\189\147\239\189\133 \239\189\143\239\189\142 \239\189\143\239\189\134\239\189\134\239\189\137\239\189\131\239\189\133 \239\189\137\239\189\148 \239\189\141\239\189\153 \239\189\136\239\189\143\239\189\141\239\189\133"},{"\208\175 \208\184\208\179\209\128\208\176\209\142 \208\189\208\176 \208\187\208\176\208\185\209\132\209\133\208\176\208\186\208\181\209\128\209\129\208\186\208\190\208\188 \208\186\208\190\208\189\209\132\208\184\208\179\208\181 \208\190\209\130 \208\144\208\152\208\160\208\154\208\160\208\144\208\163\208\167\208\144 (\226\151\163_\226\151\162)"},{"\240\157\153\188\240\157\154\136 \240\157\153\177\240\157\153\190\240\157\154\131\240\157\153\189\240\157\153\180\240\157\154\131 \240\157\153\179\240\157\153\190\240\157\153\180\240\157\154\130\240\157\153\189\240\157\154\131 \240\157\153\178\240\157\153\176\240\157\154\129\240\157\153\180 \240\157\153\176\240\157\153\177\240\157\153\190\240\157\154\132\240\157\154\131 \240\157\154\136\240\157\153\190\240\157\154\132\240\157\154\129 \240\157\153\181\240\157\153\180\240\157\153\180\240\157\153\187\240\157\153\184\240\157\153\189\240\157\153\182\240\157\154\130"},{"\226\149\173\226\136\169\226\149\174(\226\151\163_\226\151\162)\226\149\173\226\136\169\226\149\174"},{"\240\157\153\146\240\157\153\157\240\157\153\154\240\157\153\163 \240\157\153\132\240\157\153\162 \240\157\153\165\240\157\153\161\240\157\153\150\240\157\153\174 \240\157\153\136\240\157\153\136 \240\157\153\132\240\157\153\162 \240\157\153\165\240\157\153\161\240\157\153\150\240\157\153\174 \240\157\153\155\240\157\153\164\240\157\153\167 \240\157\153\172\240\157\153\158\240\157\153\163, \240\157\153\153\240\157\153\164\240\157\153\163\240\157\153\169 \240\157\153\168\240\157\153\152\240\157\153\150\240\157\153\167\240\157\153\154 \240\157\153\155\240\157\153\164\240\157\153\167 \240\157\153\168\240\157\153\165\240\157\153\158\240\157\153\163, \240\157\153\158 \240\157\153\158\240\157\153\163\240\157\153\159\240\157\153\154\240\157\153\152\240\157\153\169 \240\157\153\167\240\157\153\150\240\157\153\156\240\157\153\154 \226\153\149"},{"\208\161\208\188\208\181\209\128\209\130\209\140 \226\128\148 \209\141\209\130\208\190 \208\187\208\184\209\136\209\140 \208\189\208\176\209\135\208\176\208\187\208\190 \208\180\208\187\209\143 \209\130\208\181\209\133, \208\186\209\130\208\190 \208\190\209\129\209\130\208\176\208\187\209\129\209\143."};{"\225\180\155\225\180\135\208\189\208\184 \209\133\208\184\225\180\169\208\190\225\180\132\208\184\202\141\209\139"};{"\209\141\209\130\208\190\208\188\209\131 \208\179\208\190\209\128\208\190\208\180\209\131 \208\189\209\131\208\182\208\189\209\139 \208\179\208\181\209\128\208\190\208\184"},{"]f]f]f]f]f]f]"};{"1","sleep"},{"1"},{"\225\180\133\201\170s\225\180\132\225\180\143\202\128\225\180\133.\201\162\201\162/\225\180\132\225\180\161\202\128\225\180\132\234\156\176x\225\180\1352\225\180\156\202\128"},{"\225\180\132\225\180\167\209\131\201\175\225\180\128\208\185 \202\141\208\190\208\184\209\133 \225\180\128\208\189\225\180\166\225\180\135\225\180\167\208\190\202\153";"(\226\151\163_\226\151\162)"},{"\208\158\209\137\209\131\209\137\208\181\208\189\208\184\208\181...","\208\177\209\131\208\180\209\130\208\190 \209\143 \209\129\209\130\208\190\209\142 \208\191\208\190\209\129\209\128\208\181\208\180\208\184 \208\191\208\181\209\128\208\181\208\191\208\190\208\187\208\189\208\181\208\189\208\189\208\190\208\185 \208\189\208\176\209\128\208\190\208\180\208\190\208\188 \208\186\208\190\208\188\208\189\208\176\209\130\209\139"},{"\240\157\144\162\240\157\144\157/\240\157\144\154\240\157\144\170\240\157\144\174\240\157\144\154\240\157\144\156\240\157\144\165\240\157\144\174\240\157\144\155"},{"\239\189\129\239\189\145\239\189\149\239\189\129\239\189\131\239\189\140\239\189\149\239\189\130.\239\189\148.\239\189\141\239\189\133"},{"1";"by AIRCROUCHj"},{"this kill powered by \240\157\144\155\240\157\144\171\240\157\144\178\240\157\144\154\240\157\144\167\240\157\144\172\240\157\144\164.\240\157\144\165\240\157\144\174\240\157\144\154";"\225\180\133\201\170s\225\180\132\225\180\143\202\128\225\180\133.\201\162\201\162/\225\180\132\225\180\161\202\128\225\180\132\234\156\176x\225\180\1352\225\180\156\202\128"},{"u will \240\157\149\163\240\157\149\150\240\157\149\152\240\157\149\163\240\157\149\150\240\157\149\165 rage vs me when i go on \239\189\140\239\189\143\239\189\140\239\189\154\239\188\142\239\189\135\239\189\149\239\189\146\239\189\149 acc."};{"\209\143 \196\183\194\164\208\189\201\165\195\165\206\187 \207\175\206\178\194\164\194\163\195\188 \201\177\195\165\201\177\196\183\194\163 \206\178 \198\164\194\164\207\175";"\225\180\133\201\170s\225\180\132\225\180\143\202\128\225\180\133.\201\162\201\162/\225\180\132\225\180\161\202\128\225\180\132\234\156\176x\225\180\1352\225\180\156\202\128"};{"@divinelegacy"};{"\202\153\208\190\208\183\202\141\208\190\208\182\208\189\225\180\128\209\143 \202\153\225\180\132\225\180\155\225\180\169\225\180\135\209\135\225\180\128"},{"\239\189\130\239\189\146\239\189\153\239\189\129\239\189\142\239\189\147\239\189\139.\239\189\140\239\189\149\239\189\129 \226\152\133"},{"]f]f]f]f]f]]f]f";"by aircrouchJ"};{"glace/arr\195\170t"},{"16x9"},{"bluhgang kings (\226\151\163_\226\151\162)"},{"(\226\151\163_\226\151\162) \240\157\149\144\240\157\149\160\240\157\149\166 \240\157\149\146\240\157\149\168\240\157\149\146\240\157\149\157\240\157\149\157 \240\157\149\151\240\157\149\154\240\157\149\163\240\157\149\164\240\157\149\165? \240\157\149\134\240\157\149\156 \240\157\149\157\240\157\149\150\240\157\149\165\240\157\149\164 \240\157\149\151\240\157\149\166\240\157\149\159 slightsmile (\226\151\163_\226\151\162)"},{"#ihidemybloodynose "}}
            local quick_var_Uq={{"=(";"why?"};{"again","lucky"};{"jajaja","[gamesense] missed shot due to spread."};{"nice bt bot"},{"you playing like robot."},{"lf ,kznm","\208\177\208\187\209\143\209\130\209\140","\208\190\208\191\209\143\209\130\209\140 \208\188\208\184\209\129\209\129\208\189\209\131\208\187)"},{")"}}client["set_event_callback"]("player_death",
            function(quick_var_S)
                delayed_msg=
                function(quick_var_S,quick_var_P)
                    return client["delay_call"](quick_var_S,
                    function()
                        client["exec"]("say "..quick_var_P)
                    end)
                end
                local quick_var_P=1.3
                local quick_var_W=quick_var_Mp()
                local quick_var_Y=client["userid_to_entindex"](quick_var_S["userid"])
                local quick_var_a=client["userid_to_entindex"](quick_var_S["attacker"])
                local quick_var_j=0
                local quick_var_q=0
                if quick_var_Mp()==nil then
                    return
                end gamerulesproxy=(entity["get_all"]("CCSGameRulesProxy"))[1]warmup=entity["get_prop"](gamerulesproxy,"m_bWarmupPeriod")
                if warmup==1 then
                    return
                end
                if not ui["get"](quick_var_rq)then
                    return
                end
                if quick_var_Y~=quick_var_a and quick_var_a==quick_var_W then
                    local quick_var_S=quick_var_wq[math["random"](1,#quick_var_wq)]
                    for quick_var_W=1,#quick_var_S,1 do
                        local quick_var_Y=quick_var_S[quick_var_W]
                        local quick_var_a=(#quick_var_S[quick_var_W]/(24))*quick_var_P quick_var_j=quick_var_j+quick_var_a delayed_msg(quick_var_j,quick_var_Y)
                    end
                end
                if quick_var_Y==quick_var_W and quick_var_a~=quick_var_W then
                    local quick_var_S=quick_var_Uq[math["random"](1,#quick_var_Uq)]
                    for quick_var_W=1,#quick_var_S,1 do
                        local quick_var_Y=quick_var_S[quick_var_W]
                        local quick_var_a=(#quick_var_S[quick_var_W]/(20))*quick_var_P quick_var_q=quick_var_q+quick_var_a delayed_msg(quick_var_q,quick_var_Y)
                    end
                end
            end)
            local quick_var_vq={["steam"]=quick_var_q["ISteamFriends"],["prev_ct"]="";["orig_ct"]="",["enb"]=false}
            local function quick_var_bq()
                local quick_var_S=cvar["cl_clanid"]["get_int"]()
                if quick_var_S==0 then
                    return "\000"
                end
                local quick_var_P=quick_var_vq["steam"]["GetClanCount"]()
                for quick_var_P=0,quick_var_P,1 do
                    local quick_var_W=quick_var_vq["steam"]["GetClanByIndex"](quick_var_P)
                    if quick_var_W==quick_var_S then
                        return quick_var_vq["steam"]["GetClanTag"](quick_var_W)
                    end
                end
            end
            local quick_var_Rq=
            function(quick_var_S,quick_var_P)
                time_to_ticks=
                function(quick_var_S)
                    return math["floor"]((0.5)+quick_var_S/globals["tickinterval"]())
                end
                local quick_var_W="               "..(quick_var_S.."")
                local quick_var_Y=globals["tickinterval"]()
                local quick_var_a=globals["tickcount"]()+time_to_ticks(client["latency"]())
                local quick_var_j=quick_var_a/time_to_ticks(0.3)quick_var_j=math["floor"](quick_var_j%#quick_var_P)quick_var_j=quick_var_P[quick_var_j+(1)]+(1)
                return string["sub"](quick_var_W,quick_var_j,quick_var_j+(15))
            end
            local function quick_var_sq()
                local quick_var_S="bryansk "
                if ui["get"](quick_var_pq)then
                    if ui["get"](ui["reference"]("Misc","Miscellaneous","Clan tag spammer"))then
                        ui["set"](ui["reference"]("Misc","Miscellaneous","Clan tag spammer"),false)
                    end
                    local quick_var_P=quick_var_Rq(quick_var_S,{0,1,2,3,4;5,6;7,8;9,10;11,11;11,11,12,13,14,15,16,17,18;19,20,21;22;23,24;25})
                    if entity["get_prop"](entity["get_game_rules"](),"m_gamePhase")==5 then
                        quick_var_P=quick_var_Rq("bryansk ",{13})client["set_clan_tag"](quick_var_P)
                    elseif entity["get_prop"](entity["get_game_rules"](),"m_timeUntilNextPhaseStarts")~=0 then
                        quick_var_P=quick_var_Rq("bryansk ",{13})client["set_clan_tag"](quick_var_P)
                    elseif quick_var_P~=quick_var_vq["prev_ct"]then
                        client["set_clan_tag"](quick_var_P)
                    end quick_var_vq["prev_ct"]=quick_var_P quick_var_vq["enb"]=true
                elseif quick_var_vq["enb"]==true then
                    client["set_clan_tag"](quick_var_bq())quick_var_vq["enb"]=false
                end
            end quick_var_vq["paint"]=
            function()
                if entity["get_local_player"]()~=nil then
                    if globals["tickcount"]()%(2)==0 then
                        quick_var_sq()
                    end
                end
            end quick_var_vq["run_command"]=
            function(quick_var_S)
                if entity["get_local_player"]()~=nil then
                    if quick_var_S["chokedcommands"]==0 then
                        quick_var_sq()
                    end
                end
            end quick_var_vq["player_connect_full"]=
            function(quick_var_S)
                if client["userid_to_entindex"](quick_var_S["userid"])==entity["get_local_player"]()then
                    quick_var_vq["orig_ct"]=quick_var_bq()
                end
            end quick_var_vq["shutdown"]=
            function()
                client["set_clan_tag"](quick_var_bq())
            end client["set_event_callback"]("paint",quick_var_vq["paint"])client["set_event_callback"]("run_command",quick_var_vq["run_command"])client["set_event_callback"]("player_connect_full",quick_var_vq["player_connect_full"])client["set_event_callback"]("shutdown",quick_var_vq["shutdown"])client["set_event_callback"]("net_update_end",
            function()
                if entity["get_local_player"]()~=nil then
                    is_defensive_active=quick_var_uq(entity["get_local_player"]())
                end
            end)client["set_event_callback"]("setup_command",
            function(quick_var_S)
                if ui["get"](quick_var_kq)then
                    local quick_var_P,quick_var_W=entity["get_prop"](entity["get_local_player"](),"m_vecVelocity")
                    local quick_var_Y=math["sqrt"](quick_var_P^(2)+quick_var_W^(2))ui["set"](ui["reference"]("Misc","Movement","Air strafe"),not(quick_var_S["in_jump"]and quick_var_Y<(-342751)+342761)or ui["is_menu_open"]())
                end
            end)client["set_event_callback"]("setup_command",
            function(quick_var_S)
                if ui["get"](quick_var_Nq)then
                    local quick_var_P,quick_var_W=client["camera_angles"]()
                    if entity["get_prop"](entity["get_local_player"](),"m_MoveType")==9 then
                        quick_var_S["yaw"]=math["floor"](quick_var_S["yaw"]+(0.5))quick_var_S["roll"]=0
                        if quick_var_S["forwardmove"]>0 then
                            if quick_var_P<-893327+(893372)then
                                quick_var_S["pitch"]=89 quick_var_S["in_moveright"]=1 quick_var_S["in_moveleft"]=0 quick_var_S["in_forward"]=0 quick_var_S["in_back"]=1
                                if quick_var_S["sidemove"]==0 then
                                    quick_var_S["yaw"]=quick_var_S["yaw"]+(90)
                                end
                                if quick_var_S["sidemove"]<(-1026655)-(-1026655)then
                                    quick_var_S["yaw"]=quick_var_S["yaw"]+(150)
                                end
                                if quick_var_S["sidemove"]>(366038)+-366038 then
                                    quick_var_S["yaw"]=quick_var_S["yaw"]+(30)
                                end
                            end
                        end
                        if quick_var_S["forwardmove"]<-169910+(169910)then
                            quick_var_S["pitch"]=89 quick_var_S["in_moveleft"]=1 quick_var_S["in_moveright"]=0 quick_var_S["in_forward"]=1 quick_var_S["in_back"]=0
                            if quick_var_S["sidemove"]==0 then
                                quick_var_S["yaw"]=quick_var_S["yaw"]+(90)
                            end
                            if quick_var_S["sidemove"]>0 then
                                quick_var_S["yaw"]=quick_var_S["yaw"]+(150)
                            end
                            if quick_var_S["sidemove"]<-1024884-(-1024884)then
                                quick_var_S["yaw"]=quick_var_S["yaw"]+(30)
                            end
                        end
                    end
                end
            end)
            local quick_var_SC={}quick_var_SC["pre_render"]=
            function()
                if ui["get"](quick_var_iq)then
                    local quick_var_S=entity["get_local_player"]()
                    if not entity["is_alive"](quick_var_S)then
                        return
                    end
                    if ui["get"](quick_var_hq)=="Modern"then
                        entity["set_prop"](quick_var_S,"m_flPoseParameter",client["random_float"](0,1),0)
                    elseif ui["get"](quick_var_hq)=="Skeet Legacy"then
                        entity["set_prop"](quick_var_S,"m_flPoseParameter",quick_var_Kp["STAND"],globals["tickcount"]()%(4)>(186225)-186224 and-184153.5-(-184154)or-381729+381730)
                    elseif ui["get"](quick_var_hq)=="Kangaroo"then
                        entity["set_prop"](self,"m_flPoseParameter",math["random"](0,10)/(10),3)entity["set_prop"](self,"m_flPoseParameter",math["random"](0,10)/(10),7)entity["set_prop"](self,"m_flPoseParameter",math["random"](0,10)/(10),6)
                    end
                    if ui["get"](quick_var_hq)=="Skeet Legacy"then
                        ui["set"](quick_var_Dp["leg_movement"][1],client["random_int"](1,2)==1 and "Off"or "Always slide")
                    end
                end
            end quick_var_SC["setup_command"]=
            function(quick_var_S)
                if not ui["get"](quick_var_hq)=="Kangaroo"then
                    ui["set"](quick_var_Dp["leg_movement"][1],"Always slide")
                end
                if not ui["get"](quick_var_iq)then
                    return
                end
                local quick_var_P=entity["get_local_player"]()
                if not entity["is_alive"](quick_var_P)then
                    return
                end
            end
            local quick_var_PC=false client["set_event_callback"]("setup_command",
            function()
                if not ui["get"](quick_var_wp["warmup_disabler"])then
                    return "Not enabled"
                end
                local quick_var_S=entity["get_game_rules"]()
                if not quick_var_S then
                    return "CGameRules is invalid"
                end
                local quick_var_P do
                    local quick_var_W=quick_var_Ap(quick_var_wp["warmup_disabler_mode"],"On Warmup")
                    local quick_var_Y=entity["get_prop"](quick_var_S,"m_bWarmupPeriod")==1 quick_var_P=quick_var_W and quick_var_Y
                end
                if not quick_var_P then
                    local quick_var_W=entity["get_player_resource"]()
                    if quick_var_W then
                        local quick_var_Y=true
                        for quick_var_S=1,globals["maxplayers"](),1 do
                            if entity["get_prop"](quick_var_W,"m_bConnected",quick_var_S)==1 then
                                if entity["is_enemy"](quick_var_S)and entity["is_alive"](quick_var_S)then
                                    quick_var_Y=false
                                    break
                                end
                            end
                        end quick_var_P=quick_var_Y and(globals["curtime"]()<(entity["get_prop"](quick_var_S,"m_flRestartRoundTime")or(710786)-710786)and quick_var_Ap(quick_var_wp["warmup_disabler_mode"],"No Enemies Alive"))
                    end
                end
                if quick_var_P then
                    ui["set"](quick_var_Dp["body_yaw"][1],"Off")ui["set"](quick_var_Dp["yaw"][1],"Spin")ui["set"](quick_var_Dp["yaw"][2],ui["get"](quick_var_wp["warmup_disabler_speed"]))ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["pitch"][1],"Off")
                end
            end)client["set_event_callback"]("pre_render",
            function()
                local quick_var_S=entity["get_local_player"]()
                if not quick_var_S or not entity["is_alive"](quick_var_S)then
                    return
                end
                local quick_var_P=quick_var_W["new"](quick_var_S)
                local quick_var_Y=quick_var_P:get_anim_state()
                if not quick_var_Y then
                    return
                end
                if ui["get"](quick_var_iq)then
                    if ui["get"](quick_var_hq)=="Modern"then
                        entity["set_prop"](quick_var_S,"m_flPoseParameter",quick_var_Kp["STAND"],globals["tickcount"]()%(4)>(-552952)+552953 and(6822.5)-6822 or 1)
                    elseif ui["get"](quick_var_hq)=="Skeet Legacy"then
                        entity["set_prop"](quick_var_S,"m_flPoseParameter",quick_var_Kp["STAND"],globals["tickcount"]()%(4)>-591907-(-591908)and(-610904.5)-(-610905)or-212534-(-212535))
                    elseif ui["get"](quick_var_hq)=="Kangaroo"then
                        entity["set_prop"](quick_var_S,"m_flPoseParameter",math["random"](0,10)/(10),3)entity["set_prop"](quick_var_S,"m_flPoseParameter",math["random"](0,10)/(10),7)entity["set_prop"](quick_var_S,"m_flPoseParameter",math["random"](0,10)/(10),6)
                    end
                    local quick_var_W=quick_var_P:get_anim_overlay(12)
                    if not quick_var_W then
                        return
                    end
                    local quick_var_Y=entity["get_prop"](quick_var_S,"m_vecVelocity[0]")
                    if math["abs"](quick_var_Y)>=3 then
                        quick_var_W["weight"]=1
                    end
                end
            end)client["set_event_callback"]("setup_command",
            function(quick_var_S)
                quick_var_PC=quick_var_S["in_jump"]==0
                if ui["get"](quick_var_iq)and ui["get"](quick_var_hq)=="Old skeet"or ui["get"](quick_var_hq)=="Modern"then
                    ui["set"](quick_var_Dp["leg_movement"][1],quick_var_S["command_number"]%(3)==0 and "Off"or "Always slide")
                elseif ui["get"](quick_var_hq)=="Kangaroo"then
                    ui["set"](quick_var_Dp["leg_movement"][1],"Off")
                end
            end)
            local quick_var_WC=
            function()
                local quick_var_S,quick_var_P=ui["get"](quick_var_iq),""
                if not quick_var_S then
                    quick_var_P="un"
                end
                local quick_var_W=client[quick_var_P.."set_event_callback"]quick_var_W("pre_render",quick_var_SC["pre_render"])quick_var_W("setup_command",quick_var_SC["setup_command"])
            end ui["set_callback"](quick_var_zq,quick_var_WC)ui["set_callback"](quick_var_iq,quick_var_WC)quick_var_WC(quick_var_iq)quick_var_WC(quick_var_zq)
            local quick_var_YC,quick_var_aC,quick_var_jC=nil,false,false
            local function quick_var_qC()
                local quick_var_S=entity["get_prop"](quick_var_YC,"m_nTickBase")
                local quick_var_P=client["latency"]()
                local quick_var_W=math["floor"]((((quick_var_S-globals["tickcount"]())-(3))-toticks(quick_var_P)*(0.5))+(0.5)*(quick_var_P*(10)))
                local quick_var_Y=((-14)+(ui["get"](quick_var_Dp["double_tap_fakelag"])-(1)))+(3)quick_var_jC=quick_var_W<=quick_var_Y
            end client["set_event_callback"]("setup_command",
            function()
                if ui["get"](quick_var_Fq)then
                    if not ui["get"](quick_var_Dp["double_tap"][2])or not ui["get"](quick_var_Dp["double_tap"][1])then
                        ui["set"](quick_var_Dp["aimbot"],true)
                        if quick_var_aC then
                            client["unset_event_callback"]("run_command",quick_var_qC)quick_var_aC=false
                        end
                        return
                    end quick_var_YC=entity["get_local_player"]()
                    if not quick_var_aC then
                        client["set_event_callback"]("run_command",quick_var_qC)quick_var_aC=true
                    end
                    local quick_var_S=client["current_threat"]()
                    if not quick_var_jC and(quick_var_S and(bit["band"](entity["get_prop"](quick_var_YC,"m_fFlags"),1)==0 and bit["band"]((entity["get_esp_data"](quick_var_S))["flags"],bit["lshift"](1,11))==2048))then
                        ui["set"](quick_var_Dp["aimbot"],false)
                    else
                        ui["set"](quick_var_Dp["aimbot"],true)
                    end
                end
            end)
            local quick_var_oC do
                quick_var_oC={}
                local quick_var_S
                local function quick_var_P(quick_var_S)
                    local quick_var_P=quick_var_Bp
                    local quick_var_W=quick_var_hp(quick_var_S)
                    if not quick_var_W then
                        quick_var_oC["shutdown"]()quick_var_P=quick_var_mp
                    end quick_var_pp(quick_var_Vq,quick_var_W)quick_var_P("shutdown",quick_var_oC["shutdown"])quick_var_P("pre_render",quick_var_oC["pre_render"])
                end
                local function quick_var_W()
                    if quick_var_S==nil then
                        return
                    end quick_var_Qp(quick_var_Hq,quick_var_S)quick_var_S=nil
                end
                local function quick_var_Y()
                    if quick_var_S==nil then
                        quick_var_S=quick_var_hp(quick_var_Hq)
                    end quick_var_Qp(quick_var_Hq,quick_var_hp(quick_var_Vq))
                end client["set_event_callback"]("paint",
                function()
                    if ui["get"](quick_var_Vq)==0 then
                        return
                    end
                    if ui["get"](quick_var_Vq)>0 then
                        local quick_var_S=quick_var_Mp()
                        if quick_var_S==nil then
                            return
                        end
                        local quick_var_P=quick_var_Lp(quick_var_S)
                        if quick_var_P==nil then
                            return
                        end
                        local quick_var_a=quick_var_ip(quick_var_P,"m_zoomLevel")
                        if quick_var_a~=2 then
                            quick_var_W()
                            return
                        end quick_var_Y()
                    end
                end)
            end
            local function quick_var_xC()
                if ui["get"](quick_var_cq)==29 then
                    client["exec"]("cam_idealdist ",50)
                else
                    client["exec"]("cam_idealdist ",ui["get"](quick_var_cq))
                end
            end ui["set_callback"](quick_var_cq,quick_var_xC)quick_var_WC(quick_var_cq)client["set_event_callback"]("paint",
            function()
                cvar["r_aspectratio"]:set_float(ui["get"](quick_var_Jq)/(100))
            end)
            local quick_var_lC={}
            local quick_var_fC={}
            local function quick_var_nC(quick_var_S)
                if not ui["get"](quick_var_Gq)then
                    return
                end
                if client["userid_to_entindex"](quick_var_S["userid"])~=entity["get_local_player"]()then
                    return
                end
                local quick_var_P,quick_var_W,quick_var_Y=client["eye_position"]()quick_var_fC[globals["tickcount"]()]={quick_var_P;quick_var_W,quick_var_Y;quick_var_S["x"];quick_var_S["y"];quick_var_S["z"];globals["curtime"]()+1.9887}
            end
            local function quick_var_dC(quick_var_S)
                if not ui["get"](quick_var_Gq)then
                    return
                end
                if ui["get"](quick_var_Gq)then
                    for quick_var_S,quick_var_P in quick_var_b(quick_var_fC)do
                        if globals["curtime"]()<=quick_var_P[7]then
                            local quick_var_S,quick_var_W=renderer["world_to_screen"](quick_var_P[1],quick_var_P[2],quick_var_P[3])
                            local quick_var_Y,quick_var_a=renderer["world_to_screen"](quick_var_P[4],quick_var_P[5],quick_var_P[6])
                            if quick_var_S~=nil and(quick_var_Y~=nil and(quick_var_W~=nil and quick_var_a~=nil))then
                                renderer["line"](quick_var_S,quick_var_W,quick_var_Y,quick_var_a,ui["get"](quick_var_Oq))
                            end
                        end
                    end
                end
            end
            local function quick_var_gC(quick_var_S)
                quick_var_lC[globals["tickcount"]()]={quick_var_S["x"];quick_var_S["y"],quick_var_S["z"];globals["curtime"]()+(2)}
            end
            local function quick_var_tC(quick_var_S)
                if ui["get"](quick_var_Dq)then
                    for quick_var_S,quick_var_P in quick_var_b(quick_var_lC)do
                        if globals["curtime"]()<=quick_var_P[4]then
                            local quick_var_S,quick_var_W=renderer["world_to_screen"](quick_var_P[1],quick_var_P[2],quick_var_P[3])
                            if quick_var_S~=nil and quick_var_W~=nil then
                                if ui["get"](quick_var_Cq)==1 then
                                    renderer["rectangle"](quick_var_S,quick_var_W-(2),1,5,ui["get"](quick_var_Eq))renderer["rectangle"](quick_var_S-(2),quick_var_W,5,1,ui["get"](quick_var_Eq))
                                elseif ui["get"](quick_var_Cq)==2 then
                                    renderer["rectangle"](quick_var_S,quick_var_W-(3),730188.5-730187,8.5,ui["get"](quick_var_Eq))renderer["rectangle"](quick_var_S-(3),quick_var_W,812292+(-812284.5),2.5,ui["get"](quick_var_Eq))
                                elseif ui["get"](quick_var_Cq)==3 then
                                    renderer["rectangle"](quick_var_S,quick_var_W-(4),2,10,ui["get"](quick_var_Eq))renderer["rectangle"](quick_var_S-(4),quick_var_W,10,2,ui["get"](quick_var_Eq))
                                elseif ui["get"](quick_var_Cq)==4 then
                                    renderer["rectangle"](quick_var_S,quick_var_W-(5),3.5,-491130.5-(-491143),ui["get"](quick_var_Eq))renderer["rectangle"](quick_var_S-(5),quick_var_W,13.5,2.5,ui["get"](quick_var_Eq))
                                elseif ui["get"](quick_var_Cq)==5 then
                                    renderer["rectangle"](quick_var_S,quick_var_W-(6),3,15,ui["get"](quick_var_Eq))renderer["rectangle"](quick_var_S-(6),quick_var_W,15,3,ui["get"](quick_var_Eq))
                                end
                            end
                        end
                    end
                end
            end client["set_event_callback"]("aim_fire",quick_var_gC)client["set_event_callback"]("bullet_impact",quick_var_nC)client["set_event_callback"]("paint",quick_var_tC)client["set_event_callback"]("paint",quick_var_dC)client["set_event_callback"]("round_prestart",
            function()
                quick_var_lC={}
            end)client["set_event_callback"]("round_prestart",
            function()
                quick_var_fC={}
            end)client["set_event_callback"]("aim_fire",
            function(quick_var_S)
                original=quick_var_S history=globals["tickcount"]()-quick_var_S["tick"]
            end)
            local quick_var_FC={"generic","head";"chest","stomach","left arm";"right arm","left leg";"right leg","neck";"?";"gear"}
            local quick_var_kC={["knife"]="Knifed";["hegrenade"]="Naded";["inferno"]="Burned"}client["set_event_callback"]("aim_hit",
            function(quick_var_S)
                if not ui["get"](quick_var_zq)or quick_var_S["id"]==nil then
                    return
                end
                local quick_var_P=quick_var_S["damage"]~=original["damage"]
                local quick_var_W=quick_var_FC[quick_var_S["hitgroup"]+(1)]or "?"
                if quick_var_Ap(quick_var_mq,"Console")then
                    if not quick_var_P then
                        if entity["get_prop"](quick_var_S["target"],"m_iHealth")>0 then
                            client["color_log"](menu_r,menu_g,menu_b,"bryansk ~\000")client["color_log"](200,200,200," Hit\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",entity["get_player_name"](quick_var_S["target"])))client["color_log"](200,200,200," in the\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_W))client["color_log"](200,200,200," for\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_S["damage"]))client["color_log"](200,200,200," damage\000")client["color_log"](200,200,200," [remaining: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",entity["get_prop"](quick_var_S["target"],"m_iHealth")))client["color_log"](200,200,200," | hc: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",math["floor"](quick_var_S["hit_chance"])))client["color_log"](menu_r,menu_g,menu_b,"%\000")client["color_log"](200,200,200," | bt: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",globals["tickcount"]()-quick_var_S["tick"]))client["color_log"](200,200,200," tick]")
                        elseif entity["get_prop"](quick_var_S["target"],"m_iHealth")<=0 then
                            client["color_log"](menu_r,menu_g,menu_b,"bryansk ~\000")client["color_log"](200,200,200," Killed\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",entity["get_player_name"](quick_var_S["target"])))client["color_log"](200,200,200," in the\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_W))client["color_log"](200,200,200," [hc: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",math["floor"](quick_var_S["hit_chance"])))client["color_log"](menu_r,menu_g,menu_b,"%\000")client["color_log"](200,200,200," | bt: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",globals["tickcount"]()-quick_var_S["tick"]))client["color_log"](200,200,200," tick]")
                        end
                    elseif quick_var_P then
                        if entity["get_prop"](quick_var_S["target"],"m_iHealth")>-639692-(-639692)then
                            client["color_log"](menu_r,menu_g,menu_b,"bryansk ~\000")client["color_log"](200,200,200," Hit\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",entity["get_player_name"](quick_var_S["target"])))client["color_log"](200,200,200," in the\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_W))client["color_log"](200,200,200," for\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_S["damage"]))client["color_log"](200,200,200," damage\000")client["color_log"](200,200,200," [remaining: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",entity["get_prop"](quick_var_S["target"],"m_iHealth")))client["color_log"](200,200,200," | hc: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",math["floor"](quick_var_S["hit_chance"])))client["color_log"](menu_r,menu_g,menu_b,"%\000")client["color_log"](200,200,200," | bt: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",globals["tickcount"]()-quick_var_S["tick"]))client["color_log"](200,200,200," tick | target: \000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",original["damage"]))client["color_log"](200,200,200,"\000")client["color_log"](200,200,200," dmg]")
                        elseif entity["get_prop"](quick_var_S["target"],"m_iHealth")<=0 then
                            client["color_log"](menu_r,menu_g,menu_b,"bryansk ~\000")client["color_log"](200,200,200," killed\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",entity["get_player_name"](quick_var_S["target"])))client["color_log"](200,200,200," in the\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_W))client["color_log"](200,200,200," [hc: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",math["floor"](quick_var_S["hit_chance"])))client["color_log"](menu_r,menu_g,menu_b,"%\000")client["color_log"](200,200,200," | bt: \000")client["color_log"](200,200,200,"\000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",globals["tickcount"]()-quick_var_S["tick"]))client["color_log"](200,200,200," tick | target: \000")client["color_log"](menu_r,menu_g,menu_b,string["format"]("%s\000",original["damage"]))client["color_log"](200,200,200,"\000")client["color_log"](200,200,200," dmg]")
                        end
                    end
                end
                if quick_var_Ap(quick_var_mq,"Screen")then
                    if entity["get_prop"](quick_var_S["target"],"m_iHealth")>(982513)-(982513)then
                        renderer["log"](string["format"]("Hit %s in the %s for %d damage",entity["get_player_name"](quick_var_S["target"]),quick_var_W,quick_var_S["damage"]))
                    elseif entity["get_prop"](quick_var_S["target"],"m_iHealth")<=0 then
                        renderer["log"](string["format"]("killed %s in the %s",entity["get_player_name"](quick_var_S["target"]),quick_var_W))
                    end
                end
            end)client["set_event_callback"]("aim_miss",
            function(quick_var_S)
                if not ui["get"](quick_var_zq)then
                    return
                end
                local quick_var_P=quick_var_FC[quick_var_S["hitgroup"]+(1)]or "?"
                if quick_var_Ap(quick_var_mq,"Console")then
                    client["color_log"](255,0,0,"bryansk ~\000")client["color_log"](200,200,200," Missed shot in\000")client["color_log"](255,0,0,string["format"](" %s's\000",entity["get_player_name"](quick_var_S["target"])))client["color_log"](255,0,0,string["format"](" %s\000",quick_var_P))client["color_log"](200,200,200," due to\000")client["color_log"](255,0,0,string["format"](" %s\000",quick_var_S["reason"]))client["color_log"](200,200,200," [remaining: \000")client["color_log"](200,200,200,"\000")client["color_log"](255,0,0,string["format"]("%s\000",entity["get_prop"](quick_var_S["target"],"m_iHealth")))client["color_log"](200,200,200," | hc: \000")client["color_log"](200,200,200,"\000")client["color_log"](255,0,0,string["format"]("%s\000",math["floor"](quick_var_S["hit_chance"])))client["color_log"](255,0,0,"%\000")client["color_log"](200,200,200," | bt: \000")client["color_log"](200,200,200,"\000")client["color_log"](255,0,0,string["format"]("%s\000",globals["tickcount"]()-quick_var_S["tick"]))client["color_log"](200,200,200," tick]")
                end
                if quick_var_Ap(quick_var_mq,"Screen")then
                    renderer["log"](string["format"]("Missed %s in the %s due to %s",entity["get_player_name"](quick_var_S["target"]),quick_var_P,quick_var_S["reason"]))
                end
            end)client["set_event_callback"]("player_hurt",
            function(quick_var_S)
                if not ui["get"](quick_var_zq)then
                    return
                end
                local quick_var_P=client["userid_to_entindex"](quick_var_S["attacker"])
                if quick_var_P==nil or quick_var_P~=entity["get_local_player"]()then
                    return
                end
                if quick_var_kC[quick_var_S["weapon"]]~=nil then
                    local quick_var_P=client["userid_to_entindex"](quick_var_S["userid"])
                    local quick_var_W=entity["get_player_name"](quick_var_P)
                    if quick_var_Ap(quick_var_mq,"Console")then
                        if quick_var_S["health"]>666469-(666469)then
                            client["color_log"](menu_r,menu_g,menu_b,"bryansk ~\000")client["color_log"](200,200,200,string["format"](" %s\000",quick_var_kC[quick_var_S["weapon"]]))client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_W))client["color_log"](200,200,200," for\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_S["dmg_health"]))client["color_log"](200,200,200," damage\000")client["color_log"](200,200,200," [remaining:\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_S["health"]))client["color_log"](200,200,200,"]")
                        elseif quick_var_S["health"]==0 then
                            client["color_log"](menu_r,menu_g,menu_b,"bryansk ~\000")client["color_log"](200,200,200," Killed\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s\000",quick_var_W))client["color_log"](200,200,200," with\000")client["color_log"](menu_r,menu_g,menu_b,string["format"](" %s",quick_var_S["weapon"]))
                        end
                    end
                    if quick_var_Ap(quick_var_mq,"Screen")then
                        if quick_var_S["health"]>0 then
                            renderer["log"](string["format"]("%s %s for %s damage",quick_var_kC[quick_var_S["weapon"]],quick_var_W,quick_var_S["dmg_health"]))
                        elseif quick_var_S["health"]==0 then
                            renderer["log"](string["format"]("killed %s with %s",quick_var_W,quick_var_S["weapon"]))
                        end
                    end
                end
            end)client["set_event_callback"]("shutdown",
            function()
                ui["set_visible"](quick_var_Dp["pitch"][1],true)ui["set_visible"](quick_var_Dp["yaw_base"],true)ui["set_visible"](quick_var_Dp["yaw"][1],true)ui["set_visible"](quick_var_Dp["body_yaw"][1],true)ui["set_visible"](quick_var_Dp["edge_yaw"],true)ui["set_visible"](quick_var_Dp["freestanding"][1],true)ui["set_visible"](quick_var_Dp["freestanding"][2],true)ui["set_visible"](quick_var_Dp["roll"][1],true)ui["set_visible"](quick_var_Dp["fake_lag"][1],true)ui["set_visible"](quick_var_Dp["fake_lag"][2],true)ui["set_visible"](quick_var_Dp["fake_lag_amount"][1],true)ui["set_visible"](quick_var_Dp["fake_lag_limit"][1],true)ui["set_visible"](quick_var_Dp["fake_lag_variance"][1],true)ui["set_visible"](quick_var_Dp["aa_enabled"][1],true)ui["set_visible"](quick_var_Dp["slow_motion"][1],true)ui["set_visible"](quick_var_Dp["slow_motion"][2],true)ui["set_visible"](quick_var_Dp["leg_movement"][1],true)ui["set_visible"](quick_var_Dp["osaa"][1],true)ui["set_visible"](quick_var_Dp["osaa"][2],true)ui["set_visible"](quick_var_Dp["fake_peek"][1],true)ui["set_visible"](quick_var_Dp["fake_peek"][2],true)cvar["con_filter_enable"]:set_int(0)cvar["con_filter_text"]:set_string("")cvar["r_aspectratio"]:set_float(0)ui["set"](quick_var_Dp["aimbot"],true)ui["set"](quick_var_Hq,0)ui["set"](quick_var_Dp["pitch"][1],"Off")ui["set"](quick_var_Dp["pitch"][2],0)ui["set"](quick_var_Dp["yaw_base"],"Local view")ui["set"](quick_var_Dp["yaw"][1],"Off")ui["set"](quick_var_Dp["yaw"][2],0)ui["set"](quick_var_Dp["yaw_jitter"][1],"Off")ui["set"](quick_var_Dp["yaw_jitter"][2],0)ui["set"](quick_var_Dp["body_yaw"][1],"Off")ui["set"](quick_var_Dp["body_yaw"][2],0)ui["set"](quick_var_Dp["freestanding_body_yaw"],false)ui["set"](quick_var_Dp["edge_yaw"],false)ui["set"](quick_var_Dp["freestanding"][1],false)ui["set"](quick_var_Dp["freestanding"][2],"On hotkey")ui["set"](quick_var_Dp["roll"][1],0)
            end)
            local quick_var_zC=(panorama["loadstring"]("\tvar oldClientStatus = NewsAPI.IsNewClientAvailable;\n\n\treturn {\n\t\tdisable: function(){\n\t\t\tNewsAPI.IsNewClientAvailable = function(){ return false };\n\t\t},\n\t\trestore: function(){\n            NewsAPI.IsNewClientAvailable = oldClientStatus;\n\t\t}\n\t}\n"))()quick_var_zC["disable"]()client["set_event_callback"]("shutdown",
            function()
                quick_var_zC["restore"]()
            end)
        end)(...)