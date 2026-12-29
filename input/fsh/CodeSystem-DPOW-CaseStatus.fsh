// DPOW Case Status - the ORC-25 (Order Status Modifier) milestones used by the
// Case Update transaction [LAB-101] to refine the ORC-1 / ORC-5 order status.
// These formalise the codes shown on the informal `99DPOW` local coding system
// (see Open Issue 10).
CodeSystem: DPOWCaseStatus
Id: dpow-case-status
Title: "DPOW Case Status"
Description: "DPOW case workflow milestones conveyed in ORC-25 (Order Status Modifier) of the Case Update transaction [LAB-101], used together with ORC-1 (Order Control) and ORC-5 (Order Status) to convey the case status."
* ^caseSensitive = true
* ^content = #complete
* ^experimental = true
* #GROSS_DONE "Grossing Complete" "Grossing is finished and all blocks for the case have been created."
* #PRE_DONE "Pre-analytical Complete" "All slides for the case have been registered and are ready for scanning. No further slides are expected unless additional work is ordered."
* #ASSIGNED "Pathologist Assigned" "A pathologist has been assigned to the case."
* #READING "Reading In Progress" "The pathologist has started reviewing the case."
* #VERIFIED "Case Verified" "The case has been signed out by the pathologist."
