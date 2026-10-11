### Two-Track Pharmacode

**Two-Track Pharmacode** is a binary barcode symbology used by the pharmaceutical industry.

Also known as: Two-track Pharmaceutical Binary Code, Two-track Laetus Code.

Uses:

* Checking the printed packaging materials of pharmaceuticals on packaging lines, rather than identifying an item in trade.

Variants:

* [Pharmacode](Pharmacode) is the one-track form.

#### Data and Options

* The data field must contain a number between `4` and `64570080` inclusive.
* The **height** option specifies the height of each of the two tracks in inches, so a full-height bar is twice as tall. The default is 4mm (`height=0.1575`).

#### Examples

A basic symbol:

```
Data:    117480
Options:
Encoder: pharmacode2
```

![](images/pharmacode2-1.svg)
