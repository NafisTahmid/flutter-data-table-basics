class Coin {
  final int id;
  final String name;
  final String chainName;
  final double price;
  final double change24h;

  Coin({
    required this.id,
    required this.name,
    required this.chainName,
    required this.price,
    required this.change24h,
  }); // Fixed: Added the missing semicolon here
}

// Dummy data list
final List<Coin> dummyCoins = [
  Coin(
    id: 1,
    name: "Bitcoin (BTC)",
    chainName: "Bitcoin",
    price: 68500.25,
    change24h: 2.45,
  ),
  Coin(
    id: 2,
    name: "Ethereum (ETH)",
    chainName: "Ethereum",
    price: 3520.80,
    change24h: -1.15,
  ),
  Coin(
    id: 3,
    name: "Solana (SOL)",
    chainName: "Solana",
    price: 145.60,
    change24h: 5.82,
  ),
  Coin(
    id: 4,
    name: "Binance Coin (BNB)",
    chainName: "BNB Smart Chain",
    price: 590.15,
    change24h: 0.35,
  ),
  Coin(
    id: 5,
    name: "Cardano (ADA)",
    chainName: "Cardano",
    price: 0.48,
    change24h: -3.20,
  ),
  Coin(
    id: 6,
    name: "Ripple (XRP)",
    chainName: "XRP Ledger",
    price: 0.55,
    change24h: 1.05,
  ),
];
