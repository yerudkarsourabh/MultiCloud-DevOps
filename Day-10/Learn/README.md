* What is microsoft billing?
    Billing is where you can manage your account invoices and payments.
    Billing is available to anyone with access to a billing accont or other billing scope like billing profile and invoce section


1. How Cloud Services Cost-:
    Microsoft Azure follows a consumption-based pricing model for many services. This means you generally pay for the
    resources you use and for how long you use them. The exact price depends on the service, region, configuration,
    usage, and the type of subscription or offer.


    Common factors that affect cost-:
        • Resource type: A virtual machine, database, storage account, and web app have different pricing models.
        • Size or tier: A larger VM, higher database tier, or premium storage usually costs more than a smaller/basic option.
        • Usage and time: Compute resources may be billed by time running. Storage is often billed by the amount of data
        stored and operations performed.
        • Region: Prices can differ between Azure regions.
        • Data transfer: Some inbound data transfers are free, while outbound data transfer and certain network operations
        can incur charges.
        • Extra features: Backups, monitoring, premium support, security features, and reserved capacity can affect the total


    Simple example-:
        Suppose you create a virtual machine for a test application. If it runs continuously, compute charges may continue
        while it is running. If you stop it using the Azure portal, compute billing may stop after it is deallocated, but disks,
        snapshots, public IP addresses, and other attached resources may still cost money. Always check the pricing details
        for the specific resource.


2. Billing Account and Billing Scope-:
    A billing account is the top-level billing relationship used by Microsoft to manage payment, invoices, and the
    subscriptions associated with a customer. The available billing account type and structure depend on how the Azure
    subscription was purchased—for example, directly from Microsoft, through a partner, or under an organisation's
    agreement.
    A billing scope is the level in the billing hierarchy at which you view or manage billing information. The scopes
    available to you depend on your billing account type and permissions.

    Common scope levels and what they mean-:
        • Billing account: The highest billing level. It can show billing information for the overall customer or agreement.
        • Billing profile: In supported account types, it groups invoice and payment details, such as invoice settings and
          payment methods.
        • Invoice section: In supported account types, it can organise costs that appear on a particular invoice.
        • Subscription: The container in which Azure resources are created. Costs from resources are associated with a
          subscription and roll up into billing views

    Where to find billing information-:
        • Sign in to https://portal.azure.com.
        • Search for Cost Management + Billing.
        • Open the relevant billing account, billing profile, invoice section, or subscription that you have permission to access.
        • Use the scope selector, where available, to change the level at which costs or invoices are displayed.

3. Cost Analysis-:
    Cost Analysis is a feature in Azure Cost Management that helps you understand how much your Azure resources
    cost over a selected period. It helps answer questions such as: How much did we spend this month? Which service
    costs the most? Which resource group is responsible for the increase?

    How to open Cost Analysis-:
        • In the Azure portal, search for Cost Management + Billing.
        • Select the required billing scope or subscription.
        • Open Cost Management and select Cost analysis.
        • Choose a date range, such as this month, last month, or a custom range.
        • Group or filter the results by service, resource group, resource, location, tag, or other available dimensions.

    Useful views-:
        • Accumulated costs: Shows the running total over the selected period.
        • Daily costs: Helps identify the day on which spending increased.
        • Cost by service: Shows which Azure services contribute most to the bill.
        • Cost by resource group: Helps identify which project or environment is spending more.
        • Cost by resource: Helps find a particular expensive resource.
        Example: If your monthly cost suddenly increases, group costs by service and then by resource. You might discover
        that a test virtual machine was left running or that storage usage increa


4. Invoices-:
    An Azure invoice is a billing document that explains the charges for a billing period. It may include usage charges,
    purchases, applicable taxes, credits, discounts, and the amount due. Invoice layout and availability depend on the
    subscription offer and billing account type.

        How to view an invoice-:
            • Open the Azure portal and search for Cost Management + Billing.
            • Select the appropriate billing account or billing profile, if available.
            • Open Invoices.
            • Choose the invoice period and open or download the available invoice.
            • Review the amount, billing period, tax details, payment status, and supporting usage details.

        Invoice versus Cost Analysis-:
            Cost Analysis is primarily used to explore and understand costs. An invoice is the formal billing document for a
            billing period. The amount shown in Cost Analysis may not exactly match an invoice because of timing, credits, taxes,
            billing adjustments, or differences in the selected scope and date range.
            If you cannot see Invoices, check that you selected the correct billing scope and that your account has the required
            billing permissions. Some subscription types provide invoice access through a different route or reseller


