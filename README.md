## How to compile FFMPEG
> **Note**: A compilation of FFMPEG will be triggered on every push to a branch matching the following pattern : release/genetec/*

1. Add the official FFmpeg repository to your remotes : 
```bash
  git remote add upstream https://github.com/ffmpeg/ffmpeg
```

2. Fetch the upstream into your repo :
```bash
  git fetch upstream
```

Checkout the tag/version you want to build :
```bash 
  git checkout n<version> # (Ex: n8.0.1)
```

3. Create a branch for the Genetec fork of that version :
```bash
  git switch -c release/genetec/<version>
```

4. Apply the following patches from this repo:
  - **TODO: To be determined by the AvCodec team**

5. Add the pipeline folder from `main` **(maybe this should be done as a patch as well TODO : TBD)** :
```bash
  git checkout origin/main -- .azuredevops
```

6. If necessary, stage and commit any other required changes

7. Push the branch to this repository :
```bash
  git push --set-upstream origin release/genetec/<version>
```

8. The push will trigger a compilation pipeline that can be found [here](https://dev.azure.com/GenetecCentral/InnerSource/_build?pipelineNameFilter=Video.Ffmpeg)

9. Once the compilation pipeline completes, the x64 and x86 FFMPEG binaries will have been uploaded to the CommonFeed of the organisation :
  - [ffmpeg-x64](https://dev.azure.com/GenetecCentral/InnerSource/_artifacts/feed/CommonFeed/UPack/ffmpeg-x64/overview/8.0.0-testparallel-0)
  - [ffmpeg-x86](https://dev.azure.com/GenetecCentral/InnerSource/_artifacts/feed/CommonFeed/UPack/ffmpeg-x86/overview/8.0.0-testparallel-0)

10. If you want to generate new nuget packages for AvCodec.Native and AvCodec, follow the instructions in the [README of the Genetec.AvCodec](https://dev.azure.com/GenetecCentral/InnerSource/_git/Genetec.AvCodec.Generator)


FFmpeg README
=============

FFmpeg is a collection of libraries and tools to process multimedia content
such as audio, video, subtitles and related metadata.

## Libraries

* `libavcodec` provides implementation of a wider range of codecs.
* `libavformat` implements streaming protocols, container formats and basic I/O access.
* `libavutil` includes hashers, decompressors and miscellaneous utility functions.
* `libavfilter` provides a mean to alter decoded Audio and Video through chain of filters.
* `libavdevice` provides an abstraction to access capture and playback devices.
* `libswresample` implements audio mixing and resampling routines.
* `libswscale` implements color conversion and scaling routines.

## Tools

* [ffmpeg](https://ffmpeg.org/ffmpeg.html) is a command line toolbox to
  manipulate, convert and stream multimedia content.
* [ffplay](https://ffmpeg.org/ffplay.html) is a minimalistic multimedia player.
* [ffprobe](https://ffmpeg.org/ffprobe.html) is a simple analysis tool to inspect
  multimedia content.
* Additional small tools such as `aviocat`, `ismindex` and `qt-faststart`.

## Documentation

The offline documentation is available in the **doc/** directory.

The online documentation is available in the main [website](https://ffmpeg.org)
and in the [wiki](https://trac.ffmpeg.org).

### Examples

Coding examples are available in the **doc/examples** directory.

## License

FFmpeg codebase is mainly LGPL-licensed with optional components licensed under
GPL. Please refer to the LICENSE file for detailed information.

## Contributing

Patches should be submitted to the ffmpeg-devel mailing list using
`git format-patch` or `git send-email`. Github pull requests should be
avoided because they are not part of our review process and will be ignored.
