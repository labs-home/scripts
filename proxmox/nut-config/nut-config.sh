# Request details for the UPS server
read -p "Enter the identifier for the UPS: " ups_id
read -p "Enter the IP address of the UPS server: " ups_ip
read -p "Enter the username for the UPS server: " ups_user
read -p "Enter the password for the UPS server: " ups_pass
read -p "Enter the time to wait before shutting down the system after receiving a shutdown signal from the UPS (in seconds): " shutdown_delay

apt -y install nut-client

# Enable netclient mode
sed -i 's/^MODE=none$/MODE=netclient/' /etc/nut/nut.conf

echo "RUN_AS_USER root" | tee -a /etc/nut/upsmon.conf

# Add the UPS server details to the upsmon.conf file
echo "MONITOR $ups_id@$ups_ip 1 $ups_user $ups_pass slave" | tee -a /etc/nut/upsmon.conf

# Set the shutdown delay in the upsmon.conf file
sed -i 's/^FINALDELAY 5$/FINALDELAY '"$shutdown_delay"'/' /etc/nut/upsmon.conf

# Enable and start the nut-client service
systemctl enable --now nut-client