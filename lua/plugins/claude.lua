-- Loads augment.vim (Augment Code completions and chat) at startup
return {
  "augmentcode/augment.vim",
  lazy = false, -- load on startup
  init = function()
    -- Project roots for Augment to index, e.g. "~/workshop/released/glipy".
    -- Files in these folders are synced to Augment's servers.
    vim.g.augment_workspace_folders = {}
  end,
}
