use std::env;
use std::fs;
use std::io;
use serde::Deserialize;

#[derive(Debug, Deserialize)]
struct Segment {
    start: f64,
    end: f64,
    text: String,
}

#[derive(Debug, Deserialize)]
struct Transcription {
    segments: Vec<Segment>,
}

fn format_time(time: f64) -> String {
    let hours = (time / 3600.0).floor();
    let minutes = ((time % 3600.0) / 60.0).floor();
    let seconds = (time % 60.0).floor();
    let milliseconds = ((time.fract() * 1000.0).round());
    format!("{:02}:{:02}:{:02},{:03}", hours, minutes, seconds, milliseconds)
}

fn main() -> io::Result<()> {
    let args: Vec<String> = env::args().collect();
    if args.len() != 2 {
        eprintln!("Usage: {} <path-to-meta.json>", args[0]);
        std::process::exit(1);
    }

    let file_path = &args[1];
    let content = fs::read_to_string(file_path)?;

    let transcription: Transcription = serde_json::from_str(&content)
        .expect("Failed to parse JSON");

    for (i, segment) in transcription.segments.iter().enumerate() {
        println!("{}", i + 1);
        println!("{} --> {}", format_time(segment.start), format_time(segment.end));
        println!("{}", segment.text.trim());
        println!();
    }

    Ok(())
}
