package blueprint

import (
    "path"
    "tool/file"
    "encoding/yaml"
)

dir_render_out: string @tag(out)

command: render: {
    outFiles: [for _, f in files {
        file.Create & {
            filename: path.Join([dir_render_out, f.name])
            contents: yaml.Marshal(f.contents)
        }
    }]
}