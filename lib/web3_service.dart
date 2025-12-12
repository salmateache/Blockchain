import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:web3dart/web3dart.dart';
import 'package:http/http.dart';
class Web3Service {
  final String rpc = "http://127.0.0.1:7545"; // Ganache / Hardhat / autre
  late Web3Client client;

  late DeployedContract contract;
  late ContractFunction yourName;
  late ContractFunction setName;

  Web3Service() {
    client = Web3Client(rpc, Client());
  }

  Future<void> init() async {
    // Charge le fichier corrigé
    final jsonString =
        await rootBundle.loadString("src/artifacts/HelloWorld.json");

    final jsonData = jsonDecode(jsonString);

    final abi = jsonEncode(jsonData["abi"]);
    final address =
        EthereumAddress.fromHex(jsonData["address"]);

    contract = DeployedContract(
      ContractAbi.fromJson(abi, "HelloWorld"),
      address,
    );

    yourName = contract.function("yourName");
    setName = contract.function("setName");
  }

  Future<String> readName() async {
    final result =
        await client.call(contract: contract, function: yourName, params: []);
    return result[0] as String;
  }

  Future<String> writeName(String newName, EthPrivateKey key) async {
    final tx = await client.sendTransaction(
      key,
      Transaction.callContract(
        contract: contract,
        function: setName,
        parameters: [newName],
      ),
      chainId: null,
    );

    return tx;
  }
}
