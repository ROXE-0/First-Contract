import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("CounterModule", (m) => {
  const SimpleStorage = m.contract("SimpleStorage");

  return { SimpleStorage };
});
