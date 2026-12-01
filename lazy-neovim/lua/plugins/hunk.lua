-- jj's diff editor (`jj split`, `jj squash -i`, `jj diffedit`); wired up in jj/config.toml.
return {
  {
    "julienvincent/hunk.nvim",
    cmd = { "HunkDiffView", "HunkDiffEditor" },
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {},
  },
}
