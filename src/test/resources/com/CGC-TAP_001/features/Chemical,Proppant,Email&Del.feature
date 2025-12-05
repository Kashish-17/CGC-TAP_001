
Feature: Chemical,Proppant,Email&Del
  @feature_user_login
  Background: 
    Given the user is in the Jobs section

  @job_stage_navigation
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user selects a Job from the list
    And the user chooses a Well associated with the Job
    And the user selects a Stage for the Job
    And the user clicks on the Chemical Setup option
    Then the Chemical Setup screen is displayed
    And the user clicks on the Proppant Setup option
    Then the Proppant Setup screen is displayed

    Examples:
      | Job   | Well   | Stage   |
      | Job A | Well 1 | Stage 1 |
      | Job B | Well 2 | Stage 2 |

  @feature_user_login
  @add_acid_chemical
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user is on the Chemical Setup screen
    When the user clicks on the "Add Chemical" button
    And the user selects "Acid" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Acid entry should be visible in the list

    Examples:
      | design_concentration | designed_volume |
      | 15%                  | 1000 liters     |

  @feature_user_login
  @validate_add_slickwater
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user is on the Chemical Setup screen
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Slickwater entry should still be present in the list

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Slickwater    | 20%                  | 500 liters      |

  @feature_user_login
  @add_proppant
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant_name>" from the dropdown
    And the user enters "<design_volume>" in the total design volume field
    And the user clicks on the "Save" button
    And the user refreshes the Proppant Setup screen
    Then "<proppant_name>" should be displayed in the setup list
    And the total design volume should be "<design_volume>"

    Examples:
      | proppant_name | design_volume |
      | Proppant A    | 2000 lbs      |

  @feature_user_login
  @add_chemical_vendor
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters a PO number "<po_number>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the Email Setup screen refreshes without errors
    And the Chemical vendor entry is visible in the list
    And the PO number is displayed as "<po_number>"

    Examples:
      | po_number |
      | PO12345   |

  @feature_user_login
  @valid_meeting_id_update
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user locates the Meeting ID field under "Others"
    When the user enters "<meeting_id>"
    And the user clicks on the "Save" button
    And the user refreshes the Email Setup screen
    Then the Meeting ID should be displayed as "<meeting_id>"
    And no error messages should be displayed
    And the UI should remain responsive and functional

    Examples:
      | meeting_id |
      | Meeting123  |

  @feature_user_login
  @valid-delivery-record
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a BOL number "<bol_number>"
    And the user enters a received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | po_number  | bol_number | received_quantity |
      | PO12345    | BOL123     | 1000 liters       |

  @validate_dropdowns
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When I click on the chemical name dropdown
    Then the list of chemicals should be displayed
    When I click on the design concentration dropdown
    Then the concentration options should be displayed
    When I click on the designed volume dropdown
    Then the volume options should be displayed
    Then no errors should occur during dropdown interactions

    Examples:
      |  |

  @feature_user_login
  @validate_buttons
  Scenario Outline: Validate Add, Save & New, and Save buttons work as expected
    When the user clicks the "Add Chemical" button
    And the user fills in the chemical details with "<chemical_name>", "<chemical_formula>", "<quantity>", "<supplier_name>", "<supplier_email>", "<delivery_date>"
    And the user clicks the "Save" button
    Then the confirmation message should appear
    When the user clicks the "Add Chemical" button again
    And the user fills in new chemical details with "<new_chemical_name>", "<new_chemical_formula>", "<new_quantity>", "<new_supplier_name>", "<new_supplier_email>", "<new_delivery_date>"
    And the user clicks the "Save & New" button
    Then the confirmation message should appear indicating successful save and new entry

    Examples:
      | chemical_name | chemical_formula | quantity | supplier_name | supplier_email     | delivery_date | new_chemical_name | new_chemical_formula | new_quantity | new_supplier_name | new_supplier_email     | new_delivery_date |
      | ChemA         | FormulaA         | 100      | SupplierA     | supplierA@email.com | 2023-10-01   | ChemB             | FormulaB            | 200          | SupplierB        | supplierB@email.com | 2023-10-02       |
      | ChemC         | FormulaC         | 300      | SupplierC     | supplierC@email.com | 2023-10-03   | ChemD             | FormulaD            | 400          | SupplierD        | supplierD@email.com | 2023-10-04       |

  @feature_user_login
  @validate_chemical_addition
  Scenario Outline: Validate Adding Chemicals in Chemical Setup
    Given the user clicks on the "Add Chemical" button
    When the user selects "<chemical_name>" from the dropdown
    And the user enters "<design_concentration>" as the design concentration
    And the user enters "<volume>" as the volume
    And the user clicks on the "Save" button
    Then the user should see a confirmation message indicating successful save
    And the chemical should be added successfully to the list
    And the user refreshes the Chemical Setup screen
    Then the user should see no validation errors displayed

    Examples:
      | chemical_name     | design_concentration | volume |
      | Sodium Chloride   | 5.0                  | 100    |

