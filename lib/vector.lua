---@class Pyvector 3d vector
---@field x number
---@field y number
---@field z number
---@field cross fun(self, v: Pyvector|MapPosition): Pyvector -- cross product
---@field dot fun(self, v: Pyvector|MapPosition): number -- dot product
---@field mag fun(self): number -- get the magnitude of a vector
---@field mag2 fun(self): number -- get the magnitude square of a vector, skips square root
---@field normalized fun(self): Pyvector -- normalize the vector
---@field rotate fun(self, angle: number): Pyvector -- rotate the vector around the z axis (angle in radians)
---@field is_vector fun(self): boolean
---@field new fun(x: {x: number, y: number, z: number} | MapPosition | number?, y: number?, z: number?): Pyvector -- create new vector from table or 3 numbers
---@operator add(Pyvector): Pyvector
---@operator add(MapPosition): Pyvector
---@operator sub(Pyvector): Pyvector
---@operator sub(MapPosition): Pyvector
---@operator mul(Pyvector): Pyvector
---@operator mul(MapPosition): Pyvector
---@operator div(Pyvector): Pyvector
---@operator div(MapPosition): Pyvector
---@operator unm: Pyvector
py.vector = {
    __add = function(self, v)
        return py.vector.new(self.x + v.x, self.y + v.y, self.z + (v.z or 0))
    end,

    __sub = function(self, v)
        return py.vector.new(self.x - v.x, self.y - v.y, self.z - (v.z or 0))
    end,

    __mul = function(self, v)
        if type(self) == "number" then self = py.vector.new(self, self, self) end
        if type(v) == "number" then v = py.vector.new(v, v, v) end
        return py.vector.new(self.x * v.x, self.y * v.y, self.z * (v.z or 0))
    end,

    __div = function(self, v)
        if type(self) == "number" then self = py.vector.new(self, self, self) end
        if type(v) == "number" then v = py.vector.new(v, v, v) end
        return py.vector.new(self.x / v.x, self.y / v.y, self.z / (v.z or 0))
    end,

    __unm = function(self)
        return py.vector.new(self.x * -1, self.y * -1, self.z * -1)
    end,

    __tostring = function(self)
        return string.format("(%f, %f, %f)", self.x, self.y, self.z)
    end,

    __index = {
        ---@return Pyvector
        new = function(x, y, z)
            if type(x) == "table" then
                x.x = x.x or 0
                x.y = x.y or 0
                x.z = x.z or 0
                return setmetatable(x, py.vector)
            end
            return setmetatable({x = x or 0, y = y or 0, z = z or 0}, py.vector)
        end,

        ---@return boolean
        is_vector = function(self)
            return getmetatable(self) == py.vector
        end,

        ---@param v Pyvector
        ---@return Pyvector
        dot = function(self, v)
            return self.x * v.x + self.y * v.y + self.z * (v.z or 0)
        end,

        ---@param v Pyvector
        ---@return Pyvector
        cross = function(self, v)
            local out = {}
            local a, b, c = self.x, self.y, self.z
            out.x = b * (v.z or 0) - c * v.y
            out.y = c * v.x - a * (v.z or 0)
            out.z = a * v.y - b * v.x
            return py.vector.new(out)
        end,

        ---@return number
        mag = function(self)
            return math.sqrt(self.x ^ 2 + self.y ^ 2 + self.z ^ 2)
        end,

        ---@return number
        mag2 = function(self)
            return self.x ^ 2 + self.y ^ 2 + self.z ^ 2
        end,

        ---@return Pyvector
        normalized = function(self)
            local mag = self:mag()
            return py.vector.new(self.x / mag, self.y / mag, self.z / mag)
        end,

        ---@param angle number
        ---@return Pyvector
        rotate = function(self, angle)
            return py.vector.new(self.x * math.cos(angle) - self.y * math.sin(angle), self.x * math.sin(angle) + self.y * math.cos(angle), self.z)
        end,
    },
}

setmetatable(py.vector, py.vector)
script.register_metatable("Pyvector_metatable", py.vector)
