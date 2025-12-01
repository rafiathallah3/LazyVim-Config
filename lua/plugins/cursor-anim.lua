return {
  "sphamba/smear-cursor.nvim",
  opts = {
    -- How fast the smear catches up to the cursor (0.0 to 1.0)
    stiffness = 0.8,

    -- How "bouncy" the tail is
    damping = 0.9,

    -- Make the trail slightly transparent
    cursor_color = "none",

    -- Match your WezTerm background (optional)
    transparent_background = true,
  },
}
