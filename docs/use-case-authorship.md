# Caso de uso: el sello de autoría

Tienes un directorio con lo que entregas (un contrato y su entrega, por
ejemplo). Quieres poder demostrar después **qué** entregaste y **cuándo**, sin
depender de nadie. Eso es un sello de autoría: un único root Merkle de todos
los ficheros, anclado en el tiempo.

## 1. Sellar

```bash
b4n1-notary stamp --path ./entrega
```

```text
🦀 Sealed 2 file(s) · Merkle root: 8194b3c7c4e59d2f22724d3927fec74a312eb7aafe64eb99942a39cd803ff79e
📜 OTS receipt sidecar: "entrega/.b4n1/proofs/<ts>.ots"
✅ Authorship sealed in: "entrega/.b4n1/proofs/<ts>.b4n1-proof"
```

Un root Merkle resume TODOS los ficheros: cambiar un solo byte lo cambia. El
sidecar OTS es el recibo que ancla ese root a un calendario público (Bitcoin),
así que la fecha no la pone tu máquina.

## 2. Verificar

```bash
b4n1-notary verify --path ./entrega --proof ./entrega/.b4n1/proofs/<ts>.b4n1-proof
```

```text
✅ VERIFIED: Content matches authorship seal.
```

Si un fichero cambia, el root recalculado no cuadra y `verify` lo dice con los
dos hashes (el esperado y el real) en vez de un OK optimista.

## 3. La historia

```bash
b4n1-notary history --path ./entrega
```

```text
📄 Found proof: <ts>.b4n1-proof
```

Cada sello queda listado: puedes enseñar todos los estados por los que pasó la
entrega, no solo el último.

## Instalar

```bash
pip install b4n1-notary
```

Hay paquete en los siete registros habituales (ver el README del producto para
el comando de cada uno).
