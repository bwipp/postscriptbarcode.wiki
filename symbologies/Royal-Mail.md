### Royal Mail 4 State Customer Code

The **Royal Mail 4 State Customer Code** is a barcode symbology used by Royal Mail to encode the postcode and delivery point identifier on letter mail.

Also known as: RM4SCC, CBC, BPO 4 State Code.

Uses:

* UK business mail sorted by postcode and delivery point, now largely replaced by [Mailmark](Mailmark).

Standards: BS 14500.

#### Data and Options

* The data may contain any of the following characters from the postcode and DPID:
  * Capital letters A-Z
  * Digits 0-9
* The mandatory check character is calculated automatically, unless **validatecheck** is given.
* The **validatecheck** option takes the last character of the data to be the check character and refuses the data if it is wrong.
* The **includecheckintext** option makes the check character appear in the human readable text.

#### Examples

A postcode and delivery point identifier:

```
Data:    LE28HS9Z
Options: includetext
Encoder: royalmail
```

![](images/rm4scc-1.svg)
