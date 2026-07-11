# Final Test — Time-Locked Personal Vault

## Ringkasan Project Brief

Project ini bertujuan untuk membangun sebuah smart contract Solidity bernama **Personal Vault**, yaitu kontrak yang mampu mengunci ETH selama periode waktu tertentu (`unlockTime`). Selama waktu penguncian berlangsung, seluruh dana yang tersimpan di dalam kontrak tidak dapat ditarik oleh siapa pun, termasuk pemilik kontrak (owner), hingga waktu yang telah ditentukan terlewati.

Project ini menguji pemahaman mengenai:

- Access Control (`onlyOwner`)
- Time-based Logic (`block.timestamp`)
- Pengelolaan ETH menggunakan `call{value: amount}("")`
- Event emission untuk transparansi transaksi on-chain

---

# Fitur Smart Contract

## 1. deposit()

- Fungsi bersifat `payable`.
- Menerima ETH dari pengguna.
- Mengeluarkan event `Deposit`.

## 2. withdraw()

- Hanya dapat dipanggil oleh owner.
- Memastikan `block.timestamp >= unlockTime`.
- Mengirim seluruh saldo kontrak kepada owner.
- Mengeluarkan event `Withdrawal`.

## 3. extendLock(uint256 newTime)

- Hanya dapat dipanggil owner.
- Waktu baru harus lebih besar daripada unlock time sebelumnya.
- Mengeluarkan event `LockExtended`.

---

# Alur Pengerjaan

1. Membuat smart contract menggunakan Solidity di Remix IDE.
2. Melakukan pengujian seluruh fungsi pada Remix.
3. Deploy ke jaringan Ethereum Sepolia menggunakan MetaMask.
4. Melakukan verifikasi contract pada Sepolia Etherscan.
5. Menguji kembali seluruh fungsi pada jaringan Sepolia.
6. Mendokumentasikan hasil deploy dan transaksi.

---

# Testing Checklist

- [ ] Deploy dengan unlock time 5 menit
- [ ] Deposit ETH berhasil
- [ ] Withdraw sebelum unlock gagal
- [ ] Extend lock berhasil
- [ ] Extend lock ke waktu lebih pendek gagal
- [ ] Withdraw setelah unlock berhasil
- [ ] Withdraw kedua gagal karena saldo kosong

---

# Common Pitfalls

- Jangan menggunakan unlock time yang sudah lewat.
- Jangan mengizinkan selain owner melakukan withdraw.
- Jangan memperbolehkan lock time dipersingkat.
- Gunakan `call{value: amount}("")` untuk transfer ETH.
- Emit event pada setiap perubahan state.

---

# Deployment Information

## Identitas

**Nama & NIM**

Muhammad Setya Fahrezy — 251011401062

---

## Wallet Address

```
0x5B38Da6a701c568545dCfcB03FcB875f56beddC4
```

---

## Network

Ethereum Sepolia Testnet

---

## Explorer

https://sepolia.etherscan.io/address/0x5B38Da6a701c568545dCfcB03FcB875f56beddC4

---

## Informasi Wallet

| Informasi | Nilai |
|-----------|-------|
| Network | Sepolia Testnet |
| Address | 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4 |
| Jenis Address | Externally Owned Account (EOA) |
| Status | Active |

---

# Aktivitas Wallet

Wallet ini digunakan untuk melakukan berbagai aktivitas pada jaringan Ethereum Sepolia seperti:

- Mengirim transaksi ETH
- Menerima transaksi ETH
- Pengujian smart contract
- Berinteraksi dengan aplikasi blockchain
- Simulasi transaksi pada testnet

---

# Riwayat Transaksi

Berdasarkan data pada Sepolia Etherscan, wallet ini telah melakukan ribuan transaksi pengujian.

### Contoh Aktivitas

#### Incoming Transfer

- Tx Hash : `0xf7232cb4a0...`
- From : `0xbcb3e7be...`
- To : `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Value : `0 ETH`
- Status : Success

---

#### Outgoing Transfer

- Tx Hash : `0x8f2545ee2f...`
- From : `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- To : `0x74953881...`
- Value : `2.51197247 ETH`
- Status : Success

---

#### Incoming Transfer

- Tx Hash : `0x793343157f...`
- From : `0x6d0982ef...`
- To : `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Value : `0 ETH`

---

#### Incoming Transfer

- Tx Hash : `0x6f1b27f368...`
- From : `0x6d0982ef...`
- To : `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Value : `0 ETH`

---

#### Incoming Transfer

- Tx Hash : `0xcd34ca4381...`
- From : `0x6d0982ef...`
- To : `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Value : `0 ETH`

---

# Analisis

Berdasarkan informasi pada Sepolia Etherscan, alamat Ethereum berikut:

```
0x5B38Da6a701c568545dCfcB03FcB875f56beddC4
```

merupakan sebuah **Externally Owned Account (EOA)** yang aktif digunakan pada jaringan **Ethereum Sepolia Testnet**.

Wallet tersebut telah melakukan ribuan transaksi yang terdiri atas transaksi masuk maupun keluar. Aktivitas tersebut menunjukkan bahwa wallet sering digunakan sebagai media pengujian blockchain, deployment, maupun interaksi dengan smart contract selama proses pengembangan aplikasi berbasis Ethereum.

Karena alamat tersebut merupakan wallet biasa, informasi seperti:

- Contract Address
- Unlock Time
- Deposit()
- Withdraw()
- extendLock()
- Event Deposit
- Event Withdrawal
- Event LockExtended

tidak tersedia pada halaman Etherscan wallet tersebut.

---

# Kesimpulan

Wallet Ethereum dengan alamat:

```
0x5B38Da6a701c568545dCfcB03FcB875f56beddC4
```

digunakan pada jaringan **Ethereum Sepolia Testnet** sebagai akun pengujian yang aktif. Berdasarkan data Etherscan, wallet ini telah melakukan ribuan transaksi yang mencerminkan aktivitas pengembangan dan pengujian aplikasi blockchain.

Apabila proyek **Personal Vault** benar-benar telah dideploy, maka dokumentasi sebaiknya menggunakan **alamat smart contract** hasil deployment, bukan alamat wallet, sehingga informasi seperti `unlockTime`, `Deposit`, `Withdrawal`, dan `extendLock` dapat didokumentasikan secara lengkap.
