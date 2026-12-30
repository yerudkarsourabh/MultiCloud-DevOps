Create Resource Group (नवीन ग्रुप तयार करणे):

Bash
az group create --name sourabh-rg --location centralindia --tags owner=sourabh app=webAPP Environment=Dev
(तपासण्यासाठी az group list -o table रन करा — तुमचा sourabh-rg दिसेल.)

Lock Resource Group (ग्रुपला लॉक लावणे):

Bash
az lock create --name "myResourceLock" --lock-type CanNotDelete --resource-group "sourabh-rg"
(तपासण्यासाठी az lock list --resource-group "sourabh-rg" रन करा — लॉकचे नाव आणि प्रकार दिसेल.)

Create Multiple Resource Groups (एकापेक्षा जास्त ग्रुप तयार करणे):
आधी group.txt फाईल तयार करा (यात प्रत्येक ओळीवर एक नाव ठेवा):

PowerShell
"rg-dev-01", "rg-test-01", "rg-prod-01" | Out-File -FilePath .\group.txt
मग स्क्रिप्ट रन करा:

PowerShell
Get-Content .\group.txt | % {
    az group create -n $_ -l centralindia --tags owner=sourabh
}
(तपासण्यासाठी az group list -o table रन करा — तिन्ही ग्रुप तयार झालेले दिसतील.)

Delete Resource Group (ग्रुप डिलीट करणे):

Bash
az group delete -n rg-dev-01 --yes --no-wait
(टीप: sourabh-rg वर आपण लॉक लावला आहे, त्यामुळे तो डायरेक्ट डिलीट होणार नाही. तो डिलीट करायचा असल्यास आधी az lock delete --name "myResourceLock" --resource-group "sourabh-rg" ने लॉक काढावा लागेल.)