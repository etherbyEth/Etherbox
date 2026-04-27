import { expect } from "chai";
import { ethers } from "hardhat";

describe("Etherbox", function () {
  async function deployFixture() {
    const [creator, alice, bob] = await ethers.getSigners();

    const Token = await ethers.getContractFactory("MockERC20");
    const token = (await Token.deploy()) as any;

    const Etherbox = await ethers.getContractFactory("Etherbox");
    const etherbox = (await Etherbox.deploy()) as any;

    return { creator, alice, bob, token, etherbox };
  }

  it("creates a public box and allows a wallet to claim", async function () {
    const { creator, alice, token, etherbox } = await deployFixture();

    const boxId = ethers.id("public-box-1");
    const amountPerClaim = ethers.parseEther("10");
    const totalClaims = 3;

    await token.approve(await etherbox.getAddress(), amountPerClaim * BigInt(totalClaims));

    await expect(
      etherbox.createPublicBox(
        boxId,
        await token.getAddress(),
        amountPerClaim,
        totalClaims
      )
    ).to.emit(etherbox, "BoxCreated");

    await expect(etherbox.connect(alice).claim(boxId))
      .to.emit(etherbox, "BoxClaimed");

    expect(await token.balanceOf(alice.address)).to.equal(amountPerClaim);
    expect(await etherbox.hasClaimed(boxId, alice.address)).to.equal(true);
  });

  it("prevents the same wallet from claiming twice", async function () {
    const { alice, token, etherbox } = await deployFixture();

    const boxId = ethers.id("double-claim-box");
    const amountPerClaim = ethers.parseEther("5");
    const totalClaims = 2;

    await token.approve(await etherbox.getAddress(), amountPerClaim * BigInt(totalClaims));

    await etherbox.createPublicBox(
      boxId,
      await token.getAddress(),
      amountPerClaim,
      totalClaims
    );

    await etherbox.connect(alice).claim(boxId);

    await expect(
      etherbox.connect(alice).claim(boxId)
    ).to.be.revertedWithCustomError(etherbox, "AlreadyClaimed");
  });

  it("creates a private box and allows only whitelisted wallets to claim", async function () {
    const { alice, bob, token, etherbox } = await deployFixture();

    const boxId = ethers.id("private-box-1");
    const amountPerClaim = ethers.parseEther("7");

    await token.approve(await etherbox.getAddress(), amountPerClaim * 1n);

    await etherbox.createPrivateBox(
      boxId,
      await token.getAddress(),
      amountPerClaim,
      [alice.address]
    );

    await expect(etherbox.connect(alice).claim(boxId))
      .to.emit(etherbox, "BoxClaimed");

    await expect(
      etherbox.connect(bob).claim(boxId)
    ).to.be.revertedWithCustomError(etherbox, "BoxFullyClaimed");
  });
});