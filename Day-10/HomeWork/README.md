1. Regular (Standard) VM
(More reliable)
A Regular VM is a normal virtual machine that you use for applications that need continuous operation.
- You pay the standard price.
- You control when to start, stop, or delete the VM.
- Google Cloud does not reclaim it as a Spot VM.
- Suitable for applications that need stability.
Examples:
- Production websites
- Employee Management applications
- Banking applications
- Database servers
- Business applications



2. Spot VM
(Lower cost)
A Spot VM uses Google's temporarily available computing capacity.
- It is significantly cheaper than a Regular VM.
- Google Cloud can stop or delete it at any time to reclaim resources.
- It does not guarantee continuous availability.
- Suitable for tasks that can tolerate interruptions.
Google advertises discounts of up to 91% for many machine types, GPUs, TPUs and Local SSDs. 
Google Cloud Documentation+1
Examples:
- Batch processing
- Data analytics
- Testing environments
- CI/CD jobs
- Video encoding



Feature	        Regular VM	                Spot VM
Price	        Standard	                Much cheaper
Availability	More reliable	            Depends on spare capacity
Interruption	Not reclaimed as Spot	    Can stop anytime
Runtime	User    controlled	                No guaranteed runtime
SLA	Eligible,   subject to terms	        No Compute Engine SLA
Best for	    Production	                Temporary workloads





Feature	        Regular	                        Spot (Preemptible VM)
Meaning	        Standard VM	                    Discounted VM using available capacity
Price	        Normal pricing	                Lower pricing
Availability	More reliable	                Not guaranteed
Interruption	Not reclaimed as Spot	        Can be stopped at any time
Workload	    Production applications	        Testing and batch jobs
SLA	            Eligible, subject to terms	       No Compute Engine SLA



////////////////////////////////////////////////////////////////////
Setting	     Value
OS	         Windows Server
vCPU	     2
RAM	         8 GB
Region	     Mumbai
Hours	     730/month
Storage	     30 GB SSD
Pricing	     On-demand / Regular
VM quantity	 1
