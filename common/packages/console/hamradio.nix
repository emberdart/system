pkgs:
with pkgs; [
    ax25-apps
    # ax25-tools # hdrvcomm.h:39:10: fatal error: linux/hdlcdrv.h: No such file or directory
    # cqrlog # unmaintained?
    hamlib
    minimodem
    multimon-ng
]
