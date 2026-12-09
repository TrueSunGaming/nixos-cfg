hl.config({
    animations = {
        enabled = true
    }
})

hl.curve("rubber", { type = "spring", mass = 1, stiffness = 378.248, dampening = 36.952 }) -- 90% @ 0.2s, 95% ratio

hl.animation({ leaf = "global",     enabled = true, speed = 1, spring = "rubber" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1, spring = "rubber", style = "slide" })
hl.animation({ leaf = "windows",    enabled = true, speed = 1, spring = "rubber", style = "slide" })