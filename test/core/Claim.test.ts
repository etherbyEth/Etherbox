import { expect } from "chai";
import { ethers } from "hardhat";

describe("Claim", function () {
  it("marks a box as fully claimed after all claims are used", async function () {
    const [creator, alice] = await ethers.getSigners();

    const Token = await ethers.getContractFactory("MockERC20");
    const token = (await Token.deploy()) as any;

    const Etherbox = await ethers.getContractFactory("Etherbox");
    const etherbox = (await Etherbox.deploy()) as any;

    const boxId = ethers.id("single-claim-box");
    const amountPerClaim = ethers.parseEther("1");

    await token.approve(await etherbox.getAddress(), amountPerClaim);

    await etherbox.createPublicBox(
      boxId,
      await token.getAddress(),
      amountPerClaim,
      1
    );

    await etherbox.connect(alice).claim(boxId);

    const box = await etherbox.getBox(boxId);

    expect(box.claimedCount).to.equal(1);
    expect(box.totalClaims).to.equal(1);
  });
});