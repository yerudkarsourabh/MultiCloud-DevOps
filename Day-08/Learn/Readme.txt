सर्व Resource Groups पाहण्यासाठी:

Bash
az group list
Resource Group डिलीट करण्यासाठी:

Bash
az group delete -n myresourcegroup
नवीन Resource Group तयार करण्यासाठी (Tags सह):

Bash
az group create --name sourabh-rg --location centralindia --tags owner=sourabh app=webAPP Environment=Dev
Tags अपडेट किंवा ॲड करण्यासाठी:

Bash
az tag create --resource-id "<resource-group-id>" --tags App=WebApp
Resource Group ला Lock लावण्यासाठी:

Bash
az lock create --name "myResourceLock" --lock-type CanNotDelete --resource-group "myresourcegroup"
Multiple Resource Groups तयार करण्यासाठी (PowerShell Script):

आधी group.txt फाईल चेक करा:

PowerShell
Get-Content .\group.txt
पद्धत A (पूर्ण सिंटॅक्स - Tags सह):

PowerShell
Get-Content .\group.txt | ForEach-Object {
    az group create --name $_ --location centralindia --tags owner=sourabh
}
पद्धत B (शॉर्टकट सिंटॅक्स):

PowerShell
Get-Content .\group.txt | % {
    az group create -n $_ -l centralindia
}
```[cite: 1, 2]











शॉर्टकट Flags:

--name ऐवजी -n वापरू शकता (Resource Group चे नाव).

--location ऐवजी -l वापरू शकता (Azure Region, जसे की centralindia).

PowerShell मधील महत्त्वाच्या गोष्टी:

Get-Content: .txt फाईलमधील सर्व नावे ओळीनुसार (line by line) वाचतो.

ForEach-Object किंवा %: प्रत्येक नावासाठी लूप (Loop) चालवतो. (% हा ForEach-Object चा शॉर्टकट आहे).

$_: लूपमध्ये सध्या चालू असलेले नाव (current item) दाखवतो.

Tags बद्दल टीप: तुम्ही वहीत az tag create लिहिले आहे, जे जुने tags रिप्लेस (overwrite) करू शकते. फक्त नवीन tag ॲड करायचे असल्यास किंवा अपडेट करायचे असल्यास az tag update --operation merge वापरणे सुरक्षित असते.

Lock चा उपयोग: --lock-type CanNotDelete लावल्यामुळे कोणीही चुकून तो Resource Group डिलीट करू शकत नाही (पण त्यातील संसाधने बदलू/वापरू शकतो).