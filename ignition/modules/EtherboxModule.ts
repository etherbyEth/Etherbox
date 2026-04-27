import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const EtherboxModule = buildModule("EtherboxModule", (m) => {
  const etherbox = m.contract("Etherbox");

  return { etherbox };
});

export default EtherboxModule;