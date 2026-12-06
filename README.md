# no_rf

The GSM bench without RF: what stands for the radio between the emulated Calypso
(qosmocon: the ARM in QEMU, dspcon: the C54x DSP) and the network (operator).

- **the bridge** (`pont/pont_dsp.py`, `pont/pont.py`): osmo-bts-trx (TRXC/TRXD, udp 5700-5702)
  <-> the DSP's BSP (udp 6702), or the gr-gsm layer 1 (`--grgsm`). A5 ciphering in the bridge.
- **the air** (`pont/air.py`): the air between two Calypso instances, instead of the bridge.
- **the voice port** (`pont/vsp_audio.py`): calypso_pcm_ul/_dl <-> PulseAudio.

Inspired by **fake_trx** by fixeria (Vadim Yanitskiy), osmocom-bb `src/target/trx_toolkit`.

## Commands

    make install          # no_rf and norf in /usr/local/bin
    no_rf                 # the bridge, in the background (log /tmp/no_rf/pont.log)
    no_rf air             # the air instead (AIR=1 does the same)
    no_rf --status | --stop
    norf -n pont          # the command norf would run

## Packages (.deb, Ubuntu 24.04)

No `no_rf` package of the bench yet (`osmo-operator/packaging/build-debs.sh pont` builds it,
into `/opt/GSM/no_rf/pont`; not published). The old `pont` package
(https://github.com/bbaranoff/osmo-operator/releases/download/debs-banc/pont_0.1%2Bgit20261121.ec35446_all.deb)
predates the split: it installs into `/opt/GSM/osmo-operator/pont`, do not use it with this repository.

Osmocom's package, the original this bridge comes from: `osmocom-bb-trx-toolkit` (fake_trx, trx_sniff...),
https://downloads.osmocom.org/packages/osmocom:/latest/xUbuntu_24.04/amd64/osmocom-bb-trx-toolkit_0.2.0_amd64.deb
(apt source: see the operator README). It links osmo-bts-trx to trxcon, not to the emulated Calypso.

The network is started by `operator`, the phone by hand: `dspcon`, `qosmocon`, `mobile`.
Both network and bridge: `op_norf` (operator repository).

Taken out of osmo-operator (`pont/`, history kept by `git subtree split`) on 2026-12-06.
See `pont/README.md` for the inside.
