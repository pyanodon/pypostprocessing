---Define pipe connection pipe pictures by coping from an existing entity in the base mod.
---@param pictures string
---@param shift_north Vector?
---@param shift_south Vector?
---@param shift_west Vector?
---@param shift_east Vector?
---@param replacements {north:data.Sprite?,east:data.Sprite?,south:data.Sprite?,west:data.Sprite?}?
---@return data.Sprite4Way
py.pipe_pictures = function(pictures, shift_north, shift_south, shift_west, shift_east, replacements)
    local new_pictures = {
        north = shift_north and
            {
                filename = "__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-N.png",
                priority = "extra-high",
                width = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-N").width,
                height = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-N").height,
                shift = shift_north,
                scale = 0.5,
            } or py.empty_image(),
        south = shift_south and
            {
                filename = "__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-S.png",
                priority = "extra-high",
                width = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-S").width,
                height = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-S").height,
                shift = shift_south,
                scale = 0.5,
            } or py.empty_image(),
        west = shift_west and
            {
                filename = "__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-W.png",
                priority = "extra-high",
                width = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-W").width,
                height = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-W").height,
                shift = shift_west,
                scale = 0.5,
            } or py.empty_image(),
        east = shift_east and
            {
                filename = "__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-E.png",
                priority = "extra-high",
                width = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-E").width,
                height = require("__base__/graphics/entity/" .. pictures .. "/" .. pictures .. "-pipe-E").height,
                shift = shift_east,
                scale = 0.5,
            } or py.empty_image(),
    } --[[@as data.Sprite4Way]]
    for direction, image in pairs(replacements or {}) do
        if new_pictures[direction].filename ~= "__core__/graphics/empty.png" then
            new_pictures[direction].filename = image.filename
            new_pictures[direction].width = image.width
            new_pictures[direction].height = image.height
            new_pictures[direction].size = image.size
            new_pictures[direction].priority = image.priority or new_pictures[direction].priority
            new_pictures[direction].scale = 1 or new_pictures[direction].scale
        end
    end
    return new_pictures
end

---Define pipe connection pipe covers, not all entities use these.
---Example: https://github.com/pyanodon/pybugreports/issues/472
---@param n boolean?
---@param s boolean?
---@param w boolean?
---@param e boolean?
---@return data.Sprite4Way
py.pipe_covers = function(n, s, w, e)
    if (n == nil and s == nil and w == nil and e == nil) then
        n, s, e, w = true, true, true, true
    end

    return {
        north = n and {
            layers = {
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-north.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                },
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-north-shadow.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                    draw_as_shadow = true,
                },
            },
        } or py.empty_image(),
        east = e and {
            layers = {
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-east.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                },
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-east-shadow.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                    draw_as_shadow = true,
                },
            },
        } or py.empty_image(),
        south = s and {
            layers = {
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-south.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                },
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-south-shadow.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                    draw_as_shadow = true,
                },
            },
        } or py.empty_image(),
        west = w and {
            layers = {
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-west.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                },
                {
                    filename = "__base__/graphics/entity/pipe-covers/pipe-cover-west-shadow.png",
                    priority = "extra-high",
                    width = 128,
                    height = 128,
                    scale = 0.5,
                    draw_as_shadow = true,
                },
            },
        } or py.empty_image(),
    }
end

---Define nice looking pipe pictures based on the space age electromagnetic plant.
---These do not come with pipe covers! However there is a frozen variant.
---See seaweed-crop.lua in alien life for an example implementation.
---@return data.Sprite4Way
py.sexy_pipe_pictures = function()
    local function by_direction(pipe_direction)
        return {
            layers = {
                util.sprite_load("__pypostprocessing__/graphics/pipe-connections/pipe-" .. pipe_direction,
                    ---@diagnostic disable-next-line: generic-constraint-mismatch
                    {
                        scale = 0.5,
                    }
                ),
                util.sprite_load("__pypostprocessing__/graphics/pipe-connections/pipe-shadow-" .. pipe_direction,
                    ---@diagnostic disable-next-line: generic-constraint-mismatch
                    {
                        scale = 0.5,
                        draw_as_shadow = true,
                    }
                ),
            },
        }
    end

    return {
        north = by_direction("north"),
        east = by_direction("east"),
        south = by_direction("south"),
        west = by_direction("west"),
    }
end

---Define nice looking pipe frozen pictures based on the space age electromagnetic plant.
---@return data.Sprite4Way
py.sexy_pipe_pictures_frozen = function()
    local function by_direction(pipe_direction)
        return {
            layers = {
                util.sprite_load("__pypostprocessing__/graphics/pipe-connections/pipe-" .. pipe_direction .. "-frozen",
                    ---@diagnostic disable-next-line: generic-constraint-mismatch
                    {
                        scale = 0.5,
                    }
                ),
            },
        }
    end

    return {
        north = by_direction("north"),
        east = by_direction("east"),
        south = by_direction("south"),
        west = by_direction("west"),
    }
end
