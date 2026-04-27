import { expect } from "chai";
import { ethers } from "hardhat";

describe("Limits", function () {
  it("reverts when creating a box with zero amount", async function () {
    const Token = await ethers.getContractFactory("MockERC20");
    const token = (await Token.deploy()) as any;

    const Etherbox = await ethers.getContractFactory("Etherbox");
    const etherbox = (await Etherbox.deploy()) as any;

    const boxId = ethers.id("zero-amount-box");

    await expect(
      etherbox.createPublicBox(
        boxId,
        await token.getAddress(),
        0,
        1
      )
    ).to.be.revertedWithCustomError(etherbox, "ZeroAmount");
  });

  it("reverts when creating a private box without recipients", async function () {
    const Token = await ethers.getContractFactory("MockERC20");
    const token = (await Token.deploy()) as any;

    const Etherbox = await ethers.getContractFactory("Etherbox");
    const etherbox = (await Etherbox.deploy()) as any;

    const boxId = ethers.id("empty-private-box");
    const amountPerClaim = ethers.parseEther("1");

    await expect(
      etherbox.createPrivateBox(
        boxId,
        await token.getAddress(),
        amountPerClaim,
        []
      )
    ).to.be.revertedWithCustomError(etherbox, "EmptyRecipients");
  });
});