### USPS FIM Symbols

The **symbol** encoder generates the USPS Facing Identification Marks.

Uses:

* Facing identification marks on US business reply and courtesy reply mail.

Standards: USPS Publication 25.

#### Data and Options

* The data field accepts one of the following values:
  * `fima` - FIM-A
  * `fimb` - FIM-B
  * `fimc` - FIM-C
  * `fimd` - FIM-D
  * `fime` - FIM-E

#### Examples

A USPS FIM A symbol:

```
Data:    fima
Options: 
Encoder: symbol
```

![](images/fima-1.svg)

A USPS FIM B symbol:

```
Data:    fimb
Options: 
Encoder: symbol
```

![](images/fimb-1.svg)

A USPS FIM C symbol:

```
Data:    fimc
Options: 
Encoder: symbol
```

![](images/fimc-1.svg)

A USPS FIM D symbol:

```
Data:    fimd
Options: 
Encoder: symbol
```

![](images/fimd-1.svg)
