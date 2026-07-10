# Delete-Flexible-Asset-Records-by-ID
Delete Flexible Asset Records by ID


Author: Bart Jozwiak

This PowerShell script bulk deletes Flexible Asset records from one or more IT Glue Flexible Asset Types using the IT Glue REST API.

The script will:

Prompt for your IT Glue API Key.
Prompt for one or more Flexible Asset Type IDs (comma-separated).
Retrieve all Flexible Assets for each specified type, automatically handling API pagination.
Display the total number of records found.
Delete every Flexible Asset record belonging to the specified Flexible Asset Type(s).
Display the status of each deletion, including any records that could not be removed.
Important

⚠️ This operation permanently deletes Flexible Asset records. Ensure you have backups or have confirmed the records are no longer required before running the script.
    You will also have an option to restore every record manually from the activity logs

Region Selection

Before running the script, select the version that matches the region where your IT Glue tenant is hosted.

For example:

AU Region: https://api.au.itglue.com
US Region: https://api.itglue.com
EU Region: https://api.eu.itglue.com

Using the incorrect regional endpoint will prevent the script from connecting to your IT Glue environment.

Requirements
PowerShell 5.1 or later (or PowerShell 7+)

Usage
Run the script.
Enter your IT Glue API Key when prompted.
Enter one or more Flexible Asset Type IDs, separated by commas.
The script will retrieve all matching Flexible Assets.
All retrieved records will be permanently deleted.

Example input:

101,205,310

The script will process each Flexible Asset Type independently, retrieve every page of results (up to the API limits), and delete every Flexible Asset record associated with those types.


Disclaimer:
The information provided here by IT Glue is for general informational purposes only. All information is provided in good faith, however, we make no representations or warranties of any kind, express or implied, regarding the accuracy, adequacy, validity, reliability, availability, or completeness of any information provided.
Under no circumstances shall we have any liability to you for any loss or damage of any kind incurred as a result of the use of the information provided here. Your use of this information is solely at your own risk.

