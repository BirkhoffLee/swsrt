# swsrt

An utility to convert Superwhisper transcription result JSON into .SRT subtitles.

## Usage

This project uses [Nix Flakes](https://nix.dev/concepts/flakes) for reproducible development and building.

### Building and Running

You can run the program directly without explicitly building first using `nix run`:

```bash
nix run github:BirkhoffLee/swsrt -- <path-to-meta.json> > output.srt
```

Otherwise, to manually build the `swsrt` program:

```bash
git clone https://github.com/BirkhoffLee/swsrt
cd swsrt
nix build
```

This will build the executable and create a symlink to it in `./result/bin/swsrt`.

To run the program with your `meta.json` file, use:

```bash
./result/bin/swsrt <path-to-meta.json>
```

The program will output the generated `.SRT` content directly to stdout. You can redirect this output to a file:

```bash
./result/bin/swsrt <path-to-meta.json> > output.srt
```

### Development Environment

To enter a development shell with `cargo`, `rustc`, and `rust-analyzer` available, run:

```bash
nix develop github:BirkhoffLee/swsrt
```

Inside the development shell, you can use standard Cargo commands like `cargo build` and `cargo run`.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
