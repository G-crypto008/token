<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>G-Crypto008 | Good Earth Enterprise</title>
<script src="https://cdn.jsdelivr.net/npm/ethers@6.13.2/dist/ethers.umd.min.js"></script>
<style>
  body{font-family:Arial;background:#0f2a1a;color:#fff;text-align:center;padding:20px}
  .card{background:#1a3d2a;padding:20px;border-radius:16px;max-width:480px;margin:20px auto}
  button{background:#00c853;color:#fff;border:none;padding:12px 20px;border-radius:10px;font-weight:bold;width:100%;margin-top:10px;cursor:pointer}
  input{width:95%;padding:10px;border-radius:8px;border:none;margin-top:10px}
  .gold{color:#ffd700} .small{font-size:12px;opacity:.8;word-break:break-all}
</style>
</head>
<body>

<h1>✨ <span class="gold">G-Crypto008</span> ✨</h1>
<h3>Good Earth Enterprise</h3>
<p>Owner: <b>Angelo Llanera Ranille</b></p>
<p class="small">Founder: 0xd8ae21208BdD8D41430706606C82102C00160947<br>
Old Wallet: 0x47ac0Fb4F2D84898e4D9E7b4DaB3C24507a6D503</p>

<div class="card">
  <button id="connectBtn">Connect Wallet</button>
  <p id="wallet">Not connected</p>
  <p>Your G008 Balance: <b id="balance" class="gold">-</b></p>
  <p>Total Supply: <b id="supply">-</b></p>
</div>

<div class="card">
  <h3>Send G008</h3>
  <input id="to" placeholder="To address 0x..." />
  <input id="amount" placeholder="Amount - ex: 100" />
  <button id="sendBtn">Send G008</button>
  <p id="sendStatus"></p>
</div>

<div class="card">
  <h3>Founder Only - Mint</h3>
  <input id="mintTo" placeholder="Mint to address" />
  <input id="mintAmount" placeholder="Amount to mint" />
  <button id="mintBtn">Mint G008</button>
  <p id="mintStatus"></p>
</div>

<p class="small">Contract: <span id="contractAddr">PASTE-MO-DITO-YUNG-CONTRACT-ADDRESS-MO</span></p>

<script>
const CONTRACT_ADDRESS = "PASTE-MO-DITO-YUNG-CONTRACT-ADDRESS-MO"; // <-- palitan mo pag na-deploy mo na!
const ABI = [
  "function name() view returns (string)",
  "function symbol() view returns (string)",
  "function totalSupply() view returns (uint256)",
  "function balanceOf(address) view returns (uint256)",
  "function transfer(address,uint256) returns (bool)",
  "function mint(address,uint256)",
  "function company() view returns (string)",
  "function ownerName() view returns (string)",
  "function founder() view returns (address)"
];

let provider, signer, contract, userAddress;

async function connect(){
  if(!window.ethereum) return alert("Install MetaMask muna pre!");
  provider = new ethers.BrowserProvider(window.ethereum);
  signer = await provider.getSigner();
  userAddress = await signer.getAddress();
  document.getElementById("wallet").innerText = "Connected: " + userAddress;
  contract = new ethers.Contract(CONTRACT_ADDRESS, ABI, signer);
  const bal = await contract.balanceOf(userAddress);
  const supply = await contract.totalSupply();
  document.getElementById("balance").innerText = ethers.formatEther(bal) + " G008";
  document.getElementById("supply").innerText = ethers.formatEther(supply) + " G008";
}

document.getElementById("connectBtn").onclick = connect;

document.getElementById("sendBtn").onclick = async () => {
  try{
    const to = document.getElementById("to").value;
    const amt = document.getElementById("amount").value;
    const tx = await contract.transfer(to, ethers.parseEther(amt));
    document.getElementById("sendStatus").innerText = "Sending... TX: " + tx.hash;
    await tx.wait();
    document.getElementById("sendStatus").innerText = "Sent! G008 dumating na!";
    connect();
  }catch(e){ document.getElementById("sendStatus").innerText = "Error: " + e.message; }
};

document.getElementById("mintBtn").onclick = async () => {
  try{
    const to = document.getElementById("mintTo").value;
    const amt = document.getElementById("mintAmount").value;
    const tx = await contract.mint(to, ethers.parseEther(amt));
    document.getElementById("mintStatus").innerText = "Minting... TX: " + tx.hash;
    await tx.wait();
    document.getElementById("mintStatus").innerText = "Minted!";
    connect();
  }catch(e){ document.getElementById("mintStatus").innerText = "Error: " + e.message; }
};
</script>
</body>
</html>
