local http = require("gamesense/http")
local http_get = http.get
local renderer_text = renderer.text
http.get = function(url, callback)
  if url:find("shav.it") then
    return callback(true, { status = 200 })
  end
  return http_get(url, callback)
end
renderer.text = function(...)
  if tostring(({...})[select("#", ...)]):find("shoppy") or tostring(({...})[select("#", ...)]):find("amgis") then
    return
  end
  return renderer_text(...)
end

local __unpack = (table and table.unpack) or unpack
local function __pack(...) return { n = select("#", ...), ... } end

return (function(...)
    local rootRegister1, rootRegister2, rootRegister3, rootRegister4, rootRegister5, register6, register7, rootRegister8, rootRegister9, rootRegister10, register11, register12
    local register13, register14, register15, register16, register17, rootRegister18, rootRegister19, rootRegister20, rootRegister21, rootRegister22, rootRegister23, rootRegister24
    local rootRegister25, register26, register27, register28, rootRegister29, register30, register31, register32, register33, register34, register35, register36
    local register37, register38, register39, register40, register41, register42, register43, register44, register45, register46, register47, register48
    local register49, register50, register51, register52, register53, register54, register55, register56, register57, register58, register59, register60
    local register61, register62, register63, register64, register65, register66, register67, register68, register69, register70, register71, register72
    local register73, register74, register75, register76, register77, register78, register79, register80, register81, register82, register83, register84
    local register85, register86, register87, register88, register89, register90, register91, register92, register93, register94, register95, register96
    local register97, register98, register99, register100, register101, register102, register103, register104, register105, register106, register107, register108
    local register109, register110, register111, register112, register113, register114, register115, register116, register117, register118, register119, register120
    local register121, register122, register123, register124, register125, register126, register127, register128, register129, register130, register131, register132
    local register133, register134, register135, register136, openResults, openBase, resultIndex
    rootRegister1 = require
    rootRegister2 = "gamesense/http"
    rootRegister1 = rootRegister1(rootRegister2)
    rootRegister2 = require
    rootRegister3 = "vector"
    rootRegister2 = rootRegister2(rootRegister3)
    rootRegister3 = type
    rootRegister4 = setmetatable
    rootRegister5 = tostring
    register6 = math
    register6 = register6.pi
    register7 = math
    register7 = register7.min
    rootRegister8 = math
    rootRegister8 = rootRegister8.max
    rootRegister9 = math
    rootRegister9 = rootRegister9.deg
    rootRegister10 = math
    rootRegister10 = rootRegister10.rad
    register11 = math
    register11 = register11.sqrt
    register12 = math
    register12 = register12.sin
    register13 = math
    register13 = register13.cos
    register14 = math
    register14 = register14.atan
    register15 = math
    register15 = register15.acos
    register16 = math
    register16 = register16.fmod
    register17 = {}
    register17.__index = register17
    rootRegister18 = function(register1, register2, register3, ...)
        local register4, register5, register6
        register4 = rootRegister3
        register5 = register1
        register4 = register4(register5)
        if register4~="number" then
            register1 = 0
        end
        register4 = rootRegister3
        register5 = register2
        register4 = register4(register5)
        if register4~="number" then
            register2 = 0
        end
        register4 = rootRegister3
        register5 = register3
        register4 = register4(register5)
        if register4~="number" then
            register3 = 0
        end
        if not register1 then
            register1 = 0
        end
        if not register2 then
            register2 = 0
        end
        if not register3 then
            register3 = 0
        end
        register4 = rootRegister4
        register5 = {}
        register5.x = register1
        register5.y = register2
        register5.z = register3
        register6 = register17
        return register4(register5, register6)
    end
    Vector3 = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4
        register3 = register1.x
        register4 = register2.x
        if register3==register4 then
            register3 = register1.y
            register4 = register2.y
            if register3==register4 then
                register3 = register1.z
                register4 = register2.z
                if register3~=register4 then
                    register3 = false
                else
                    register3 = true
                end
            else
                register3 = false
            end
        else
            register3 = false
        end
        return register3
    end
    register17.__eq = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5
        register2 = Vector3
        register3 = register1.x
        register3 = -register3
        register4 = register1.y
        register4 = -register4
        register5 = register1.z
        register5 = -register5
        return register2(register3, register4, register5)
    end
    register17.__unm = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9
        register3 = rootRegister3
        register4 = register1
        register3 = register3(register4)
        register4 = rootRegister3
        register5 = register2
        register4 = register4(register5)
        if register3=="table" then
            if register4=="table" then
                register5 = Vector3
                register6 = register1.x
                register7 = register2.x
                register6 = register6 + register7
                register7 = register1.y
                register8 = register2.y
                register7 = register7 + register8
                register8 = register1.z
                register9 = register2.z
                register8 = register8 + register9
                return register5(register6, register7, register8)
            end
        end
        if register3=="table" then
            if register4=="number" then
                register5 = Vector3
                register6 = register1.x
                register6 = register6 + register2
                register7 = register1.y
                register7 = register7 + register2
                register8 = register1.z
                register8 = register8 + register2
                return register5(register6, register7, register8)
            end
        end
        if register3=="number" then
            if register4=="table" then
                register5 = Vector3
                register6 = register2.x
                register6 = register1 + register6
                register7 = register2.y
                register7 = register1 + register7
                register8 = register2.z
                register8 = register1 + register8
                return register5(register6, register7, register8)
            end
        end
        return
    end
    register17.__add = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9
        register3 = rootRegister3
        register4 = register1
        register3 = register3(register4)
        register4 = rootRegister3
        register5 = register2
        register4 = register4(register5)
        if register3=="table" then
            if register4=="table" then
                register5 = Vector3
                register6 = register1.x
                register7 = register2.x
                register6 = register6 - register7
                register7 = register1.y
                register8 = register2.y
                register7 = register7 - register8
                register8 = register1.z
                register9 = register2.z
                register8 = register8 - register9
                return register5(register6, register7, register8)
            end
        end
        if register3=="table" then
            if register4=="number" then
                register5 = Vector3
                register6 = register1.x
                register6 = register6 - register2
                register7 = register1.y
                register7 = register7 - register2
                register8 = register1.z
                register8 = register8 - register2
                return register5(register6, register7, register8)
            end
        end
        if register3=="number" then
            if register4=="table" then
                register5 = Vector3
                register6 = register2.x
                register6 = register1 - register6
                register7 = register2.y
                register7 = register1 - register7
                register8 = register2.z
                register8 = register1 - register8
                return register5(register6, register7, register8)
            end
        end
        return
    end
    register17.__sub = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9
        register3 = rootRegister3
        register4 = register1
        register3 = register3(register4)
        register4 = rootRegister3
        register5 = register2
        register4 = register4(register5)
        if register3=="table" then
            if register4=="table" then
                register5 = Vector3
                register6 = register1.x
                register7 = register2.x
                register6 = register6 * register7
                register7 = register1.y
                register8 = register2.y
                register7 = register7 * register8
                register8 = register1.z
                register9 = register2.z
                register8 = register8 * register9
                return register5(register6, register7, register8)
            end
        end
        if register3=="table" then
            if register4=="number" then
                register5 = Vector3
                register6 = register1.x
                register6 = register6 * register2
                register7 = register1.y
                register7 = register7 * register2
                register8 = register1.z
                register8 = register8 * register2
                return register5(register6, register7, register8)
            end
        end
        if register3=="number" then
            if register4=="table" then
                register5 = Vector3
                register6 = register2.x
                register6 = register1 * register6
                register7 = register2.y
                register7 = register1 * register7
                register8 = register2.z
                register8 = register1 * register8
                return register5(register6, register7, register8)
            end
        end
        return
    end
    register17.__mul = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9
        register3 = rootRegister3
        register4 = register1
        register3 = register3(register4)
        register4 = rootRegister3
        register5 = register2
        register4 = register4(register5)
        if register3=="table" then
            if register4=="table" then
                register5 = Vector3
                register6 = register1.x
                register7 = register2.x
                register6 = register6 / register7
                register7 = register1.y
                register8 = register2.y
                register7 = register7 / register8
                register8 = register1.z
                register9 = register2.z
                register8 = register8 / register9
                return register5(register6, register7, register8)
            end
        end
        if register3=="table" then
            if register4=="number" then
                register5 = Vector3
                register6 = register1.x
                register6 = register6 / register2
                register7 = register1.y
                register7 = register7 / register2
                register8 = register1.z
                register8 = register8 / register2
                return register5(register6, register7, register8)
            end
        end
        if register3=="number" then
            if register4=="table" then
                register5 = Vector3
                register6 = register2.x
                register6 = register1 / register6
                register7 = register2.y
                register7 = register1 / register7
                register8 = register2.z
                register8 = register1 / register8
                return register5(register6, register7, register8)
            end
        end
        return
    end
    register17.__div = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8
        register2 = "( "
        register3 = register1.x
        register4 = ", "
        register5 = register1.y
        register6 = ", "
        register7 = register1.z
        register8 = " )"
        register2 = register2 .. register3 .. register4 .. register5 .. register6 .. register7 .. register8
        return register2
    end
    register17.__tostring = rootRegister18
    rootRegister18 = function(register1, ...)
        register1.x = 0
        register1.y = 0
        register1.z = 0
        return
    end
    register17.clear = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4
        register2 = register1.x
        register3 = register1.y
        register4 = register1.z
        return register2, register3, register4
    end
    register17.unpack = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4
        register2 = register1.x
        register3 = register1.x
        register2 = register2 * register3
        register3 = register1.y
        register4 = register1.y
        register3 = register3 * register4
        register2 = register2 + register3
        return register2
    end
    register17.length_2d_sqr = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4
        register2 = register1.x
        register3 = register1.x
        register2 = register2 * register3
        register3 = register1.y
        register4 = register1.y
        register3 = register3 * register4
        register2 = register2 + register3
        register3 = register1.z
        register4 = register1.z
        register3 = register3 * register4
        register2 = register2 + register3
        return register2
    end
    register17.length_sqr = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, openResults, openBase, resultIndex
        register2 = register11
        register4 = register1
        register3 = register1.length_2d_sqr
        openResults = __pack(register3(register4))
        openBase = 2
        return register2(__unpack(openResults, 1, openResults.n))
    end
    register17.length_2d = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, openResults, openBase, resultIndex
        register2 = register11
        register4 = register1
        register3 = register1.length_sqr
        openResults = __pack(register3(register4))
        openBase = 2
        return register2(__unpack(openResults, 1, openResults.n))
    end
    register17.length = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4, register5
        register3 = register1.x
        register4 = register2.x
        register3 = register3 * register4
        register4 = register1.y
        register5 = register2.y
        register4 = register4 * register5
        register3 = register3 + register4
        register4 = register1.z
        register5 = register2.z
        register4 = register4 * register5
        register3 = register3 + register4
        return register3
    end
    register17.dot = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8
        register3 = Vector3
        register4 = register1.y
        register5 = register2.z
        register4 = register4 * register5
        register5 = register1.z
        register6 = register2.y
        register5 = register5 * register6
        register4 = register4 - register5
        register5 = register1.z
        register6 = register2.x
        register5 = register5 * register6
        register6 = register1.x
        register7 = register2.z
        register6 = register6 * register7
        register5 = register5 - register6
        register6 = register1.x
        register7 = register2.y
        register6 = register6 * register7
        register7 = register1.y
        register8 = register2.x
        register7 = register7 * register8
        register6 = register6 - register7
        return register3(register4, register5, register6)
    end
    register17.cross = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4
        register3 = register2 - register1
        register4 = register3
        register3 = register3.length
        return register3(register4)
    end
    register17.dist_to = rootRegister18
    rootRegister18 = function(register1, register2, ...)
        local register3, register4
        if not register2 then
            register2 = 0.001
        end
        register3 = register1.x
        if register3<register2 then
            register3 = register1.x
            register4 = -register2
            if register4<register3 then
                register3 = register1.y
                if register3<register2 then
                    register3 = register1.y
                    register4 = -register2
                    if register4<register3 then
                        register3 = register1.z
                        if register3<register2 then
                            register3 = register1.z
                            register4 = -register2
                            if register4<register3 then
                                register3 = true
                                return register3
                            end
                        end
                    end
                end
            end
        end
        register3 = false
        return register3
    end
    register17.is_zero = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3
        register3 = register1
        register2 = register1.length
        register2 = register2(register3)
        if register2<=0 then
            register3 = 0
            return register3
        else
            register3 = register1.x
            register3 = register3 / register2
            register1.x = register3
            register3 = register1.y
            register3 = register3 / register2
            register1.y = register3
            register3 = register1.z
            register3 = register3 / register2
            register1.z = register3
            return register2
        end
    end
    register17.normalize = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3
        register3 = register1
        register2 = register1.length
        register2 = register2(register3)
        if register2<=0 then
            return
        else
            register3 = register1.x
            register3 = register3 / register2
            register1.x = register3
            register3 = register1.y
            register3 = register3 / register2
            register1.y = register3
            register3 = register1.z
            register3 = register3 / register2
            register1.z = register3
            return
        end
    end
    register17.normalize_no_len = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6
        register3 = register1
        register2 = register1.length
        register2 = register2(register3)
        if register2<=0 then
            register3 = Vector3
            return register3()
        else
            register3 = Vector3
            register4 = register1.x
            register4 = register4 / register2
            register5 = register1.y
            register5 = register5 / register2
            register6 = register1.z
            register6 = register6 / register2
            return register3(register4, register5, register6)
        end
    end
    register17.normalized = rootRegister18
    rootRegister18 = function(register1, register2, register3, ...)
        if register1<register2 then
            return register2
        else
            if register3<register1 then
                return register3
            else
                return register1
            end
        end
    end
    clamp = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7
        register4 = rootRegister5
        register5 = register1
        register4 = register4(register5)
        register3 = register4
        if register3~="nan" then
            if register3~="inf" then
                if -180<=register1 then
                    if register1<=180 then
                        return register1
                    end
                end
                register4 = register16
                register5 = register16
                register6 = register1 + 360
                register7 = 360
                register5 = register5(register6, register7)
                register6 = 360
                register4 = register4(register5, register6)
                register2 = register4
                if 180<register2 then
                    register2 = register2 - 360
                end
                return register2
            end
        end
        register4 = 0
        return register4
    end
    normalize_angle = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, openResults, openBase, resultIndex
        register6 = register1
        register5 = register1.length
        register5 = register5(register6)
        register2 = register5
        if 0<register2 then
            register5 = rootRegister9
            register6 = register14
            register7 = register1.z
            register7 = -register7
            register8 = register2
            openResults = __pack(register6(register7, register8))
            openBase = 5
            register5 = register5(__unpack(openResults, 1, openResults.n))
            register3 = register5
            register5 = rootRegister9
            register6 = register14
            register7 = register1.y
            register8 = register1.x
            register6(register7, register8)
            register5 = register5(__unpack(openResults, 1, openResults.n))
            register4 = register5
        else
            register5 = register1.x
            if 0<register5 then
                register3 = 270
            else
                register3 = 90
            end
            register4 = 0
        end
        register5 = Vector3
        register6 = register3
        register7 = register4
        register8 = 0
        return register5(register6, register7, register8)
    end
    vector_to_angle = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, openResults, openBase, resultIndex
        register2 = register12
        register3 = rootRegister10
        register4 = register1.x
        openResults = __pack(register3(register4))
        openBase = 2
        register2 = register2(__unpack(openResults, 1, openResults.n))
        register3 = register13
        register4 = rootRegister10
        register5 = register1.x
        openResults = __pack(register4(register5))
        openBase = 3
        register3 = register3(__unpack(openResults, 1, openResults.n))
        register4 = register12
        register5 = rootRegister10
        register6 = register1.y
        openResults = __pack(register5(register6))
        openBase = 4
        register4 = register4(__unpack(openResults, 1, openResults.n))
        register5 = register13
        register6 = rootRegister10
        register7 = register1.y
        openResults = __pack(register6(register7))
        openBase = 5
        register5 = register5(__unpack(openResults, 1, openResults.n))
        register6 = Vector3
        register7 = register3 * register5
        register8 = register3 * register4
        register9 = -register2
        return register6(register7, register8, register9)
    end
    angle_forward = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10, register11, openResults, openBase
        local resultIndex
        register2 = register12
        register3 = rootRegister10
        register4 = register1.x
        openResults = __pack(register3(register4))
        openBase = 2
        register2 = register2(__unpack(openResults, 1, openResults.n))
        register3 = register13
        register4 = rootRegister10
        register5 = register1.x
        openResults = __pack(register4(register5))
        openBase = 3
        register3 = register3(__unpack(openResults, 1, openResults.n))
        register4 = register12
        register5 = rootRegister10
        register6 = register1.y
        openResults = __pack(register5(register6))
        openBase = 4
        register4 = register4(__unpack(openResults, 1, openResults.n))
        register5 = register13
        register6 = rootRegister10
        register7 = register1.y
        openResults = __pack(register6(register7))
        openBase = 5
        register5 = register5(__unpack(openResults, 1, openResults.n))
        register6 = register12
        register7 = rootRegister10
        register8 = register1.z
        openResults = __pack(register7(register8))
        openBase = 6
        register6 = register6(__unpack(openResults, 1, openResults.n))
        register7 = register13
        register8 = rootRegister10
        register9 = register1.z
        openResults = __pack(register8(register9))
        openBase = 7
        register7 = register7(__unpack(openResults, 1, openResults.n))
        register8 = Vector3
        register9 = -1 * register6
        register9 = register9 * register2
        register9 = register9 * register5
        register10 = -1 * register7
        register11 = -register4
        register10 = register10 * register11
        register9 = register9 + register10
        register10 = -1 * register6
        register10 = register10 * register2
        register10 = register10 * register4
        register11 = -1 * register7
        register11 = register11 * register5
        register10 = register10 + register11
        register11 = -1 * register6
        register11 = register11 * register3
        return register8(register9, register10, register11)
    end
    angle_right = rootRegister18
    rootRegister18 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10, register11, openResults, openBase
        local resultIndex
        register2 = register12
        register3 = rootRegister10
        register4 = register1.x
        openResults = __pack(register3(register4))
        openBase = 2
        register2 = register2(__unpack(openResults, 1, openResults.n))
        register3 = register13
        register4 = rootRegister10
        register5 = register1.x
        openResults = __pack(register4(register5))
        openBase = 3
        register3 = register3(__unpack(openResults, 1, openResults.n))
        register4 = register12
        register5 = rootRegister10
        register6 = register1.y
        openResults = __pack(register5(register6))
        openBase = 4
        register4 = register4(__unpack(openResults, 1, openResults.n))
        register5 = register13
        register6 = rootRegister10
        register7 = register1.y
        openResults = __pack(register6(register7))
        openBase = 5
        register5 = register5(__unpack(openResults, 1, openResults.n))
        register6 = register12
        register7 = rootRegister10
        register8 = register1.z
        openResults = __pack(register7(register8))
        openBase = 6
        register6 = register6(__unpack(openResults, 1, openResults.n))
        register7 = register13
        register8 = rootRegister10
        register9 = register1.z
        openResults = __pack(register8(register9))
        openBase = 7
        register7 = register7(__unpack(openResults, 1, openResults.n))
        register8 = Vector3
        register9 = register7 * register2
        register9 = register9 * register5
        register10 = -register6
        register11 = -register4
        register10 = register10 * register11
        register9 = register9 + register10
        register10 = register7 * register2
        register10 = register10 * register4
        register11 = -register6
        register11 = register11 * register5
        register10 = register10 + register11
        register11 = register7 * register3
        return register8(register9, register10, register11)
    end
    angle_up = rootRegister18
    rootRegister18 = function(register1, register2, register3, ...)
        local register5, register6, register7, register8, register9, register10, register11, openResults, openBase, resultIndex
        register8 = angle_forward
        register9 = register1
        register8 = register8(register9)
        register5 = register8
        register8 = register3 - register2
        register9 = register8
        register8 = register8.normalized
        register8 = register8(register9)
        register6 = register8
        register8 = register15
        register10 = register5
        register9 = register5.dot
        register11 = register6
        register9 = register9(register10, register11)
        register11 = register6
        register10 = register6.length
        register10 = register10(register11)
        register9 = register9 / register10
        register8 = register8(register9)
        register7 = register8
        register8 = rootRegister8
        register9 = 0
        register10 = rootRegister9
        register11 = register7
        openResults = __pack(register10(register11))
        openBase = 9
        return register8(register9, __unpack(openResults, 1, openResults.n))
    end
    get_FOV = rootRegister18
    rootRegister18 = {}
    rootRegister19 = _G
    rootRegister19 = rootRegister19.bit32
    if rootRegister19 then
        rootRegister19 = _G
        rootRegister19 = rootRegister19.bit32
        rootRegister19 = rootRegister19.extract
    end
    if not rootRegister19 then
        rootRegister20 = _G
        rootRegister20 = rootRegister20.bit
        if not rootRegister20 then
            rootRegister20 = _G
            rootRegister20 = rootRegister20._VERSION
            if rootRegister20=="Lua 5.1" then
                rootRegister19 = function(register1, register2, register3, ...)
                    local register4, register5, register6, register7, register8, register9, register10, register11
                    register4 = 0
                    register5 = 2 ^ register2
                    register6 = 0
                    register7 = register3 - 1
                    register8 = 1
                    if ((register8<=0 and register6 > register7) or (register8 <= 0 and register6 < register7)) then
                        register9 = register6
                        while true do
                            register10 = register5 + register5
                            register11 = register1 % register10
                            if register5<=register11 then
                                register11 = 2 ^ register9
                                register4 = register4 + register11
                            end
                            register5 = register10
                            register6 = register6 + register8
                            if ((register8 > 0 and register6 <= register7) or (register8 <= 0 and register6 >= register7)) then
                                register9 = register6
                            else
                                break
                            end
                        end
                    end
                    return register4
                end
            else
                rootRegister20 = load
                rootRegister21 = "return function( v, from, width ) return ( v >> from ) & ((1 << width) - 1) end"
                rootRegister20 = rootRegister20(rootRegister21)
                rootRegister20 = rootRegister20()
                rootRegister19 = rootRegister20
            end
        else
            rootRegister20 = _G
            rootRegister20 = rootRegister20.bit
            rootRegister20 = rootRegister20.lshift
            rootRegister21 = _G
            rootRegister21 = rootRegister21.bit
            rootRegister21 = rootRegister21.rshift
            rootRegister22 = _G
            rootRegister22 = rootRegister22.bit
            rootRegister22 = rootRegister22.band
            local p0_closed29_up0 = rootRegister22
            local p0_closed29_up1 = rootRegister21
            local p0_closed29_up2 = rootRegister20
            rootRegister19 = function(register1, register2, register3, ...)
                local register4, register5, register6, register7, register8
                register4 = p0_closed29_up0
                register5 = p0_closed29_up1
                register6 = register1
                register7 = register2
                register5 = register5(register6, register7)
                register6 = p0_closed29_up2
                register7 = 1
                register8 = register3
                register6 = register6(register7, register8)
                register6 = register6 - 1
                return register4(register5, register6)
            end
        end
    end
    rootRegister20 = function(register1, register2, register3, ...)
        local register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14, register15
        local register16, register17, register18, register19, register20, register21, register22, register23, register24, register25, register26, register27
        local register28, register29, register30, register31, register32, register33, register34, register35, register36, register37, register38, register39
        local register40, register41, register42, register43, register44, register45, register46, register47, register48, register49, register50, register51
        local register52, register53, register54, register55, register56, results1, results2
        register4 = {}
        register5 = pairs
        register6 = {}
        register6[0] = "A"
        register7 = "B"
        register8 = "C"
        register9 = "D"
        register10 = "E"
        register11 = "F"
        register12 = "G"
        register13 = "H"
        register14 = "I"
        register15 = "J"
        register16 = "K"
        register17 = "L"
        register18 = "M"
        register19 = "N"
        register20 = "O"
        register21 = "P"
        register22 = "Q"
        register23 = "R"
        register24 = "S"
        register25 = "T"
        register26 = "U"
        register27 = "V"
        register28 = "W"
        register29 = "X"
        register30 = "Y"
        register31 = "Z"
        register32 = "a"
        register33 = "b"
        register34 = "c"
        register35 = "d"
        register36 = "e"
        register37 = "f"
        register38 = "g"
        register39 = "h"
        register40 = "i"
        register41 = "j"
        register42 = "k"
        register43 = "l"
        register44 = "m"
        register45 = "n"
        register46 = "o"
        register47 = "p"
        register48 = "q"
        register49 = "r"
        register50 = "s"
        register51 = "t"
        register52 = "u"
        register53 = "v"
        register54 = "w"
        register55 = "x"
        register56 = "y"
        table.insert(register6, register7)
        table.insert(register6, register8)
        table.insert(register6, register9)
        table.insert(register6, register10)
        table.insert(register6, register11)
        table.insert(register6, register12)
        table.insert(register6, register13)
        table.insert(register6, register14)
        table.insert(register6, register15)
        table.insert(register6, register16)
        table.insert(register6, register17)
        table.insert(register6, register18)
        table.insert(register6, register19)
        table.insert(register6, register20)
        table.insert(register6, register21)
        table.insert(register6, register22)
        table.insert(register6, register23)
        table.insert(register6, register24)
        table.insert(register6, register25)
        table.insert(register6, register26)
        table.insert(register6, register27)
        table.insert(register6, register28)
        table.insert(register6, register29)
        table.insert(register6, register30)
        table.insert(register6, register31)
        table.insert(register6, register32)
        table.insert(register6, register33)
        table.insert(register6, register34)
        table.insert(register6, register35)
        table.insert(register6, register36)
        table.insert(register6, register37)
        table.insert(register6, register38)
        table.insert(register6, register39)
        table.insert(register6, register40)
        table.insert(register6, register41)
        table.insert(register6, register42)
        table.insert(register6, register43)
        table.insert(register6, register44)
        table.insert(register6, register45)
        table.insert(register6, register46)
        table.insert(register6, register47)
        table.insert(register6, register48)
        table.insert(register6, register49)
        table.insert(register6, register50)
        table.insert(register6, register51)
        table.insert(register6, register52)
        table.insert(register6, register53)
        table.insert(register6, register54)
        table.insert(register6, register55)
        table.insert(register6, register56)
        register7 = "z"
        register8 = "0"
        register9 = "1"
        register10 = "2"
        register11 = "3"
        register12 = "4"
        register13 = "5"
        register14 = "6"
        register15 = "7"
        register16 = "8"
        register17 = "9"
        if not register1 then
            register18 = "+"
        else
            register18 = register1
        end
        if not register2 then
            register19 = "/"
        else
            register19 = register2
        end
        if not register3 then
            register20 = "="
        else
            register20 = register3
        end
        table.insert(register6, register7)
        table.insert(register6, register8)
        table.insert(register6, register9)
        table.insert(register6, register10)
        table.insert(register6, register11)
        table.insert(register6, register12)
        table.insert(register6, register13)
        table.insert(register6, register14)
        table.insert(register6, register15)
        table.insert(register6, register16)
        table.insert(register6, register17)
        table.insert(register6, register18)
        table.insert(register6, register19)
        table.insert(register6, register20)
        results1 = __pack(register5(register6))
        register5 = results1[1]
        register6 = results1[2]
        register7 = results1[3]
        while true do
            results2 = __pack(register5(register6, register7))
            register8 = results2[1]
            register9 = results2[2]
            if not (results2[1] ~= nil) then
                break
            end
            register7 = results2[1]
            register11 = register9
            register10 = register9.byte
            register10 = register10(register11)
            register4[register8] = register10
        end
        return register4
    end
    rootRegister18.makeencoder = rootRegister20
    rootRegister20 = function(register1, register2, register3, ...)
        local register4, register5, register6, register7, register8, register9, results1, results2, openResults, openBase, resultIndex
        register4 = {}
        register5 = pairs
        register6 = rootRegister18
        register6 = register6.makeencoder
        register7 = register1
        register8 = register2
        register9 = register3
        openResults = __pack(register6(register7, register8, register9))
        openBase = 5
        results1 = __pack(register5(__unpack(openResults, 1, openResults.n)))
        register5 = results1[1]
        register6 = results1[2]
        register7 = results1[3]
        while true do
            results2 = __pack(register5(register6, register7))
            register8 = results2[1]
            register9 = results2[2]
            if not (results2[1] ~= nil) then
                break
            end
            register7 = results2[1]
            register4[register9] = register8
        end
        return register4
    end
    rootRegister18.makedecoder = rootRegister20
    rootRegister20 = rootRegister18.makeencoder
    rootRegister20 = rootRegister20()
    rootRegister21 = rootRegister18.makedecoder
    rootRegister21 = rootRegister21()
    rootRegister22 = string
    rootRegister22 = rootRegister22.char
    rootRegister23 = table
    rootRegister23 = rootRegister23.concat
    rootRegister24 = function(register1, register2, register3, ...)
        local register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14, register15
        local register16, register17, register18, register19, register20, register21, register22, register23, register24, register25, results1, results2
        if not register2 then
            register2 = rootRegister20
        end
        register4 = {}
        register5 = 1
        register6 = #register1
        register7 = register6 % 3
        register8 = {}
        register9 = 1
        register10 = register6 - register7
        register11 = 3
        if ((register11<=0 and register9 > register10) or (register11 <= 0 and register9 < register10)) then
            register12 = register9
            while true do
                register14 = register1
                register13 = register1.byte
                register15 = register12
                register16 = register12 + 2
                results1 = __pack(register13(register14, register15, register16))
                register13 = results1[1]
                register14 = results1[2]
                register15 = results1[3]
                register16 = register13 * 65536
                register17 = register14 * 256
                register16 = register16 + register17
                register16 = register16 + register15
                register17 = nil
                if not register3 then
                    register18 = rootRegister22
                    register19 = rootRegister19
                    register20 = register16
                    register21 = 18
                    register22 = 6
                    register19 = register19(register20, register21, register22)
                    register19 = register2[register19]
                    register20 = rootRegister19
                    register21 = register16
                    register22 = 12
                    register23 = 6
                    register20 = register20(register21, register22, register23)
                    register20 = register2[register20]
                    register21 = rootRegister19
                    register22 = register16
                    register23 = 6
                    register24 = 6
                    register21 = register21(register22, register23, register24)
                    register21 = register2[register21]
                    register22 = rootRegister19
                    register23 = register16
                    register24 = 0
                    register25 = 6
                    register22 = register22(register23, register24, register25)
                    register22 = register2[register22]
                    register18 = register18(register19, register20, register21, register22)
                    register17 = register18
                else
                    register17 = register8[register16]
                    if not register17 then
                        register18 = rootRegister22
                        register19 = rootRegister19
                        register20 = register16
                        register21 = 18
                        register22 = 6
                        register19 = register19(register20, register21, register22)
                        register19 = register2[register19]
                        register20 = rootRegister19
                        register21 = register16
                        register22 = 12
                        register23 = 6
                        register20 = register20(register21, register22, register23)
                        register20 = register2[register20]
                        register21 = rootRegister19
                        register22 = register16
                        register23 = 6
                        register24 = 6
                        register21 = register21(register22, register23, register24)
                        register21 = register2[register21]
                        register22 = rootRegister19
                        register23 = register16
                        register24 = 0
                        register25 = 6
                        register22 = register22(register23, register24, register25)
                        register22 = register2[register22]
                        register18 = register18(register19, register20, register21, register22)
                        register17 = register18
                        register8[register16] = register17
                    end
                end
                register4[register5] = register17
                register5 = register5 + 1
                register9 = register9 + register11
                if ((register11 > 0 and register9 <= register10) or (register11 <= 0 and register9 >= register10)) then
                    register12 = register9
                else
                    break
                end
            end
        end
        if register7~=2 then
            if register7==1 then
                register10 = register1
                register9 = register1.byte
                register11 = register6
                register9 = register9(register10, register11)
                register9 = register9 * 65536
                register10 = rootRegister22
                register11 = rootRegister19
                register12 = register9
                register13 = 18
                register14 = 6
                register11 = register11(register12, register13, register14)
                register11 = register2[register11]
                register12 = rootRegister19
                register13 = register9
                register14 = 12
                register15 = 6
                register12 = register12(register13, register14, register15)
                register12 = register2[register12]
                register13 = register2[64]
                register14 = register2[64]
                register10 = register10(register11, register12, register13, register14)
                register4[register5] = register10
            end
        else
            register10 = register1
            register9 = register1.byte
            register11 = register6 - 1
            register12 = register6
            results2 = __pack(register9(register10, register11, register12))
            register9 = results2[1]
            register10 = results2[2]
            register11 = register9 * 65536
            register12 = register10 * 256
            register11 = register11 + register12
            register12 = rootRegister22
            register13 = rootRegister19
            register14 = register11
            register15 = 18
            register16 = 6
            register13 = register13(register14, register15, register16)
            register13 = register2[register13]
            register14 = rootRegister19
            register15 = register11
            register16 = 12
            register17 = 6
            register14 = register14(register15, register16, register17)
            register14 = register2[register14]
            register15 = rootRegister19
            register16 = register11
            register17 = 6
            register18 = 6
            register15 = register15(register16, register17, register18)
            register15 = register2[register15]
            register16 = register2[64]
            register12 = register12(register13, register14, register15, register16)
            register4[register5] = register12
        end
        register9 = rootRegister23
        register10 = register4
        return register9(register10)
    end
    rootRegister18.encode = rootRegister24
    rootRegister24 = function(register1, register2, register3, ...)
        local register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14, register15
        local register16, register17, register18, register19, register20, register21, register22, register23, register24, register25, register26, register27
        local results1, results2, results3, results4, results5, openResults, openBase, resultIndex
        if not register2 then
            register2 = rootRegister21
        end
        register4 = "[^%w%+%/%=]"
        if register2 then
            register5 = nil
            register6 = nil
            register7 = pairs
            register8 = register2
            results1 = __pack(register7(register8))
            register7 = results1[1]
            register8 = results1[2]
            register9 = results1[3]
            while true do
                results2 = __pack(register7(register8, register9))
                register10 = results2[1]
                register11 = results2[2]
                if not (results2[1] ~= nil) then
                    break
                end
                register9 = results2[1]
                if register11~=62 then
                    if register11==63 then
                        register6 = register10
                    end
                else
                    register5 = register10
                end
            end
            register7 = "[^%%w%%%s%%%s%%=]"
            register8 = register7
            register7 = register7.format
            register9 = rootRegister22
            register10 = register5
            register9 = register9(register10)
            register10 = rootRegister22
            register11 = register6
            openResults = __pack(register10(register11))
            openBase = 9
            register7 = register7(register8, register9, __unpack(openResults, 1, openResults.n))
            register4 = register7
        end
        register6 = register1
        register5 = register1.gsub
        register7 = register4
        register8 = ""
        register5 = register5(register6, register7, register8)
        register1 = register5
        if register3 then
            register5 = {}
        else
            register5 = register3
        end
        register6 = {}
        register7 = 1
        register8 = #register1
        register10 = register1
        register9 = register1.sub
        register11 = -2
        register9 = register9(register10, register11)
        if register9=="==" then
            register9 = 2
            if not register9 then
                register10 = register1
                register9 = register1.sub
                register11 = -1
                register9 = register9(register10, register11)
                if register9=="=" then
                    register9 = 1
                    if not register9 then
                        register9 = 0
                    end
                else
                    register9 = 0
                end
            end
        else
            register10 = register1
            register9 = register1.sub
            register11 = -1
            register9 = register9(register10, register11)
            if register9=="=" then
                register9 = 1
                if register9 then
                else
                    register9 = 0
                end
            else
                register9 = 0
            end
        end
        register10 = 1
        if 0<register9 then
            register11 = register8 - 4
            if not register11 then
                register11 = register8
            end
        else
            register11 = register8
        end
        register12 = 4
        if ((register12<=0 and register10 > register11) or (register12 <= 0 and register10 < register11)) then
            register13 = register10
            while true do
                register15 = register1
                register14 = register1.byte
                register16 = register13
                register17 = register13 + 3
                results3 = __pack(register14(register15, register16, register17))
                register14 = results3[1]
                register15 = results3[2]
                register16 = results3[3]
                register17 = results3[4]
                register18 = nil
                if not register3 then
                    register19 = register2[register14]
                    register19 = register19 * 262144
                    register20 = register2[register15]
                    register20 = register20 * 4096
                    register19 = register19 + register20
                    register20 = register2[register16]
                    register20 = register20 * 64
                    register19 = register19 + register20
                    register20 = register2[register17]
                    register19 = register19 + register20
                    register20 = rootRegister22
                    register21 = rootRegister19
                    register22 = register19
                    register23 = 16
                    register24 = 8
                    register21 = register21(register22, register23, register24)
                    register22 = rootRegister19
                    register23 = register19
                    register24 = 8
                    register25 = 8
                    register22 = register22(register23, register24, register25)
                    register23 = rootRegister19
                    register24 = register19
                    register25 = 0
                    register26 = 8
                    openResults = __pack(register23(register24, register25, register26))
                    openBase = 22
                    register20 = register20(register21, register22, __unpack(openResults, 1, openResults.n))
                    register18 = register20
                else
                    register19 = register14 * 16777216
                    register20 = register15 * 65536
                    register19 = register19 + register20
                    register20 = register16 * 256
                    register19 = register19 + register20
                    register19 = register19 + register17
                    register18 = register5[register19]
                    if not register18 then
                        register20 = register2[register14]
                        register20 = register20 * 262144
                        register21 = register2[register15]
                        register21 = register21 * 4096
                        register20 = register20 + register21
                        register21 = register2[register16]
                        register21 = register21 * 64
                        register20 = register20 + register21
                        register21 = register2[register17]
                        register20 = register20 + register21
                        register21 = rootRegister22
                        register22 = rootRegister19
                        register23 = register20
                        register24 = 16
                        register25 = 8
                        register22 = register22(register23, register24, register25)
                        register23 = rootRegister19
                        register24 = register20
                        register25 = 8
                        register26 = 8
                        register23 = register23(register24, register25, register26)
                        register24 = rootRegister19
                        register25 = register20
                        register26 = 0
                        register27 = 8
                        openResults = __pack(register24(register25, register26, register27))
                        openBase = 23
                        register21 = register21(register22, register23, __unpack(openResults, 1, openResults.n))
                        register18 = register21
                        register5[register19] = register18
                    end
                end
                register6[register7] = register18
                register7 = register7 + 1
                register10 = register10 + register12
                if ((register12 > 0 and register10 <= register11) or (register12 <= 0 and register10 >= register11)) then
                    register13 = register10
                else
                    break
                end
            end
        end
        if register9==1 then
            register11 = register1
            register10 = register1.byte
            register12 = register8 - 3
            register13 = register8 - 1
            results4 = __pack(register10(register11, register12, register13))
            register10 = results4[1]
            register11 = results4[2]
            register12 = results4[3]
            register13 = register2[register10]
            register13 = register13 * 262144
            register14 = register2[register11]
            register14 = register14 * 4096
            register13 = register13 + register14
            register14 = register2[register12]
            register14 = register14 * 64
            register13 = register13 + register14
            register14 = rootRegister22
            register15 = rootRegister19
            register16 = register13
            register17 = 16
            register18 = 8
            register15 = register15(register16, register17, register18)
            register16 = rootRegister19
            register17 = register13
            register18 = 8
            register19 = 8
            register16(register17, register18, register19)
            if openBase == 9 then
                register14 = register14(__unpack(openResults, 6, openResults.n))
            elseif openBase == 22 then
                register14 = register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
            else
                register14 = register14(register15, register16, register17, register18, register19, register20, register21, register22, register23, __unpack(openResults, 1, openResults.n))
            end
            register6[register7] = register14
        else
            if register9==2 then
                register11 = register1
                register10 = register1.byte
                register12 = register8 - 3
                register13 = register8 - 2
                results5 = __pack(register10(register11, register12, register13))
                register10 = results5[1]
                register11 = results5[2]
                register12 = register2[register10]
                register12 = register12 * 262144
                register13 = register2[register11]
                register13 = register13 * 4096
                register12 = register12 + register13
                register13 = rootRegister22
                register14 = rootRegister19
                register15 = register12
                register16 = 16
                register17 = 8
                openResults = __pack(register14(register15, register16, register17))
                openBase = 13
                register13 = register13(__unpack(openResults, 1, openResults.n))
                register6[register7] = register13
            end
        end
        register10 = rootRegister23
        register11 = register6
        return register10(register11)
    end
    rootRegister18.decode = rootRegister24
    rootRegister24 = bit
    rootRegister24 = rootRegister24.band
    rootRegister25 = client
    rootRegister25 = rootRegister25.camera_angles
    register26 = client
    register26 = register26.eye_position
    register27 = client
    register27 = register27.key_state
    register28 = client
    register28 = register28.scale_damage
    rootRegister29 = client
    rootRegister29 = rootRegister29.screen_size
    register30 = client
    register30 = register30.set_event_callback
    register31 = client
    register31 = register31.trace_bullet
    register32 = client
    register32 = register32.trace_line
    register33 = client
    register33 = register33.userid_to_entindex
    register34 = entity
    register34 = register34.get_all
    register35 = entity
    register35 = register35.get_classname
    register36 = entity
    register36 = register36.get_local_player
    register37 = entity
    register37 = register37.get_player_resource
    register38 = entity
    register38 = register38.get_players
    register39 = entity
    register39 = register39.get_prop
    register40 = entity
    register40 = register40.hitbox_position
    register41 = entity
    register41 = register41.is_alive
    register42 = entity
    register42 = register42.is_dormant
    register43 = entity
    register43 = register43.is_enemy
    register44 = globals
    register44 = register44.curtime
    register45 = globals
    register45 = register45.tickcount
    register46 = globals
    register46 = register46.tickinterval
    register47 = math
    register47 = register47.abs
    register48 = math
    register48 = register48.atan
    register49 = math
    register49 = register49.atan2
    register50 = math
    register50 = register50.cos
    register51 = math
    register51 = register51.deg
    register52 = math
    register52 = register52.rad
    register53 = math
    register53 = register53.sin
    register54 = math
    register54 = register54.sqrt
    register55 = renderer
    register55 = register55.gradient
    register56 = renderer
    register56 = register56.line
    register57 = renderer
    register57 = register57.text
    register58 = renderer
    register58 = register58.triangle
    register59 = table
    register59 = register59.remove
    register60 = ui
    register60 = register60.get
    register61 = ui
    register61 = register61.new_color_picker
    register62 = ui
    register62 = register62.new_hotkey
    register63 = ui
    register63 = register63.new_label
    register64 = ui
    register64 = register64.new_multiselect
    register65 = ui
    register65 = register65.reference
    register66 = ui
    register66 = register66.set
    register67 = ui
    register67 = register67.set_callback
    register68 = ui
    register68 = register68.set_visible
    register69 = rootRegister3
    register70 = ui
    register70 = register70.new_slider
    register71 = {}
    register72 = register65
    register73 = "AA"
    register74 = "Anti-aimbot angles"
    register75 = "Enabled"
    register72 = register72(register73, register74, register75)
    register71.enabled = register72
    register72 = register65
    register73 = "AA"
    register74 = "Anti-aimbot angles"
    register75 = "pitch"
    register72 = register72(register73, register74, register75)
    register71.pitch = register72
    register72 = register65
    register73 = "AA"
    register74 = "Anti-aimbot angles"
    register75 = "Yaw base"
    register72 = register72(register73, register74, register75)
    register71.yawbase = register72
    register72 = register65
    register73 = "AA"
    register74 = "anti-aimbot angles"
    register75 = "Fake yaw limit"
    register72 = register72(register73, register74, register75)
    register71.fakeyawlimit = register72
    register72 = register65
    register73 = "AA"
    register74 = "anti-aimbot angles"
    register75 = "Freestanding body yaw"
    register72 = register72(register73, register74, register75)
    register71.fsbodyyaw = register72
    register72 = register65
    register73 = "AA"
    register74 = "Anti-aimbot angles"
    register75 = "Edge yaw"
    register72 = register72(register73, register74, register75)
    register71.edgeyaw = register72
    register72 = register65
    register73 = "MISC"
    register74 = "Settings"
    register75 = "sv_maxusrcmdprocessticks"
    register72 = register72(register73, register74, register75)
    register71.maxprocticks = register72
    register72 = register65
    register73 = "RAGE"
    register74 = "Other"
    register75 = "Duck peek assist"
    register72 = register72(register73, register74, register75)
    register71.fakeduck = register72
    register72 = register65
    register73 = "RAGE"
    register74 = "Aimbot"
    register75 = "Force safe point"
    register72 = register72(register73, register74, register75)
    register71.safepoint = register72
    register72 = register65
    register73 = "RAGE"
    register74 = "Other"
    register75 = "Force body aim"
    register72 = register72(register73, register74, register75)
    register71.forcebaim = register72
    register72 = register65
    register73 = "PLAYERS"
    register74 = "Players"
    register75 = "Player list"
    register72 = register72(register73, register74, register75)
    register71.player_list = register72
    register72 = register65
    register73 = "PLAYERS"
    register74 = "Players"
    register75 = "Reset all"
    register72 = register72(register73, register74, register75)
    register71.reset_all = register72
    register72 = register65
    register73 = "PLAYERS"
    register74 = "Adjustments"
    register75 = "Apply to all"
    register72 = register72(register73, register74, register75)
    register71.apply_all = register72
    register72 = register65
    register73 = "Config"
    register74 = "Presets"
    register75 = "Load"
    register72 = register72(register73, register74, register75)
    register71.load_cfg = register72
    register72 = register65
    register73 = "AA"
    register74 = "Fake lag"
    register75 = "Limit"
    register72 = register72(register73, register74, register75)
    register71.fl_limit = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Anti-aimbot angles"
    register76 = "Yaw"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.yaw = register72
    register72 = {}
    register73 = register65
    register74 = "RAGE"
    register75 = "Other"
    register76 = "Quick peek assist"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.quickpeek = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Anti-aimbot angles"
    register76 = "Yaw jitter"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.yawjitter = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Anti-aimbot angles"
    register76 = "Body yaw"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.bodyyaw = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Anti-aimbot angles"
    register76 = "Freestanding"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.freestand = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Other"
    register76 = "On shot anti-aim"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.os = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Other"
    register76 = "Slow motion"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.slow = register72
    register72 = {}
    register73 = register65
    register74 = "RAGE"
    register75 = "Other"
    register76 = "Double tap"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.dt = register72
    register72 = {}
    register73 = register65
    register74 = "AA"
    register75 = "Fake lag"
    register76 = "Enabled"
    openResults = __pack(register73(register74, register75, register76))
    openBase = 72
    for resultIndex = 1, openResults.n do
        table.insert(register72, openResults[resultIndex])
    end
    register71.fakelag = register72
    register72 = function(register1, ...)
        local register2, register3, register4
        if register1==nil then
            register1 = true
        end
        register2 = register68
        register3 = register71
        register3 = register3.pitch
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.yawbase
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.yaw
        register3 = register3[1]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.yaw
        register3 = register3[2]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.yawjitter
        register3 = register3[1]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.yawjitter
        register3 = register3[2]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.bodyyaw
        register3 = register3[1]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.bodyyaw
        register3 = register3[2]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.fakeyawlimit
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.fsbodyyaw
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.edgeyaw
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.freestand
        register3 = register3[1]
        register4 = register1
        register2(register3, register4)
        register2 = register68
        register3 = register71
        register3 = register3.freestand
        register3 = register3[2]
        register4 = register1
        register2(register3, register4)
        return
    end
    register73 = register72
    register74 = false
    register73(register74)
    register73 = {}
    register74 = {}
    register74.Standing = "Reversed Freestanding"
    register74.Moving = "Reversed Freestanding"
    register74["Slow walk"] = "Reversed Freestanding"
    register74["In air"] = "Reversed Freestanding"
    register74["On E"] = "Freestanding"
    register74.Crouched = "Reversed  Freestanding"
    register74["Standing 2"] = "Reversed Freestanding"
    register73.b = register74
    register73["Detect missed angle"] = false
    register73["Anti-resolver on X shot"] = "-"
    register73["Anti-resolver shot amount"] = 0
    register74 = register63
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "----------------------------------------------------"
    register74 = register74(register75, register76, register77)
    register73.w = register74
    register74 = register63
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "+                 LIVE [Dec. 14, 2021]"
    register74 = register74(register75, register76, register77)
    register73.ww = register74
    register74 = register63
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "----------------------------------------------------"
    register74 = register74(register75, register76, register77)
    register73.www = register74
    register74 = register64
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Anti-aim settings"
    register78 = {}
    register79 = "Manual AA"
    register80 = "Custom Legit AA"
    register81 = "Jitter when not networked"
    register82 = "Freestanding"
    register83 = "Edge yaw"
    register84 = "Keybind indicator"
    register85 = "Name indicator"
    register86 = "Status Indicator"
    register87 = "Legacy arrows"
    register88 = "Legacy OG Circle"
    register89 = "Adaptive clantag"
    table.insert(register78, register79)
    table.insert(register78, register80)
    table.insert(register78, register81)
    table.insert(register78, register82)
    table.insert(register78, register83)
    table.insert(register78, register84)
    table.insert(register78, register85)
    table.insert(register78, register86)
    table.insert(register78, register87)
    table.insert(register78, register88)
    table.insert(register78, register89)
    register74 = register74(register75, register76, register77, register78)
    register73.s = register74
    register74 = register62
    register75 = "AA"
    register76 = "Anti-Aimbot angles"
    register77 = "Legit AA on key"
    register74 = register74(register75, register76, register77)
    register73.la = register74
    register74 = register62
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Manual left\nManual Prediction"
    register74 = register74(register75, register76, register77)
    register73.ml = register74
    register74 = register62
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Manual right\nManual Prediction"
    register74 = register74(register75, register76, register77)
    register73.mr = register74
    register74 = register62
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Manual forwards\nManual Prediction"
    register74 = register74(register75, register76, register77)
    register73.mf = register74
    register74 = register62
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Freestanding\nManual Prediction"
    register74 = register74(register75, register76, register77)
    register73.fs = register74
    register74 = register62
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Edye yaw\nManual Prediction"
    register74 = register74(register75, register76, register77)
    register73.ey = register74
    register74 = register64
    register75 = "AA"
    register76 = "Anti-aimbot angles"
    register77 = "Keybinds"
    register78 = {}
    register79 = "Double tap"
    register80 = "Onshot Anti-Aim"
    register81 = "Force body aim"
    register82 = "Force safe point"
    register83 = "Quick peek"
    register84 = "Edge yaw"
    register85 = "Freestanding"
    table.insert(register78, register79)
    table.insert(register78, register80)
    table.insert(register78, register81)
    table.insert(register78, register82)
    table.insert(register78, register83)
    table.insert(register78, register84)
    table.insert(register78, register85)
    register74 = register74(register75, register76, register77, register78)
    register73.k = register74
    register74 = {}
    register75 = register63
    register76 = "AA"
    register77 = "Anti-aimbot angles"
    register78 = "Main color"
    register75 = register75(register76, register77, register78)
    register76 = register61
    register77 = "AA"
    register78 = "Anti-aimbot angles"
    register79 = "Main colorpicker"
    register76(register77, register78, register79)
    for resultIndex = 3, openResults.n do
        table.insert(register74, openResults[resultIndex])
    end
    register73.clr = register74
    register74 = {}
    register75 = register63
    register76 = "AA"
    register77 = "Anti-aimbot angles"
    register78 = "Accent color"
    register75 = register75(register76, register77, register78)
    register76 = register61
    register77 = "AA"
    register78 = "Anti-aimbot angles"
    register79 = "Accent colorpicker"
    register76(register77, register78, register79)
    for resultIndex = 3, openResults.n do
        table.insert(register74, openResults[resultIndex])
    end
    register73.clr2 = register74
    register74 = {}
    register74.aa = 1
    register75 = {}
    register76 = "Standing"
    register77 = "Moving"
    register78 = "Slow walk"
    register79 = "In air"
    register80 = "On E"
    register81 = "Crouched"
    register82 = "Standing 2"
    table.insert(register75, register76)
    table.insert(register75, register77)
    table.insert(register75, register78)
    table.insert(register75, register79)
    table.insert(register75, register80)
    table.insert(register75, register81)
    table.insert(register75, register82)
    register74.s_i = register75
    register75 = {}
    register76 = 0
    register77 = 0
    register78 = 0
    table.insert(register75, register76)
    table.insert(register75, register77)
    table.insert(register75, register78)
    register74.l_s = register75
    register75 = {}
    register74.rec = register75
    register74.desync = 0
    register74.holding_e = false
    register74.target = 0
    register75 = {}
    register75.manual = 0
    register75.fs = false
    register75.edge = false
    register75.time = 0
    register74.dir = register75
    register75 = {}
    register75.manual = 0
    register75.fs = false
    register75.edge = false
    register75.time = 0
    register74.stored_dir = register75
    register74.old_dsy = true
    register75 = {}
    register76 = "CWorld"
    register77 = "CCSPlayer"
    register78 = "CFuncBrush"
    table.insert(register75, register76)
    table.insert(register75, register77)
    table.insert(register75, register78)
    register74.classnames = register75
    register75 = {}
    register76 = "knife"
    register77 = "hegrenade"
    register78 = "inferno"
    register79 = "flashbang"
    register80 = "decoy"
    register81 = "smokegrenade"
    register82 = "taser"
    table.insert(register75, register76)
    table.insert(register75, register77)
    table.insert(register75, register78)
    table.insert(register75, register79)
    table.insert(register75, register80)
    table.insert(register75, register81)
    table.insert(register75, register82)
    register74.nonweapons = register75
    register75 = {}
    register76 = 1
    register77 = 64
    register78 = 1
    if ((register78<=0 and register76 > register77) or (register78 <= 0 and register76 < register77)) then
        register79 = register76
        while true do
            register80 = {}
            register81 = {}
            register80.s = register81
            register81 = {}
            register80.h = register81
            register80.m = 0
            register81 = 0
            register80.r = register81
            register81 = "d"
            register82 = 0
            register80[register81] = register82
            register81 = "l"
            register82 = 0
            register80[register81] = register82
            register75[register79] = register80
            register76 = register76 + register78
            if ((register78 > 0 and register76 <= register77) or (register78 <= 0 and register76 >= register77)) then
                register79 = register76
            else
                break
            end
        end
    end
    register76 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7
        if register1~=nil then
            register3 = register69
            register4 = register1
            register3 = register3(register4)
            if register3=="number" then
                register3 = register60
                register4 = register1
                register3 = register3(register4)
                register1 = register3
            end
            register3 = 0
            register4 = #register1
            register5 = 1
            if ((register5 > 0 and register3 > register4) or (register5 <= 0 and register3 < register4)) then
                register3 = false
                return register3
            else
                register6 = register3
                while true do
                    register7 = register1[register6]
                    if register7==register2 then
                        register7 = true
                        return register7
                    end
                    register3 = register3 + register5
                    if ((register5 > 0 and register3 <= register4) or (register5 <= 0 and register3 >= register4)) then
                        register6 = register3
                    else
                        break
                    end
                end
                register3 = false
                return register3
            end
        else
            register3 = false
            return register3
        end
    end
    register77 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10, results1, results2
        register2 = register40
        register3 = register1
        register4 = 0
        results1 = __pack(register2(register3, register4))
        register2 = results1[1]
        register3 = results1[2]
        register4 = results1[3]
        register5 = register39
        register6 = register1
        register7 = "m_vecOrigin"
        results2 = __pack(register5(register6, register7))
        register5 = results2[1]
        register6 = results2[2]
        register7 = results2[3]
        register8 = register5
        register9 = register6
        register10 = register4
        return register8, register9, register10
    end
    register78 = function(register1, ...)
        while 180<register1 do
            register1 = register1 - 360
        end
        while register1<-180 do
            register1 = register1 + 360
        end
        return register1
    end
    register79 = function(register1, register2, register3, register4, ...)
        local register5, register6, register7, register8, register9, register10
        register5 = register2 - register4
        register6 = register1 - register3
        register7 = register48
        register8 = register5 / register6
        register7 = register7(register8)
        register8 = register78
        register9 = register7 * 180
        register10 = math
        register10 = register10.pi
        register9 = register9 / register10
        register8 = register8(register9)
        register7 = register8
        if 0<=register6 then
            register8 = register78
            register9 = register7 + 180
            register8 = register8(register9)
            register7 = register8
        end
        return register7
    end
    register80 = function(register1, register2, register3, ...)
        local register4, register5, register6, register7
        if register3==nil then
            register3 = false
        end
        if register3 then
            register4 = {}
            register5 = register2[1]
            register6 = register2[2]
            register7 = register1[3]
            table.insert(register4, register5)
            table.insert(register4, register6)
            table.insert(register4, register7)
            register2 = register4
        end
        register4 = register1[1]
        register5 = register2[1]
        register4 = register4 - register5
        register5 = register1[2]
        register6 = register2[2]
        register5 = register5 - register6
        register4 = register4 + register5
        register5 = register1[3]
        register6 = register2[3]
        register5 = register5 - register6
        register4 = register4 + register5
        if register4<0 then
            register4 = register4 * 0.75
        end
        return register4
    end
    register81 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14
        local register15, register16, register17, register18, register19, register20, register21, register22, results1, results2, openResults, openBase
        local resultIndex
        register3 = register77
        register4 = register1
        results1 = __pack(register3(register4))
        register3 = results1[1]
        register4 = results1[2]
        register5 = results1[3]
        register6 = register77
        register7 = register36
        openResults = __pack(register7())
        openBase = 6
        results2 = __pack(register6(__unpack(openResults, 1, openResults.n)))
        register6 = results2[1]
        register7 = results2[2]
        register8 = results2[3]
        register9 = {}
        register10 = register6
        register11 = register7
        register12 = register8
        table.insert(register9, register10)
        table.insert(register9, register11)
        table.insert(register9, register12)
        register10 = {}
        register11 = register3
        register12 = register4
        register13 = register5
        table.insert(register10, register11)
        table.insert(register10, register12)
        table.insert(register10, register13)
        register11 = {}
        register12 = register2.x
        register13 = register2.y
        register14 = register2.z
        table.insert(register11, register12)
        table.insert(register11, register13)
        table.insert(register11, register14)
        register12 = {}
        register13 = register11[1]
        register14 = register10[1]
        register13 = register13 - register14
        register14 = register11[2]
        register15 = register10[2]
        register14 = register14 - register15
        register15 = register11[3]
        register16 = register10[3]
        register15 = register15 - register16
        table.insert(register12, register13)
        table.insert(register12, register14)
        table.insert(register12, register15)
        register13 = register54
        register14 = register12[1]
        register14 = register14 ^ 2
        register15 = register12[2]
        register15 = register15 ^ 2
        register14 = register14 + register15
        register15 = register12[3]
        register15 = register15 ^ 2
        register14 = register14 + register15
        register13 = register13(register14)
        register14 = {}
        register15 = register12[1]
        register15 = register15 / register13
        register16 = register12[2]
        register16 = register16 / register13
        register17 = register12[3]
        register17 = register17 / register13
        table.insert(register14, register15)
        table.insert(register14, register16)
        table.insert(register14, register17)
        register15 = {}
        register16 = register9[1]
        register17 = register10[1]
        register16 = register16 - register17
        register17 = register9[2]
        register18 = register10[2]
        register17 = register17 - register18
        register18 = register9[3]
        register19 = register10[3]
        register18 = register18 - register19
        table.insert(register15, register16)
        table.insert(register15, register17)
        table.insert(register15, register18)
        register16 = register14[1]
        register17 = register15[1]
        register16 = register16 * register17
        register17 = register14[2]
        register18 = register15[2]
        register17 = register17 * register18
        register16 = register16 + register17
        register17 = register14[3]
        register18 = register15[3]
        register17 = register17 * register18
        register16 = register16 + register17
        register17 = register74
        register18 = {}
        register19 = register10[1]
        register20 = register14[1]
        register20 = register16 * register20
        register19 = register19 + register20
        register20 = register10[2]
        register21 = register14[2]
        register21 = register16 * register21
        register20 = register20 + register21
        register21 = register10[3]
        register22 = register14[3]
        register22 = register16 * register22
        register21 = register21 + register22
        table.insert(register18, register19)
        table.insert(register18, register20)
        table.insert(register18, register21)
        register17.ls = register18
        register17 = register80
        register18 = register74
        register18 = register18.ls
        register19 = register9
        register20 = true
        return register17(register18, register19, register20)
    end
    register82 = function(register1, register2, register3, ...)
        local register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, results1, results2
        register4 = register77
        register5 = register1
        results1 = __pack(register4(register5))
        register4 = results1[1]
        register5 = results1[2]
        register6 = results1[3]
        register7 = register77
        register8 = register2
        results2 = __pack(register7(register8))
        register7 = results2[1]
        register8 = results2[2]
        register9 = results2[3]
        register10 = register3.y
        register10 = register10 - register5
        register10 = register10 * register7
        register11 = register3.x
        register11 = register11 - register4
        register11 = register11 * register8
        register10 = register10 - register11
        register11 = register3.x
        register11 = register11 * register5
        register10 = register10 + register11
        register11 = register3.y
        register11 = register11 * register4
        register10 = register10 - register11
        register11 = register54
        register12 = register3.y
        register12 = register12 - register5
        register12 = register12 ^ 2
        register13 = register3.x
        register13 = register13 - register4
        register13 = register13 ^ 2
        register12 = register12 + register13
        register11 = register11(register12)
        register10 = register10 / register11
        return register10
    end
    register83 = function(register1, register2, register3, register4, register5, ...)
        local register6, register7, register8, register9, register10, register11, register12, register13, register14, openResults, openBase, resultIndex
        register6 = {}
        register7 = register77
        register8 = register4
        openResults = __pack(register7(register8))
        openBase = 6
        for resultIndex = 1, openResults.n do
            table.insert(register6, openResults[resultIndex])
        end
        register7 = {}
        register8 = register39
        register9 = register4
        register10 = "m_vecOrigin"
        openResults = __pack(register8(register9, register10))
        openBase = 7
        for resultIndex = 1, openResults.n do
            table.insert(register7, openResults[resultIndex])
        end
        register8 = register2[3]
        register9 = register6[3]
        register9 = register9 + 10
        if register9>=register8 then
            register8 = register2[3]
            register9 = register7[3]
            if register8>=register9 then
                register8 = register47
                register9 = register82
                register10 = register3
                register11 = register4
                register12 = register5
                register9(register10, register11, register12)
                register8 = register8(__unpack(openResults, 2, openResults.n))
                if 300<register8 then
                    register8 = false
                    return register8
                else
                    register8 = register47
                    register9 = register1
                    register8 = register8(register9)
                    if register8<30 then
                        register8 = true
                        return register8
                    else
                        register8 = register39
                        register9 = register37
                        register9 = register9()
                        register10 = "m_iPing"
                        register11 = register3
                        register8 = register8(register9, register10, register11)
                        register9 = register46
                        register9 = register9()
                        register9 = register8 * register9
                        register9 = 14 - register9
                        register10 = register74
                        register10 = register10.rec
                        register10 = #register10
                        if register9<=register10 then
                            register10 = register74
                            register10 = register10.rec
                            register10 = register10[register9]
                            if register10==nil then
                                register11 = false
                                return register11
                            else
                                register11 = register80
                                register12 = register10
                                register13 = register6
                                register14 = true
                                register11 = register11(register12, register13, register14)
                                if register1<0 then
                                    if register11<register1 then
                                        register12 = register47
                                        register13 = register1
                                        register12 = register12(register13)
                                        register13 = register47
                                        register14 = register11
                                        register13 = register13(register14)
                                        if register12<register13 then
                                            register12 = true
                                        else
                                            register12 = register47
                                            register13 = register1
                                            register12 = register12(register13)
                                            register13 = register47
                                            register14 = register11
                                            register13 = register13(register14)
                                            if register13<register12 then
                                                register12 = true
                                            else
                                                register12 = false
                                            end
                                        end
                                    else
                                        if register1<register11 then
                                            register12 = register47
                                            register13 = register1
                                            register12 = register12(register13)
                                            register13 = register47
                                            register14 = register11
                                            register13 = register13(register14)
                                            if register12<register13 then
                                                register12 = true
                                            else
                                                register12 = register47
                                                register13 = register1
                                                register12 = register12(register13)
                                                register13 = register47
                                                register14 = register11
                                                register13 = register13(register14)
                                                if register13<register12 then
                                                    register12 = true
                                                else
                                                    register12 = false
                                                end
                                            end
                                        else
                                            register12 = register47
                                            register13 = register1
                                            register12 = register12(register13)
                                            register13 = register47
                                            register14 = register11
                                            register13 = register13(register14)
                                            if register13<register12 then
                                                register12 = true
                                            else
                                                register12 = false
                                            end
                                        end
                                    end
                                else
                                    if register1<register11 then
                                        register12 = register47
                                        register13 = register1
                                        register12 = register12(register13)
                                        register13 = register47
                                        register14 = register11
                                        register13 = register13(register14)
                                        if register12<register13 then
                                            register12 = true
                                        else
                                            register12 = register47
                                            register13 = register1
                                            register12 = register12(register13)
                                            register13 = register47
                                            register14 = register11
                                            register13 = register13(register14)
                                            if register13<register12 then
                                                register12 = true
                                            else
                                                register12 = false
                                            end
                                        end
                                    else
                                        register12 = register47
                                        register13 = register1
                                        register12 = register12(register13)
                                        register13 = register47
                                        register14 = register11
                                        register13 = register13(register14)
                                        if register13<register12 then
                                            register12 = true
                                        else
                                            register12 = false
                                        end
                                    end
                                end
                                return register12
                            end
                        else
                            register10 = false
                            return register10
                        end
                    end
                end
            end
        end
        register8 = false
        return register8
    end
    register84 = function(register1, ...)
        local register2, register3, register4, register5
        register2 = register74
        register2 = register2.desync
        if register2~=0 then
            register2 = register39
            register3 = register1
            register4 = "m_flPoseParameter"
            register5 = 11
            register2 = register2(register3, register4, register5)
            register2 = register2 * 120
            register2 = register2 - 60
            if register2<0 then
                register3 = register74
                register3 = register3.desync
                if not register3 then
                    register3 = register74
                    register3 = register3.desync
                    register3 = -register3
                end
            else
                register3 = register74
                register3 = register3.desync
                register3 = -register3
            end
            return register3
        else
            register2 = 0
            return register2
        end
    end
    register85 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9
        register2 = 1
        register3 = 64
        register4 = 1
        if ((register4<=0 and register2 > register3) or (register4 <= 0 and register2 < register3)) then
            register5 = register2
            while true do
                register6 = register75
                register6 = register6[register5]
                register6 = register6.r
                register7 = register75
                register7 = register7[register5]
                register7 = register7.s
                register7 = #register7
                if register6<register7 then
                    register6 = register75
                    register6 = register6[register5]
                    register6 = register6.h
                    register6 = #register6
                    if 0<register6 then
                        register6 = register75
                        register6 = register6[register5]
                        register6 = register6.s
                        register7 = register75
                        register7 = register7[register5]
                        register7 = register7.s
                        register7 = #register7
                        register6 = register6[register7]
                        register6 = register6.t
                        register7 = register75
                        register7 = register7[register5]
                        register7 = register7.h
                        register8 = register75
                        register8 = register8[register5]
                        register8 = register8.h
                        register8 = #register8
                        register7 = register7[register8]
                        register7 = register7.t
                        if register6~=register7 then
                            register6 = false
                        else
                            register6 = true
                        end
                    else
                        register6 = false
                    end
                    if register6 then
                        register7 = register75
                        register7 = register7[register5]
                        register7 = register7.h
                        register8 = register75
                        register8 = register8[register5]
                        register8 = register8.h
                        register8 = #register8
                        register7 = register7[register8]
                        register7 = register7.v
                        if register7==register1 then
                            register7 = register75
                            register7 = register7[register5]
                            if not register6 then
                                register8 = 0
                            else
                                register8 = register75
                                register8 = register8[register5]
                                register8 = register8.h
                                register9 = register75
                                register9 = register9[register5]
                                register9 = register9.h
                                register9 = #register9
                                register8 = register8[register9]
                                register8 = register8.h
                                if register8~=1 then
                                    register8 = 0
                                else
                                    register8 = register84
                                    register9 = register1
                                    register8 = register8(register9)
                                    if not register8 then
                                        register8 = 0
                                    end
                                end
                            end
                            register7.l = register8
                            if not register6 then
                                register7 = register75
                                register7 = register7[register5]
                                register7 = register7.m
                                register8 = register73
                                register8 = register8["Anti-resolver shot amount"]
                                if register7<register8 then
                                    register7 = register75
                                    register7 = register7[register5]
                                    register8 = register75
                                    register8 = register8[register5]
                                    register8 = register8.m
                                    register8 = register8 + 1
                                    register7.m = register8
                                else
                                    register7 = register75
                                    register7 = register7[register5]
                                    register7.m = 0
                                end
                            else
                                register7 = register75
                                register7 = register7[register5]
                                register7.m = 0
                            end
                            if register6 then
                                register7 = register75
                                register7 = register7[register5]
                                register7 = register7.s
                                register8 = register75
                                register8 = register8[register5]
                                register8 = register8.s
                                register8 = #register8
                                register7 = register7[register8]
                                register8 = register84
                                register9 = register1
                                register8 = register8(register9)
                                register7.d = register8
                            end
                            register7 = register75
                            register7 = register7[register5]
                            register8 = register75
                            register8 = register8[register5]
                            register8 = register8.s
                            register9 = register75
                            register9 = register9[register5]
                            register9 = register9.s
                            register9 = #register9
                            register8 = register8[register9]
                            register8 = register8.d
                            register7.d = register8
                            register7 = register74
                            register7.target = register5
                        end
                    else
                        register7 = register75
                        register7 = register7[register5]
                        if not register6 then
                            register8 = 0
                            register7.l = register8
                            if not register6 then
                                register7 = register75
                                register7 = register7[register5]
                                register7 = register7.m
                                register8 = register73
                                register8 = register8["Anti-resolver shot amount"]
                                if register7<register8 then
                                    register7 = register75
                                    register7 = register7[register5]
                                    register8 = register75
                                    register8 = register8[register5]
                                    register8 = register8.m
                                    register8 = register8 + 1
                                    register7.m = register8
                                    if not register6 then
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register9 = register75
                                        register9 = register9[register5]
                                        register9 = register9.s
                                        register9 = #register9
                                        register8 = register8[register9]
                                        register8 = register8.d
                                        register7.d = register8
                                        register7 = register74
                                        register7.target = register5
                                    else
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7 = register7.s
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register8 = #register8
                                        register7 = register7[register8]
                                        register8 = register84
                                        register9 = register1
                                        register8 = register8(register9)
                                        register7.d = register8
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register9 = register75
                                        register9 = register9[register5]
                                        register9 = register9.s
                                        register9 = #register9
                                        register8 = register8[register9]
                                        register8 = register8.d
                                        register7.d = register8
                                        register7 = register74
                                        register7.target = register5
                                    end
                                else
                                    register7 = register75
                                    register7 = register7[register5]
                                    register7.m = 0
                                    if not register6 then
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register9 = register75
                                        register9 = register9[register5]
                                        register9 = register9.s
                                        register9 = #register9
                                        register8 = register8[register9]
                                        register8 = register8.d
                                        register7.d = register8
                                        register7 = register74
                                        register7.target = register5
                                    else
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7 = register7.s
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register8 = #register8
                                        register7 = register7[register8]
                                        register8 = register84
                                        register9 = register1
                                        register8 = register8(register9)
                                        register7.d = register8
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register9 = register75
                                        register9 = register9[register5]
                                        register9 = register9.s
                                        register9 = #register9
                                        register8 = register8[register9]
                                        register8 = register8.d
                                        register7.d = register8
                                        register7 = register74
                                        register7.target = register5
                                    end
                                end
                            else
                                register7 = register75
                                register7 = register7[register5]
                                register7.m = 0
                                if not register6 then
                                    register7 = register75
                                    register7 = register7[register5]
                                    register8 = register75
                                    register8 = register8[register5]
                                    register8 = register8.s
                                    register9 = register75
                                    register9 = register9[register5]
                                    register9 = register9.s
                                    register9 = #register9
                                    register8 = register8[register9]
                                    register8 = register8.d
                                    register7.d = register8
                                    register7 = register74
                                    register7.target = register5
                                else
                                    register7 = register75
                                    register7 = register7[register5]
                                    register7 = register7.s
                                    register8 = register75
                                    register8 = register8[register5]
                                    register8 = register8.s
                                    register8 = #register8
                                    register7 = register7[register8]
                                    register8 = register84
                                    register9 = register1
                                    register8 = register8(register9)
                                    register7.d = register8
                                    register7 = register75
                                    register7 = register7[register5]
                                    register8 = register75
                                    register8 = register8[register5]
                                    register8 = register8.s
                                    register9 = register75
                                    register9 = register9[register5]
                                    register9 = register9.s
                                    register9 = #register9
                                    register8 = register8[register9]
                                    register8 = register8.d
                                    register7.d = register8
                                    register7 = register74
                                    register7.target = register5
                                end
                            end
                        else
                            register8 = register75
                            register8 = register8[register5]
                            register8 = register8.h
                            register9 = register75
                            register9 = register9[register5]
                            register9 = register9.h
                            register9 = #register9
                            register8 = register8[register9]
                            register8 = register8.h
                            if register8~=1 then
                                register8 = 0
                                register7.l = register8
                                if not register6 then
                                    register7 = register75
                                    register7 = register7[register5]
                                    register7 = register7.m
                                    register8 = register73
                                    register8 = register8["Anti-resolver shot amount"]
                                    if register7<register8 then
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.m
                                        register8 = register8 + 1
                                        register7.m = register8
                                        if not register6 then
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        else
                                            register7 = register75
                                            register7 = register7[register5]
                                            register7 = register7.s
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register8 = #register8
                                            register7 = register7[register8]
                                            register8 = register84
                                            register9 = register1
                                            register8 = register8(register9)
                                            register7.d = register8
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        end
                                    else
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7.m = 0
                                        if not register6 then
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        else
                                            register7 = register75
                                            register7 = register7[register5]
                                            register7 = register7.s
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register8 = #register8
                                            register7 = register7[register8]
                                            register8 = register84
                                            register9 = register1
                                            register8 = register8(register9)
                                            register7.d = register8
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        end
                                    end
                                else
                                    register7 = register75
                                    register7 = register7[register5]
                                    register7.m = 0
                                    if not register6 then
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register9 = register75
                                        register9 = register9[register5]
                                        register9 = register9.s
                                        register9 = #register9
                                        register8 = register8[register9]
                                        register8 = register8.d
                                        register7.d = register8
                                        register7 = register74
                                        register7.target = register5
                                    else
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7 = register7.s
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register8 = #register8
                                        register7 = register7[register8]
                                        register8 = register84
                                        register9 = register1
                                        register8 = register8(register9)
                                        register7.d = register8
                                        register7 = register75
                                        register7 = register7[register5]
                                        register8 = register75
                                        register8 = register8[register5]
                                        register8 = register8.s
                                        register9 = register75
                                        register9 = register9[register5]
                                        register9 = register9.s
                                        register9 = #register9
                                        register8 = register8[register9]
                                        register8 = register8.d
                                        register7.d = register8
                                        register7 = register74
                                        register7.target = register5
                                    end
                                end
                            else
                                register8 = register84
                                register9 = register1
                                register8 = register8(register9)
                                if not register8 then
                                    register8 = 0
                                    register7.l = register8
                                    if not register6 then
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7 = register7.m
                                        register8 = register73
                                        register8 = register8["Anti-resolver shot amount"]
                                        if register7<register8 then
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.m
                                            register8 = register8 + 1
                                            register7.m = register8
                                            if not register6 then
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            else
                                                register7 = register75
                                                register7 = register7[register5]
                                                register7 = register7.s
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register8 = #register8
                                                register7 = register7[register8]
                                                register8 = register84
                                                register9 = register1
                                                register8 = register8(register9)
                                                register7.d = register8
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            end
                                        else
                                            register7 = register75
                                            register7 = register7[register5]
                                            register7.m = 0
                                            if not register6 then
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            else
                                                register7 = register75
                                                register7 = register7[register5]
                                                register7 = register7.s
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register8 = #register8
                                                register7 = register7[register8]
                                                register8 = register84
                                                register9 = register1
                                                register8 = register8(register9)
                                                register7.d = register8
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            end
                                        end
                                    else
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7.m = 0
                                        if not register6 then
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        else
                                            register7 = register75
                                            register7 = register7[register5]
                                            register7 = register7.s
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register8 = #register8
                                            register7 = register7[register8]
                                            register8 = register84
                                            register9 = register1
                                            register8 = register8(register9)
                                            register7.d = register8
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        end
                                    end
                                else
                                    register7.l = register8
                                    if not register6 then
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7 = register7.m
                                        register8 = register73
                                        register8 = register8["Anti-resolver shot amount"]
                                        if register7<register8 then
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.m
                                            register8 = register8 + 1
                                            register7.m = register8
                                            if not register6 then
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            else
                                                register7 = register75
                                                register7 = register7[register5]
                                                register7 = register7.s
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register8 = #register8
                                                register7 = register7[register8]
                                                register8 = register84
                                                register9 = register1
                                                register8 = register8(register9)
                                                register7.d = register8
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            end
                                        else
                                            register7 = register75
                                            register7 = register7[register5]
                                            register7.m = 0
                                            if not register6 then
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            else
                                                register7 = register75
                                                register7 = register7[register5]
                                                register7 = register7.s
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register8 = #register8
                                                register7 = register7[register8]
                                                register8 = register84
                                                register9 = register1
                                                register8 = register8(register9)
                                                register7.d = register8
                                                register7 = register75
                                                register7 = register7[register5]
                                                register8 = register75
                                                register8 = register8[register5]
                                                register8 = register8.s
                                                register9 = register75
                                                register9 = register9[register5]
                                                register9 = register9.s
                                                register9 = #register9
                                                register8 = register8[register9]
                                                register8 = register8.d
                                                register7.d = register8
                                                register7 = register74
                                                register7.target = register5
                                            end
                                        end
                                    else
                                        register7 = register75
                                        register7 = register7[register5]
                                        register7.m = 0
                                        if not register6 then
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        else
                                            register7 = register75
                                            register7 = register7[register5]
                                            register7 = register7.s
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register8 = #register8
                                            register7 = register7[register8]
                                            register8 = register84
                                            register9 = register1
                                            register8 = register8(register9)
                                            register7.d = register8
                                            register7 = register75
                                            register7 = register7[register5]
                                            register8 = register75
                                            register8 = register8[register5]
                                            register8 = register8.s
                                            register9 = register75
                                            register9 = register9[register5]
                                            register9 = register9.s
                                            register9 = #register9
                                            register8 = register8[register9]
                                            register8 = register8.d
                                            register7.d = register8
                                            register7 = register74
                                            register7.target = register5
                                        end
                                    end
                                end
                            end
                        end
                    end
                    register7 = register75
                    register7 = register7[register5]
                    register8 = register75
                    register8 = register8[register5]
                    register8 = register8.s
                    register8 = #register8
                    register7.r = register8
                else
                    register6 = register75
                    register6 = register6[register5]
                    register6 = register6.r
                    register7 = register75
                    register7 = register7[register5]
                    register7 = register7.s
                    register7 = #register7
                    if register7<register6 then
                        register6 = register75
                        register6 = register6[register5]
                        register7 = register75
                        register7 = register7[register5]
                        register7 = register7.s
                        register7 = #register7
                        register6.r = register7
                    end
                end
                register2 = register2 + register4
                if ((register4 > 0 and register2 <= register3) or (register4 <= 0 and register2 >= register3)) then
                    register5 = register2
                else
                    break
                end
            end
        end
        return
    end
    register86 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9, openResults, openBase, resultIndex
        register3 = register53
        register4 = register52
        register5 = register2
        openResults = __pack(register4(register5))
        openBase = 3
        register3 = register3(__unpack(openResults, 1, openResults.n))
        register4 = register50
        register5 = register52
        register6 = register2
        openResults = __pack(register5(register6))
        openBase = 4
        register4 = register4(__unpack(openResults, 1, openResults.n))
        register5 = register53
        register6 = register52
        register7 = register1
        openResults = __pack(register6(register7))
        openBase = 5
        register5 = register5(__unpack(openResults, 1, openResults.n))
        register6 = register50
        register7 = register52
        register8 = register1
        openResults = __pack(register7(register8))
        openBase = 6
        register6 = register6(__unpack(openResults, 1, openResults.n))
        register7 = register6 * register4
        register8 = register6 * register3
        register9 = -register5
        return register7, register8, register9
    end
    register87 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14
        local register15, register16, register17, register18, register19, register20, register21, register22, register23, register24, register25, register26
        local register27, register28, register29, results1, results2, results3, results4, openResults, openBase, resultIndex
        register3 = register74
        register3 = register3.holding_e
        if not register3 then
            register3 = register60
            register4 = register71
            register4 = register4.slow
            register4 = register4[1]
            register3 = register3(register4)
            if register3 then
                register3 = register60
                register4 = register71
                register4 = register4.slow
                register4 = register4[2]
                register3 = register3(register4)
            end
            if not register3 then
                register4 = rootRegister24
                register5 = register39
                register6 = register1
                register7 = "m_fFlags"
                register5 = register5(register6, register7)
                register6 = 1
                register4 = register4(register5, register6)
                if register4==1 then
                    register4 = register2.in_jump
                    if register4==0 then
                        register4 = true
                    else
                        register4 = false
                    end
                else
                    register4 = false
                end
                if not register4 then
                    register5 = register74
                    register5.aa = 4
                    return
                else
                    register5 = entity
                    register5 = register5.get_prop
                    register6 = entity
                    register6 = register6.get_local_player
                    register6 = register6()
                    register7 = "m_iTeamNum"
                    register5 = register5(register6, register7)
                    register6 = entity
                    register6 = register6.get_prop
                    register7 = entity
                    register7 = register7.get_local_player
                    register7 = register7()
                    register8 = "m_flDuckAmount"
                    register6 = register6(register7, register8)
                    if 0.7<register6 then
                        register6 = true
                    else
                        register6 = false
                    end
                    if register5==3 then
                        if register6 then
                            register7 = register74
                            register7.aa = 6
                            return
                        end
                    end
                    register7 = entity
                    register7 = register7.get_player_weapon
                    register8 = entity
                    register8 = register8.get_local_player
                    openResults = __pack(register8())
                    openBase = 7
                    register7 = register7(__unpack(openResults, 1, openResults.n))
                    register8 = rootRegister24
                    register9 = register39
                    register10 = register7
                    register11 = "m_iItemDefinitionIndex"
                    register9 = register9(register10, register11)
                    register10 = 65535
                    register8 = register8(register9, register10)
                    register9 = register39
                    register10 = register1
                    register11 = "m_vecVelocity"
                    results1 = __pack(register9(register10, register11))
                    register9 = results1[1]
                    register10 = results1[2]
                    register11 = results1[3]
                    register12 = register54
                    register13 = register9 ^ 2
                    register14 = register10 ^ 2
                    register13 = register13 + register14
                    register12 = register12(register13)
                    if 2<register12 then
                        register12 = register74
                        register12.aa = 2
                        return
                    else
                        register12 = entity
                        register12 = register12.get_players
                        register13 = true
                        register12 = register12(register13)
                        register13 = nil
                        register14 = client
                        register14 = register14.camera_angles
                        results2 = __pack(register14())
                        register14 = results2[1]
                        register15 = results2[2]
                        register16 = results2[3]
                        register17 = Vector3
                        register18 = register14
                        register19 = register15
                        register20 = 0
                        register17 = register17(register18, register19, register20)
                        register18 = 180
                        register19 = Vector3
                        register20 = register39
                        register21 = register1
                        register22 = "m_vecAbsOrigin"
                        register20(register21, register22)
                        register19 = register19(__unpack(openResults, 13, openResults.n))
                        register20 = register19.x
                        if register20~=nil then
                            register20 = 1
                            register21 = #register12
                            register22 = 1
                            if ((register22<=0 and register20 > register21) or (register22 <= 0 and register20 < register21)) then
                                register23 = register20
                                while true do
                                    register24 = register12[register23]
                                    register25 = register43
                                    register26 = register24
                                    register25 = register25(register26)
                                    if register25 then
                                        register25 = register41
                                        register26 = register24
                                        register25 = register25(register26)
                                        if register25 then
                                            register25 = register42
                                            register26 = register24
                                            register25 = register25(register26)
                                            if not register25 then
                                                register25 = Vector3
                                                register26 = entity
                                                register26 = register26.get_prop
                                                register27 = register24
                                                register28 = "m_vecOrigin"
                                                openResults = __pack(register26(register27, register28))
                                                openBase = 25
                                                register25 = register25(__unpack(openResults, 1, openResults.n))
                                                register26 = get_FOV
                                                register27 = register17
                                                register28 = register19
                                                register29 = register25
                                                register26 = register26(register27, register28, register29)
                                                if register26<register18 then
                                                    register18 = register26
                                                    register13 = register24
                                                end
                                            end
                                        end
                                    end
                                    register20 = register20 + register22
                                    if ((register22 > 0 and register20 <= register21) or (register22 <= 0 and register20 >= register21)) then
                                        register23 = register20
                                    else
                                        break
                                    end
                                end
                            end
                            register20 = register39
                            register21 = register1
                            register22 = "m_vecOrigin"
                            results3 = __pack(register20(register21, register22))
                            register20 = results3[1]
                            register21 = results3[2]
                            register22 = results3[3]
                            register23 = register39
                            register24 = register13
                            register25 = "m_vecOrigin"
                            results4 = __pack(register23(register24, register25))
                            register23 = results4[1]
                            register24 = results4[2]
                            register25 = results4[3]
                            if register25~=nil then
                                if register22~=nil then
                                    if register5==2 then
                                        register26 = register54
                                        register27 = register9 ^ 2
                                        register28 = register10 ^ 2
                                        register27 = register27 + register28
                                        register26 = register26(register27)
                                        if register26<2 then
                                            if register8~=40 then
                                                if register8~=38 then
                                                    if register8==11 then
                                                        register26 = register22 - register25
                                                        if 0<=register26 then
                                                            register26 = register74
                                                            register26 = register26.dir
                                                            register26 = register26.manual
                                                            if register26~=90 then
                                                                register26 = register74
                                                                register26 = register26.dir
                                                                register26 = register26.manual
                                                                if register26~=-90 then
                                                                    register26 = register74
                                                                    register26.aa = 7
                                                                    return
                                                                end
                                                            end
                                                        end
                                                    else
                                                        if register8==9 then
                                                            register26 = register22 - register25
                                                            if 0<=register26 then
                                                                register26 = register74
                                                                register26 = register26.dir
                                                                register26 = register26.manual
                                                                if register26~=90 then
                                                                    register26 = register74
                                                                    register26 = register26.dir
                                                                    register26 = register26.manual
                                                                    if register26==-90 then
                                                                    else
                                                                        register26 = register74
                                                                        register26.aa = 7
                                                                        return
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    register26 = register22 - register25
                                                    if 0<=register26 then
                                                        register26 = register74
                                                        register26 = register26.dir
                                                        register26 = register26.manual
                                                        if register26~=90 then
                                                            register26 = register74
                                                            register26 = register26.dir
                                                            register26 = register26.manual
                                                            if register26==-90 then
                                                            else
                                                                register26 = register74
                                                                register26.aa = 7
                                                                return
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                register26 = register22 - register25
                                                if 0<=register26 then
                                                    register26 = register74
                                                    register26 = register26.dir
                                                    register26 = register26.manual
                                                    if register26~=90 then
                                                        register26 = register74
                                                        register26 = register26.dir
                                                        register26 = register26.manual
                                                        if register26==-90 then
                                                        else
                                                            register26 = register74
                                                            register26.aa = 7
                                                            return
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    register20 = register54
                                    register21 = register9 ^ 2
                                    register22 = register10 ^ 2
                                    register21 = register21 + register22
                                    register20 = register20(register21)
                                    if register20<2 then
                                        register20 = register74
                                        register20.aa = 1
                                        return
                                    else
                                        return
                                    end
                                end
                            end
                            return
                        else
                            register20 = register54
                            register21 = register9 ^ 2
                            register22 = register10 ^ 2
                            register21 = register21 + register22
                            register20 = register20(register21)
                            if register20<2 then
                                register20 = register74
                                register20.aa = 1
                                return
                            else
                                return
                            end
                        end
                    end
                end
            else
                register4 = register74
                register4.aa = 3
                return
            end
        else
            register3 = register74
            register3.aa = 5
            return
        end
    end
    register88 = function(register1, register2, ...)
        local register3, register4, register5, register6, openResults, openBase, resultIndex
        if register1==0 then
            if register2==0 then
                register3 = 0
                return register3
            end
        end
        register3 = register51
        register4 = register49
        register5 = register2
        register6 = register1
        openResults = __pack(register4(register5, register6))
        openBase = 3
        return register3(__unpack(openResults, 1, openResults.n))
    end
    register89 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7
        register2 = 155 * register1
        register2 = 255 - register2
        register3 = 240 * register1
        register4 = 0
        register5 = register2
        register6 = register3
        register7 = register4
        return register5, register6, register7
    end
    register90 = function(register1, register2, register3, register4, register5, register6, register7, ...)
        local register8, register9, register10, register11, register12, register13, register14, register15, register16, register17, register18
        register8 = renderer
        register8 = register8.circle_outline
        register9 = register1
        register10 = register2
        register11 = 0
        register12 = 0
        register13 = 0
        register14 = 155
        register15 = 10
        register16 = 0
        register17 = 1
        register18 = 6
        register8(register9, register10, register11, register12, register13, register14, register15, register16, register17, register18)
        register8 = renderer
        register8 = register8.circle_outline
        register9 = register1
        register10 = register2
        register11 = register3
        register12 = register4
        register13 = register5
        register14 = register6
        register15 = 9
        if 0<register7 then
            register16 = 90
            if not register16 then
                register16 = -90
            end
        else
            register16 = -90
        end
        register17 = 0.5
        register18 = 4
        register8(register9, register10, register11, register12, register13, register14, register15, register16, register17, register18)
        return
    end
    register91 = function(register1, register2, register3, register4, register5, ...)
        local register6, register7, register8, register9, register10, register11, register12, register13, register14, register15, register16, register17
        local register18, register19, register20, register21, register22, results1, results2, results3
        register6 = {}
        register7 = {}
        register8 = {}
        register9 = register77
        register10 = register2
        results1 = __pack(register9(register10))
        register9 = results1[1]
        register10 = results1[2]
        register11 = results1[3]
        register8[0] = register11
        register7[0] = register10
        register6[0] = register9
        register9 = register6[0]
        register9 = register9 + 40
        register10 = register7[0]
        register11 = register8[0]
        register8[1] = register11
        register7[1] = register10
        register6[1] = register9
        register9 = register6[0]
        register10 = register7[0]
        register10 = register10 + 40
        register11 = register8[0]
        register8[2] = register11
        register7[2] = register10
        register6[2] = register9
        register9 = register6[0]
        register9 = register9 - 40
        register10 = register7[0]
        register11 = register8[0]
        register8[3] = register11
        register7[3] = register10
        register6[3] = register9
        register9 = register6[0]
        register10 = register7[0]
        register10 = register10 - 40
        register11 = register8[0]
        register8[4] = register11
        register7[4] = register10
        register6[4] = register9
        register9 = register6[0]
        register10 = register7[0]
        register11 = register8[0]
        register11 = register11 + 40
        register8[5] = register11
        register7[5] = register10
        register6[5] = register9
        register9 = 0
        register10 = nil
        register11 = 0
        register12 = 5
        register13 = 1
        if ((register13<=0 and register11 > register12) or (register13 <= 0 and register11 < register12)) then
            register14 = register11
            while true do
                if register10==0 then
                    register15 = register31
                    register16 = register2
                    register17 = register6[register14]
                    register18 = register7[register14]
                    register19 = register8[register14]
                    register20 = register3
                    register21 = register4
                    register22 = register5
                    results2 = __pack(register15(register16, register17, register18, register19, register20, register21, register22))
                    register15 = results2[1]
                    register16 = results2[2]
                    register10 = register16
                    register9 = register15
                else
                    if register10==nil then
                        register15 = register31
                        register16 = register2
                        register17 = register6[register14]
                        register18 = register7[register14]
                        register19 = register8[register14]
                        register20 = register3
                        register21 = register4
                        register22 = register5
                        results3 = __pack(register15(register16, register17, register18, register19, register20, register21, register22))
                        register15 = results3[1]
                        register16 = results3[2]
                        register10 = register16
                        register9 = register15
                    end
                end
                register11 = register11 + register13
                if ((register13 > 0 and register11 <= register12) or (register13 <= 0 and register11 >= register12)) then
                    register14 = register11
                else
                    break
                end
            end
        end
        register11 = register28
        register12 = register2
        register13 = 1
        if register9==nil then
            register14 = register28
            register15 = register2
            register16 = 2
            register17 = register10
            register14 = register14(register15, register16, register17)
            if not register14 then
                register14 = register10
            end
        else
            register14 = register10
        end
        return register11(register12, register13, register14)
    end
    register92 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14
        local register15, register16, register17, results1, openResults, openBase, resultIndex
        register3 = register38
        register4 = true
        register3 = register3(register4)
        register4 = #register3
        if register4~=0 then
            register4 = 0
            register5 = 180
            register6 = 1
            register7 = #register3
            register8 = 1
            if ((register8<=0 and register6 > register7) or (register8 <= 0 and register6 < register7)) then
                register9 = register6
                while true do
                    register10 = register39
                    register11 = register3[register9]
                    register12 = "m_vecOrigin"
                    results1 = __pack(register10(register11, register12))
                    register10 = results1[1]
                    register11 = results1[2]
                    register12 = results1[3]
                    register13 = register47
                    register14 = register78
                    register15 = register88
                    register16 = register1[1]
                    register16 = register16 - register10
                    register17 = register1[2]
                    register17 = register17 - register11
                    register15 = register15(register16, register17)
                    register16 = register2[2]
                    register15 = register15 - register16
                    register15 = register15 + 180
                    openResults = __pack(register14(register15))
                    openBase = 13
                    register13 = register13(__unpack(openResults, 1, openResults.n))
                    if register13<register5 then
                        register5 = register13
                        register4 = register3[register9]
                    end
                    register6 = register6 + register8
                    if ((register8 > 0 and register6 <= register7) or (register8 <= 0 and register6 >= register7)) then
                        register9 = register6
                    else
                        break
                    end
                end
            end
            return register4
        else
            register4 = 0
            return register4
        end
    end
    register93 = function(register1, ...)
        local register2, register3
        if register1~=0 then
            register2 = register41
            register3 = register1
            register2 = register2(register3)
            if register2 then
                register2 = register42
                register3 = register1
                register2 = register2(register3)
                if not register2 then
                    register2 = true
                    return register2
                else
                    register2 = false
                    return register2
                end
            else
                register2 = false
                return register2
            end
        else
            register2 = false
            return register2
        end
    end
    register94 = false
    register95 = false
    register96 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, register13
        local register14, register15, register16, register17, register18, register19, register20, register21, register22, register23, register24, register25
        local register26, register27, register28, register29, results1, results2, openResults, openBase, resultIndex
        register2 = register36
        register2 = register2()
        register3 = {}
        register4 = register77
        register5 = register2
        openResults = __pack(register4(register5))
        openBase = 3
        for resultIndex = 1, openResults.n do
            table.insert(register3, openResults[resultIndex])
        end
        register4 = {}
        register5 = rootRegister25
        openResults = __pack(register5())
        openBase = 4
        for resultIndex = 1, openResults.n do
            table.insert(register4, openResults[resultIndex])
        end
        register5 = register74
        register6 = register93
        register7 = register74
        register7 = register7.target
        register6 = register6(register7)
        if not register6 then
            register6 = register92
            register7 = register3
            register8 = register4
            register6 = register6(register7, register8)
        else
            register6 = register74
            register6 = register6.target
            if not register6 then
                register6 = register92
                register7 = register3
                register8 = register4
                register6 = register6(register7, register8)
            end
        end
        register5.target = register6
        register5 = register74
        register5 = register5.target
        if register5==0 then
            register5 = register73
            register5 = register5.b
            register6 = register74
            register6 = register6.s_i
            register7 = register74
            register7 = register7.aa
            register6 = register6[register7]
            register5 = register5[register6]
            if register5=="Off" then
                register5 = register74
                register5.desync = 0
            else
                register5 = register73
                register5 = register5.b
                register6 = register74
                register6 = register6.s_i
                register7 = register74
                register7 = register7.aa
                register6 = register6[register7]
                register5 = register5[register6]
                if register5=="Jitter" then
                    register5 = register74
                    register5.desync = 180
                else
                    register5 = register74
                    register5 = register5.holding_e
                    if not register5 then
                        register5 = register74
                        register5.desync = 180
                    else
                        register5 = register74
                        register6 = register74
                        register6 = register6.desync
                        if register6~=0 then
                            register6 = register74
                            register6 = register6.desync
                            if register6==180 then
                                register6 = 90
                                if not register6 then
                                    register6 = register74
                                    register6 = register6.desync
                                end
                            else
                                register6 = register74
                                register6 = register6.desync
                            end
                        else
                            register6 = 90
                            if register6 then
                            else
                                register6 = register74
                                register6 = register6.desync
                            end
                        end
                        register5.desync = register6
                    end
                end
            end
        else
            register5 = register75
            register6 = register74
            register6 = register6.target
            register5 = register5[register6]
            register5 = register5.d
            if register5~=0 then
                register5 = register75
                register6 = register74
                register6 = register6.target
                register5 = register5[register6]
                register5 = register5.m
                register6 = register73
                register6 = register6["Anti-resolver shot amount"]
                if register5==register6 then
                    register5 = register73
                    register5 = register5["Anti-resolver on X shot"]
                    if register5~="-" then
                        register5 = register73
                        register5 = register5["Anti-resolver on X shot"]
                        if register5~="None" then
                            register5 = register73
                            register5 = register5["Anti-resolver on X shot"]
                            if register5=="Jitter" then
                                register5 = register74
                                register5.desync = 180
                            end
                        else
                            register5 = register74
                            register5.desync = 0
                        end
                    else
                        register5 = register74
                        register6 = register75
                        register7 = register74
                        register7 = register7.target
                        register6 = register6[register7]
                        register6 = register6.d
                        register5.desync = register6
                    end
                else
                    register5 = register74
                    register6 = register75
                    register7 = register74
                    register7 = register7.target
                    register6 = register6[register7]
                    register6 = register6.d
                    register5.desync = register6
                end
            else
                register5 = register75
                register6 = register74
                register6 = register6.target
                register5 = register5[register6]
                register5 = register5.l
                if register5~=0 then
                    register5 = register74
                    register6 = register75
                    register7 = register74
                    register7 = register7.target
                    register6 = register6[register7]
                    register6 = register6.l
                    register5.desync = register6
                else
                    register5 = register73
                    register5 = register5.b
                    register6 = register74
                    register6 = register6.s_i
                    register7 = register74
                    register7 = register7.aa
                    register6 = register6[register7]
                    register5 = register5[register6]
                    if register5~="Off" then
                        register5 = register73
                        register5 = register5.b
                        register6 = register74
                        register6 = register6.s_i
                        register7 = register74
                        register7 = register7.aa
                        register6 = register6[register7]
                        register5 = register5[register6]
                        if register5=="Jitter" then
                            register5 = register74
                            register5.desync = 180
                        else
                            register5 = register74
                            register5 = register5.desync
                            if register5~=0 then
                                register5 = register74
                                register5 = register5.desync
                                if register5==180 then
                                    register5 = register74
                                    register5.desync = 95
                                end
                            else
                                register5 = register74
                                register5.desync = 95
                            end
                            register5 = {}
                            register6 = register77
                            register7 = register74
                            register7 = register7.target
                            openResults = __pack(register6(register7))
                            openBase = 5
                            for resultIndex = 1, openResults.n do
                                table.insert(register5, openResults[resultIndex])
                            end
                            register6 = register79
                            register7 = register3[1]
                            register8 = register3[2]
                            register9 = register5[1]
                            register10 = register5[2]
                            register6 = register6(register7, register8, register9, register10)
                            register7 = register86
                            register8 = 0
                            register9 = register6 - 90
                            results1 = __pack(register7(register8, register9))
                            register7 = results1[1]
                            register8 = results1[2]
                            register9 = results1[3]
                            register10 = register3[1]
                            register11 = register7 * 10
                            register10 = register10 + register11
                            register11 = register3[2]
                            register12 = register8 * 10
                            register11 = register11 + register12
                            register12 = register86
                            register13 = 0
                            register14 = register6 + 90
                            results2 = __pack(register12(register13, register14))
                            register12 = results2[1]
                            register13 = results2[2]
                            register14 = results2[3]
                            register15 = register3[1]
                            register16 = register12 * 10
                            register15 = register15 + register16
                            register16 = register3[2]
                            register17 = register13 * 10
                            register16 = register16 + register17
                            register17 = register3[1]
                            register18 = register7 * 80
                            register17 = register17 + register18
                            register18 = register3[2]
                            register19 = register8 * 80
                            register18 = register18 + register19
                            register19 = register3[1]
                            register20 = register12 * 80
                            register19 = register19 + register20
                            register20 = register3[2]
                            register21 = register13 * 80
                            register20 = register20 + register21
                            register21 = register91
                            register22 = register2
                            register23 = register74
                            register23 = register23.target
                            register24 = register10
                            register25 = register11
                            register26 = register3[3]
                            register21 = register21(register22, register23, register24, register25, register26)
                            register22 = register91
                            register23 = register2
                            register24 = register74
                            register24 = register24.target
                            register25 = register15
                            register26 = register16
                            register27 = register3[3]
                            register22 = register22(register23, register24, register25, register26, register27)
                            register23 = register91
                            register24 = register2
                            register25 = register74
                            register25 = register25.target
                            register26 = register17
                            register27 = register18
                            register28 = register3[3]
                            register23 = register23(register24, register25, register26, register27, register28)
                            register24 = register91
                            register25 = register2
                            register26 = register74
                            register26 = register26.target
                            register27 = register19
                            register28 = register20
                            register29 = register3[3]
                            register24 = register24(register25, register26, register27, register28, register29)
                            register25 = ""
                            if register23<register24 then
                                register25 = "left"
                            else
                                if register21<register22 then
                                    register25 = "left"
                                else
                                    if register22<register24 then
                                        register25 = "left"
                                    else
                                        if register24<register23 then
                                            register25 = "right"
                                        else
                                            if register22<register21 then
                                                register25 = "right"
                                            else
                                                if register21<register23 then
                                                    register25 = "right"
                                                else
                                                    register26 = register74
                                                    register26 = register26.holding_e
                                                    if not register26 then
                                                        register26 = register74
                                                        register26.desync = 180
                                                        return
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            register26 = register74
                            register26 = register26.aa
                            if register26~=1 then
                                register26 = register74
                                register26 = register26.aa
                                if register26~=2 then
                                    register26 = register74
                                    register26 = register26.aa
                                    if register26~=3 then
                                        register26 = register74
                                        register26 = register26.aa
                                        if register26==4 then
                                            if register25~="left" then
                                                if register25=="right" then
                                                    register26 = register74
                                                    register27 = register73
                                                    register27 = register27.b
                                                    register28 = register74
                                                    register28 = register28.s_i
                                                    register29 = register74
                                                    register29 = register29.aa
                                                    register28 = register28[register29]
                                                    register27 = register27[register28]
                                                    if register27=="Freestanding" then
                                                        register27 = register94
                                                        if register27 then
                                                            register27 = 95
                                                            if not register27 then
                                                                register27 = -95
                                                            end
                                                        else
                                                            register27 = -95
                                                        end
                                                    else
                                                        register27 = -95
                                                    end
                                                    register26.desync = register27
                                                end
                                            else
                                                register26 = register74
                                                register27 = register73
                                                register27 = register27.b
                                                register28 = register74
                                                register28 = register28.s_i
                                                register29 = register74
                                                register29 = register29.aa
                                                register28 = register28[register29]
                                                register27 = register27[register28]
                                                if register27~="Freestanding" then
                                                    register27 = 95
                                                else
                                                    register27 = register94
                                                    if not register27 then
                                                        register27 = 95
                                                    else
                                                        register27 = -95
                                                        if not register27 then
                                                            register27 = 95
                                                        end
                                                    end
                                                end
                                                register26.desync = register27
                                            end
                                        else
                                            register26 = register74
                                            register26 = register26.aa
                                            if register26==5 then
                                                if register25~="left" then
                                                    if register25=="right" then
                                                        register26 = register74
                                                        register27 = register73
                                                        register27 = register27.b
                                                        register28 = register74
                                                        register28 = register28.s_i
                                                        register29 = register74
                                                        register29 = register29.aa
                                                        register28 = register28[register29]
                                                        register27 = register27[register28]
                                                        if register27~="Freestanding" then
                                                            register27 = -95
                                                        else
                                                            register27 = 95
                                                            if not register27 then
                                                                register27 = -95
                                                            end
                                                        end
                                                        register26.desync = register27
                                                    end
                                                else
                                                    register26 = register74
                                                    register27 = register73
                                                    register27 = register27.b
                                                    register28 = register74
                                                    register28 = register28.s_i
                                                    register29 = register74
                                                    register29 = register29.aa
                                                    register28 = register28[register29]
                                                    register27 = register27[register28]
                                                    if register27=="Freestanding" then
                                                        register27 = -95
                                                        if not register27 then
                                                            register27 = 95
                                                        end
                                                    else
                                                        register27 = 95
                                                    end
                                                    register26.desync = register27
                                                end
                                            else
                                                register26 = register74
                                                register26 = register26.aa
                                                if register26~=6 then
                                                    register26 = register74
                                                    register26 = register26.aa
                                                    if register26==7 then
                                                        register26 = register74
                                                        register27 = register73
                                                        register27 = register27.b
                                                        register28 = register74
                                                        register28 = register28.s_i
                                                        register29 = register74
                                                        register29 = register29.aa
                                                        register28 = register28[register29]
                                                        register27 = register27[register28]
                                                        if register27=="Freestanding" then
                                                            register27 = client
                                                            register27 = register27.random_int
                                                            register28 = -60
                                                            register29 = -40
                                                            register27 = register27(register28, register29)
                                                            if not register27 then
                                                                register27 = client
                                                                register27 = register27.random_int
                                                                register28 = 40
                                                                register29 = 60
                                                                register27 = register27(register28, register29)
                                                            end
                                                        else
                                                            register27 = client
                                                            register27 = register27.random_int
                                                            register28 = 40
                                                            register29 = 60
                                                            register27 = register27(register28, register29)
                                                        end
                                                        register26.desync = register27
                                                    end
                                                else
                                                    register26 = register74
                                                    register27 = register73
                                                    register27 = register27.b
                                                    register28 = register74
                                                    register28 = register28.s_i
                                                    register29 = register74
                                                    register29 = register29.aa
                                                    register28 = register28[register29]
                                                    register27 = register27[register28]
                                                    if register27~="Freestanding" then
                                                        register27 = client
                                                        register27 = register27.random_int
                                                        register28 = 20
                                                        register29 = 60
                                                        register27 = register27(register28, register29)
                                                    else
                                                        register27 = client
                                                        register27 = register27.random_int
                                                        register28 = -60
                                                        register29 = -20
                                                        register27 = register27(register28, register29)
                                                        if not register27 then
                                                            register27 = client
                                                            register27 = register27.random_int
                                                            register28 = 20
                                                            register29 = 60
                                                            register27 = register27(register28, register29)
                                                        end
                                                    end
                                                    register26.desync = register27
                                                end
                                            end
                                        end
                                    else
                                        register26 = register74
                                        register26.desync = 180
                                    end
                                else
                                    if register25~="left" then
                                        if register25=="right" then
                                            register26 = register74
                                            register27 = register73
                                            register27 = register27.b
                                            register28 = register74
                                            register28 = register28.s_i
                                            register29 = register74
                                            register29 = register29.aa
                                            register28 = register28[register29]
                                            register27 = register27[register28]
                                            if register27~="Freestanding" then
                                                register27 = -95
                                            else
                                                register27 = register94
                                                if register27 then
                                                    register27 = 95
                                                    if not register27 then
                                                        register27 = -95
                                                    end
                                                else
                                                    register27 = -95
                                                end
                                            end
                                            register26.desync = register27
                                        end
                                    else
                                        register26 = register74
                                        register27 = register73
                                        register27 = register27.b
                                        register28 = register74
                                        register28 = register28.s_i
                                        register29 = register74
                                        register29 = register29.aa
                                        register28 = register28[register29]
                                        register27 = register27[register28]
                                        if register27=="Freestanding" then
                                            register27 = register94
                                            if not register27 then
                                                register27 = 95
                                            else
                                                register27 = -95
                                                if not register27 then
                                                    register27 = 95
                                                end
                                            end
                                        else
                                            register27 = 95
                                        end
                                        register26.desync = register27
                                    end
                                end
                            else
                                if register25=="left" then
                                    register26 = register74
                                    register27 = register73
                                    register27 = register27.b
                                    register28 = register74
                                    register28 = register28.s_i
                                    register29 = register74
                                    register29 = register29.aa
                                    register28 = register28[register29]
                                    register27 = register27[register28]
                                    if register27~="Freestanding" then
                                        register27 = 95
                                    else
                                        register27 = -95
                                        if not register27 then
                                            register27 = 95
                                        end
                                    end
                                    register26.desync = register27
                                else
                                    if register25=="right" then
                                        register26 = register74
                                        register27 = register73
                                        register27 = register27.b
                                        register28 = register74
                                        register28 = register28.s_i
                                        register29 = register74
                                        register29 = register29.aa
                                        register28 = register28[register29]
                                        register27 = register27[register28]
                                        if register27~="Freestanding" then
                                            register27 = -95
                                        else
                                            register27 = 95
                                            if not register27 then
                                                register27 = -95
                                            end
                                        end
                                        register26.desync = register27
                                    end
                                end
                            end
                        end
                    else
                        register5 = register74
                        register5.desync = 0
                    end
                end
            end
        end
        return
    end
    register97 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9
        if register1==nil then
            register1 = false
        end
        register2 = 1
        register3 = 64
        register4 = 1
        if ((register4<=0 and register2 > register3) or (register4 <= 0 and register2 < register3)) then
            register5 = register2
            while true do
                register6 = register75
                register6 = register6[register5]
                register6 = register6.d
                register7 = register75
                register8 = {}
                register9 = {}
                register8.s = register9
                register9 = {}
                register8.h = register9
                register8.r = 0
                register8.d = 0
                register8.m = 0
                if register1 then
                    if not register6 then
                        register9 = 0
                    else
                        register9 = register6
                    end
                else
                    register9 = 0
                end
                register8.l = register9
                register7[register5] = register8
                register2 = register2 + register4
                if ((register4 > 0 and register2 <= register3) or (register4 <= 0 and register2 >= register3)) then
                    register5 = register2
                else
                    break
                end
            end
        end
        return
    end
    register98 = function(register1, register2, ...)
        local register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, register14
        local register15, register16, register17, register18, register19, register20, register21, register22, register23, register24, register25, results1
        local results2, results3, openResults, openBase, resultIndex
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Custom Legit AA"
        register3 = register3(register4, register5)
        if register3 then
            register3 = register27
            register4 = 69
            register3 = register3(register4)
            if register3 then
                return
            end
        end
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Custom Legit AA"
        register3 = register3(register4, register5)
        if register3 then
            register3 = register60
            register4 = register73
            register4 = register4.la
            register3 = register3(register4)
            if not register3 then
                register3 = register27
                register4 = 69
                register3 = register3(register4)
                if not register3 then
                    register3 = false
                    return register3
                end
            end
        else
            register3 = register27
            register4 = 69
            register3 = register3(register4)
            if register3 then
            else
                register3 = false
                return register3
            end
        end
        register3 = 100
        register4 = register34
        register5 = "CPlantedC4"
        register4 = register4(register5)
        register4 = register4[1]
        if register4~=nil then
            register5 = {}
            register6 = register39
            register7 = register4
            register8 = "m_vecOrigin"
            openResults = __pack(register6(register7, register8))
            openBase = 5
            for resultIndex = 1, openResults.n do
                table.insert(register5, openResults[resultIndex])
            end
            if register5~=nil then
                register6 = {}
                register7 = register39
                register8 = register1
                register9 = "m_vecOrigin"
                openResults = __pack(register7(register8, register9))
                openBase = 6
                for resultIndex = 1, openResults.n do
                    table.insert(register6, openResults[resultIndex])
                end
                register7 = register47
                register8 = register80
                register9 = register6
                register10 = register5
                openResults = __pack(register8(register9, register10))
                openBase = 7
                register7 = register7(__unpack(openResults, 1, openResults.n))
                register3 = register7
            end
        end
        register5 = register39
        register6 = register1
        register7 = "m_iTeamNum"
        register5 = register5(register6, register7)
        if register5==3 then
            if register3<62 then
                register6 = true
            else
                register6 = false
            end
        else
            register6 = false
        end
        register7 = register26
        results1 = __pack(register7())
        register7 = results1[1]
        register8 = results1[2]
        register9 = results1[3]
        register10 = rootRegister25
        results2 = __pack(register10())
        register10 = results2[1]
        register11 = results2[2]
        register12 = register53
        register13 = register52
        register14 = register10
        openResults = __pack(register13(register14))
        openBase = 12
        register12 = register12(__unpack(openResults, 1, openResults.n))
        register13 = register50
        register14 = register52
        register15 = register10
        openResults = __pack(register14(register15))
        openBase = 13
        register13 = register13(__unpack(openResults, 1, openResults.n))
        register14 = register53
        register15 = register52
        register16 = register11
        openResults = __pack(register15(register16))
        openBase = 14
        register14 = register14(__unpack(openResults, 1, openResults.n))
        register15 = register50
        register16 = register52
        register17 = register11
        openResults = __pack(register16(register17))
        openBase = 15
        register15 = register15(__unpack(openResults, 1, openResults.n))
        register16 = {}
        register17 = register13 * register15
        register18 = register13 * register14
        register19 = -register12
        table.insert(register16, register17)
        table.insert(register16, register18)
        table.insert(register16, register19)
        register17 = register32
        register18 = register1
        register19 = register7
        register20 = register8
        register21 = register9
        register22 = register16[1]
        register22 = register22 * 8192
        register22 = register7 + register22
        register23 = register16[2]
        register23 = register23 * 8192
        register23 = register8 + register23
        register24 = register16[3]
        register24 = register24 * 8192
        register24 = register9 + register24
        results3 = __pack(register17(register18, register19, register20, register21, register22, register23, register24))
        register17 = results3[1]
        register18 = results3[2]
        register19 = true
        if register18~=nil then
            register20 = 0
            register21 = register74
            register21 = register21.classnames
            register21 = #register21
            register22 = 1
            if ((register22<=0 and register20 > register21) or (register22 <= 0 and register20 < register21)) then
                register23 = register20
                while true do
                    register24 = register35
                    register25 = register18
                    register24 = register24(register25)
                    register25 = register74
                    register25 = register25.classnames
                    register25 = register25[register23]
                    if register24==register25 then
                        register19 = false
                    end
                    register20 = register20 + register22
                    if ((register22 > 0 and register20 <= register21) or (register22 <= 0 and register20 >= register21)) then
                        register23 = register20
                    else
                        break
                    end
                end
            end
        end
        if not register19 then
            if not register6 then
                register2.in_use = 0
            end
        end
        register20 = true
        return register20
    end
    register99 = 0
    register100 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10
        register2 = register66
        register3 = register71
        register3 = register3.yaw
        register3 = register3[1]
        register4 = register74
        register4 = register4.holding_e
        if register4 then
            register4 = "Off"
            if not register4 then
                register4 = "180"
            end
        else
            register4 = "180"
        end
        register2(register3, register4)
        register2 = register66
        register3 = register71
        register3 = register3.pitch
        register4 = register74
        register4 = register4.holding_e
        if register4 then
            register4 = "Off"
            if not register4 then
                register4 = "Default"
            end
        else
            register4 = "Default"
        end
        register2(register3, register4)
        register2 = register66
        register3 = register71
        register3 = register3.yawbase
        register4 = "At targets"
        register2(register3, register4)
        register2 = 0
        register3 = 0
        register4 = 0
        register5 = 0
        register6 = 0
        register7 = register74
        register7 = register7.aa
        if register7==1 then
            register99 = register2
        else
            register7 = register74
            register7 = register7.aa
            if register7==2 then
                register99 = register3
            else
                register7 = register74
                register7 = register7.aa
                if register7~=3 then
                    register7 = register74
                    register7 = register7.aa
                    if register7~=4 then
                        register7 = register74
                        register7 = register7.aa
                        if register7==6 then
                            register99 = register6
                        end
                    else
                        register99 = register5
                    end
                else
                    register99 = register4
                end
            end
        end
        register7 = register76
        register8 = register73
        register8 = register8.s
        register9 = "Manual AA"
        register7 = register7(register8, register9)
        if not register7 then
            register7 = register74
            register7 = register7.dir
            register8 = register99
            register7.manual = register8
        else
            register7 = register60
            register8 = register73
            register8 = register8.ml
            register7 = register7(register8)
            if not register7 then
                register7 = register60
                register8 = register73
                register8 = register8.mr
                register7 = register7(register8)
                if not register7 then
                    register7 = register60
                    register8 = register73
                    register8 = register8.mf
                    register7 = register7(register8)
                    if register7 then
                        register7 = register74
                        register7 = register7.dir
                        register7 = register7.time
                        register7 = register7 + 0.2
                        register8 = register44
                        register8 = register8()
                        if register7<register8 then
                            register7 = register74
                            register7 = register7.dir
                            register8 = register74
                            register8 = register8.dir
                            register8 = register8.manual
                            if register8~=180 then
                                register8 = 180
                            else
                                register8 = register99
                                if not register8 then
                                    register8 = 180
                                end
                            end
                            register7.manual = register8
                            register7 = register74
                            register7 = register7.dir
                            register8 = register44
                            register8 = register8()
                            register7.time = register8
                        else
                            register7 = register74
                            register7 = register7.dir
                            register7 = register7.time
                            register8 = register44
                            register8 = register8()
                            if register8<register7 then
                                register7 = register74
                                register7 = register7.dir
                                register8 = register44
                                register8 = register8()
                                register7.time = register8
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.manual
                                if register7==-90 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7==90 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7~=180 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    else
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                else
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register99
                                    register7.manual = register8
                                end
                            end
                        end
                    else
                        register7 = register74
                        register7 = register7.dir
                        register7 = register7.time
                        register8 = register44
                        register8 = register8()
                        if register8<register7 then
                            register7 = register74
                            register7 = register7.dir
                            register8 = register44
                            register8 = register8()
                            register7.time = register8
                            register7 = register74
                            register7 = register7.dir
                            register7 = register7.manual
                            if register7==-90 then
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.manual
                                if register7==90 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7~=180 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                else
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register99
                                    register7.manual = register8
                                end
                            else
                                register7 = register74
                                register7 = register7.dir
                                register8 = register99
                                register7.manual = register8
                            end
                        end
                    end
                else
                    register7 = register74
                    register7 = register7.dir
                    register7 = register7.time
                    register7 = register7 + 0.2
                    register8 = register44
                    register8 = register8()
                    if register7<register8 then
                        register7 = register74
                        register7 = register7.dir
                        register8 = register74
                        register8 = register8.dir
                        register8 = register8.manual
                        if register8~=90 then
                            register8 = 90
                        else
                            register8 = register99
                            if not register8 then
                                register8 = 90
                            end
                        end
                        register7.manual = register8
                        register7 = register74
                        register7 = register7.dir
                        register8 = register44
                        register8 = register8()
                        register7.time = register8
                    else
                        register7 = register60
                        register8 = register73
                        register8 = register8.mf
                        register7 = register7(register8)
                        if register7 then
                            register7 = register74
                            register7 = register7.dir
                            register7 = register7.time
                            register7 = register7 + 0.2
                            register8 = register44
                            register8 = register8()
                            if register7<register8 then
                                register7 = register74
                                register7 = register7.dir
                                register8 = register74
                                register8 = register8.dir
                                register8 = register8.manual
                                if register8~=180 then
                                    register8 = 180
                                    register7.manual = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                else
                                    register8 = register99
                                    if register8 then
                                        register7.manual = register8
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register44
                                        register8 = register8()
                                        register7.time = register8
                                    else
                                        register8 = 180
                                        register7.manual = register8
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register44
                                        register8 = register8()
                                        register7.time = register8
                                    end
                                end
                            else
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.time
                                register8 = register44
                                register8 = register8()
                                if register8<register7 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7==-90 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7==90 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register7 = register7.manual
                                            if register7~=180 then
                                                register7 = register74
                                                register7 = register7.dir
                                                register8 = register99
                                                register7.manual = register8
                                            end
                                        else
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    else
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                end
                            end
                        else
                            register7 = register74
                            register7 = register7.dir
                            register7 = register7.time
                            register8 = register44
                            register8 = register8()
                            if register8<register7 then
                                register7 = register74
                                register7 = register7.dir
                                register8 = register44
                                register8 = register8()
                                register7.time = register8
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.manual
                                if register7==-90 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7==90 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7~=180 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    else
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                else
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register99
                                    register7.manual = register8
                                end
                            end
                        end
                    end
                end
            else
                register7 = register74
                register7 = register7.dir
                register7 = register7.time
                register7 = register7 + 0.2
                register8 = register44
                register8 = register8()
                if register7<register8 then
                    register7 = register74
                    register7 = register7.dir
                    register8 = register74
                    register8 = register8.dir
                    register8 = register8.manual
                    if register8~=-90 then
                        register8 = -90
                    else
                        register8 = register99
                        if not register8 then
                            register8 = -90
                        end
                    end
                    register7.manual = register8
                    register7 = register74
                    register7 = register7.dir
                    register8 = register44
                    register8 = register8()
                    register7.time = register8
                else
                    register7 = register60
                    register8 = register73
                    register8 = register8.mr
                    register7 = register7(register8)
                    if not register7 then
                        register7 = register60
                        register8 = register73
                        register8 = register8.mf
                        register7 = register7(register8)
                        if register7 then
                            register7 = register74
                            register7 = register7.dir
                            register7 = register7.time
                            register7 = register7 + 0.2
                            register8 = register44
                            register8 = register8()
                            if register7<register8 then
                                register7 = register74
                                register7 = register7.dir
                                register8 = register74
                                register8 = register8.dir
                                register8 = register8.manual
                                if register8~=180 then
                                    register8 = 180
                                    register7.manual = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                else
                                    register8 = register99
                                    if register8 then
                                        register7.manual = register8
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register44
                                        register8 = register8()
                                        register7.time = register8
                                    else
                                        register8 = 180
                                        register7.manual = register8
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register44
                                        register8 = register8()
                                        register7.time = register8
                                    end
                                end
                            else
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.time
                                register8 = register44
                                register8 = register8()
                                if register8<register7 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7==-90 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7==90 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register7 = register7.manual
                                            if register7~=180 then
                                                register7 = register74
                                                register7 = register7.dir
                                                register8 = register99
                                                register7.manual = register8
                                            end
                                        else
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    else
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                end
                            end
                        else
                            register7 = register74
                            register7 = register7.dir
                            register7 = register7.time
                            register8 = register44
                            register8 = register8()
                            if register8<register7 then
                                register7 = register74
                                register7 = register7.dir
                                register8 = register44
                                register8 = register8()
                                register7.time = register8
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.manual
                                if register7==-90 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7==90 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7~=180 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    else
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                else
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register99
                                    register7.manual = register8
                                end
                            end
                        end
                    else
                        register7 = register74
                        register7 = register7.dir
                        register7 = register7.time
                        register7 = register7 + 0.2
                        register8 = register44
                        register8 = register8()
                        if register7<register8 then
                            register7 = register74
                            register7 = register7.dir
                            register8 = register74
                            register8 = register8.dir
                            register8 = register8.manual
                            if register8~=90 then
                                register8 = 90
                                register7.manual = register8
                                register7 = register74
                                register7 = register7.dir
                                register8 = register44
                                register8 = register8()
                                register7.time = register8
                            else
                                register8 = register99
                                if register8 then
                                    register7.manual = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                else
                                    register8 = 90
                                    register7.manual = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                end
                            end
                        else
                            register7 = register60
                            register8 = register73
                            register8 = register8.mf
                            register7 = register7(register8)
                            if register7 then
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.time
                                register7 = register7 + 0.2
                                register8 = register44
                                register8 = register8()
                                if register7<register8 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register74
                                    register8 = register8.dir
                                    register8 = register8.manual
                                    if register8~=180 then
                                        register8 = 180
                                        register7.manual = register8
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register44
                                        register8 = register8()
                                        register7.time = register8
                                    else
                                        register8 = register99
                                        if register8 then
                                            register7.manual = register8
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register44
                                            register8 = register8()
                                            register7.time = register8
                                        else
                                            register8 = 180
                                            register7.manual = register8
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register44
                                            register8 = register8()
                                            register7.time = register8
                                        end
                                    end
                                else
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.time
                                    register8 = register44
                                    register8 = register8()
                                    if register8<register7 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register44
                                        register8 = register8()
                                        register7.time = register8
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7==-90 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register7 = register7.manual
                                            if register7==90 then
                                                register7 = register74
                                                register7 = register7.dir
                                                register7 = register7.manual
                                                if register7~=180 then
                                                    register7 = register74
                                                    register7 = register7.dir
                                                    register8 = register99
                                                    register7.manual = register8
                                                end
                                            else
                                                register7 = register74
                                                register7 = register7.dir
                                                register8 = register99
                                                register7.manual = register8
                                            end
                                        else
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    end
                                end
                            else
                                register7 = register74
                                register7 = register7.dir
                                register7 = register7.time
                                register8 = register44
                                register8 = register8()
                                if register8<register7 then
                                    register7 = register74
                                    register7 = register7.dir
                                    register8 = register44
                                    register8 = register8()
                                    register7.time = register8
                                    register7 = register74
                                    register7 = register7.dir
                                    register7 = register7.manual
                                    if register7==-90 then
                                        register7 = register74
                                        register7 = register7.dir
                                        register7 = register7.manual
                                        if register7==90 then
                                            register7 = register74
                                            register7 = register7.dir
                                            register7 = register7.manual
                                            if register7~=180 then
                                                register7 = register74
                                                register7 = register7.dir
                                                register8 = register99
                                                register7.manual = register8
                                            end
                                        else
                                            register7 = register74
                                            register7 = register7.dir
                                            register8 = register99
                                            register7.manual = register8
                                        end
                                    else
                                        register7 = register74
                                        register7 = register7.dir
                                        register8 = register99
                                        register7.manual = register8
                                    end
                                end
                            end
                        end
                    end
                end
            end
            register7 = register74
            register7 = register7.dir
            register7 = register7.manual
            register8 = register74
            register8 = register8.stored_dir
            register8 = register8.manual
            if register7~=register8 then
                register7 = register66
                register8 = register71
                register8 = register8.yaw
                register8 = register8[2]
                register9 = register74
                register9 = register9.dir
                register9 = register9.manual
                register7(register8, register9)
                register7 = register74
                register7 = register7.stored_dir
                register8 = register74
                register8 = register8.dir
                register8 = register8.manual
                register7.manual = register8
            end
        end
        register7 = register66
        register8 = register71
        register8 = register8.yaw
        register8 = register8[2]
        register9 = register74
        register9 = register9.dir
        register9 = register9.manual
        register7(register8, register9)
        register7 = register74
        register7 = register7.dir
        register8 = register76
        register9 = register73
        register9 = register9.s
        register10 = "Edge yaw"
        register8 = register8(register9, register10)
        if register8 then
            register8 = register60
            register9 = register73
            register9 = register9.ey
            register8 = register8(register9)
            if register8 then
                register8 = register74
                register8 = register8.holding_e
                register8 = not register8
            end
        end
        register7.edge = register8
        register7 = register74
        register7 = register7.dir
        register8 = register76
        register9 = register73
        register9 = register9.s
        register10 = "Freestanding"
        register8 = register8(register9, register10)
        if register8 then
            register8 = register60
            register9 = register73
            register9 = register9.fs
            register8 = register8(register9)
            if register8 then
                register8 = register74
                register8 = register8.holding_e
                register8 = not register8
            end
        end
        register7.freestand = register8
        register7 = register74
        register7 = register7.dir
        register7 = register7.freestand
        register8 = register74
        register8 = register8.stored_dir
        register8 = register8.freestand
        if register7~=register8 then
            register7 = register66
            register8 = register71
            register8 = register8.freestand
            register8 = register8[1]
            register9 = register74
            register9 = register9.dir
            register9 = register9.freestand
            if not register9 then
                register9 = "-"
            else
                register9 = "Default"
                if not register9 then
                    register9 = "-"
                end
            end
            register7(register8, register9)
            register7 = register66
            register8 = register71
            register8 = register8.freestand
            register8 = register8[2]
            register9 = "Always on"
            register7(register8, register9)
            register7 = register74
            register7 = register7.stored_dir
            register8 = register74
            register8 = register8.dir
            register8 = register8.freestand
            register7.freestand = register8
        end
        register7 = register74
        register7 = register7.dir
        register7 = register7.edge
        register8 = register74
        register8 = register8.stored_dir
        register8 = register8.edge
        if register7~=register8 then
            register7 = register66
            register8 = register71
            register8 = register8.edgeyaw
            register9 = register74
            register9 = register9.dir
            register9 = register9.edge
            register7(register8, register9)
            register7 = register74
            register7 = register7.stored_dir
            register8 = register74
            register8 = register8.dir
            register8 = register8.edge
            register7.edge = register8
        end
        return
    end
    register101 = function(register1, register2, register3, register4, ...)
        local register5, register6, register7, register8, openResults, openBase, resultIndex
        register5 = register50
        register6 = register52
        register7 = register3
        openResults = __pack(register6(register7))
        openBase = 5
        register5 = register5(__unpack(openResults, 1, openResults.n))
        register5 = register5 * register4
        register5 = register5 + register1
        register6 = register53
        register7 = register52
        register8 = register3
        openResults = __pack(register7(register8))
        openBase = 6
        register6 = register6(__unpack(openResults, 1, openResults.n))
        register6 = register6 * register4
        register6 = register6 + register2
        return register5, register6
    end
    register102 = function(register1, register2, register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, register13, ...)
        local register14, register15, register16, register17, register18, register19, register20, register21, register22, register23, register24, register25
        local register26, register27, register28, register29, register30, register31, register32, register33, register34, results1, results2, results3
        local results4, results5
        register14 = register101
        register15 = register1
        register16 = register2 + 4
        register17 = register11
        register18 = 45
        results1 = __pack(register14(register15, register16, register17, register18))
        register14 = results1[1]
        register15 = results1[2]
        register16 = register101
        register17 = register1
        register18 = register2 + 4
        register19 = register12 / 3
        register19 = register11 + register19
        register20 = register12 / 4
        register20 = 45 - register20
        results2 = __pack(register16(register17, register18, register19, register20))
        register16 = results2[1]
        register17 = results2[2]
        register18 = register101
        register19 = register1
        register20 = register2 + 4
        register21 = register11
        register22 = register12 / 5
        register22 = 45 - register22
        results3 = __pack(register18(register19, register20, register21, register22))
        register18 = results3[1]
        register19 = results3[2]
        register20 = register101
        register21 = register1
        register22 = register2 + 4
        register23 = register11
        register24 = register12 / 5
        register24 = 45 - register24
        results4 = __pack(register20(register21, register22, register23, register24))
        register20 = results4[1]
        register21 = results4[2]
        register22 = register101
        register23 = register1
        register24 = register2 + 4
        register25 = register12 / 3
        register25 = register11 - register25
        register26 = register12 / 4
        register26 = 45 - register26
        results5 = __pack(register22(register23, register24, register25, register26))
        register22 = results5[1]
        register23 = results5[2]
        register24 = register58
        register25 = register14
        register26 = register15
        register27 = register16
        register28 = register17
        register29 = register18
        register30 = register19
        if not register13 then
            register31 = register3
        else
            if not register7 then
                register31 = register3
            else
                register31 = register7
            end
        end
        if not register13 then
            register32 = register4
        else
            if not register8 then
                register32 = register4
            else
                register32 = register8
            end
        end
        if not register13 then
            register33 = register5
        else
            if not register9 then
                register33 = register5
            else
                register33 = register9
            end
        end
        if register13 then
            if not register10 then
                register34 = register6
            else
                register34 = register10
            end
        else
            register34 = register6
        end
        register24(register25, register26, register27, register28, register29, register30, register31, register32, register33, register34)
        register24 = register58
        register25 = register14
        register26 = register15
        register27 = register20
        register28 = register21
        register29 = register22
        register30 = register23
        if not register13 then
            register31 = register7
        else
            if not register3 then
                register31 = register7
            else
                register31 = register3
            end
        end
        if not register13 then
            register32 = register8
        else
            if not register4 then
                register32 = register8
            else
                register32 = register4
            end
        end
        if register13 then
            if not register5 then
                register33 = register9
            else
                register33 = register5
            end
        else
            register33 = register9
        end
        if not register13 then
            register34 = register10
        else
            if not register6 then
                register34 = register10
            else
                register34 = register6
            end
        end
        register24(register25, register26, register27, register28, register29, register30, register31, register32, register33, register34)
        register24 = register56
        register25 = register14
        register26 = register15
        register27 = register20
        register28 = register21
        register29 = 0
        register30 = 0
        register31 = 0
        register32 = 200
        register24(register25, register26, register27, register28, register29, register30, register31, register32)
        return
    end
    register103 = function(...)
        local register1
        register1 = register94
        if register1 then
            register1 = false
            register94 = register1
        else
            register1 = true
            register94 = register1
        end
        register1 = false
        register95 = register1
        return
    end
    register104 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10, register11, register12, openResults
        local openBase, resultIndex
        register2 = register36
        register2 = register2()
        register3 = register74
        register3 = register3.rec
        register4 = register74
        register4 = register4.rec
        register4 = #register4
        register4 = register4 + 1
        register5 = {}
        register6 = register77
        register7 = register2
        openResults = __pack(register6(register7))
        openBase = 5
        for resultIndex = 1, openResults.n do
            table.insert(register5, openResults[resultIndex])
        end
        register3[register4] = register5
        register3 = register74
        register3 = register3.rec
        register3 = #register3
        if 28<register3 then
            register3 = register59
            register4 = register74
            register4 = register4.rec
            register5 = 1
            register3(register4, register5)
        end
        register3 = register87
        register4 = register2
        register5 = register1
        register3(register4, register5)
        register3 = register96
        register4 = register2
        register3(register4)
        register3 = register74
        register4 = register98
        register5 = register2
        register6 = register1
        register4 = register4(register5, register6)
        register3.holding_e = register4
        register3 = register100
        register4 = register2
        register5 = register74
        register5 = register5.holding_e
        register3(register4, register5)
        register3 = register66
        register4 = register71
        register4 = register4.bodyyaw
        register4 = register4[1]
        register5 = fs
        if not register5 then
            register5 = register74
            register5 = register5.desync
            if register5~=180 then
                register5 = register74
                register5 = register5.aa
                if register5==3 then
                    register5 = "Jitter"
                    if not register5 then
                        register5 = register74
                        register5 = register5.aa
                        if register5~=2 then
                            register5 = register74
                            register5 = register5.aa
                            if register5~=4 then
                                register5 = "Static"
                            else
                                register5 = "Jitter"
                                if not register5 then
                                    register5 = "Static"
                                end
                            end
                        else
                            register5 = "Jitter"
                            if not register5 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            end
                        end
                    end
                else
                    register5 = register74
                    register5 = register5.aa
                    if register5~=2 then
                        register5 = register74
                        register5 = register5.aa
                        if register5~=4 then
                            register5 = "Static"
                        else
                            register5 = "Jitter"
                            if register5 then
                            else
                                register5 = "Static"
                            end
                        end
                    else
                        register5 = "Jitter"
                        if not register5 then
                            register5 = register74
                            register5 = register5.aa
                            if register5~=4 then
                                register5 = "Static"
                            else
                                register5 = "Jitter"
                                if register5 then
                                else
                                    register5 = "Static"
                                end
                            end
                        end
                    end
                end
            else
                register5 = register76
                register6 = register73
                register6 = register6.s
                register7 = "Jitter when not networked"
                register5 = register5(register6, register7)
                if not register5 then
                    register5 = register74
                    register5 = register5.aa
                    if register5==3 then
                        register5 = "Jitter"
                        if not register5 then
                            register5 = register74
                            register5 = register5.aa
                            if register5~=2 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            else
                                register5 = "Jitter"
                                if not register5 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                end
                            end
                        end
                    else
                        register5 = register74
                        register5 = register5.aa
                        if register5~=2 then
                            register5 = register74
                            register5 = register5.aa
                            if register5~=4 then
                                register5 = "Static"
                            else
                                register5 = "Jitter"
                                if register5 then
                                else
                                    register5 = "Static"
                                end
                            end
                        else
                            register5 = "Jitter"
                            if not register5 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            end
                        end
                    end
                else
                    register5 = "Jitter"
                    if not register5 then
                        register5 = register74
                        register5 = register5.aa
                        if register5==3 then
                            register5 = "Jitter"
                            if not register5 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=2 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                else
                                    register5 = "Jitter"
                                    if not register5 then
                                        register5 = register74
                                        register5 = register5.aa
                                        if register5~=4 then
                                            register5 = "Static"
                                        else
                                            register5 = "Jitter"
                                            if register5 then
                                            else
                                                register5 = "Static"
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            register5 = register74
                            register5 = register5.aa
                            if register5~=2 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            else
                                register5 = "Jitter"
                                if not register5 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        else
            register5 = "Static"
            if not register5 then
                register5 = register74
                register5 = register5.desync
                if register5~=180 then
                    register5 = register74
                    register5 = register5.aa
                    if register5==3 then
                        register5 = "Jitter"
                        if not register5 then
                            register5 = register74
                            register5 = register5.aa
                            if register5~=2 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            else
                                register5 = "Jitter"
                                if not register5 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                end
                            end
                        end
                    else
                        register5 = register74
                        register5 = register5.aa
                        if register5~=2 then
                            register5 = register74
                            register5 = register5.aa
                            if register5~=4 then
                                register5 = "Static"
                            else
                                register5 = "Jitter"
                                if register5 then
                                else
                                    register5 = "Static"
                                end
                            end
                        else
                            register5 = "Jitter"
                            if not register5 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            end
                        end
                    end
                else
                    register5 = register76
                    register6 = register73
                    register6 = register6.s
                    register7 = "Jitter when not networked"
                    register5 = register5(register6, register7)
                    if not register5 then
                        register5 = register74
                        register5 = register5.aa
                        if register5==3 then
                            register5 = "Jitter"
                            if not register5 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=2 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                else
                                    register5 = "Jitter"
                                    if not register5 then
                                        register5 = register74
                                        register5 = register5.aa
                                        if register5~=4 then
                                            register5 = "Static"
                                        else
                                            register5 = "Jitter"
                                            if register5 then
                                            else
                                                register5 = "Static"
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            register5 = register74
                            register5 = register5.aa
                            if register5~=2 then
                                register5 = register74
                                register5 = register5.aa
                                if register5~=4 then
                                    register5 = "Static"
                                else
                                    register5 = "Jitter"
                                    if register5 then
                                    else
                                        register5 = "Static"
                                    end
                                end
                            else
                                register5 = "Jitter"
                                if not register5 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                end
                            end
                        end
                    else
                        register5 = "Jitter"
                        if register5 then
                        else
                            register5 = register74
                            register5 = register5.aa
                            if register5==3 then
                                register5 = "Jitter"
                                if not register5 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=2 then
                                        register5 = register74
                                        register5 = register5.aa
                                        if register5~=4 then
                                            register5 = "Static"
                                        else
                                            register5 = "Jitter"
                                            if register5 then
                                            else
                                                register5 = "Static"
                                            end
                                        end
                                    else
                                        register5 = "Jitter"
                                        if not register5 then
                                            register5 = register74
                                            register5 = register5.aa
                                            if register5~=4 then
                                                register5 = "Static"
                                            else
                                                register5 = "Jitter"
                                                if register5 then
                                                else
                                                    register5 = "Static"
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                register5 = register74
                                register5 = register5.aa
                                if register5~=2 then
                                    register5 = register74
                                    register5 = register5.aa
                                    if register5~=4 then
                                        register5 = "Static"
                                    else
                                        register5 = "Jitter"
                                        if register5 then
                                        else
                                            register5 = "Static"
                                        end
                                    end
                                else
                                    register5 = "Jitter"
                                    if not register5 then
                                        register5 = register74
                                        register5 = register5.aa
                                        if register5~=4 then
                                            register5 = "Static"
                                        else
                                            register5 = "Jitter"
                                            if register5 then
                                            else
                                                register5 = "Static"
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        register3(register4, register5)
        register3 = register66
        register4 = register71
        register4 = register4.bodyyaw
        register4 = register4[2]
        register5 = register74
        register5 = register5.desync
        if register5~=180 then
            register5 = register74
            register5 = register5.holding_e
            if register5 then
                register5 = register74
                register5 = register5.desync
                register5 = -register5
                if not register5 then
                    register5 = register74
                    register5 = register5.desync
                end
            else
                register5 = register74
                register5 = register5.desync
            end
        else
            register5 = 0
            if not register5 then
                register5 = register74
                register5 = register5.holding_e
                if register5 then
                    register5 = register74
                    register5 = register5.desync
                    register5 = -register5
                    if register5 then
                    else
                        register5 = register74
                        register5 = register5.desync
                    end
                else
                    register5 = register74
                    register5 = register5.desync
                end
            end
        end
        register3(register4, register5)
        register3 = register74
        register3 = register3.aa
        if register3==1 then
            register3 = register66
            register4 = register71
            register4 = register4.yawjitter
            register4 = register4[1]
            register5 = "Random"
            register3(register4, register5)
            register3 = register66
            register4 = register71
            register4 = register4.yawjitter
            register4 = register4[2]
            register5 = 7
            register3(register4, register5)
        else
            register3 = register74
            register3 = register3.aa
            if register3~=2 then
                register3 = register74
                register3 = register3.aa
                if register3~=3 then
                    register3 = register74
                    register3 = register3.aa
                    if register3==4 then
                        register3 = register66
                        register4 = register71
                        register4 = register4.yawjitter
                        register4 = register4[1]
                        register5 = "Center"
                        register3(register4, register5)
                        register3 = register66
                        register4 = register71
                        register4 = register4.yawjitter
                        register4 = register4[2]
                        register5 = 35
                        register3(register4, register5)
                    else
                        register3 = register74
                        register3 = register3.aa
                        if register3~=5 then
                            register3 = register74
                            register3 = register3.aa
                            if register3==6 then
                                register3 = register66
                                register4 = register71
                                register4 = register4.yawjitter
                                register4 = register4[1]
                                register5 = "Off"
                                register3(register4, register5)
                                register3 = register66
                                register4 = register71
                                register4 = register4.yawjitter
                                register4 = register4[2]
                                register5 = 20
                                register3(register4, register5)
                            else
                                register3 = register74
                                register3 = register3.aa
                                if register3==7 then
                                    register3 = register66
                                    register4 = register71
                                    register4 = register4.yawjitter
                                    register4 = register4[1]
                                    register5 = "Center"
                                    register3(register4, register5)
                                    register3 = register66
                                    register4 = register71
                                    register4 = register4.yawjitter
                                    register4 = register4[2]
                                    register5 = 10
                                    register3(register4, register5)
                                end
                            end
                        else
                            register3 = register66
                            register4 = register71
                            register4 = register4.yawjitter
                            register4 = register4[1]
                            register5 = "Off"
                            register3(register4, register5)
                            register3 = register66
                            register4 = register71
                            register4 = register4.yawjitter
                            register4 = register4[2]
                            register5 = 0
                            register3(register4, register5)
                        end
                    end
                else
                    register3 = register66
                    register4 = register71
                    register4 = register4.yawjitter
                    register4 = register4[1]
                    register5 = "Offset"
                    register3(register4, register5)
                    register3 = register66
                    register4 = register71
                    register4 = register4.yawjitter
                    register4 = register4[2]
                    register5 = client
                    register5 = register5.random_int
                    register6 = 0
                    register7 = 60
                    register5(register6, register7)
                    register3(register4, register5, __unpack(openResults, 1, openResults.n))
                end
            else
                register3 = register66
                register4 = register71
                register4 = register4.yawjitter
                register4 = register4[1]
                register5 = "Center"
                register3(register4, register5)
                register3 = register66
                register4 = register71
                register4 = register4.yawjitter
                register4 = register4[2]
                register5 = 60
                register3(register4, register5)
            end
        end
        register3 = register95
        if not register3 then
            register3 = client
            register3 = register3.delay_call
            register4 = 0.25
            register5 = register103
            register3(register4, register5)
            register3 = true
            register95 = register3
        end
        register3 = 60
        register4 = 60
        register5 = 60
        register6 = 60
        register7 = 60
        register8 = client
        register8 = register8.random_int
        register9 = 45
        register10 = 60
        register8 = register8(register9, register10)
        register9 = client
        register9 = register9.random_int
        register10 = 45
        register11 = 60
        register9 = register9(register10, register11)
        register10 = register74
        register10 = register10.aa
        if register10~=1 then
            register10 = register74
            register10 = register10.aa
            if register10~=2 then
                register10 = register74
                register10 = register10.aa
                if register10==3 then
                    register10 = register66
                    register11 = register71
                    register11 = register11.fakeyawlimit
                    register12 = register5
                    register10(register11, register12)
                else
                    register10 = register74
                    register10 = register10.aa
                    if register10~=4 then
                        register10 = register74
                        register10 = register10.aa
                        if register10~=5 then
                            register10 = register74
                            register10 = register10.aa
                            if register10~=6 then
                                register10 = register74
                                register10 = register10.aa
                                if register10==7 then
                                    register10 = register66
                                    register11 = register71
                                    register11 = register11.fakeyawlimit
                                    register12 = register9
                                    register10(register11, register12)
                                end
                            else
                                register10 = register66
                                register11 = register71
                                register11 = register11.fakeyawlimit
                                register12 = register8
                                register10(register11, register12)
                            end
                        else
                            register10 = register66
                            register11 = register71
                            register11 = register11.fakeyawlimit
                            register12 = register7
                            register10(register11, register12)
                        end
                    else
                        register10 = register66
                        register11 = register71
                        register11 = register11.fakeyawlimit
                        register12 = register6
                        register10(register11, register12)
                    end
                end
            else
                register10 = register66
                register11 = register71
                register11 = register11.fakeyawlimit
                register12 = register4
                register10(register11, register12)
            end
        else
            register10 = register66
            register11 = register71
            register11 = register11.fakeyawlimit
            register12 = register3
            register10(register11, register12)
        end
        register10 = register72
        register11 = false
        register10(register11)
        return
    end
    register105 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10
        register2 = register36
        register2 = register2()
        register3 = register33
        register4 = register1.userid
        register3 = register3(register4)
        register4 = register43
        register5 = register3
        register4 = register4(register5)
        if register4 then
            register4 = register41
            register5 = register2
            register4 = register4(register5)
            if register4 then
                register4 = register93
                register5 = register3
                register4 = register4(register5)
                if register4 then
                    register4 = register81
                    register5 = register3
                    register6 = register1
                    register4 = register4(register5, register6)
                    register5 = register83
                    register6 = register4
                    register7 = register74
                    register7 = register7.ls
                    register8 = register3
                    register9 = register2
                    register10 = register1
                    register5 = register5(register6, register7, register8, register9, register10)
                    if register5 then
                        register5 = register75
                        register5 = register5[register3]
                        register5 = register5.s
                        register5 = #register5
                        if 0<register5 then
                            register5 = register75
                            register5 = register5[register3]
                            register5 = register5.s
                            register6 = register75
                            register6 = register6[register3]
                            register6 = register6.s
                            register6 = #register6
                            register5 = register5[register6]
                            register5 = register5.t
                            register6 = register44
                            register6 = register6()
                            if register5~=register6 then
                                register5 = register75
                                register5 = register5[register3]
                                register5 = register5.s
                                register5 = #register5
                                register5 = register5 + 1
                            else
                                register5 = register75
                                register5 = register5[register3]
                                register5 = register5.s
                                register5 = #register5
                                if not register5 then
                                    register5 = register75
                                    register5 = register5[register3]
                                    register5 = register5.s
                                    register5 = #register5
                                    register5 = register5 + 1
                                end
                            end
                        else
                            register5 = register75
                            register5 = register5[register3]
                            register5 = register5.s
                            register5 = #register5
                            register5 = register5 + 1
                        end
                        register6 = register74
                        register6 = register6.desync
                        if register6==0 then
                            register6 = true
                        else
                            register6 = register74
                            register6 = register6.desync
                            if register6~=180 then
                                register6 = register73
                                register6 = register6["Detect missed angle"]
                            else
                                register6 = true
                            end
                        end
                        register7 = register74
                        register7 = register7.desync
                        register8 = register74
                        register8 = register8.desync
                        if register7~=register8 then
                            register7 = register74
                            register7 = register7.desync
                        else
                            register7 = register74
                            register7 = register7.desync
                            register7 = -register7
                            if not register7 then
                                register7 = register74
                                register7 = register7.desync
                            end
                        end
                        if register6 then
                            register8 = register47
                            register9 = register4
                            register8 = register8(register9)
                            if register8<3 then
                                register8 = register74
                                register8 = register8.desync
                                if register8 then
                                    register8 = register74
                                    register8 = register8.desync
                                    if not register8 then
                                        register8 = register74
                                        register8 = register8.desync
                                        register7 = -register8
                                    else
                                        register7 = register8
                                    end
                                else
                                    register8 = register74
                                    register8 = register8.desync
                                    register7 = -register8
                                end
                            else
                                if 0<register4 then
                                    register8 = register74
                                    register8 = register8.desync
                                    register8 = -register8
                                    if not register8 then
                                        register8 = register74
                                        register7 = register8.desync
                                    else
                                        register7 = register8
                                    end
                                else
                                    register8 = register74
                                    register7 = register8.desync
                                end
                            end
                        end
                        register8 = register75
                        register8 = register8[register3]
                        register8 = register8.s
                        register9 = {}
                        register10 = register45
                        register10 = register10()
                        register9.t = register10
                        register9.d = register7
                        register9.dis = register4
                        register8[register5] = register9
                    end
                    return
                end
            end
        end
        return
    end
    register106 = function(register1, ...)
        local register2, register3, register4, register5, register6, register7, register8, register9, register10
        register2 = register36
        register2 = register2()
        register3 = register33
        register4 = register1.userid
        register3 = register3(register4)
        register4 = register33
        register5 = register1.attacker
        register4 = register4(register5)
        register5 = register43
        register6 = register4
        register5 = register5(register6)
        if not register5 then
            return
        else
            register5 = register41
            register6 = register2
            register5 = register5(register6)
            if register5 then
                register5 = 1
                register6 = register74
                register6 = register6.nonweapons
                register6 = #register6
                register7 = 1
                if ((register7 > 0 and register5 > register6) or (register7 <= 0 and register5 < register6)) then
                    register5 = register75
                    register5 = register5[register4]
                    register5 = register5.h
                    register5 = #register5
                    if 0<register5 then
                        register5 = register75
                        register5 = register5[register4]
                        register5 = register5.h
                        register5 = #register5
                        if not register5 then
                            register5 = register75
                            register5 = register5[register4]
                            register5 = register5.h
                            register5 = #register5
                            register5 = register5 + 1
                        end
                    else
                        register5 = register75
                        register5 = register5[register4]
                        register5 = register5.h
                        register5 = #register5
                        register5 = register5 + 1
                    end
                    register6 = register75
                    register6 = register6[register4]
                    register6 = register6.h
                    register7 = {}
                    register8 = register45
                    register8 = register8()
                    register7.t = register8
                    register8 = new_angle
                    register7.d = register8
                    register8 = register1.hitgroup
                    register7.h = register8
                    register7.v = register3
                    register6[register5] = register7
                    return
                else
                    register8 = register5
                    while true do
                        register9 = register1.weapon
                        register10 = register74
                        register10 = register10.nonweapons
                        register10 = register10[register8]
                        if register9==register10 then
                            return
                        end
                        register5 = register5 + register7
                        if ((register7 > 0 and register5 <= register6) or (register7 <= 0 and register5 >= register6)) then
                            register8 = register5
                        else
                            break
                        end
                    end
                    register5 = register75
                    register5 = register5[register4]
                    register5 = register5.h
                    register5 = #register5
                    if 0<register5 then
                        register5 = register75
                        register5 = register5[register4]
                        register5 = register5.h
                        register5 = #register5
                        if not register5 then
                            register5 = register75
                            register5 = register5[register4]
                            register5 = register5.h
                            register5 = #register5
                            register5 = register5 + 1
                            register6 = register75
                            register6 = register6[register4]
                            register6 = register6.h
                            register7 = {}
                            register8 = register45
                            register8 = register8()
                            register7.t = register8
                            register8 = new_angle
                            register7.d = register8
                            register8 = register1.hitgroup
                            register7.h = register8
                            register7.v = register3
                            register6[register5] = register7
                            return
                        else
                            register6 = register75
                            register6 = register6[register4]
                            register6 = register6.h
                            register7 = {}
                            register8 = register45
                            register8 = register8()
                            register7.t = register8
                            register8 = new_angle
                            register7.d = register8
                            register8 = register1.hitgroup
                            register7.h = register8
                            register7.v = register3
                            register6[register5] = register7
                            return
                        end
                    else
                        register5 = register75
                        register5 = register5[register4]
                        register5 = register5.h
                        register5 = #register5
                        register5 = register5 + 1
                        register6 = register75
                        register6 = register6[register4]
                        register6 = register6.h
                        register7 = {}
                        register8 = register45
                        register8 = register8()
                        register7.t = register8
                        register8 = new_angle
                        register7.d = register8
                        register8 = register1.hitgroup
                        register7.h = register8
                        register7.v = register3
                        register6[register5] = register7
                        return
                    end
                end
            else
                return
            end
        end
    end
    register107 = function(register1, ...)
        local register2, register3, register4, register5
        register2 = register36
        register2 = register2()
        register3 = register33
        register4 = register1.userid
        register3 = register3(register4)
        if register3==register2 then
            register4 = register97
            register5 = true
            register4(register5)
        end
        return
    end
    register108 = {}
    register109 = ""
    register110 = "p"
    register111 = "pr"
    register112 = "pre"
    register113 = "pred"
    register114 = "predi"
    register115 = "predic"
    register116 = "predict"
    register117 = "predicti"
    register118 = "predictio"
    register119 = "prediction.lua"
    register120 = ""
    register121 = "prediction.lua"
    register122 = ""
    register123 = "prediction.lua"
    register124 = ""
    register125 = "prediction.lua"
    register126 = ""
    register127 = "predictio"
    register128 = "predicti"
    register129 = "predict"
    register130 = "predic"
    register131 = "predi"
    register132 = "pred"
    register133 = "pre"
    register134 = "pr"
    register135 = "p"
    register136 = ""
    table.insert(register108, register109)
    table.insert(register108, register110)
    table.insert(register108, register111)
    table.insert(register108, register112)
    table.insert(register108, register113)
    table.insert(register108, register114)
    table.insert(register108, register115)
    table.insert(register108, register116)
    table.insert(register108, register117)
    table.insert(register108, register118)
    table.insert(register108, register119)
    table.insert(register108, register120)
    table.insert(register108, register121)
    table.insert(register108, register122)
    table.insert(register108, register123)
    table.insert(register108, register124)
    table.insert(register108, register125)
    table.insert(register108, register126)
    table.insert(register108, register127)
    table.insert(register108, register128)
    table.insert(register108, register129)
    table.insert(register108, register130)
    table.insert(register108, register131)
    table.insert(register108, register132)
    table.insert(register108, register133)
    table.insert(register108, register134)
    table.insert(register108, register135)
    table.insert(register108, register136)
    register109 = {}
    register110 = "nemesis"
    register111 = "n3m3sis"
    table.insert(register109, register110)
    table.insert(register109, register111)
    register110 = 1
    register111 = 0
    register112 = false
    register113 = client
    register113 = register113.set_event_callback
    register114 = "player_connect_full"
    register115 = function(register1, ...)
        local register2
        register2 = globals
        register2 = register2.tickcount
        register2 = register2()
        register111 = register2
        return
    end
    register113(register114, register115)
    register113 = function(...)
        local register1, register2
        register1 = client
        register1 = register1.set_clan_tag
        register2 = ""
        register1(register2)
        return
    end
    register114 = client
    register114 = register114.set_event_callback
    register115 = "shutdown"
    register116 = function(...)
        local register1, register2, register3
        register1 = register112
        if register1 then
            register1 = client
            register1 = register1.delay_call
            register2 = 0.15
            register3 = register113
            register1(register2, register3)
        end
        return
    end
    register114(register115, register116)
    register114 = function(...)
        local register1, register2, register3, register4, register5, register6, register7, register8, register9, register10, register11, register12
        local register13, register14, register15, register16, register17, register18, register19, register20, register21, register22, register23, register24
        local register25, register26, register27, register28, register29, register30, register31, register32, register33, register34, results1, results2
        local results3, openResults, openBase, resultIndex
        register1 = register36
        register1 = register1()
        register2 = register85
        register3 = register1
        register2(register3)
        register2 = register76
        register3 = register73
        register3 = register3.s
        register4 = "Adaptive clantag"
        register2 = register2(register3, register4)
        if not register2 then
            register2 = register112
            if register2 then
                register2 = client
                register2 = register2.delay_call
                register3 = 0.15
                register4 = register113
                register2(register3, register4)
                register2 = false
                register112 = register2
            end
        else
            register2 = entity
            register2 = register2.get_all
            register3 = "CCSPlayerResource"
            register2 = register2(register3)
            register2 = register2[1]
            register3 = entity
            register3 = register3.get_prop
            register4 = register2
            register5 = "m_iKills"
            register6 = entity
            register6 = register6.get_local_player
            openResults = __pack(register6())
            openBase = 5
            register3 = register3(register4, register5, __unpack(openResults, 1, openResults.n))
            register4 = entity
            register4 = register4.get_prop
            register5 = register2
            register6 = "m_iDeaths"
            register7 = entity
            register7 = register7.get_local_player
            openResults = __pack(register7())
            openBase = 6
            register4 = register4(register5, register6, __unpack(openResults, 1, openResults.n))
            register5 = register3 / register4
            if register5<1.5 then
                register5 = globals
                register5 = register5.tickcount
                register5 = register5()
                register6 = register111
                register5 = register5 - register6
                if 10<register5 then
                    register5 = math
                    register5 = register5.floor
                    register6 = globals
                    register6 = register6.curtime
                    register6 = register6()
                    register6 = register6 * 1
                    register6 = register6 % 2
                    register6 = register6 + 1
                    register5 = register5(register6)
                    register110 = register5
                    register5 = client
                    register5 = register5.set_clan_tag
                    register6 = register109
                    register7 = register110
                    register6 = register6[register7]
                    register5(register6)
                    register5 = globals
                    register5 = register5.tickcount
                    register5 = register5()
                    register111 = register5
                end
            else
                if register3==nil then
                    if register4~=nil then
                        register5 = globals
                        register5 = register5.tickcount
                        register5 = register5()
                        register6 = register111
                        register5 = register5 - register6
                        if 10<register5 then
                            register5 = math
                            register5 = register5.floor
                            register6 = globals
                            register6 = register6.curtime
                            register6 = register6()
                            register6 = register6 * 2
                            register6 = register6 % 24
                            register6 = register6 + 1
                            register5 = register5(register6)
                            register110 = register5
                            register5 = client
                            register5 = register5.set_clan_tag
                            register6 = register108
                            register7 = register110
                            register6 = register6[register7]
                            register5(register6)
                            register5 = globals
                            register5 = register5.tickcount
                            register5 = register5()
                            register111 = register5
                        end
                    else
                        register5 = globals
                        register5 = register5.tickcount
                        register5 = register5()
                        register6 = register111
                        register5 = register5 - register6
                        if 10<register5 then
                            register5 = math
                            register5 = register5.floor
                            register6 = globals
                            register6 = register6.curtime
                            register6 = register6()
                            register6 = register6 * 1
                            register6 = register6 % 2
                            register6 = register6 + 1
                            register5 = register5(register6)
                            register110 = register5
                            register5 = client
                            register5 = register5.set_clan_tag
                            register6 = register109
                            register7 = register110
                            register6 = register6[register7]
                            register5(register6)
                            register5 = globals
                            register5 = register5.tickcount
                            register5 = register5()
                            register111 = register5
                        end
                    end
                else
                    register5 = globals
                    register5 = register5.tickcount
                    register5 = register5()
                    register6 = register111
                    register5 = register5 - register6
                    if 10<register5 then
                        register5 = math
                        register5 = register5.floor
                        register6 = globals
                        register6 = register6.curtime
                        register6 = register6()
                        register6 = register6 * 2
                        register6 = register6 % 24
                        register6 = register6 + 1
                        register5 = register5(register6)
                        register110 = register5
                        register5 = client
                        register5 = register5.set_clan_tag
                        register6 = register108
                        register7 = register110
                        register6 = register6[register7]
                        register5(register6)
                        register5 = globals
                        register5 = register5.tickcount
                        register5 = register5()
                        register111 = register5
                    end
                end
            end
            register5 = register112
            if not register5 then
                register5 = true
                register112 = register5
            end
        end
        register2 = register41
        register3 = register1
        register2 = register2(register3)
        if register2 then
            register2 = {}
            register3 = rootRegister29
            openResults = __pack(register3())
            openBase = 2
            for resultIndex = 1, openResults.n do
                table.insert(register2, openResults[resultIndex])
            end
            register3 = {}
            register4 = register2[1]
            register4 = register4 / 2
            register5 = register2[2]
            register5 = register5 / 2
            table.insert(register3, register4)
            table.insert(register3, register5)
            register4 = register60
            register5 = register73
            register5 = register5.clr
            register5 = register5[2]
            results1 = __pack(register4(register5))
            register4 = results1[1]
            register5 = results1[2]
            register6 = results1[3]
            register7 = results1[4]
            register8 = register60
            register9 = register73
            register9 = register9.clr2
            register9 = register9[2]
            results2 = __pack(register8(register9))
            register8 = results2[1]
            register9 = results2[2]
            register10 = results2[3]
            register11 = results2[4]
            register12 = register39
            register13 = register1
            register14 = "m_flPoseParameter"
            register15 = 11
            register12 = register12(register13, register14, register15)
            register12 = register12 * 120
            register12 = register12 - 60
            register13 = register74
            register13 = register13.holding_e
            if register13 then
                register13 = -1
                if not register13 then
                    register13 = 1
                end
            else
                register13 = 1
            end
            register12 = register12 * register13
            register13 = 20
            register14 = register76
            register15 = register73
            register15 = register15.s
            register16 = "AA indicator"
            register14 = register14(register15, register16)
            if register14 then
                register14 = register76
                register15 = register73
                register15 = register15.s
                register16 = "Legacy arrows"
                register14 = register14(register15, register16)
                if not register14 then
                    register14 = {}
                    register15 = rootRegister25
                    openResults = __pack(register15())
                    openBase = 14
                    for resultIndex = 1, openResults.n do
                        table.insert(register14, openResults[resultIndex])
                    end
                    register15 = {}
                    register16 = register40
                    register17 = register1
                    register18 = "head_0"
                    openResults = __pack(register16(register17, register18))
                    openBase = 15
                    for resultIndex = 1, openResults.n do
                        table.insert(register15, openResults[resultIndex])
                    end
                    register16 = {}
                    register17 = register40
                    register18 = register1
                    register19 = "pelvis"
                    openResults = __pack(register17(register18, register19))
                    openBase = 16
                    for resultIndex = 1, openResults.n do
                        table.insert(register16, openResults[resultIndex])
                    end
                    register17 = register78
                    register18 = register79
                    register19 = register16[1]
                    register20 = register16[2]
                    register21 = register15[1]
                    register22 = register15[2]
                    register18 = register18(register19, register20, register21, register22)
                    register19 = register12 / 2
                    register18 = register18 - register19
                    register19 = register14[2]
                    register18 = register18 - register19
                    register18 = register18 + 120
                    register17 = register17(register18)
                    register18 = register102
                    register19 = register3[1]
                    register20 = register3[2]
                    register21 = register4
                    register22 = register5
                    register23 = register6
                    register24 = register7
                    register25 = register8
                    register26 = register9
                    register27 = register10
                    register28 = 255
                    register29 = register12 / 1.5
                    register29 = register17 + register29
                    register29 = register29 * -1
                    register30 = 60
                    if register12<0 then
                        register31 = true
                    else
                        register31 = false
                    end
                    register18(register19, register20, register21, register22, register23, register24, register25, register26, register27, register28, register29, register30, register31)
                    register13 = 42
                end
            end
            register14 = register76
            register15 = register73
            register15 = register15.s
            register16 = "Legacy arrows"
            register14 = register14(register15, register16)
            if register14 then
                register14 = register74
                register14 = register14.dir
                register14 = register14.manual
                if register14==90 then
                    register14 = register57
                    register15 = register3[1]
                    register15 = register15 + 60
                    register16 = register3[2]
                    register17 = register4
                    register18 = register5
                    register19 = register6
                    register20 = register7
                    register21 = "c+"
                    register22 = 0
                    register23 = rootRegister18
                    register23 = register23.decode
                    register24 = "4oC6"
                    openResults = __pack(register23(register24))
                    openBase = 22
                    register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
                    register14 = register57
                    register15 = register3[1]
                    register15 = register15 - 60
                    register16 = register3[2]
                    register17 = register8
                    register18 = register9
                    register19 = register10
                    register20 = register11
                    register21 = "c+"
                    register22 = 0
                    register23 = rootRegister18
                    register23 = register23.decode
                    register24 = "4oC5"
                    openResults = __pack(register23(register24))
                    openBase = 22
                    register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
                else
                    register14 = register74
                    register14 = register14.dir
                    register14 = register14.manual
                    if register14==-90 then
                        register14 = register57
                        register15 = register3[1]
                        register15 = register15 - 60
                        register16 = register3[2]
                        register17 = register4
                        register18 = register5
                        register19 = register6
                        register20 = register7
                        register21 = "c+"
                        register22 = 0
                        register23 = rootRegister18
                        register23 = register23.decode
                        register24 = "4oC5"
                        openResults = __pack(register23(register24))
                        openBase = 22
                        register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
                        register14 = register57
                        register15 = register3[1]
                        register15 = register15 + 60
                        register16 = register3[2]
                        register17 = register8
                        register18 = register9
                        register19 = register10
                        register20 = register11
                        register21 = "c+"
                        register22 = 0
                        register23 = rootRegister18
                        register23 = register23.decode
                        register24 = "4oC6"
                        openResults = __pack(register23(register24))
                        openBase = 22
                        register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
                    else
                        register14 = register57
                        register15 = register3[1]
                        register15 = register15 - 60
                        register16 = register3[2]
                        register17 = register8
                        register18 = register9
                        register19 = register10
                        register20 = register11
                        register21 = "c+"
                        register22 = 0
                        register23 = rootRegister18
                        register23 = register23.decode
                        register24 = "4oC5"
                        openResults = __pack(register23(register24))
                        openBase = 22
                        register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
                        register14 = register57
                        register15 = register3[1]
                        register15 = register15 + 60
                        register16 = register3[2]
                        register17 = register8
                        register18 = register9
                        register19 = register10
                        register20 = register11
                        register21 = "c+"
                        register22 = 0
                        register23 = rootRegister18
                        register23 = register23.decode
                        register24 = "4oC6"
                        openResults = __pack(register23(register24))
                        openBase = 22
                        register14(register15, register16, register17, register18, register19, register20, register21, register22, __unpack(openResults, 1, openResults.n))
                    end
                end
            end
            register14 = register76
            register15 = register73
            register15 = register15.s
            register16 = "Name indicator"
            register14 = register14(register15, register16)
            if register14 then
                register14 = register57
                register15 = register3[1]
                register15 = register15 - 30
                register16 = register3[2]
                register16 = register16 + 20
                if 0<register12 then
                    if not register4 then
                        register17 = register8
                    else
                        register17 = register4
                    end
                else
                    register17 = register8
                end
                if 0<register12 then
                    if not register5 then
                        register18 = register9
                    else
                        register18 = register5
                    end
                else
                    register18 = register9
                end
                if 0<register12 then
                    if not register6 then
                        register19 = register10
                    else
                        register19 = register6
                    end
                else
                    register19 = register10
                end
                if 0<register12 then
                    if not register7 then
                        register20 = 255
                    else
                        register20 = register7
                    end
                else
                    register20 = 255
                end
                register21 = "b"
                register22 = 0
                register23 = "predi"
                register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                register14 = register57
                register15 = register3[1]
                register15 = register15 - 4
                register16 = register3[2]
                register16 = register16 + 20
                if register12<0 then
                    if not register4 then
                        register17 = register8
                    else
                        register17 = register4
                    end
                else
                    register17 = register8
                end
                if register12<0 then
                    if not register5 then
                        register18 = register9
                    else
                        register18 = register5
                    end
                else
                    register18 = register9
                end
                if register12<0 then
                    if not register6 then
                        register19 = register10
                    else
                        register19 = register6
                    end
                else
                    register19 = register10
                end
                if register12<0 then
                    if not register7 then
                        register20 = 255
                    else
                        register20 = register7
                    end
                else
                    register20 = 255
                end
                register21 = "b"
                register22 = 0
                register23 = "ction.lua"
                register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
            end
            register14 = register76
            register15 = register73
            register15 = register15.s
            register16 = "Status Indicator"
            register14 = register14(register15, register16)
            if register14 then
                register14 = register74
                register14 = register14.aa
                if register14~=1 then
                    register14 = register74
                    register14 = register14.aa
                    if register14==2 then
                        register14 = register57
                        register15 = register3[1]
                        register15 = register15 - 12
                        register16 = register3[2]
                        register16 = register16 + 15
                        register16 = register16 + register13
                        register17 = register4
                        register18 = register5
                        register19 = register6
                        register20 = register7 * 0.75
                        register21 = "-c"
                        register22 = 0
                        register23 = "+/- MOVING"
                        register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                    else
                        register14 = register74
                        register14 = register14.aa
                        if register14~=3 then
                            register14 = register74
                            register14 = register14.aa
                            if register14==4 then
                                register14 = register57
                                register15 = register3[1]
                                register15 = register15 - 21
                                register16 = register3[2]
                                register16 = register16 + 15
                                register16 = register16 + register13
                                register17 = register4
                                register18 = register5
                                register19 = register6
                                register20 = register7 * 0.75
                                register21 = "-c"
                                register22 = 0
                                register23 = "+/- AIR"
                                register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                            else
                                register14 = register74
                                register14 = register14.aa
                                if register14~=5 then
                                    register14 = register74
                                    register14 = register14.aa
                                    if register14~=6 then
                                        register14 = register74
                                        register14 = register14.aa
                                        if register14==7 then
                                            register14 = register57
                                            register15 = register3[1]
                                            register15 = register15 - 10
                                            register16 = register3[2]
                                            register16 = register16 + 15
                                            register16 = register16 + register13
                                            register17 = register4
                                            register18 = register5
                                            register19 = register6
                                            register20 = register7 * 0.75
                                            register21 = "-c"
                                            register22 = 0
                                            register23 = "+/- ABUSE 0*"
                                            register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                                        end
                                    else
                                        register14 = register57
                                        register15 = register3[1]
                                        register15 = register15 - 9
                                        register16 = register3[2]
                                        register16 = register16 + 15
                                        register16 = register16 + register13
                                        register17 = register4
                                        register18 = register5
                                        register19 = register6
                                        register20 = register7 * 0.75
                                        register21 = "-c"
                                        register22 = 0
                                        register23 = "+/- HALFMAX"
                                        register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                                    end
                                else
                                    register14 = register57
                                    register15 = register3[1]
                                    register15 = register15 - 20
                                    register16 = register3[2]
                                    register16 = register16 + 15
                                    register16 = register16 + register13
                                    register17 = register4
                                    register18 = register5
                                    register19 = register6
                                    register20 = register7 * 0.75
                                    register21 = "-c"
                                    register22 = 0
                                    register23 = "+/- USE"
                                    register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                                end
                            end
                        else
                            register14 = register57
                            register15 = register3[1]
                            register15 = register15 - 4
                            register16 = register3[2]
                            register16 = register16 + 15
                            register16 = register16 + register13
                            register17 = 255
                            register18 = 111
                            register19 = 111
                            register20 = register7 * 0.75
                            register21 = "-c"
                            register22 = 0
                            register23 = "+/- DANGEROUS"
                            register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                        end
                    end
                else
                    register14 = register57
                    register15 = register3[1]
                    register15 = register15 - 8
                    register16 = register3[2]
                    register16 = register16 + 15
                    register16 = register16 + register13
                    register17 = register4
                    register18 = register5
                    register19 = register6
                    register20 = register7 * 0.75
                    register21 = "-c"
                    register22 = 0
                    register23 = "+/- ADAPTIVE"
                    register14(register15, register16, register17, register18, register19, register20, register21, register22, register23)
                end
                register14 = register76
                register15 = register73
                register15 = register15.s
                register16 = "AA indicator"
                register14 = register14(register15, register16)
                if register14 then
                    register14 = register76
                    register15 = register73
                    register15 = register15.s
                    register16 = "Legacy arrows"
                    register14 = register14(register15, register16)
                    if not register14 then
                        register13 = 45
                    end
                end
            end
            register14 = register76
            register15 = register73
            register15 = register15.s
            register16 = "Legacy OG Circle"
            register14 = register14(register15, register16)
            if register14 then
                register14 = rootRegister2
                register15 = client
                register15 = register15.camera_angles
                openResults = __pack(register15())
                openBase = 14
                register14 = register14(__unpack(openResults, 1, openResults.n))
                register15 = rootRegister2
                register16 = entity
                register16 = register16.hitbox_position
                register17 = register1
                register18 = "head_0"
                openResults = __pack(register16(register17, register18))
                openBase = 15
                register15 = register15(__unpack(openResults, 1, openResults.n))
                register16 = rootRegister2
                register17 = entity
                register17 = register17.hitbox_position
                register18 = register1
                register19 = "pelvis"
                openResults = __pack(register17(register18, register19))
                openBase = 16
                register16 = register16(__unpack(openResults, 1, openResults.n))
                register17 = register78
                register18 = register79
                register19 = register16.x
                register20 = register16.y
                register21 = register15.x
                register22 = register15.y
                register18 = register18(register19, register20, register21, register22)
                register19 = register14.y
                register18 = register18 - register19
                register18 = register18 + 120
                register17 = register17(register18)
                register18 = entity
                register18 = register18.get_prop
                register19 = register1
                register20 = "m_flPoseParameter"
                register21 = 11
                register18 = register18(register19, register20, register21)
                register19 = register18 * 120
                register18 = register19 - 60
                register19 = register78
                register20 = register17 + register18
                register19 = register19(register20)
                register20 = math
                register20 = register20.abs
                register21 = register18
                register20 = register20(register21)
                register20 = register20 / 60
                register21 = register89
                register22 = register20
                results3 = __pack(register21(register22))
                register21 = results3[1]
                register22 = results3[2]
                register23 = results3[3]
                register24 = register90
                register25 = register3[1]
                register26 = register3[2]
                register27 = register21
                register28 = register22
                register29 = register23
                register30 = 255
                register31 = register18 / 60
                register24(register25, register26, register27, register28, register29, register30, register31)
                register24 = renderer
                register24 = register24.circle_outline
                register25 = register3[1]
                register26 = register3[2]
                register27 = register21
                register28 = register22
                register29 = register23
                register30 = 255
                register31 = 18
                register32 = register17 * -1
                register32 = register32 - 15
                register33 = 0.2
                register34 = 4
                register24(register25, register26, register27, register28, register29, register30, register31, register32, register33, register34)
            end
            register14 = register76
            register15 = register73
            register15 = register15.s
            register16 = "Keybind indicator"
            register14 = register14(register15, register16)
            if register14 then
                register14 = {}
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Double tap"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "DT"
                    register17 = register60
                    register18 = register71
                    register18 = register18.dt
                    register18 = register18[1]
                    register17 = register17(register18)
                    if register17 then
                        register17 = register60
                        register18 = register71
                        register18 = register18.dt
                        register18 = register18[2]
                        register17 = register17(register18)
                    end
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Onshot Anti-Aim"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "OS"
                    register17 = register60
                    register18 = register71
                    register18 = register18.os
                    register18 = register18[1]
                    register17 = register17(register18)
                    if register17 then
                        register17 = register60
                        register18 = register71
                        register18 = register18.os
                        register18 = register18[2]
                        register17 = register17(register18)
                    end
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Force body aim"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "FB"
                    register17 = register60
                    register18 = register71
                    register18 = register18.forcebaim
                    register17 = register17(register18)
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Force safe point"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "SP"
                    register17 = register60
                    register18 = register71
                    register18 = register18.safepoint
                    register17 = register17(register18)
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Edge yaw"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "EY"
                    register17 = register60
                    register18 = register71
                    register18 = register18.edgeyaw
                    register17 = register17(register18)
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Freestanding"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "FS"
                    register17 = register76
                    register18 = register71
                    register18 = register18.freestand
                    register18 = register18[1]
                    register19 = "Default"
                    register17 = register17(register18, register19)
                    if register17 then
                        register17 = register60
                        register18 = register71
                        register18 = register18.freestand
                        register18 = register18[2]
                        register17 = register17(register18)
                    end
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.k
                register17 = "Quick peek"
                register15 = register15(register16, register17)
                if register15 then
                    register15 = #register14
                    register15 = register15 + 1
                    register16 = {}
                    register16.t = "QP"
                    register17 = register60
                    register18 = register71
                    register18 = register18.quickpeek
                    register18 = register18[1]
                    register17 = register17(register18)
                    if register17 then
                        register17 = register60
                        register18 = register71
                        register18 = register18.quickpeek
                        register18 = register18[2]
                        register17 = register17(register18)
                    end
                    register16.e = register17
                    register14[register15] = register16
                end
                register15 = register76
                register16 = register73
                register16 = register16.s
                register17 = "Status Indicator"
                register15 = register15(register16, register17)
                if not register15 then
                    register15 = 1
                    register16 = #register14
                    register17 = 1
                    if ((register17<=0 and register15 > register16) or (register17 <= 0 and register15 < register16)) then
                        register18 = register15
                        while true do
                            register19 = register57
                            register20 = register3[1]
                            register20 = register20 - 1
                            register21 = register3[2]
                            register21 = register21 + register13
                            register21 = register21 + 7
                            register22 = register18 * 8
                            register21 = register21 + register22
                            register22 = register14[register18]
                            register22 = register22.e
                            if register22 then
                                if not register4 then
                                    register22 = register8
                                else
                                    register22 = register4
                                end
                            else
                                register22 = register8
                            end
                            register23 = register14[register18]
                            register23 = register23.e
                            if not register23 then
                                register23 = register9
                            else
                                if not register5 then
                                    register23 = register9
                                else
                                    register23 = register5
                                end
                            end
                            register24 = register14[register18]
                            register24 = register24.e
                            if not register24 then
                                register24 = register10
                            else
                                if not register6 then
                                    register24 = register10
                                else
                                    register24 = register6
                                end
                            end
                            register25 = register14[register18]
                            register25 = register25.e
                            if register25 then
                                if not register7 then
                                    register25 = register11 * 0.75
                                else
                                    register25 = register7
                                end
                            else
                                register25 = register11 * 0.75
                            end
                            register26 = "c-"
                            register27 = 0
                            register28 = register14[register18]
                            register28 = register28.t
                            register19(register20, register21, register22, register23, register24, register25, register26, register27, register28)
                            register15 = register15 + register17
                            if ((register17 > 0 and register15 <= register16) or (register17 <= 0 and register15 >= register16)) then
                                register18 = register15
                            else
                                break
                            end
                        end
                    end
                else
                    register15 = 1
                    register16 = #register14
                    register17 = 1
                    if ((register17<=0 and register15 > register16) or (register17 <= 0 and register15 < register16)) then
                        register18 = register15
                        while true do
                            register19 = register57
                            register20 = register3[1]
                            register20 = register20 - 30
                            register21 = register3[2]
                            register21 = register21 + register13
                            register21 = register21 + 10
                            register22 = register18 * 8
                            register21 = register21 + register22
                            register22 = register14[register18]
                            register22 = register22.e
                            if register22 then
                                if not register4 then
                                    register22 = register8
                                else
                                    register22 = register4
                                end
                            else
                                register22 = register8
                            end
                            register23 = register14[register18]
                            register23 = register23.e
                            if register23 then
                                if not register5 then
                                    register23 = register9
                                else
                                    register23 = register5
                                end
                            else
                                register23 = register9
                            end
                            register24 = register14[register18]
                            register24 = register24.e
                            if not register24 then
                                register24 = register10
                            else
                                if not register6 then
                                    register24 = register10
                                else
                                    register24 = register6
                                end
                            end
                            register25 = register14[register18]
                            register25 = register25.e
                            if not register25 then
                                register25 = register11 * 0.75
                            else
                                if not register7 then
                                    register25 = register11 * 0.75
                                else
                                    register25 = register7
                                end
                            end
                            register26 = "-"
                            register27 = 0
                            register28 = register14[register18]
                            register28 = register28.t
                            register19(register20, register21, register22, register23, register24, register25, register26, register27, register28)
                            register15 = register15 + register17
                            if ((register17 > 0 and register15 <= register16) or (register17 <= 0 and register15 >= register16)) then
                                register18 = register15
                            else
                                break
                            end
                        end
                    end
                end
            end
            return
        else
            return
        end
    end
    register115 = function(...)
        local register1, register2, register3, register4, register5, openResults, openBase, resultIndex
        register1 = register68
        register2 = register73
        register2 = register2.la
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Custom Legit AA"
        openResults = __pack(register3(register4, register5))
        openBase = 2
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.ml
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Manual AA"
        openResults = __pack(register3(register4, register5))
        openBase = 2
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.mr
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Manual AA"
        openResults = __pack(register3(register4, register5))
        openBase = 2
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.mf
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Manual AA"
        register3(register4, register5)
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.fs
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Freestanding"
        openResults = __pack(register3(register4, register5))
        openBase = 2
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.ey
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Edge yaw"
        openResults = __pack(register3(register4, register5))
        openBase = 2
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.k
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "Keybind indicator"
        register3(register4, register5)
        register1(register2, __unpack(openResults, 1, openResults.n))
        register1 = register68
        register2 = register73
        register2 = register2.clr
        register2 = register2[1]
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "AA indicator"
        register3 = register3(register4, register5)
        if not register3 then
            register3 = register76
            register4 = register73
            register4 = register4.s
            register5 = "Keybind indicator"
            register3 = register3(register4, register5)
            if not register3 then
                register3 = register76
                register4 = register73
                register4 = register4.s
                register5 = "Name indicator"
                register3 = register3(register4, register5)
            end
        end
        register1(register2, register3)
        register1 = register68
        register2 = register73
        register2 = register2.clr
        register2 = register2[2]
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "AA indicator"
        register3 = register3(register4, register5)
        if not register3 then
            register3 = register76
            register4 = register73
            register4 = register4.s
            register5 = "Keybind indicator"
            register3 = register3(register4, register5)
            if not register3 then
                register3 = register76
                register4 = register73
                register4 = register4.s
                register5 = "Name indicator"
                register3 = register3(register4, register5)
            end
        end
        register1(register2, register3)
        register1 = register68
        register2 = register73
        register2 = register2.clr2
        register2 = register2[1]
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "AA indicator"
        register3 = register3(register4, register5)
        if not register3 then
            register3 = register76
            register4 = register73
            register4 = register4.s
            register5 = "Keybind indicator"
            register3 = register3(register4, register5)
            if not register3 then
                register3 = register76
                register4 = register73
                register4 = register4.s
                register5 = "Name indicator"
                register3 = register3(register4, register5)
            end
        end
        register1(register2, register3)
        register1 = register68
        register2 = register73
        register2 = register2.clr2
        register2 = register2[2]
        register3 = register76
        register4 = register73
        register4 = register4.s
        register5 = "AA indicator"
        register3 = register3(register4, register5)
        if not register3 then
            register3 = register76
            register4 = register73
            register4 = register4.s
            register5 = "Keybind indicator"
            register3 = register3(register4, register5)
            if not register3 then
                register3 = register76
                register4 = register73
                register4 = register4.s
                register5 = "Name indicator"
                register3 = register3(register4, register5)
            end
        end
        register1(register2, register3)
        register1 = register72
        register2 = false
        register1(register2)
        return
    end
    register116 = false
    register117 = panorama
    register118 = "open"
    register117 = register117[register118]
    register117 = register117()
    register118 = function(...)
        local register1, register2, register3
        register1 = register116
        if register1 then
            register1 = client
            register1 = register1.log
            register2 = "[amgis corporations] sigma's prediction anti-aim lua loaded successfully!"
            register1(register2)
            register1 = client
            register1 = register1.log
            register2 = "[amgis corporations] sigma's prediction anti-aim lua loaded successfully!"
            register1(register2)
            register1 = client
            register1 = register1.log
            register2 = "[amgis corporations] sigma's prediction anti-aim lua loaded successfully!"
            register1(register2)
            register1 = client
            register1 = register1.log
            register2 = "[amgis corporations] sigma's prediction anti-aim lua loaded successfully!"
            register1(register2)
            register1 = register115
            register1()
            register1 = register67
            register2 = register73
            register2 = register2.s
            register3 = register115
            register1(register2, register3)
            register1 = register30
            register2 = "shutdown"
            register3 = register72
            register1(register2, register3)
            register1 = register30
            register2 = "paint"
            register3 = register114
            register1(register2, register3)
            register1 = register30
            register2 = "bullet_impact"
            register3 = register105
            register1(register2, register3)
            register1 = register30
            register2 = "player_hurt"
            register3 = register106
            register1(register2, register3)
            register1 = register30
            register2 = "setup_command"
            register3 = register104
            register1(register2, register3)
            register1 = register30
            register2 = "player_spawn"
            register3 = register107
            register1(register2, register3)
            register1 = register30
            register2 = "client_disconnect"
            register3 = register97
            register1(register2, register3)
            register1 = register30
            register2 = "cs_game_disconnected"
            register3 = register97
            register1(register2, register3)
            register1 = register30
            register2 = "game_newmap"
            register3 = register97
            register1(register2, register3)
            return
        else
            register1 = client
            register1 = register1.set_event_callback
            register2 = "paint_ui"
            register3 = function(...)
                local register1, register2, register3, register4, register5, register6
                register1 = renderer
                register1 = register1.indicator
                register2 = 255
                register3 = 0
                register4 = 0
                register5 = 255
                register6 = "[amgis corporations] prediction not whitelisted on this account - check console"
                register1(register2, register3, register4, register5, register6)
                return
            end
            register1(register2, register3)
            register1 = register117
            register1 = register1.MyPersonaAPI
            register1 = register1.GetXuid
            register1 = register1()
            steam = register1
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2, register3)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2, register3)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2, register3)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2, register3)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2, register3)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2, register3)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2)
            register1 = client
            register1 = register1.log
            register2 = "You are not whitelisted, send this steamid in the prediction chat for whitelist & tag a staff! -> "
            register3 = steam
            register2 = register2 .. register3
            register1(register2)
            return
        end
    end
    register119 = function(...)
        local register1, register2, register3, register4, register5, openResults, openBase, resultIndex
        register1 = rootRegister1
        register1 = register1.get
        register2 = string
        register2 = register2.format
        register3 = "https://gs.shav.it/check?auth=%s&id=%s"
        register4 = database
        register4 = register4.read
        register5 = "prediction_auth"
        register4 = register4(register5)
        if not register4 then
            register4 = ""
        end
        register5 = register117
        register5 = register5.MyPersonaAPI
        register5 = register5.GetXuid
        openResults = __pack(register5())
        openBase = 4
        register2 = register2(register3, register4, __unpack(openResults, 1, openResults.n))
        register3 = function(register1, register2, ...)
            local register3, register4, register5
            if not register1 then
                return
            else
                register3 = register2.status
                if register3==200 then
                    register3 = true
                    register116 = register3
                else
                    register3 = register2.status
                    if register3==201 then
                        register3 = true
                        register116 = register3
                    end
                end
                register3 = register2.status
                if register3==201 then
                    register3 = database
                    register3 = register3.write
                    register4 = "prediction_auth"
                    register5 = register2.body
                    register3(register4, register5)
                end
                register3 = register118
                register3()
                return
            end
        end
        register1(register2, register3)
        register1 = false
        return register1
    end
    register120 = register119
    register120()
    register120 = ui
    register120 = register120.reference
    register121 = "aa"
    register122 = "Anti-aimbot angles"
    register123 = "Fake yaw limit"
    register120 = register120(register121, register122, register123)
    register121 = {}
    register122 = client
    register122 = register122.screen_size
    openResults = __pack(register122())
    openBase = 121
    for resultIndex = 1, openResults.n do
        table.insert(register121, openResults[resultIndex])
    end
    register122 = {}
    register123 = 1
    register123 = register121[register123]
    register124 = 2
    register123 = register123 / register124
    register124 = 2
    register124 = register121[register124]
    register125 = 2
    register124 = register124 / register125
    table.insert(register122, register123)
    table.insert(register122, register124)
    register123 = function(...)
        local register1, register2, register3, register4, register5, register6, register7, register8, register9, register10
        register1 = renderer
        register1 = register1.text
        register2 = register121
        register2 = register2[1]
        register2 = register2 - 92
        register3 = 0
        register4 = 255
        register5 = 255
        register6 = 255
        register7 = 255
        register8 = nil
        register9 = 0
        register10 = "shoppy.gg/"
        register1(register2, register3, register4, register5, register6, register7, register8, register9, register10)
        register1 = renderer
        register1 = register1.text
        register2 = register121
        register2 = register2[1]
        register2 = register2 - 40
        register3 = 0
        register4 = 50
        register5 = 255
        register6 = 50
        register7 = 255
        register8 = nil
        register9 = 0
        register10 = "@amgis"
        register1(register2, register3, register4, register5, register6, register7, register8, register9, register10)
        return
    end
    register124 = client
    register124 = register124.set_event_callback
    register125 = "paint"
    register126 = register123
    register124(register125, register126)
    return
end)(...)