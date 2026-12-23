return function(ctx)
  ctx.hl.monitor({
    output = "eDP-1",
    mode = "1920x1200@60",
    position = "0x0",
    scale = 1.25,
  })
  ctx.hl.monitor({
    output = "DP-3",
    mode = "5120x2160@59.985",
    position = "-939x-1441",
    scale = 1.50,
  })
end
