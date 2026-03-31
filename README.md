## How to compile FFMPEG
> **Note**: A compilation of FFMPEG will be triggered on every push to a branch matching the following pattern : release/genetec/*

# 1. Add the official FFmpeg repository to your remotes : 
```bash
  git remote add upstream https://github.com/ffmpeg/ffmpeg
```

# 2. Fetch the upstream into your repo :
```bash
  git fetch upstream
```

### You should be on the master branch right now, if not checkout master  :
```bash 
  git status
```
```bash 
  git checkout master
```

# 3. Create a branch for the Genetec fork of that version :
```bash
  git switch -c user/<your-user>/release/genetec/<version>
```

# 4. *new way might fail* Rebase towards desired new version

```bash
  git rebase upstream/release/<version>
```

##resolve if there are conflicts and push changes


### _old way of doing_

```
~~IGNORE~~
~~Apply the following patches from this repo:~~
  * [533aeaf3b4cdbf1c56a3e0f2307647d313030769](https://dev.azure.com/GenetecCentral/InnerSource/_git/Genetec.Video.Ffmpeg/commit/533aeaf3b4cdbf1c56a3e0f2307647d313030769) -- originally commit `328afe6508857ebe84dbb72b0afe9796be381022` from https://github.com/undelimited/ffmpeg-ha/commits/001-avabort
  * [213508c34878fb66df1ab699b161e426c4aa83d4](https://dev.azure.com/GenetecCentral/InnerSource/_git/Genetec.Video.Ffmpeg/commit/213508c34878fb66df1ab699b161e426c4aa83d4) -- originally commit `b267b0995e1ef81cc038d07bf2c5a2c45317b0c4` from https://github.com/undelimited/ffmpeg-ha/commits/001-avabort
  * [1f9a052b5a543c0a96463ca6fbc4c2f6bc696fdd](https://dev.azure.com/GenetecCentral/InnerSource/_git/Genetec.Video.Ffmpeg/commit/1f9a052b5a543c0a96463ca6fbc4c2f6bc696fdd) -- in the waitlist to be merged in FFmpeg `main`.
  * [d4f06bb4c2a01fba256ff1deb8a9359e8277a787](https://dev.azure.com/GenetecCentral/InnerSource/_git/Genetec.Video.Ffmpeg/commit/d4f06bb4c2a01fba256ff1deb8a9359e8277a787) -- Fix avassert.h compilation porblem and add sourcelink.json.

#```bash
  git cherry-pick 533aeaf3b4cdbf1c56a3e0f2307647d313030769
#```
#```bash
  git cherry-pick 213508c34878fb66df1ab699b161e426c4aa83d4
#```
#```bash
  git cherry-pick 1f9a052b5a543c0a96463ca6fbc4c2f6bc696fdd
#```
#```bash
  git cherry-pick d4f06bb4c2a01fba256ff1deb8a9359e8277a787
#```

IGNORE~~
```
## 4.1 Update sourcelink.json with the commit version of the ffmepg branch. 
  ###To get the commit version:
```bash 
  git rev-parse n<version> # (Ex: n8.0.1)
```
  ###Replace the commit version in sourcelink.json:
```bash
  {
    "documents": {
      "/c/git/Genetec.Video.Ffmpeg/*": "https://raw.githubusercontent.com/FFmpeg/FFmpeg/<commitId>/*"
    }
  }
```

# 5. If necessary, stage and commit any other required changes

# 6. Push the branch to this repository  and merge:
```bash
  git push --set-upstream origin user/<your-user>/release/genetec/<version>
```

# 7. Create a release branch from the Azure DevOps UI under _Repos_ > _Create Release Branch_. (See https://genetec.atlassian.net/wiki/spaces/GDevOps/pages/1002045802/Create+Release+Branch for justification)

    8.1 Select this repo, _master_ as the source branch, the latest commit and enter _release/genetec/<version>_ for the target branch name

    8.2 Click on _Create Branch_ and wait a few minutes for the branch to be created

# 8. The merge will trigger a compilation pipeline that can be found [here](https://dev.azure.com/GenetecCentral/InnerSource/_build?pipelineNameFilter=Video.Ffmpeg)

# 9. Once the compilation pipeline completes, the x64 and x86 FFMPEG binaries will have been uploaded to the CommonFeed of the organisation :
  - [ffmpeg-x64](https://dev.azure.com/GenetecCentral/InnerSource/_artifacts/feed/CommonFeed/UPack/ffmpeg-x64/overview/8.0.0-testparallel-0)
  - [ffmpeg-x86](https://dev.azure.com/GenetecCentral/InnerSource/_artifacts/feed/CommonFeed/UPack/ffmpeg-x86/overview/8.0.0-testparallel-0)

# 10. If you want to generate new nuget packages for AvCodec.Native and AvCodec, follow the instructions in the [README of the Genetec.AvCodec](https://dev.azure.com/GenetecCentral/InnerSource/_git/Genetec.AvCodec.Generator)


FFmpeg README
=============

FFmpeg is a collection of libraries and tools to process multimedia content
such as audio, video, subtitles and related metadata.

## Libraries

* `libavcodec` provides implementation of a wider range of codecs.
* `libavformat` implements streaming protocols, container formats and basic I/O access.
* `libavutil` includes hashers, decompressors and miscellaneous utility functions.
* `libavfilter` provides means to alter decoded audio and video through a directed graph of connected filters.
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
