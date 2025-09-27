const hre = require("hardhat");

async function main() {
  const TouristIdManager = await hre.ethers.getContractFactory("TouristIdManager");
  const touristIdManager = await TouristIdManager.deploy();

  await touristIdManager.deployed();

  console.log(
    `TouristIdManager contract deployed to ${touristIdManager.address}`
  );
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});