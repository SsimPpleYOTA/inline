mkdir /home/inline/nut/nut-ipmi;
mkdir /opt/velo_pinger/;
touch /opt/velo_pinger/ups_tests;
touch /opt/velo_pinger/ups1_res;
echo "101;ups1" >> /opt/velo_pinger/ups_tests;
scp root@10.255.111.14:/root/arch_deb/*.deb /home/inline/;
scp root@10.255.111.14:/root/arch_deb/nut/*.deb /home/inline/nut;
scp root@10.255.111.14:/root/arch_deb/nut/nut-ipmi/*.deb /home/inline/nut/nut-ipmi/;
cd /home/inline/;
dpkg -i bwping_2.3-1_amd64.deb
dpkg -i mysql-common_5.8+1.0.5ubuntu2_all.deb;
dpkg -i libmysqlclient21_8.0.31-0ubuntu0.20.04.2_amd64.deb;
dpkg -i libsensors-config_1%3a3.6.0-2ubuntu1.1_all.deb;
dpkg -i libsensors5_1%3a3.6.0-2ubuntu1.1_amd64.deb;
dpkg -i libsnmp-base_5.8+dfsg-2ubuntu2.5_all.deb;
dpkg -i libsnmp35_5.8+dfsg-2ubuntu2.5_amd64.deb;
dpkg -i snmp_5.8+dfsg-2ubuntu2.5_amd64.deb;
dpkg -i snmpd_5.8+dfsg-2ubuntu2.5_amd64.deb;
cd nut/;
dpkg -i libgdbm-compat4_1.18.1-5_amd64.deb;
dpkg -i libnspr4_2%3a4.25-1_amd64.deb;
dpkg -i libnss3_2%3a3.49.1-1ubuntu1.8_amd64.deb;
dpkg -i libnutscan1_2.7.4-11ubuntu4_amd64.deb;
dpkg -i libupsclient4_2.7.4-11ubuntu4_amd64.deb;
dpkg -i libusb-0.1-4_2%3a0.1.12-32_amd64.deb;
dpkg -i libusbhid-common_10.3~svn296373-10_all.deb;
dpkg -i perl-modules-5.30_5.30.0-9ubuntu0.3_all.deb;
dpkg -i libperl5.30_5.30.0-9ubuntu0.3_amd64.deb;
dpkg -i perl_5.30.0-9ubuntu0.3_amd64.deb;
dpkg -i nut-client_2.7.4-11ubuntu4_amd64.deb;
dpkg -i nut-server_2.7.4-11ubuntu4_amd64.deb;
dpkg -i nut_2.7.4-11ubuntu4_all.deb;
dpkg -i nut-snmp_2.7.4-11ubuntu4_amd64.deb;
cd nut-ipmi/;
dpkg -i freeipmi-common_1.6.4-3ubuntu1.1_all.deb;
dpkg -i libfreeipmi17_1.6.4-3ubuntu1.1_amd64.deb;
dpkg -i libipmimonitoring6_1.6.4-3ubuntu1.1_amd64.deb;
dpkg -i nut-ipmi_2.7.4-11ubuntu4_amd64.deb;
scp root@10.255.77.34:/etc/snmp/snmpd.conf /etc/snmp/;
systemctl start snmpd;
systemctl restart snmpd;
scp root@10.255.77.34:/etc/nut/nut.conf /etc/nut/
scp root@10.255.77.34:/etc/nut/ups.conf /etc/nut/
scp root@10.255.77.34:/usr/bin/ups_velo_pass /usr/bin/;
cd /root/
scp root@10.255.111.14:/root/nmap_poller/nmap.tar.gz /home/inline/;cd /home/inline/;tar -xvf nmap.tar.gz;dpkg -i libblas3_3.9.0-1build1_amd64.deb;dpkg -i libpcap0.8_1.9.1-3_amd64.deb;dpkg -i liblua5.3-0_5.3.3-1.1ubuntu2_amd64.deb;dpkg -i liblinear4_2.3.0+dfsg-3build1_amd64.deb;dpkg -i lua-lpeg_1.0.2-1_amd64.deb;dpkg -i nmap-common_7.80+dfsg1-2build1_all.deb;dpkg -i nmap_7.80+dfsg1-2build1_amd64.deb;