5. Cost Optimisation-:
    Cost optimisation means reducing unnecessary Azure spending while keeping the performance, reliability, and
    security that the application needs. It is an ongoing activity, not a one-time task.

    Practical ways to optimise Azure costs-:
        • Right-size resources: Choose a VM or database tier that matches actual workload needs. Avoid paying for
        oversized resources.
        • Stop or deallocate unused VMs: For development and test environments, shut down resources when they are not
        needed. Confirm whether attached disks and other components continue to incur charges.
        • Delete unused resources: Remove abandoned disks, snapshots, public IP addresses, load balancers, and test
        resources after confirming they are no longer required.
        • Use autoscaling: Where supported, increase or decrease capacity based on demand rather than keeping peak
        capacity all the time.
        • Choose suitable storage tiers: Frequently accessed data may need hot storage, while rarely accessed data may
        be suitable for cooler or archive tiers, subject to retrieval costs and access needs.
        • Use reservations or savings plans: For stable, predictable workloads, eligible commitment-based pricing may
        reduce costs. Check terms and flexibility before committing.
        • Review databases: Scale database compute and storage to match usage; consider serverless or automatic pause
        options where suitable and supported.
        • Use tags: Add tags such as Project, Environment, Owner, and Department to help allocate and track spending.
        • Review monitoring: Collect only the logs and metrics you need and set suitable retention periods.

    Example
        A development team uses a VM only during office hours. If the VM is left running overnight and on weekends, the
        team may pay for unused compute time. A schedule to stop and deallocate the VM outside working hours can reduce
        compute costs. The team should still check charges for disks, backups, and other attached resources.


6. Cost Alerts-:
    Cost alerts notify you when spending reaches a configured threshold or when a budget condition is met. They help
    you notice unexpected spending early. An alert is a notification; it does not automatically stop or delete resources.

    Budget-based alert example-:
        Suppose your monthly budget is n5,000. You can configure notifications at 50%, 80%, and 100% of the budget.
        When actual or forecast spending reaches the configured threshold, Azure can send a notification to the configured
        recipients, depending on the alert type and setup.

    Typical setup steps-:
        • Open Cost Management + Billing and select the correct scope.
        • Open Budgets under Cost Management.
        • Select Add or Create budget.
        • Enter a budget name, reset period (for example, monthly), start date, and amount.
        • Configure alert conditions such as actual cost or forecasted cost and choose threshold percentages.
        • Add the email recipients or supported action group for notifications.
        • Review and create the budget.

    The exact labels and available alert options may differ by scope and portal updates. Budget alerts do not guarantee
    that spending will stop at the budget amount. Azure resources can continue to run and generate charges.


7. Scheduled Alerts-:
    A scheduled alert is a notification or report configured to run at a recurring time—for example, every week or every
    month. In cost management, scheduled email alerts or scheduled exports can help a team review spending regularly.
    Availability and exact options depend on the Cost Management feature and the scope.

    Why schedule cost reviews?-:
        • Receive a regular summary without manually opening the portal each time.
        • Review spending trends weekly or monthly.
        • Identify unexpected increases before the end of the billing period.
        • Share cost information with project owners, finance teams, or managers.

    Suggested review routine-:
        • Daily: Check alerts for unusual or unexpected spending.
        • Weekly: Review cost trends by service and resource group.
        • Monthly: Compare the invoice with the budget and previous months; identify optimisation actions.



8. Azure Pricing Calculator-:
    The Azure Pricing Calculator is a free online planning tool that estimates the cost of Azure services before you
    deploy them. It helps you compare configurations and prepare an approximate monthly or yearly cost estimate.
    Official tool: https://azure.microsoft.com/pricing/calculator/

    How to use the Pricing Calculator-:
        • Open the Azure Pricing Calculator website.
        • Select Add products and choose the service you want to estimate, such as Virtual Machines, App Service, or Azure
        SQL Database.
        • Choose the region where you expect to deploy the service.
        • Enter the configuration, such as tier, size, operating system, hours of use, storage amount, or number of instances.
        • Add other services required by your solution, such as storage, networking, or monitoring.
        • Review the estimated monthly cost and adjust the configuration to compare options.
        • Save or export the estimate if that option is available.

    Example-:
        For an Employee Management application, you might add an App Service for the .NET API, a database for employee
        records, and Blob Storage for uploaded documents. The calculator estimates each selected service based on the
        configuration you enter.


        Important: The calculator provides an estimate, not a guaranteed invoice. Actual charges can vary because of real
        usage, region, data transfer, taxes, discounts, support plans, currency, and configuration changes. Check the current
        pricing and offer terms before deploying.