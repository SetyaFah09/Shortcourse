# Final Test — Time-Locked Personal Vault

## Ringkasan Project Brief

Kalian akan membangun sebuah smart contract Solidity bernama **Personal Vault** — sebuah vault yang bisa mengunci (lock) ETH untuk periode waktu tertentu. Selama periode lock tersebut berlangsung, dana yang tersimpan di vault **tidak bisa ditarik oleh siapa pun**, termasuk owner-nya sendiri, sampai `unlockTime` terlewati.

Project ini menguji pemahaman kalian tentang:
- Access control (`onlyOwner`)
- Time-based logic (`block.timestamp`)
- Handling ETH secara aman (`call{value: amount}("")`)
- Event emission untuk transparansi on-chain

---

## Yang Harus Kalian Bangun

Kontrak `PersonalVault.sol` harus memiliki 3 fungsi inti berikut:

### 1. `deposit()`
- Harus `payable`, menerima ETH yang dikirim ke kontrak.
- Emit event `Deposit` setelah dana berhasil diterima.

### 2. `withdraw()`
- Hanya boleh dipanggil oleh owner (`onlyOwner`).
- Harus mengecek bahwa `unlockTime` sudah terlewati sebelum mengizinkan penarikan.
- Mentransfer **seluruh saldo** kontrak ke owner.
- Emit event `Withdrawal` setelah penarikan berhasil.

### 3. `extendLock(uint256 newTime)`
- Hanya boleh dipanggil oleh owner (`onlyOwner`).
- `newTime` harus lebih besar dari `unlockTime` yang sedang berlaku saat ini (lock hanya boleh diperpanjang, tidak boleh dipersingkat).
- Emit event `LockExtended` setelah waktu lock berhasil diperbarui.

---

## Alur Kerja

1. Develop & test dulu di [Remix](https://remix.ethereum.org) sampai semua skenario di **Testing Checklist** di bawah lolos.
2. Baru copy kode yang sudah lolos test ke file `contracts/PersonalVault.sol` di repo ini.
3. Deploy ke **Sepolia testnet** lewat Remix (Injected Provider - MetaMask).
4. Verify kontrak di **Sepolia Etherscan**.
5. Jalankan testing sekali lagi di Sepolia, catat hash transaksi untuk:
   - Deposit
   - Failed withdrawal (kepagian / sebelum unlock)
   - Successful withdrawal (setelah unlock)
6. Isi bagian **Deployment Info** di README ini dengan data kontrak kalian.
7. Commit & push, lalu submit link repo ke form pengumpulan tugas.

---

## Testing Checklist

- [ ] Deploy dengan `unlockTime` = 5 menit dari sekarang
- [ ] Deposit 1 ETH → sukses, emit `Deposit` event
- [ ] Coba withdraw sebelum waktunya → revert `FundsLocked()`
- [ ] `extendLock` ke waktu lebih lama → sukses
- [ ] Coba `extendLock` ke waktu lebih pendek → gagal
- [ ] Majukan waktu, withdraw sebagai owner → sukses, terima semua ETH
- [ ] Coba withdraw lagi → gagal (saldo kosong)

---

## Common Pitfalls

- Jangan izinkan unlock time di masa lalu saat deploy.
- Jangan izinkan non-owner melakukan withdraw.
- Jangan izinkan lock time dipersingkat lewat `extendLock`.
- Jangan pakai `transfer()` atau `send()` — pakai `call{value: amount}("")`.
- Jangan lupa emit event di setiap perubahan state.

---

## Deployment Info

> Isi bagian ini setelah kontrak kalian ter-deploy dan ter-verify di Sepolia.

- **Nama & NIM:** Muhammad Pandu Rizki Aulia 251011400423

- **Wallet Address (Sepolia):**
  `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`

- **Network:**
  Sepolia Testnet

- **Total Transactions:**
  5.160 transaksi

## Transaksi Terbaru

### 1. Incoming Transfer
- Tx Hash: `0xf7232cb4a0...`
- Dari: `0xbcb3e7be...`
- Ke: `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Jumlah: `0 ETH`
- Waktu: `9 jam yang lalu`

### 2. Outgoing Transfer
- Tx Hash: `0x8f2545ee2f...`
- Dari: `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Ke: `0x74953881...`
- Jumlah: `2.51197247 ETH`
- Waktu: `13 jam yang lalu`

### 3. Incoming Transfer
- Tx Hash: `0x793343157f...`
- Dari: `0x6d0982ef...`
- Ke: `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Jumlah: `0 ETH`
- Waktu: `19 jam yang lalu`

### 4. Incoming Transfer
- Tx Hash: `0x6f1b27f368...`
- Dari: `0x6d0982ef...`
- Ke: `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Jumlah: `0 ETH`
- Waktu: `19 jam yang lalu`

### 5. Incoming Transfer
- Tx Hash: `0xcd34ca4381...`
- Dari: `0x6d0982ef...`
- Ke: `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4`
- Jumlah: `0 ETH`
- Waktu: `19 jam yang lalu`

## Kesimpulan

Address Ethereum `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4` digunakan pada jaringan Sepolia Testnet untuk melakukan berbagai transaksi pengujian blockchain. Berdasarkan data Etherscan, wallet ini telah melakukan lebih dari 5.000 transaksi yang terdiri dari transfer masuk dan keluar. Aktivitas tersebut menunjukkan penggunaan wallet secara aktif untuk keperluan pengembangan, pengujian smart contract, dan simulasi transaksi pada jaringan Ethereum testnet.