@valid-delivery-record
Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
  When the user clicks on the "Add Delivery Record" button
  And the user selects a vendor from the dropdown
  And the user enters a valid PO number "<po_number>"
  And the user selects a chemical type from the dropdown
  And the user enters a valid BOL number "<bol_number>"
  And the user enters a valid received quantity of "<received_quantity>"
  And the user clicks on the "Save" button
  Then a confirmation message appears indicating successful save

  Examples:
    | po_number  | bol_number | received_quantity |
    | PO12345   | BOL123     | 1000 liters       |

  @feature_user_login
  @missing_required_fields
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user leaves the vendor field empty
    And I enter "<po_number>" in the PO number field
    And the user leaves the chemical type field empty
    And I enter "<bol_number>" in the BOL number field
    And I enter "<received_quantity>" in the received quantity field
    And the user clicks on the "Save" button
    Then an error message appears indicating required fields are missing

    Examples:
      | po_number | bol_number | received_quantity |
      | PO12345   | BOL123     | 1000 liters       |

  @feature_user_login
  @invalid_concentration_format
  Scenario Outline: Chemical Setup with Invalid Design Concentration
    Given the user is on the Chemical Setup screen
    When the user clicks on the "Add Chemical" button
    And the user selects "Acid" from the chemical name dropdown
    And the user enters "<design_concentration>"
    And the user enters "<designed_volume>"
    And the user clicks the "Save" button
    Then an error message should be displayed
    And the chemical should not be added to the list

    Examples:
      | design_concentration | designed_volume |
      | abc%                 | 1000 liters     |

  @feature_user_login
  @exceeding_volume_error
  Scenario Outline: Validate error message for exceeding total design volume
    When I click on the "Add Proppant" button
    And I select "<proppant>" from the dropdown
    And I enter a total design volume of "<volume>"
    And I click on the "Save" button
    Then an error message should be displayed
    And the Proppant should not be added to the list
    And the UI should remain responsive

    Examples:
      | proppant   | volume      |
      | Proppant A | 10000 lbs   |

  @feature_email_setup
  @invalid_po_number_format
  Scenario Outline: Validate error message for invalid PO number in Email Setup
    Given the user clicks on the "Add Vendor" button
    When the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters "<po_number>" in the PO number field
    And the user clicks on the "Save" button
    Then an error message should be displayed
    And the vendor should not be added to the list
    And the UI should remain responsive

    Examples:
      | po_number  |
      | PO-12345   |

  @feature_user_login
  @empty_chemical_name
  Scenario Outline: Validate that the user receives an error message when attempting to add a chemical with an empty name
    When the user clicks on the "Add Chemical" button
    And the user leaves the chemical name field empty
    And the user enters a valid design concentration of "<design_concentration>"
    And the user enters a valid designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    Then an error message is displayed indicating chemical name is required
    And the chemical is not added to the list

    Examples:
      | design_concentration | designed_volume |
      | 15%                  | 1000 liters     |

  @feature_user_login
  @invalid-bol-format
  Scenario Outline: Validate Error Message for Invalid BOL Number
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<POnumber>"
    And the user selects a chemical type from the dropdown
    And the user enters an invalid BOL number "<BOLnumber>"
    And the user enters a valid received quantity of "<quantity>"
    And the user clicks on the "Save" button
    Then an error message appears indicating invalid BOL number format
    And the delivery record is not added to the list

    Examples:
      | POnumber  | BOLnumber | quantity      |
      | PO12345   | BOL-123   | 1000 liters   |

  @feature_user_login
  @empty_recipient_fields
  Scenario Outline: Validate that an error message is displayed when Email Setup fields are empty
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user leaves the Email Address fields empty
    And the user clicks on the "Save" button
    Then an error message should be displayed indicating Email Address is required
    And the vendor should not be added to the list
    And the UI should remain responsive and functional

    Examples:
      | field name |
      |            |
      |            |

  @feature_user_login
  @valid_chemical_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Acid entry should be visible in the list

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | 15%                  | 5000 liters     |

  @feature_user_login
  @valid_proppant_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant>" from the dropdown
    And the user enters a total design volume of "<total_design_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Proppant Setup screen
    Then "<proppant>" should be displayed in the list
    And the total design volume should be "<total_design_volume>"

    Examples:
      | proppant  | total_design_volume |
      | Proppant A | 100 lbs            |

  @feature_user_login
  @valid-email-setup
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters valid Email Addresses "<email1>" and "<email2>" in the recipient fields
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the user refreshes the Email Setup screen
    Then the vendor entry is visible in the list
    And the Email Addresses "<email1>" and "<email2>" are displayed correctly

    Examples:
      | email1               | email2              |
      | krishna@gmail.com    | vendor@example.com   |

  @feature_user_login
  @valid-delivery-record
  Scenario Outline: Chemical Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects "<vendor>" from the dropdown
    And the user enters "<PO number>" in the PO number field
    And the user selects "<chemical type>" from the dropdown
    And the user enters "<BOL number>" in the BOL number field
    And the user enters "<received quantity>" in the received quantity field
    And the user selects "<inventory type>" from the dropdown
    Then the delivery record should be saved successfully

    Examples:
      | vendor             | PO number | chemical type         | BOL number | received quantity | inventory type        |
      | valid vendor name  | PO12345   | valid chemical type    | BOL123     | 1000 liters       | valid inventory type   |

  @feature_user_login
  @empty_received_quantity
  Scenario Outline: Validate Error Message for Empty Received Quantity
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And I enter a valid PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And I enter a valid BOL number "<bol_number>"
    And I leave the received quantity field empty
    And the user clicks on the "Save" button
    Then an error message appears indicating received quantity is required
    And the delivery record is not added to the list

    Examples:
      | po_number | bol_number |
      | PO12345   | BOL123     |

  @feature_user_login
  @validate_chemical_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Acid entry should still be present in the list

    Examples:
      | chemical_name | design_concentration | designed_volume  |
      | Acid          | 15%                  | 1000 liters      |

  @feature_user_login
  @empty_selection_access
  Scenario Outline: Validate Navigation to Chemical Setup without Job Selection
    When I click on the Chemical Setup option
    Then an error message should be displayed indicating selection is required
    And the user should remain on the Jobs section
    When I click on the Proppant Setup option
    Then an error message should be displayed indicating selection is required
    And the user should remain on the Jobs section

    Examples:
      | Job  |
      | None |

  @feature_user_login
  @invalid_concentration
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user clicks on the "Add Chemical" button
    When the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters "<concentration>" in the concentration field
    And the user enters "<volume>" in the volume field
    And the user clicks the "Save" button
    Then an error message should be displayed
    And the chemical should not be added to the list

    Examples:
      | chemical_name | concentration | volume       |
      | Acid          | abc%          | 1000 liters  |

  @feature_user_login
  @empty_proppant_name
  Scenario Outline: Validate error message for empty Proppant name
    When the user clicks on the "Add Proppant" button
    And the user leaves the Proppant name field empty
    And the user enters "<total_design_volume>" in the volume field
    And the user clicks on the "Save" button
    Then an error message is displayed indicating Proppant name is required
    And the Proppant is not added to the list
    And the list remains unchanged
    And the UI remains responsive and functional

    Examples:
      | total_design_volume |
      | 2000 lbs           |

  @feature_user_login
  @invalid_email_format
  Scenario Outline: Validate Email Setup with Invalid Email Format
    Given the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    When the user enters "<email>"
    And the user clicks the "Save" button
    Then an error message should be displayed
    And the vendor should not be added to the list
    And the UI should remain responsive

    Examples:
      | email          |
      | invalid-email  |

  @feature_user_login
  @error_message_vendor_required
  Scenario Outline: Validate error message when vendor is not selected
    When the user clicks on the "Add Delivery Record" button
    And the user leaves the vendor field empty
    And the user enters "<po_number>" in the PO number field
    And the user selects "<chemical_type>" from the dropdown
    And the user enters "<bol_number>" in the BOL number field
    And the user enters "<received_quantity>" in the received quantity field
    And the user clicks on the "Save" button
    Then the user should see an error message indicating vendor selection is required
    And the delivery record should not be added to the list

    Examples:
      | po_number | chemical_type         | bol_number | received_quantity |
      | PO12345   | valid_chemical_type   | BOL123     | 1000 liters       |

  @feature_user_login
  @invalid-volume-format
  Scenario Outline: Validate error message for invalid volume format
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a valid design concentration of "<design_concentration>"
    And the user enters an invalid designed volume "<designed_volume>"
    And the user clicks on the "Save" button
    Then an error message should be displayed
    And the chemical should not be added to the list

    Examples:
      | chemical_name | design_concentration | designed_volume      |
      | Acid          | 15%                  | one thousand liters  |

  @validate_proppant_volume_limit
  Scenario Outline: Validate error message for exceeding Proppant volume limit
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant>" from the dropdown
    And the user enters "<total_design_volume>" in the volume field
    And the user clicks the "Save" button
    Then an error message should be displayed indicating volume exceeds limit
    And the Proppant should not be added to the list
    And the list should remain unchanged
    And the UI should remain responsive

    Examples:
      | proppant  | total_design_volume |
      | Proppant A | 10000 lbs          |

  @feature_user_login
  @empty_vendor_type
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user clicks on the "Add Vendor" button
    When the vendor type field is "<vendor_type>"
    And I enter "<po_number>" in the PO number field
    And I enter "<recipient_email_1>" in the recipient email field
    And I enter "<recipient_email_2>" in the recipient email field
    And I click on the "Save" button
    Then an error message is displayed indicating vendor type is required
    And the vendor is not added to the list

    Examples:
      | vendor_type | po_number | recipient_email_1        | recipient_email_2          |
      |             | PO12345   | valid.email@example.com   | another.valid.email@example.com |

  @feature_user_login
  @invalid_received_quantity
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a valid BOL number "<bol_number>"
    And the user enters an invalid received quantity "<received_quantity>"
    And the user clicks on the "Save" button
    Then an error message should appear indicating invalid received quantity format
    And the delivery record should not be added to the list

    Examples:
      | po_number | bol_number | received_quantity     |
      | PO12345   | BOL123     | one thousand liters    |

  @feature_user_login
  @error_empty_concentration
  Scenario Outline: Validate Error Message for Empty Concentration Field
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user leaves the design concentration field empty
    And the user enters "<designed_volume>" in the designed volume field
    And the user clicks the "Save" button
    Then an error message should be displayed indicating that concentration is required
    And the chemical should not be added to the list

    Examples:
      | chemical_name | designed_volume |
      | Acid          | 1000 liters     |

  @feature_user_login
  @invalid_proppant_name
  Scenario Outline: Validate Error Message for Invalid Proppant Name
    When the user clicks on the "Add Proppant" button
    And the user enters an invalid Proppant name "<proppant_name>"
    And the user enters a total design volume of "<design_volume>"
    And the user clicks on the "Save" button
    Then an error message should be displayed
    And the Proppant should not be added to the list
    And the UI should remain responsive

    Examples:
      | proppant_name | design_volume |
      | Proppant@123  | 2000 lbs     |

  @feature_user_login
  @valid-chemical-addition
  Scenario Outline: Chemical Setup for Job Stages
    Given the user clicks on the "Add Chemical" button
    When the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And all chemicals are visible in the list with correct details
    And the maximum limit is reached without errors

    Examples:
      | chemical_name | design_concentration | designed_volume  |
      | Acid          | 15%                  | 1000 liters      |
      | Base          | 20%                  | 750 liters       |
      | Solvent       | 30%                  | 500 liters       |

  @feature_user_login
  @max_proppant_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant>" from the dropdown
    And the user enters a total design volume of "<volume>"
    And the user clicks the "Save" button
    Then the user should see a confirmation message indicating successful save
    And all Proppants should be visible in the list with correct details
    And the maximum limit is reached without errors
    And the total design volume is correct for "<proppant>"

    Examples:
      | proppant  | volume   |
      | Proppant A | 2000 lbs |
      | Proppant B | 2000 lbs |
      | Proppant C | 2000 lbs |
      | Proppant D | 2000 lbs |

  @feature_user_login
  @maximum_email_recipients
  Scenario Outline: Validate Maximum Allowed Email Recipients
    Given the user clicks on the "Add Vendor" button
    When the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters "<email>"
    And the user clicks the "Save" button
    Then a confirmation message appears indicating successful save
    And all recipients are visible in the list with correct details

    Examples:
      | email                    |
      | krishna@gmail.com       |
      | john.doe@example.com    |
      | jane.smith@example.com   |
      | mike.jones@example.com   |
      | sara.connor@example.com   |
      | lisa.white@example.com    |
      | tom.brown@example.com     |
      | emily.davis@example.com   |
      | david.wilson@example.com  |
      | chris.johnson@example.com  |

  @feature_user_login
  @max_delivery_records
  Scenario Outline: Chemical Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a valid BOL number "<bol_number>"
    And the user enters a valid received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | po_number | bol_number | received_quantity |
      | PO12345   | BOL123     | 1000 liters       |

  @feature_user_login
  @validate_large_volume_chemical_entry
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    Then the user should see a confirmation message indicating successful save
    And the user refreshes the Chemical Setup screen
    Then the "<chemical_name>" entry should be visible in the list with correct details

    Examples:
      | chemical_name | design_concentration | designed_volume  |
      | Acid          | 15%                  | 100000 liters    |

  @feature_user_login
  @validate_large_volume_entry
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When I click on the "Add Proppant" button
    And I select "<proppant>" from the dropdown
    And I enter a total design volume of "<volume>"
    And I click on the "Save" button
    And I refresh the Proppant Setup screen
    Then "Proppant A" should be displayed in the list
    And the total design volume should be "<volume>"

    Examples:
      | proppant  | volume        |
      | Proppant A| 100000 lbs    |

  @feature_user_login
  @add_email_recipients
  Scenario Outline: Add Email Recipients to Setup
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters "<email_address>" in the recipient field
    And the user clicks the "Save" button
    Then the user should see a confirmation message indicating successful save
    And all recipients should be visible in the list

    Examples:
      | email_address         |
      | krishna@gmail.com     |
      | example1@gmail.com    |
      | example2@gmail.com    |
      | example3@gmail.com    |
      | example4@gmail.com    |
      | example5@gmail.com    |
      | example6@gmail.com    |
      | example7@gmail.com    |
      | example8@gmail.com    |
      | example9@gmail.com    |
      | example10@gmail.com    |
      | example11@gmail.com    |
      | example12@gmail.com    |
      | example13@gmail.com    |
      | example14@gmail.com    |
      | example15@gmail.com    |
      | example16@gmail.com    |
      | example17@gmail.com    |
      | example18@gmail.com    |
      | example19@gmail.com    |
      | example20@gmail.com    |
      | example21@gmail.com    |
      | example22@gmail.com    |
      | example23@gmail.com    |
      | example24@gmail.com    |
      | example25@gmail.com    |
      | example26@gmail.com    |
      | example27@gmail.com    |
      | example28@gmail.com    |
      | example29@gmail.com    |
      | example30@gmail.com    |
      | example31@gmail.com    |
      | example32@gmail.com    |
      | example33@gmail.com    |
      | example34@gmail.com    |
      | example35@gmail.com    |
      | example36@gmail.com    |
      | example37@gmail.com    |
      | example38@gmail.com    |
      | example39@gmail.com    |
      | example40@gmail.com    |
      | example41@gmail.com    |
      | example42@gmail.com    |
      | example43@gmail.com    |
      | example44@gmail.com    |
      | example45@gmail.com    |
      | example46@gmail.com    |
      | example47@gmail.com    |
      | example48@gmail.com    |
      | example49@gmail.com    |
      | example50@gmail.com    |
      | example51@gmail.com    |
      | example52@gmail.com    |
      | example53@gmail.com    |
      | example54@gmail.com    |
      | example55@gmail.com    |
      | example56@gmail.com    |
      | example57@gmail.com    |
      | example58@gmail.com    |
      | example59@gmail.com    |
      | example60@gmail.com    |
      | example61@gmail.com    |
      | example62@gmail.com    |
      | example63@gmail.com    |
      | example64@gmail.com    |
      | example65@gmail.com    |
      | example66@gmail.com    |
      | example67@gmail.com    |
      | example68@gmail.com    |
      | example69@gmail.com    |
      | example70@gmail.com    |
      | example71@gmail.com    |
      | example72@gmail.com    |
      | example73@gmail.com    |
      | example74@gmail.com    |
      | example75@gmail.com    |
      | example76@gmail.com    |
      | example77@gmail.com    |
      | example78@gmail.com    |
      | example79@gmail.com    |
      | example80@gmail.com    |
      | example81@gmail.com    |
      | example82@gmail.com    |
      | example83@gmail.com    |
      | example84@gmail.com    |
      | example85@gmail.com    |
      | example86@gmail.com    |
      | example87@gmail.com    |
      | example88@gmail.com    |
      | example89@gmail.com    |
      | example90@gmail.com    |
      | example91@gmail.com    |
      | example92@gmail.com    |
      | example93@gmail.com    |
      | example94@gmail.com    |
      | example95@gmail.com    |
      | example96@gmail.com    |
      | example97@gmail.com    |
      | example98@gmail.com    |
      | example99@gmail.com    |
      | example100@gmail.com   |

  @feature_user_login
  @valid-delivery-record
  Scenario Outline: Chemical Delivery Record Creation with Large Quantity
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a valid BOL number "<bol_number>"
    And the user enters a large received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | po_number | bol_number | received_quantity  |
      | PO12345   | BOL123     | 100000 liters      |

  @feature_user_login
  @valid_chemical_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When I click on the "Add Chemical" button
    And I select "<chemical_name>" from the chemical name dropdown
    And I enter a design concentration of "<design_concentration>"
    And I enter a designed volume of "<designed_volume>"
    And I click on the "Save" button
    And I refresh the Chemical Setup screen
    Then the Acid entry is visible in the list with correct details

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | 0%                   | 0 liters        |

  @feature_user_login
  @navigate_to_chemical_proppant_setup
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user selects a Job from the list
    And the user chooses a Well associated with the Job
    And the user selects a Stage for the Job
    And the user clicks on the Chemical Setup option
    Then the Chemical Setup screen should be displayed
    And the user clicks on the Proppant Setup option
    Then the Proppant Setup screen should be displayed

    Examples:
      | Job     | Well     | Stage   |
      | Job 1   | Well 1   | Stage 1 |

  @add_acid_chemical
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user is on the Chemical Setup screen
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Acid entry should be visible in the list

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | 15%                  | 1000 liters     |

  @feature_user_login
  @validate_slickwater_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Slickwater entry should be visible in the list with correct details

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Slickwater    | 20%                  | 500 liters      |

  @feature_user_login
  @add_proppant
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant_name>" from the dropdown
    And the user enters a total design volume of "<volume>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the Proppant Setup screen refreshes without errors
    Then "<proppant_name>" entry is visible in the list
    And the total design volume is displayed as "<volume>"

    Examples:
      | proppant_name | volume     |
      | Proppant A    | 2000 lbs   |

  @feature_user_login
  @add_chemical_vendor
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters a PO number "<po_number>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the Email Setup screen refreshes without errors
    And the Chemical vendor entry is visible in the list
    And the PO number is displayed as "<po_number>"

    Examples:
      | po_number |
      | PO12345   |

  @feature_user_login
  @update_meeting_id
  Scenario Outline: Update Meeting ID under “Others”
    Given the user locates the Meeting ID field under “Others”
    When the user enters "<meeting_id>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the Email Setup screen refreshes without errors
    And the Meeting ID is displayed as "<meeting_id>"
    And no error messages are shown
    And the UI remains responsive and functional

    Examples:
      | meeting_id  |
      | Meeting123  |

  @feature_user_login
  @create_delivery_record
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a BOL number "<bol_number>"
    And the user enters a received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | po_number | bol_number | received_quantity |
      | PO12345   | BOL123     | 1000 liters       |

  @feature_user_login
  @validate_dropdowns
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When I click on the chemical name dropdown
    Then the list of chemicals is displayed
    When I click on the design concentration dropdown
    Then the concentration options are displayed
    When I click on the designed volume dropdown
    Then the volume options are displayed
    Then no errors occur during dropdown interactions

    Examples:
      |   |
      |   |

  @feature_user_login
  @validate_buttons_functionality
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user clicks on the "Add Chemical" button
    When the user fills in the chemical details with "<chemical name>", "<chemical formula>", "<quantity>", "<supplier name>", "<supplier email>", "<delivery date>"
    And the user clicks on the "Save" button
    Then the confirmation message should appear indicating successful save
    Given the user clicks on the "Add Chemical" button again
    When the user fills in new chemical details with "<new_chemical name>", "<new_chemical formula>", "<new_quantity>", "<new_supplier name>", "<new_supplier email>", "<new_delivery date>"
    And the user clicks on the "Save & New" button
    Then the confirmation message should appear indicating successful save and new entry

    Examples:
      | chemical name | chemical formula | quantity | supplier name | supplier email      | delivery date | new_chemical name | new_chemical formula | new_quantity | new_supplier name | new_supplier email    | new_delivery date |
      | ChemA         | H2O              | 100      | SupplierA     | supplierA@example.com | 2023-10-10   | ChemB             | NaCl                | 200          | SupplierB         | supplierB@example.com | 2023-10-15        |
      | ChemC         | C2H5OH           | 150      | SupplierC     | supplierC@example.com | 2023-10-20   | ChemD             | CH4                | 250          | SupplierD         | supplierD@example.com | 2023-10-25        |

  @feature_user_login
  @add_chemical
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user clicks on the "Add Chemical" button
    When the user selects "<chemical_name>" from the dropdown
    And the user enters "<design_concentration>" as the design concentration
    And the user enters "<volume>" as the volume
    And the user clicks on the "Save" button
    Then the confirmation message appears indicating successful save
    And the user refreshes the Chemical Setup screen
    Then no validation errors are displayed

    Examples:
      | chemical_name    | design_concentration | volume |
      | Sodium Chloride  | 5.0                  | 100    |

  @feature_user_login
  @valid-delivery-record
  Scenario Outline: Chemical Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And selects a vendor from the dropdown
    And enters a valid PO number "<PO_number>"
    And selects a chemical type from the dropdown
    And enters a valid BOL number "<BOL_number>"
    And enters a valid received quantity of "<received_quantity>"
    And clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | PO_number  | BOL_number | received_quantity |
      | PO12345    | BOL123     | 1000 liters       |

  @feature_user_login
  @missing_required_fields
  Scenario Outline: Chemical Delivery Setup for Job Stages
    Given the user clicks on the "Add Delivery Record" button
    When the vendor field is left empty
    And I enter "<po_number>" in the PO number field
    And the chemical type field is left empty
    And I enter "<bol_number>" in the BOL number field
    And I enter "<received_quantity>" in the received quantity field
    And the user clicks on the "Save" button
    Then an error message appears indicating required fields are missing

    Examples:
      | po_number | bol_number | received_quantity |
      | PO12345   | BOL123     | 1000 liters       |

  @feature_user_login
  @invalid-concentration-format
  Scenario Outline: Chemical Setup for Job Stages with Invalid Design Concentration
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters an invalid design concentration "<design_concentration>"
    And the user enters a valid designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    Then an error message indicating invalid concentration format should appear
    And the chemical should not be added to the list

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | abc%                 | 1000 liters     |

  @feature_user_login
  @error_message_exceeds_limit
  Scenario Outline: Validate Error Message for Exceeding Total Design Volume
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant>" from the dropdown
    And the user enters a total design volume of "<total_design_volume>"
    And the user clicks the "Save" button
    Then an error message should be displayed
    And the Proppant should not be added to the list
    And the UI should remain responsive

    Examples:
      | proppant  | total_design_volume |
      | Proppant A| 10000 lbs          |

  @feature_email_setup
  @invalid_po_number
  Scenario Outline: Validate Error Message for Invalid PO Number
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters an invalid PO number "<po_number>"
    And the user clicks on the "Save" button
    Then an error message should be displayed
    And the vendor should not be added to the list
    And the UI should remain responsive

    Examples:
      | po_number  |
      | PO-12345  |

  @feature_user_login
  @empty_chemical_name
  Scenario Outline: Chemical Setup with Empty Name
    When the user clicks on the "Add Chemical" button
    And the user leaves the chemical name field empty
    And the user enters "<design_concentration>" in the design concentration field
    And the user enters "<designed_volume>" in the designed volume field
    And the user clicks on the "Save" button
    Then an error message is displayed
    And the chemical is not added to the list

    Examples:
      | design_concentration | designed_volume |
      | 15%                  | 1000 liters     |

  @feature_user_login
  @invalid_bol_format
  Scenario Outline: Chemical Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters an invalid BOL number "<bol_number>"
    And the user enters a valid received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then the user should see an error message indicating invalid BOL number format
    And the delivery record should not be added to the list

    Examples:
      | po_number  | bol_number | received_quantity |
      | PO12345    | BOL-123    | 1000 liters       |

  @feature_email_setup
  @error_empty_recipient
  Scenario Outline: Validate Error Message for Empty Email Address
    When I click on the "Add Vendor" button
    And I select "Chemical Vendor" from the vendor type dropdown
    And I leave the Email Address fields empty
    And I click on the "Save" button
    Then an error message should be displayed indicating Email Address is required
    And the vendor should not be added to the list
    And the UI should remain responsive

    Examples:
      | email_address |
      |               |

  @feature_user_login
  @valid_add_chemical
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks the "Save" button
    Then a confirmation message appears indicating successful save
    And the user refreshes the Chemical Setup screen
    Then the Acid entry is visible in the list with correct details

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | 15%                  | 5000 liters     |

  @feature_user_login
  @valid_proppant_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user is on the Proppant Setup screen
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant>" from the dropdown
    And the user enters a total design volume of "<volume>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the Proppant Setup screen refreshes without errors
    And "<proppant>" entry is visible in the list
    And the total design volume is displayed as "<volume>"

    Examples:
      | proppant  | volume  |
      | Proppant A| 100 lbs |

  @feature_email_setup
  @valid_email_setup
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters valid Email Addresses "<email1>" and "<email2>" in the recipient fields
    And the user clicks on the "Save" button
    And the user refreshes the Email Setup screen
    Then the vendor should be displayed in the list
    And the Email Addresses should be correct

    Examples:
      | email1               | email2              |
      | krishna@gmail.com    | vendor@example.com   |

  @feature_user_login
  @valid-delivery-record
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects "<vendor>" from the dropdown
    And the user enters "<PO number>" in the PO number field
    And the user selects "<chemical type>" from the dropdown
    And the user enters "<BOL number>" in the BOL number field
    And the user enters "<received quantity>" in the received quantity field
    And the user selects "<inventory type>" from the dropdown
    Then the delivery record should be saved successfully

    Examples:
      | vendor              | PO number | chemical type      | BOL number | received quantity | inventory type      |
      | valid vendor name   | PO12345   | valid chemical type | BOL123     | 1000 liters       | valid inventory type |

  @feature_user_login
  @error_empty_received_quantity
  Scenario Outline: Validate Error Message when Received Quantity is Empty
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<ponumber>"
    And the user selects a chemical type from the dropdown
    And the user enters a valid BOL number "<bolnumber>"
    And the user leaves the received quantity field empty
    And the user clicks on the "Save" button
    Then an error message appears indicating received quantity is required
    And the delivery record is not added to the list

    Examples:
      | ponumber | bolnumber |
      | PO12345  | BOL123    |

  @feature_user_login
  @validate_chemical_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user is on the Chemical Setup screen
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Acid entry is still present in the list

    Examples:
      | chemical_name | design_concentration | designed_volume  |
      | Acid          | 15%                  | 1000 liters      |

  @feature_user_login
  @job_selection_error
  Scenario Outline: Chemical Setup Access Without Job Selection
    When the user does not select any Job from the list
    And the user clicks on the Chemical Setup option
    Then an error message should be displayed indicating selection is required
    And the user should remain on the Jobs section
    When the user attempts to access Proppant Setup without selection
    Then an error message should be displayed indicating selection is required
    And the user should remain on the Jobs section

    Examples:
      | title                                           |
      | Chemical, Proppant, Email & Delivery Setup for Job Stages |

  @invalid_concentration_format
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters an invalid design concentration "<concentration>"
    And the user enters a valid designed volume of "<volume>"
    And the user clicks the "Save" button
    Then an error message should be displayed
    And the chemical should not be added to the list

    Examples:
      | chemical_name | concentration | volume       |
      | Acid          | abc%          | 1000 liters  |

  @feature_user_login
  @empty_proppant_name
  Scenario Outline: Validate error message for empty Proppant name
    When I click on the "Add Proppant" button
    And I leave the Proppant name field empty
    And I enter a total design volume of "<total_design_volume>"
    And I click on the "Save" button
    Then an error message should be displayed
    And the Proppant should not be added to the list
    And the UI should remain responsive

    Examples:
      | total_design_volume |
      | 2000 lbs           |

  @feature_user_login
  @invalid_email_format
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Vendor" button
    And the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters "<email>"
    And the user clicks on the "Save" button
    Then an error message should be displayed
    And the vendor should not be added to the list
    And the UI should remain responsive

    Examples:
      | email          |
      | invalid-email  |

  @feature_user_login
  @error_message_vendor_selection
  Scenario Outline: Chemical Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user leaves the vendor field empty
    And the user enters "<po_number>" in the PO number field
    And the user selects a chemical type from the dropdown
    And the user enters "<bol_number>" in the BOL number field
    And the user enters "<received_quantity>" in the received quantity field
    And the user clicks on the "Save" button
    Then the user should see an error message indicating vendor selection is required
    And the delivery record should not be added to the list

    Examples:
      | po_number | bol_number | received_quantity |
      | PO12345   | BOL123     | 1000 liters       |

  @feature_user_login
  @invalid-volume-format
  Scenario Outline: Validate Error Message for Invalid Volume Format
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a valid design concentration of "<design_concentration>"
    And the user enters an invalid designed volume "<designed_volume>"
    And the user clicks on the "Save" button
    Then an error message is displayed
    And the chemical is not added to the list

    Examples:
      | chemical_name | design_concentration | designed_volume      |
      | Acid          | 15%                  | one thousand liters  |

  @feature_user_login
  @error_proppant_volume
  Scenario Outline: Validate Error Message for Exceeding Proppant Volume
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant>" from the dropdown
    And the user enters a total design volume of "<volume>"
    And the user clicks the "Save" button
    Then an error message is displayed
    And the Proppant is not added to the list
    And the UI remains responsive

    Examples:
      | proppant  | volume      |
      | Proppant A| 10000 lbs   |

  @feature_email_setup
  @error_empty_vendor_type
  Scenario Outline: Validate Error Message for Empty Vendor Type
    Given the user clicks on the "Add Vendor" button
    When the user leaves the vendor type field empty
    And the user enters "<po_number>" in the PO number field
    And the user enters "<recipient_email_1>" in the first recipient field
    And the user enters "<recipient_email_2>" in the second recipient field
    And the user clicks on the "Save" button
    Then the error message should be displayed indicating that vendor type is required
    And the vendor should not be added to the list

    Examples:
      | po_number | recipient_email_1       | recipient_email_2              |
      | PO12345   | valid.email@example.com  | another.valid.email@example.com |

  @feature_user_login
  @invalid-received-quantity
  Scenario Outline: Chemical Delivery Setup for Job Stages
    Given the user is on the Chemical Delivery Tracking screen
    When the user clicks on the "Add Delivery Record" button
    And selects a vendor from the dropdown
    And enters a valid PO number "<po_number>"
    And selects a chemical type from the dropdown
    And enters a valid BOL number "<bol_number>"
    And enters an invalid received quantity "<received_quantity>"
    And clicks on the "Save" button
    Then an error message appears indicating invalid received quantity format
    And the delivery record is not added to the list

    Examples:
      | po_number | bol_number | received_quantity      |
      | PO12345   | BOL123     | one thousand liters     |

  @feature_user_login
  @error_empty_concentration
  Scenario Outline: Validate error message for empty concentration field
    When I click on the "Add Chemical" button
    And I select "<chemical_name>" from the chemical name dropdown
    And I leave the design concentration field empty
    And I enter a valid designed volume of "<designed_volume>"
    And I click on the "Save" button
    Then an error message is displayed indicating concentration is required
    And the chemical is not added to the list

    Examples:
      | chemical_name | designed_volume |
      | Acid          | 1000 liters     |

  @feature_user_login
  @invalid_proppant_name
  Scenario Outline: Validate Error Message for Invalid Proppant Name
    Given the user is on the Proppant Setup screen
    When the user clicks on the "Add Proppant" button
    And the user enters an invalid Proppant name "<proppant_name>"
    And the user enters a total design volume of "<total_volume>"
    And the user clicks on the "Save" button
    Then an error message is displayed
    And the Proppant is not added to the list
    And the UI remains responsive

    Examples:
      | proppant_name | total_volume |
      | Proppant@123  | 2000 lbs     |

  @feature_user_login
  @valid-chemical-setup
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user clicks on the "Add Chemical" button
    When the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And all chemicals are visible in the list with correct details

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | 15%                  | 1000 liters     |

  @feature_user_login
  @max_proppant_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When I click on the "Add Proppant" button
    And I select "<proppant>" from the dropdown
    And I enter "<total_design_volume>" in the volume field
    And I click the "Save" button
    Then I should see a confirmation message indicating successful save
    And all Proppants should be visible in the list with correct details
    And the maximum limit should be reached without errors
    And the total design volume should be correct for each Proppant

    Examples:
      | proppant  | total_design_volume |
      | Proppant A | 2000 lbs           |
      | Proppant B | 2000 lbs           |
      | Proppant C | 2000 lbs           |

  @feature_email_setup
  @maximum_email_recipients
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    Given the user clicks on the "Add Vendor" button
    When the user selects "Chemical Vendor" from the vendor type dropdown
    And the user enters "<email>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And all recipients are visible in the list with correct details

    Examples:
      | email                  |
      | krishna@gmail.com      |
      | john.doe@example.com   |
      | jane.smith@example.com  |
      | mike.jones@example.com  |
      | sara.connor@example.com  |
      | lisa.white@example.com  |
      | tom.brown@example.com   |
      | emily.davis@example.com  |
      | david.wilson@example.com |
      | chris.johnson@example.com |

  @feature_user_login
  @validate_delivery_record_creation
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<PO_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a valid BOL number "<BOL_number>"
    And the user enters a valid received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | PO_number  | BOL_number | received_quantity |
      | PO12345    | BOL123     | 1000 liters       |

  @feature_user_login
  @validate_large_volume_entries
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When I click on the "Add Chemical" button
    And I select "<chemicalName>" from the chemical name dropdown
    And I enter a design concentration of "<concentration>"
    And I enter a designed volume of "<volume>"
    And I click on the "Save" button
    And I refresh the Chemical Setup screen
    Then the Acid entry should be visible in the list

    Examples:
      | chemicalName | concentration | volume       |
      | Acid         | 15%           | 100000 liters |

  @feature_user_login
  @valid_proppant_addition
  Scenario Outline: Chemical, Proppant, Email & Delivery Setup for Job Stages
    When the user clicks on the "Add Proppant" button
    And the user selects "<proppant_name>" from the dropdown
    And the user enters a total design volume of "<design_volume>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save
    And the Proppant Setup screen refreshes without errors
    And "<proppant_name>" entry is visible in the list
    And the total design volume is displayed as "<design_volume>"

    Examples:
      | proppant_name | design_volume |
      | Proppant A    | 100000 lbs    |

  @feature_user_login
  @add_recipients
  Scenario Outline: Validate adding multiple email recipients in Email Setup
    When I click on the "Add Vendor" button
    And I select "Chemical Vendor" from the vendor type dropdown
    And I enter "<email>"
    And I click on the "Save" button
    Then a confirmation message appears indicating successful save
    And all recipients are visible in the list with correct details

    Examples:
      | email                     |
      | krishna@gmail.com        |
      | example1@gmail.com       |
      | example2@gmail.com       |
      | example3@gmail.com       |
      | example4@gmail.com       |
      | example5@gmail.com       |
      | example6@gmail.com       |
      | example7@gmail.com       |
      | example8@gmail.com       |
      | example9@gmail.com       |
      | example10@gmail.com      |
      | example11@gmail.com      |
      | example12@gmail.com      |
      | example13@gmail.com      |
      | example14@gmail.com      |
      | example15@gmail.com      |
      | example16@gmail.com      |
      | example17@gmail.com      |
      | example18@gmail.com      |
      | example19@gmail.com      |
      | example20@gmail.com      |
      | example21@gmail.com      |
      | example22@gmail.com      |
      | example23@gmail.com      |
      | example24@gmail.com      |
      | example25@gmail.com      |
      | example26@gmail.com      |
      | example27@gmail.com      |
      | example28@gmail.com      |
      | example29@gmail.com      |
      | example30@gmail.com      |
      | example31@gmail.com      |
      | example32@gmail.com      |
      | example33@gmail.com      |
      | example34@gmail.com      |
      | example35@gmail.com      |
      | example36@gmail.com      |
      | example37@gmail.com      |
      | example38@gmail.com      |
      | example39@gmail.com      |
      | example40@gmail.com      |
      | example41@gmail.com      |
      | example42@gmail.com      |
      | example43@gmail.com      |
      | example44@gmail.com      |
      | example45@gmail.com      |
      | example46@gmail.com      |
      | example47@gmail.com      |
      | example48@gmail.com      |
      | example49@gmail.com      |
      | example50@gmail.com      |
      | example51@gmail.com      |
      | example52@gmail.com      |
      | example53@gmail.com      |
      | example54@gmail.com      |
      | example55@gmail.com      |
      | example56@gmail.com      |
      | example57@gmail.com      |
      | example58@gmail.com      |
      | example59@gmail.com      |
      | example60@gmail.com      |
      | example61@gmail.com      |
      | example62@gmail.com      |
      | example63@gmail.com      |
      | example64@gmail.com      |
      | example65@gmail.com      |
      | example66@gmail.com      |
      | example67@gmail.com      |
      | example68@gmail.com      |
      | example69@gmail.com      |
      | example70@gmail.com      |
      | example71@gmail.com      |
      | example72@gmail.com      |
      | example73@gmail.com      |
      | example74@gmail.com      |
      | example75@gmail.com      |
      | example76@gmail.com      |
      | example77@gmail.com      |
      | example78@gmail.com      |
      | example79@gmail.com      |
      | example80@gmail.com      |
      | example81@gmail.com      |
      | example82@gmail.com      |
      | example83@gmail.com      |
      | example84@gmail.com      |
      | example85@gmail.com      |
      | example86@gmail.com      |
      | example87@gmail.com      |
      | example88@gmail.com      |
      | example89@gmail.com      |
      | example90@gmail.com      |
      | example91@gmail.com      |
      | example92@gmail.com      |
      | example93@gmail.com      |
      | example94@gmail.com      |
      | example95@gmail.com      |
      | example96@gmail.com      |
      | example97@gmail.com      |
      | example98@gmail.com      |
      | example99@gmail.com      |
      | example100@gmail.com     |

  @feature_user_login
  @validate_delivery_record_creation
  Scenario Outline: Chemical Delivery Tracking Setup for Job Stages
    When the user clicks on the "Add Delivery Record" button
    And the user selects a vendor from the dropdown
    And the user enters a valid PO number "<po_number>"
    And the user selects a chemical type from the dropdown
    And the user enters a valid BOL number "<bol_number>"
    And the user enters a large received quantity of "<received_quantity>"
    And the user clicks on the "Save" button
    Then a confirmation message appears indicating successful save

    Examples:
      | po_number | bol_number | received_quantity |
      | PO12345   | BOL123     | 100000 liters     |

  @feature_user_login
  @valid-chemical-setup
  Scenario Outline: Chemical Setup for Job Stages with Unusual Combinations
    When the user clicks on the "Add Chemical" button
    And the user selects "<chemical_name>" from the chemical name dropdown
    And the user enters a design concentration of "<design_concentration>"
    And the user enters a designed volume of "<designed_volume>"
    And the user clicks on the "Save" button
    And the user refreshes the Chemical Setup screen
    Then the Acid entry should be visible in the list with correct details

    Examples:
      | chemical_name | design_concentration | designed_volume |
      | Acid          | 0%                   | 0 liters        |
