pkgs:
with pkgs; [
    sane-airscan
    sane-backends
    # sane-frontends # failed to produce output path for output 'out'
    tesseract # ocr
]