import { ethers } from "hardhat";

async function main() {
  const [creator, recipient] = await ethers.getSigners();

  const Token = await ethers.getContractFactory("MockERC20");
  const token = await Token.deploy();
  await token.waitForDeployment();

  const Etherbox = await ethers.getContractFactory("Etherbox");
  const etherbox = await Etherbox.deploy();
  await etherbox.waitForDeployment();

  const boxId = ethers.id("demo-etherbox-gift");
  const amountPerClaim = ethers.parseEther("25");
  const totalClaims = 1;

  await token.approve(await etherbox.getAddress(), amountPerClaim * BigInt(totalClaims));

  await etherbox.createPublicBox(
    boxId,
    await token.getAddress(),
    amountPerClaim,
    totalClaims
  );

  console.log("Creator:", creator.address);
  console.log("Recipient:", recipient.address);
  console.log("Token:", await token.getAddress());
  console.log("Etherbox:", await etherbox.getAddress());
  console.log("Box ID:", boxId);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});