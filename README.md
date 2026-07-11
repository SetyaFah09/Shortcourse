# Smart Contract TimeLock - Bukti Deploy dan Pengujian

## Identitas

- **Nama & NIM:** Muhammad Setya Fahrezy - 251011401062

---

## Informasi Smart Contract

| Keterangan | Nilai |
|------------|--------|
| **Network** | Ethereum Sepolia Testnet |
| **Contract Address** | `0x441adDe71bD4CBE8dE9C1BEefa1D30Ad90d43824` |
| **Unlock Time (deploy awal)** | `1783703608` |
| **Tx Hash - Deposit** | `0xb0cd42ba092a9a08ef23e2239c9bbc5b552d74b8defec40bbbaaaffe50563bdc` |
| **Tx Hash - Failed Withdrawal (sebelum unlock)** | `0x4bfc2b968a2712c3e69b74dd81fc3455ab2e6bd53d08602ef829dfdf270ad273` |
| **Tx Hash - Successful Withdrawal (setelah unlock)** | `0x45cc895dc5a8df22ac339194889d309c678c6ee042de9c3028d399ce051d16e0` |

---

## Ringkasan Pengujian

### 1. Deploy Smart Contract

- **Status:** ✅ Berhasil
- **Network:** Ethereum Sepolia
- **Contract Address:**

```text
0x441adDe71bD4CBE8dE9C1BEefa1D30Ad90d43824
```

- **Unlock Time:**

```text
1783703608
```

---

### 2. Deposit ETH

**Status:** ✅ Berhasil

**Transaction Hash**

```text
0xb0cd42ba092a9a08ef23e2239c9bbc5b552d74b8defec40bbbaaaffe50563bdc
```

Keterangan:

- ETH berhasil dikirim ke smart contract.
- Saldo kontrak bertambah sesuai jumlah deposit.
- Transaksi berhasil dikonfirmasi oleh jaringan Sepolia.

---

### 3. Withdrawal Sebelum Unlock Time

**Status:** ❌ Gagal (Expected)

**Transaction Hash**

```text
0x4bfc2b968a2712c3e69b74dd81fc3455ab2e6bd53d08602ef829dfdf270ad273
```

Keterangan:

- Pengguna mencoba melakukan withdraw sebelum waktu unlock.
- Fungsi `require(block.timestamp >= unlockTime)` mengembalikan error.
- Dana tetap tersimpan di dalam smart contract.

---

### 4. Withdrawal Setelah Unlock Time

**Status:** ✅ Berhasil

**Transaction Hash**

```text
0x45cc895dc5a8df22ac339194889d309c678c6ee042de9c3028d399ce051d16e0
```

Keterangan:

- Waktu blockchain telah melewati Unlock Time.
- Smart contract mengizinkan proses withdraw.
- Seluruh saldo berhasil dikirim kembali ke owner.

---

# Kesimpulan

Hasil pengujian menunjukkan bahwa smart contract TimeLock berjalan sesuai dengan desain.

- ✅ Deploy berhasil.
- ✅ Deposit berhasil.
- ✅ Withdraw sebelum unlock ditolak.
- ✅ Withdraw setelah unlock berhasil.

Hal ini membuktikan bahwa mekanisme penguncian dana berdasarkan waktu (**Time Lock**) telah berfungsi dengan baik pada jaringan Ethereum Sepolia Testnet.

---

## Data Singkat

```text
Nama & NIM
Muhammad Setya Fahrezy

Contract Address
0x441adDe71bD4CBE8dE9C1BEefa1D30Ad90d43824

Unlock Time
1783703608

Deposit Tx
0xb0cd42ba092a9a08ef23e2239c9bbc5b552d74b8defec40bbbaaaffe50563bdc

Failed Withdraw Tx
0x4bfc2b968a2712c3e69b74dd81fc3455ab2e6bd53d08602ef829dfdf270ad273

Successful Withdraw Tx
0x45cc895dc5a8df22ac339194889d309c678c6ee042de9c3028d399ce051d16e0
```
