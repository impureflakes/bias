#!/bin/sh
umbriel config set effects.in_capture false
trap 'umbriel config unset effects.in_capture' EXIT
noctalia msg screenshot-region --freeze-screen --save-to-file --copy-to-clipboard --no-annotate
sleep 1
