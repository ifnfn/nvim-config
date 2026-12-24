setlocal colorcolumn=120
let b:undo_ftplugin = get(b:, 'undo_ftplugin', '') . ' | setlocal colorcolumn<'
