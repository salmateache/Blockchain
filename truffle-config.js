module.exports = {
  contracts_build_directory: "./src/artifacts/", // Important pour que Flutter trouve le contrat plus tard [cite: 154]
  networks: {
    development: {
      host: "127.0.0.1",     // Adresse locale (Localhost) [cite: 146]
      port: 7545,            // Port par défaut de Ganache [cite: 148]
      network_id: "*",       // Accepter n'importe quel ID de réseau [cite: 150]
    },
  },
  compilers: {
    solc: {
      version: "0.5.16",      // On fixe une version compatible avec votre code ^0.5.9
      optimizer: {
        enabled: false,
        runs: 200
      }
    }
  }
};