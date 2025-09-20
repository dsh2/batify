Batify
======

Batify is an udevrule-file triggering plug and critical battery level notifications using libnotify.

## Perks

* [x] **Minimal**: only one udevrule-file (using *libnotify*).
* [x] **Everywhere**: displays notifications on any current graphical session.

# Installation

## Requirements

Using libnotify, you might need to install a [notification server](https://wiki.archlinux.org/index.php/Desktop_notifications).

## Manually

```
$ sudo make install
```
# Notifications

| Description | Level |
|---|---|
| Battery level is between 10% and 19% | normal |
| Battery level is less or equal to 9% | critical |
| AC adapter plugged-in | low |
| AC adapter unplugged | low |
