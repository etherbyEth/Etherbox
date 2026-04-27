import { ethers } from "hardhat";

async function main() {
  const Etherbox = await ethers.getContractFactory("Etherbox");
  const etherbox = await Etherbox.deploy();

  await etherbox.waitForDeployment();

  console.log("Etherbox deployed to:", await etherbox.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
