# Notice

I've added a shell script, kind of barebones for the moment but gets the job done.

Required packages:
```
rsync
```

## Description

I'm looking to develop a seris of bash scripts to help with my day-to-day operations with FIIO's Snowsky Echo Mini.
At the moment of writing this I have some tools in the makig but my lack of bash scripting experience and my stubborness to do it without AI **AND** while using Vi/Vim is making the progess kind of long. For that matter I will leave in this README some way I've found to make using the Snowsky a little easier on Linux.

Current Software version of my Snowsky: **v3.2.0**

### Copying files

I've noticed that the Snowsky, at least on the the latest version at the moment of writing this file (21 March 2026), displays the files in the **File Browser** in the order they have been uploaded. This wouldn't necessarily be a problem for most users but I use my Snowsky to listen to AudioBooks and for that matter I have to split the book into smaller sections because this thing doesn't remember where you left off; pair that with the absolute pain it is to rewind/fast-forward results in a not so pleasurable experience.

How I split the AudioBooks I will cover in the next subtitle. To actually have the files displayed in their actual title order I use rsync, which copyies the files alphabetically and sequentially to my SD card.

```bash
rsync <source> <destination>
```

You can also pass the `--verbose` flag to see the progress/what the order the files are transfered.

**! Using this method will crash the device if the software version is lower than v3.2.0**, the crash happens when opening the _Media Library_ menu and going to the _All Songs_ section.
To install the latest software go [here](https://forum.fiio.com/note/showNoteContent.do?id=202501210934383987154&tid=17).

**Warning**: Update at your own risk, I'm not liable in case you brick your device!

### Splitting Audiobooks

Initially I thought about dealing with the lackluster menu but I gave up soon after and I started to look online for a solution, maybe some workaround. Sadly there didn't seem to be any other choice than to split the AudioBook.
[r4wne3's comment](https://www.reddit.com/r/snowsky/comments/1kk3k8i/is_the_echo_mini_a_good_choice_for_audiobooks/) on this Reddit thread provided a pretty good solution to split the AudioBook into segments, which can then be copied to the SD card or the device's internal memory using the first method and keeping the book in order for you to enjoy.

```bash
ffmpeg -i <file_name> mp3 -f segment -segment_time <section_length> -c copy Part_%03d.mp3
```

This will split the AudioBook into <segment_length> segments, in seconds.

### Editing metadata

I like having my stuff labeled, I usually use [Puddletag](https://docs.puddletag.net/) to do it but there are other alternatives. 
For tagging music my go-to has been [MusicBrainz Picard](https://picard.musicbrainz.org/).

Both are available on Linux, either as flatpaks or native packets (depending on your distribution).
