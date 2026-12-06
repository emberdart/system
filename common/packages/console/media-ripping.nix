let
    # pkgsUnstable = import <unstable> {};
in pkgs:
with pkgs; [
    ffmpeg
    get_iplayer
    lame # for my phone
    # python314Packages.internetarchive # ia binary # unneeded much, also breaks in pytest_mock
    # tvheadend # ffmpeg too old - unmaintained now - https://github.com/NixOS/nixpkgs/pull/332259
    # pkgsUnstable.yt-dlp # not in musl # can't download rusty today
]