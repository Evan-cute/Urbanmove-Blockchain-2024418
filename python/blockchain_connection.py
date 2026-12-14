from web3 import Web3

#Connect Python to ganache blockchain
ganache_url = "HTTP://127.0.0.1:7545"

web3 = Web3(Web3.HTTPProvider(ganache_url))

#Check if connected to blockchain
if web3.is_connected():
    print("Connected to Ganache blockchain!")
    print("Latest Block Number: ", web3.eth.block_number)
else:
    print("Failed to connect to Ganache blockchain.")
