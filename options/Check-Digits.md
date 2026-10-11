## Check Digits

### includecheck

Generate check digit(s) for symbologies where the use of check digits is optional.

#### Example

Calculate the optional check characters of this Code 93 symbol:

```
Data:    CHECK ME OUT
Options: includecheck
Encoder: code93
```

![](images/optincludecheck.svg)

### validatecheck

Verify the check digit(s) provided as the final characters of the data, for symbologies whose check digits are optional or are otherwise calculated automatically.

#### Notes

* The data is refused if the check digits are wrong. Otherwise the symbol is the same as the one generated from the data without them, using **includecheck** where the check digits are optional.
* The reference page for each symbology gives how many check characters it takes.

#### Example

Verify the check character of this Code 39 symbol:

```
Data:    CODE39W
Options: validatecheck
Encoder: code39
```

![](images/optvalidatecheck.svg)

### includecheckintext

Show the calculated check digit in the human readable text.

#### Notes

* For barcode symbologies where the check digit is not mandatory, this option must be used in combination with **includecheck**.
* If any part of the checksum does not have a printable representation then that part is not displayed.

#### Example

Display the check digit of this Royal Mail barcode:

```
Data:    LE28HS9Z
Options: includetext includecheckintext
Encoder: royalmail
```

![](images/optincludecheckintext.svg)

