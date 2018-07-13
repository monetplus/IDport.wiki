# Aktivace instance metody PASSWORD
Metoda PASSWORD je jednoinstanční, při aktivaci nové instance se stávající aktivní instance deaktivuje.

Aktivace probíhá ve 4 krocích:
1. [Aktivace metody PASSWORD](https://github.com/monetplus/IDport/wiki/PASSWORD---aktivace#aktivace-metody-password) **`IAPI/activateMethod`**
2. [Inicializace instance](https://github.com/monetplus/IDport/wiki/PASSWORD---aktivace#inicializace-instance) **`IAPI/initiateInstance`**
3. [Aktivace instance](https://github.com/monetplus/IDport/wiki/PASSWORD---aktivace#aktivace-instance) **`IAPI/activateInstance`**

V případě reaktivace instance pro již aktivní metodu je flow:
1. [Získání soli](https://github.com/monetplus/IDport/wiki/PASSWORD---aktivace/#z%C3%ADsk%C3%A1n%C3%AD-soli) **`IAPI/methodParams`**
2. [Inicializace instance](https://github.com/monetplus/IDport/wiki/PASSWORD---aktivace#inicializace-instance) **`IAPI/initiateInstance`**
3. [Aktivace instance](https://github.com/monetplus/IDport/wiki/PASSWORD---aktivace#aktivace-instance) **`IAPI/activateInstance`**

### Použité globální parametry:
| Parametr | Popis | Hodnota/<Příklad> |
|---|---|---|
| `.tenant` | označení organizace | <Monet+> |
| `.muid` | identifikátor uživatele | <cg2t1> |
| `.methodType` | typ metody | "PASSWORD" |

## Aktivace metody PASSWORD
* nejprve je nutné aktivovat metodu PASSWORD
* specifické parametry:
  * IN: `.methodSpecific.algType` - typ algoritmu pro výpočet hashe hesla a ověření transakace
  * OUT: `.data.methodSpecific.salt` - sůl pro výpočet hashe hesla (při algType = 2)
* algType = 2
  * hash hesla = sha256(salt||password)
  * kód pro ověření transakce = sha256(sha256(salt||password)||nonce)
* volání endpointu:

**`IAPI/activateMethod`**
```
IN     .tenant, .muid, .methodType
       .methodSpecific.algType=2
OUT    .data.methodSpecific.salt
```

## Získání soli
* získání soli při již aktivované metodě
* volání endpointu:

**`IAPI/methodParams`**
```
IN:     .tenant, .muid, .methodType
OUT:    .data.methodSpecific.salt
```

## Inicializace instance
* vytvoření instance ve stavu INITIATED a uložení hashe hesla
* specifické parametry:
  * IN: `.methodSpecific.value` - base64 kódovaný hash hesla (dle typu algoritmu)
  * OUT: `.data.instanceInfo.instanceId` - identifikátor založené instance
* volání endpointu:

**`IAPI/initiateInstance`**
```
IN      .tenant, .muid, .methodType
        .methodSpecific.value
OUT     .data.instanceInfo.instanceId
```

## Aktivace instance
* přepnutí instance do aktivního stavu
* specifické parametry:
  * IN: `.instanceId` - identifikátor instance
* volání endpointu:

**`IAPI/activateInstance`**
```
IN      .tenant, .muid, .methodType
        .instanceId
```