import { expect } from "chai";
import { ethers } from "hardhat";

describe("AntiSybil", function () {
  it("allows a normal wallet to claim a public box", async function () {
    const [creator, alice] = await ethers.getSigners();

    const Token = await ethers.getContractFactory("MockERC20");
    const token = (await Token.deploy()) as any;

    const Etherbox = await ethers.getContractFactory("Etherbox");
    const etherbox = (await Etherbox.deploy()) as any;

    const boxId = ethers.id("anti-sybil-public-box");
    const amountPerClaim = ethers.parseEther("2");
    const totalClaims = 1;

    await token.approve(await etherbox.getAddress(), amountPerClaim);

    await etherbox.createPublicBox(
      boxId,
      await token.getAddress(),
      amountPerClaim,
      totalClaims
    );

    await expect(etherbox.connect(alice).claim(boxId))
      .to.emit(etherbox, "BoxClaimed");
  });
});