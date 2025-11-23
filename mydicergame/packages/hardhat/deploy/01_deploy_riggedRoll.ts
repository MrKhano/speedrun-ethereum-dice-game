import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";

const func: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();

  const diceGame = await hre.deployments.get("DiceGame");

  await hre.deployments.deploy("RiggedRoll", {
    from: deployer,
    args: [diceGame.address],
    log: true,
  });
};

export default func;
func.tags = ["RiggedRoll"];
