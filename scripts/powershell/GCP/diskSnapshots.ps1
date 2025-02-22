# Path to your CSV file containing instance names
$csvFilePath = "C:\path\to\your\instances.csv"

# Import the CSV file containing instance names
$instancesData = Import-Csv -Path $csvFilePath

# Fetch the list of all projects dynamically
$projects = gcloud projects list --format="value(projectId)"

# Loop through each project
foreach ($project in $projects) {
    Write-Host "Processing project: $project"

    # Set the active project for the current iteration
    gcloud config set project $project

    # Loop through each row (instance name) in the CSV
    foreach ($instance in $instancesData) {
        $instanceName = $instance.instance_name

        Write-Host "Processing instance: $instanceName in project: $project"

        # Fetch the zone dynamically by describing the instance
        $zone = gcloud compute instances describe $instanceName --format="get(zone)" | ForEach-Object { $_.Split("/")[-1] }

        if ($zone) {
            Write-Host "Instance is located in zone: $zone"

            # List the disks attached to the instance
            $disks = gcloud compute instances describe $instanceName --zone=$zone --format="get(disks.deviceName)"

            # Loop through each disk and create a snapshot
            foreach ($disk in $disks) {
                # Get the current date in the format yyddmm
                $snapshot_name = "$disk-" + (Get-Date -Format "yyMMdd")

                Write-Host "Creating snapshot for disk: $disk with snapshot name: $snapshot_name"
                gcloud compute disks snapshot $disk --zone=$zone --snapshot-names=$snapshot_name --quiet
            }
        } else {
            Write-Host "Zone not found for instance: $instanceName in project: $project"
        }
    }
}

Write-Host "Snapshots created successfully!"
