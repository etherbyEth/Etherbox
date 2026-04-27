import { run } from "hardhat";

async function main() {
  const contractAddress = process.env.CONTRACT_ADDRESS;

  if (!contractAddress) {
    throw new Error("Missing CONTRACT_ADDRESS env variable");
  }

  await run("verify:verify", {
    address: contractAddress,
    constructorArguments: []
  });

  console.log("Contract verified:", contractAddress);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});